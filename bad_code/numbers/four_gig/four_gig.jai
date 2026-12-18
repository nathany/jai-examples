#import "Basic";

main :: () {
  // This works fine as integer literals aren't 32-bit
  four_gigabytes: int = 1 << 32;
  print("%\n", four_gigabytes);
}
