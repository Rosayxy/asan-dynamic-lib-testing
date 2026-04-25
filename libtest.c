#include <stdio.h>
#include <stdlib.h>

void library_function() {
    printf("Library function called\n");

    // Intentional memory leak for ASAN testing
    int *leak = (int*)malloc(sizeof(int) * 10);
    *leak = 42;
    printf("Allocated memory in library: %d\n", *leak);
    // Intentionally not freeing to test ASAN detection
}

void library_buffer_overflow() {
    printf("Testing buffer overflow in library\n");
    int arr[5];
    arr[10] = 100;  // Intentional buffer overflow
    printf("Buffer overflow test completed\n");
}
