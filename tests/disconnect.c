/* Exercise the distribution's actual disconnect_cb with a fake controller. */
#include <glib.h>
#include <stdbool.h>
#include <stdint.h>
#include "plugins/reconnect-exclude.h"

struct btd_device { const char *address; };
struct reconnect_data { bool reconnect; bool on_resume; };
struct policy_data;
static struct reconnect_data state = { .reconnect = true };
static int timer_calls;
static int last_delay;
static int resume_delay = 2;
static char **reconnect_exclude_addresses;

#define MGMT_DEV_DISCONN_TIMEOUT 1
#define MGMT_DEV_DISCONN_LOCAL_HOST_SUSPEND 5
#define DBG(...) ((void) 0)
#define find_data(dev) NULL
#define policy_clear_grace_timer(data) ((void) 0)
#define reconnect_find(dev) (&state)
#define reconnect_reset(reconnect) ((reconnect)->on_resume = false)
#define btd_device_get_service(dev, uuid) true
#define btd_has_kernel_features(features) false
#define device_get_address(dev) ((dev)->address)
#define ba2str(src, dst) g_strlcpy((dst), (src), sizeof(dst))

static void reconnect_set_timer(struct reconnect_data *reconnect, int delay)
{
	g_assert_true(reconnect == &state);
	timer_calls++;
	last_delay = delay;
}

#include "distribution-disconnect.inc"

int main(void)
{
	struct btd_device headphones = { "02:00:00:00:00:01" };
	struct btd_device other = { "02:00:00:00:00:02" };
	char excluded[] = "02:00:00:00:00:01";
	char *list[] = { excluded, NULL };

	disconnect_cb(&headphones, MGMT_DEV_DISCONN_TIMEOUT);
	g_assert_cmpint(timer_calls, ==, 1);
	reconnect_exclude_addresses = list;
	disconnect_cb(&headphones, MGMT_DEV_DISCONN_TIMEOUT);
	g_assert_cmpint(timer_calls, ==, 1);
	disconnect_cb(&other, MGMT_DEV_DISCONN_TIMEOUT);
	g_assert_cmpint(timer_calls, ==, 2);
	g_assert_cmpint(last_delay, ==, -1);
	disconnect_cb(&headphones, MGMT_DEV_DISCONN_LOCAL_HOST_SUSPEND);
	g_assert_true(state.on_resume);
	g_assert_cmpint(timer_calls, ==, 3);
	g_assert_cmpint(last_delay, ==, resume_delay);
	return 0;
}
