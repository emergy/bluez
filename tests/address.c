#include "plugins/reconnect-exclude.h"

int main(void)
{
	char first[] = "00:00:00:00:00:01";
	char second[] = " 02:aB:cD:00:00:02 ";
	char *addresses[] = { first, g_strstrip(second), NULL };
	char *empty[] = { NULL };

	g_assert_true(policy_valid_address(second));
	g_assert_false(policy_valid_address("02:AA:BB:CC:DD:G0"));
	g_assert_false(policy_valid_address("AA-BB-CC-DD-EE-FF"));
	g_assert_false(policy_valid_address("01:02"));
	g_assert_false(policy_address_excluded(NULL, first));
	g_assert_false(policy_address_excluded(empty, first));
	g_assert_true(policy_address_excluded(addresses, "02:AB:CD:00:00:02"));
	g_assert_true(policy_address_excluded(addresses, first));
	g_assert_false(policy_address_excluded(addresses, "02:AB:CD:00:00:03"));
	return 0;
}
