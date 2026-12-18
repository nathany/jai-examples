#include <stdint.h>
#include <stdio.h>

int main() {
  int x = 2147483648;
  if (x > 0)
    printf("true\n");
  else
    printf("false\n");
}
