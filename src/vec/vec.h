#ifndef VEC_H
#define VEC_H

typedef struct {
  float x, y;
} Vec;

float vec_dot(Vec a, Vec b);
Vec vec_rng(void);

#endif // VEC_H
