#include "vec/vec.h"
#include <assert.h>
#include <stdio.h>

void test_vec_dot(void) {
  Vec a = {1.0f, 2.0f};
  Vec b = {2.0f, -0.5f};

  assert(vec_dot(a, b) == 1.0f);
}

int main(void) {
  test_vec_dot();

  return 0;
}
