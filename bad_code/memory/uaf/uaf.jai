#import "Basic";

UA :: #import "Unmapping_Allocator";
// OA :: #import "Overwriting_Allocator";

main :: () {
  context.allocator = UA.get_unmapping_allocator();
  // context.allocator = OA.get_overwriting_allocator();

  buf := cast(*u8) alloc(100);
  buf[0] = 42;
  // buf[100] = 42;
  free(buf);

  // buf[0] = 7; // oops
}
