#include <stdio.h>
#include <unistd.h>
#include <stdlib.h>

/*
    8 byte aligned to avoid searching for aligned stuff instead
    assume the worst case.
*/

#define ALIGN_SZ sizeof(allign)
#define IS_FREE 0
#define test 1
#define ROUND_ALIGN(x) (x + ALIGN_SZ - 1)/ALIGN_SZ * ALIGN_SZ

typedef double allign;
struct Header_struct{
    union{
        int size;
        allign x;
    }s;
};


typedef struct Header_struct Header;

static Header* head = NULL;
static Header* endOfSegment = 0;
void* myalloc(int size){
    size = ROUND_ALIGN(size);
    size += 8; // for the header.
    
    if(head == NULL){
        printf("initial\n");
        // allign end to multiple of ALIGN_SZ
        head = (Header*)sbrk(size);
        head->s.size = size; // marked as not free
        endOfSegment = (Header* )((char*)head + size);
        return head + 1;
    }
    Header* curr = head;
    while(curr < endOfSegment){
        if((curr->s.size & (1 << IS_FREE)) && (curr->s.size ^ (1 << IS_FREE)) >= size){
            curr->s.size ^= 1 << IS_FREE;
            printf("searched: (found)%d\n", (long)curr - (long)head);
            return curr + 1;
        }
        curr = (Header* )((char*)curr + curr->s.size);
    }
    
    Header* newBrk = sbrk(size);
    newBrk->s.size = size;
    endOfSegment = (Header* )((char*)head + size);
    printf("sbrk'd: (newbrk)%d\n", (long)newBrk - (long)head);
    return newBrk + 1;
}   


int main(){
    #ifdef test
        long curr = 0;
        int sz = 124;
        for(int i = 0; i < 10; i++){
            int *x = myalloc(sz * sizeof(int));
            if(!i){
                curr = (long)head + 8;
            }else{
                curr += ROUND_ALIGN(sz * sizeof(int)) + 8;
                if(curr != (long)x){
                    printf("Not contiguos (malloc'd)%d, (should)%d\n", (long)x - (long)head, (long)curr - (long)head);
                    while(1);
                }
            }
            for(int i = 0; i < sz; i++){
                x[i] = i + 1;
            }
        }
    #endif
    return 0;
}