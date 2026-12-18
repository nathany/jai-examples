#import "Basic";
windows :: #import "Windows";

main :: () {
  si: windows.SYSTEM_INFO;
  windows.GetSystemInfo(*si);

  new_context := context;
  push_context new_context {
    format_pointer := *context.print_style.default_format_absolute_pointer;
    format_pointer.minimum_digits = 16;
    format_pointer.digits_per_comma = 0;

    print("Number of Logical Processors: %\n", si.dwNumberOfProcessors);
    print("Page size: % Bytes\n", si.dwPageSize);
    print("Processor Mask: 0x%\n", cast(*void) si.dwActiveProcessorMask);
    print("Minimum process address: 0x%\n", si.lpMinimumApplicationAddress);
    print("Maximum process address: 0x%\n", si.lpMaximumApplicationAddress);
  }
}
