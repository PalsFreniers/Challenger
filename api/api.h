#ifndef API_H
#define API_H

#include <stdbool.h>
#include <stdlib.h>

typedef struct BoolList {
	bool *ptr;
	size_t len;
	size_t cap;
} BoolList;

BoolList newBoolList();
void BoolList_append(BoolList *self, bool val);

#endif // API_H
