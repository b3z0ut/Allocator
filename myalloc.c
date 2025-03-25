#include <stdio.h>
#include <unistd.h>

/*
    8 byte aligned to avoid searching for aligned stuff instead
    assume the worst case.
*/

#define ALIGN_SZ sizeof(allign)

typedef double allign;
struct Header_struct{
    union{
        int size;
        allign x;
    }s;
};
typedef struct Header_struct Header;

static Header* head = NULL;

void* myalloc(int size){
    if(head == NULL){
        // allign end to multiple of ALIGN_SZ
        size = (size + ALIGN_SZ - 1)/ALIGN_SZ * ALIGN_SZ; 
        head = (Header*)sbrk(size);
        head->size = size;
        // acts as a flag
h    }
    void* end_segment = head +  
    Header curr = *head;

}


int main(){
    #ifdef test
        int *x = myalloc(4 * sizeof(int));
        for(int i = 0; i < 4; i++){
            x[i] = i + 1;
        }
        for(int i = 0; i < 4; i++){
            printf("%d\n", x[i]);
        }
    #endif
    return 0;
}