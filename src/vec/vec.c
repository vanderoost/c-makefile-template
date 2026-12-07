#include "vec.h"
#include "rng/rng.h"

float vec_dot(Vec a, Vec b) { return a.x * b.x + a.y * b.y; }

Vec vec_rng(void) { return (Vec){.x = rng_f(), .y = rng_f()}; }
