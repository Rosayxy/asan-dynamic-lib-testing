#include <stdio.h>
#include <stdlib.h>

// External function from dynamic library
extern void library_function();
extern void library_buffer_overflow();

void main_function() {
    printf("Main function called\n");

    // Intentional memory leak for ASAN testing
    int *leak = (int*)malloc(sizeof(int) * 5);
    *leak = 10;
    printf("Allocated memory in main: %d\n", *leak);
    // Intentionally not freeing to test ASAN detection
}

void main_buffer_overflow() {
    printf("Testing buffer overflow in main\n");
    int arr[3];
    arr[5] = 50;  // Intentional buffer overflow
    printf("Buffer overflow test completed\n");
}

int main() {
    printf("=== ASAN Test Program ===\n\n");

    printf("--- Testing main program functions ---\n");
    main_function();
    main_buffer_overflow();

    printf("\n--- Testing library functions ---\n");
    library_function();
    library_buffer_overflow();

    printf("\n=== Test completed ===\n");
    return 0;
}
