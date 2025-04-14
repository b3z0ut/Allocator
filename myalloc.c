#include "myalloc.h"

#define FREE_TEST 1


int myfree(void *ptr){

    // invalid section
    if(!((long)ptr >= (long)head + 8 && (long)ptr < (long)endOfHeap && IS_ALLIGNED(ptr)))
        return -1;
    Header* toRemove = (Header*)((char*)ptr - 8);

    // double free
    if((long)toRemove & (1 << IS_FREE)){
        return -1;
    }

    Header* before = head;
    while(((char*)before + before->s.size) < toRemove)before = (Header*)((char*)before + before->s.size);

    // coalescing
    Header* after = (Header*)((char*)toRemove + toRemove->s.size);
    
    if(before->s.size & (1 << IS_FREE)){
        before->s.size += toRemove->s.size;
    }else{
        before = toRemove;
    }

    if(after->s.size & (1 << IS_FREE)){
        before->s.size += after->s.size & ~((1 << IS_FREE));
    }

    before->s.size |= (1 << IS_FREE);  
    printf("free: %ld\n", before->s.size);
    return 0;
}

void d(char *x){
    printf("%s\n", x);
}

void* myalloc(int size){
    size = ROUND_ALIGN(size);
    size += 8; // for the header.
    if(head == NULL){
        printf("initial\n");
        // allign end to multiple of ALIGN_SZ
        head = (Header*)sbrk(size);
        head->s.size = size; // marked as not free
        endOfHeap = (Header* )((char*)head + size);
        return head + 1;
    }
    Header* curr = head;
    while(curr < endOfHeap){
        int currSz;
        if((curr->s.size & (1 << IS_FREE)) && (currSz = curr->s.size ^ (1 << IS_FREE)) >= size){
            curr->s.size ^= 1 << IS_FREE;
            if(currSz >= size){
                Header* newFragment = (Header*)((char*)curr + size);
                curr->s.size = size;
                newFragment->s.size = (currSz - size) | (1 << IS_FREE);
            }
            printf("searched: (found)%d\n", (long)curr - (long)head);
            return curr + 1;
        }
        curr = (Header* )((char*)curr + curr->s.size);
    }
    Header* newBrk = sbrk(size);
    newBrk->s.size = size;
    endOfHeap = (Header* )((char*)newBrk + size);
    printf("sbrk'd: (newbrk)%d\n", (long)newBrk - (long)head);
    return newBrk + 1;
}   


int main(){
    #if MALLOC_TEST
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

    #if FREE_TEST
        int *a1 = myalloc(128);
        int *a2 = myalloc(128);
        int *a3 = myalloc(128);
        int *a4 = myalloc(128);
        printf("starting free\n");
        myfree(a2);
        int *aa1 = myalloc(24);
        int *aa2 = myalloc(24);
        int *aa3 = myalloc(24);
        int *aa4 = myalloc(24);

        printf("%d %d\n", 0, (long)aa1 - (long)a2, (long)aa2 - (long)a2);


        if(aa1!=a2){
            printf("bad\n");
            while(1);
        }
        if(aa2!=(long)a2 + 24 + 8){
            printf("bad\n");
            while(1);
        }
        printf("Pass 1!\n");

        myfree(aa4);
        myfree(aa2);
        myfree(aa3);
        myfree(aa1);
        Header* first = (Header *)(aa1 - 2);
        if(first->s.size != (128 + 8 | (1 << IS_FREE))){
            printf("bad1 with size: %ld\n", first->s.size);
            while(1);
        }

        printf("Pass 2!\n");
    #endif


    return 0;
}