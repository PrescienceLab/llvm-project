#ifndef __RISCV_VALE_H
#define __RISCV_VALE_H

#if defined(__cplusplus)
extern "C" {
#endif

static __inline__ long __DEFAULT_FN_ATTRS __riscv_guard(long val) {
  return __builtin_riscv_guard(a);
}

#if defined(__cplusplus)
}
#endif

#endif // define __RISCV_VALE_H
