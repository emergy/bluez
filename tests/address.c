#include "plugins/reconnect-exclude.h"

int main(void)
{
	char first[] = "00:00:00:00:00:01";
	char second[] = " 02:aB:cD:00:00:02 ";
	char *addresses[] = { first, second, NULL };
	char *empty[] = { NULL };

	g_assert_false(policy_address_excluded(NULL, first));
	g_assert_false(policy_address_excluded(empty, first));
	g_assert_true(policy_address_excluded(addresses, "02:AB:CD:00:00:02"));
	g_assert_true(policy_address_excluded(addresses, first));
	g_assert_false(policy_address_excluded(addresses, "02:AB:CD:00:00:03"));
	return 0;
}
