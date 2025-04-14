#include <stdio.h>
#include <unistd.h>
#include <stdlib.h>


#define ALIGN_SZ sizeof(allign)
#define IS_FREE 0
#define ROUND_ALIGN(x) (x + ALIGN_SZ - 1)/ALIGN_SZ * ALIGN_SZ
#define IS_ALLIGNED(x) (long)(x) & 0x3 ? 0 : 1
typedef double allign;
struct Header_struct{
    union{
        int size;
        allign x;
    }s;
};
typedef struct Header_struct Header;
static Header* head = NULL;
static Header* endOfHeap = 0;

void* myalloc(int size);
int myfree(void *ptr);