#import "Basic";

main :: () {
  // Error: Loss of information
  x: s32 = 2147483648;
  if (x > 0) print("true\n"); else print("false\n");
}
