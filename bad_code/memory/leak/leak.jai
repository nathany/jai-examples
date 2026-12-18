// memory debugger catches memory leaks and double-frees
#import "Basic"()(MEMORY_DEBUGGER = true);

main :: () {
  buf := cast(*u8) alloc(100);
  buf[0] = 42;
  // free(buf);
  // free(buf);

  report_memory_leaks();
}
