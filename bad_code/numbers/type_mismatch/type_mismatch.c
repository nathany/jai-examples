#include <stdint.h>
#include <stdio.h>

int main() {
  unsigned int a = 0;
  int b = -1;
  // if (b < 0 || a > (unsigned int)b) {
  if (a > b) {
    printf("a > b\n");
  } else {
    printf("b > a\n");
  }
}
