#import "Basic";

main :: () {
  // Error: Loss of information
  foo: s8 = 128;
  print("%\n", foo);

  // Error: Number signedness mismatch.
  bar: u8 = 256;
  print("%\n", bar);
}
