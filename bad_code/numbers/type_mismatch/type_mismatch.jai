#import "Basic";

// there is no built-in uint alias
uint :: u64;

main :: () {
  a: uint = 0;
  b: int = -1;
  // c: u64 = cast(u64) b;
  // Error: Number signedness mismatch.
  // if (a > b) {
  if (b < 0 || a > cast,no_check(uint) b) {
    print("a > b\n");
  } else {
    print("b > a\n");
  }
}
