#include "../../../api/api.h"

BoolList testHello() {
	BoolList ret = newBoolList();
	BoolList_append(&ret, true);
	return ret;
}
