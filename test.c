#include <stdio.h>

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
    printf("%d\n", sizeof(struct Header));
}
