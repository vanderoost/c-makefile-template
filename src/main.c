#include "rng/rng.h"
#include "vec/vec.h"
#include <math.h>
#include <stdint.h>
#include <stdio.h>

void random_int_test(void) {
  for (size_t i = 0; i < 4; ++i) {
    uint64_t roll = rng_u();
    printf(" %20llu => %.3f\n", roll, (float)roll / (float)UINT64_MAX);
  }
}

int main(void) {
  random_int_test();

  float dp = vec_dot((Vec){0.4f, 0.5f}, (Vec){0.8f, 0.2f});
  printf("dot product: %.2f\n", dp);

  printf("square root of two: %f\n", sqrtf(2.0f));

  return 0;
}
