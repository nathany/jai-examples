#include <stdio.h>
#include <stdlib.h>

int main(void) {
  unsigned char *buf = malloc(100);
  buf[0] = 42;
  free(buf);

  // cc -Wall -Wextra --analyze uaf.c -o uaf.out
  // cc -Wall -Wextra -fsanitize=address -g -O0 uaf.c -o uaf.out
  buf[0] = 7; // oops
  printf("done\n");
  return 0;
}
