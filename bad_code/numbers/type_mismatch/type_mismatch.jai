#import "Basic";

main :: () {
  u: u64 = 0;
  s: s64 = -1;
  // check: u64 = cast(u64) s;
  // Error: Number signedness mismatch.
  // if (u > s) {
  if (s < 0 || u > cast,no_check(u64) s) {
    print("u > s\n");
  }
}
