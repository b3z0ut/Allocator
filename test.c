#include <stdio.h>
#include <unistd.h>
#include <stdlib.h>

union test
{
    int x;
    float f;
};

struct Header{
    int size;
    int padd;
};

int main(){
    long curr = (long)sbrk(0);
    long t = (long)sbrk(4000);
    printf("%d", t - curr);

}
