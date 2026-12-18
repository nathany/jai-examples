#include <stdint.h>
#include <stdio.h>

int main() {
  // int64_t four_gigabytes = 1 << 32;
  int64_t four_gigabytes = INT64_C(1) << 32;
  printf("%lld\n", four_gigabytes);

  // printf("%w64d\n", four_gigabytes); // not yet supported (C23 runtime linter
  // updates for Clang or Microsoft's Universal C Runtime)
}
