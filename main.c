#include <stdio.h>
#include "math_utils.h"

int main() {
    int x = 10;
    int y = 5;

    printf("Starting the Embedded Demo...\n");

    // Call functions from our "driver" (math_utils)
    int sum = add_numbers(x, y);
    int diff = subtract_numbers(x, y);

    printf("Sum: %d\n", sum);
    printf("Difference: %d\n", diff);

    return 0;
}