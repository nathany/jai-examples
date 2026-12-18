#import "Basic";
windows :: #import "Windows";
windows_utf8 :: #import "Windows_Utf8";

main :: () {
  // goal: The current time is Friday, December 18, 2026 at 2:09 PM (-06:00).
  now := current_time_consensus();
  calendar_local := to_calendar(now, .LOCAL);
  s := calendar_to_string(calendar_local);
  print("The current time is %", s);

  tz := get_local_timezone();
  print(" (%:%)\n\n", formatInt(tz.utc_offset_hours, minimum_digits = 2), formatInt(tz.utc_offset_minutes, minimum_digits = 2));

  print("tz: %\n", formatStruct(tz, use_newlines_if_long_form = true));
}

Time_Zone_Info :: struct {
  utc_offset_hours: int;
  utc_offset_minutes: int;
  name: string;
  dst: bool;
}

get_local_timezone :: () -> Time_Zone_Info, success: bool {
  tz: TIME_DYNAMIC_ZONE_INFORMATION;
  result := GetDynamicTimeZoneInformation(*tz);

  name: string;
  offset: int;
  dst: bool;

  if result == {
  case .UNKNOWN; #through;
  case .STANDARD;
    name = windows_utf8.wide_to_utf8(*tz.StandardName[0]);
    offset = tz.Bias + tz.StandardBias;
    dst = false;
  case .DAYLIGHT;
    name = windows_utf8.wide_to_utf8(*tz.DaylightName[0]);
    offset = tz.Bias + tz.DaylightBias;
    dst = true;
  case .INVALID;
    // TODO: windows.GetLastError
    return Time_Zone_Info.{}, false;
  case;
    return Time_Zone_Info.{}, false;
  }

  // UTC = local time + bias
  return Time_Zone_Info.{
                          utc_offset_hours = -(offset / 60),
                          utc_offset_minutes = offset % 60,
                          name = name,
                          dst = dst }, true;
}

#scope_file

kernel32 :: #library,system "kernel32";

LONG :: s32;
WCHAR :: u16;
BOOLEAN :: u8;
DWORD :: u32;

TIME_DYNAMIC_ZONE_INFORMATION :: struct {
  Bias: LONG;
  StandardName: [32]WCHAR;
  StandardDate: windows.SYSTEMTIME;
  StandardBias: LONG;
  DaylightName: [32]WCHAR;
  DaylightDate: windows.SYSTEMTIME;
  DaylightBias: LONG;
  TimeZoneKeyName: [128]WCHAR;
  DynamicDaylightTimeDisabled: BOOLEAN;
}

GetDynamicTimeZoneInformation :: (pTimeZoneInformation: *TIME_DYNAMIC_ZONE_INFORMATION) -> GetDynamicTimeZoneInformationResult #foreign kernel32;

GetDynamicTimeZoneInformationResult :: enum DWORD {
  UNKNOWN :: 0;
  STANDARD :: 1;
  DAYLIGHT :: 2;
  INVALID :: 0xFFFFFFFF;
}
