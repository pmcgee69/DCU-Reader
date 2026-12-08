# DCU32INT, carried on

**DCU32INT** reads Delphi's compiled units (`.dcu`) and writes back their interface as near-Pascal:
types, routines, fields, properties, constants with their values, default parameters, generics,
and more than the interface shows (private members, `class var`s, virtual-table slots).

It is **Alexei Hmelnov's** program (http://hmelnov.icc.ru/DCU/), not ours. His site no longer
answers and his GitHub repository (`hmelnov/dcu32int`) is empty, so it can't be forked; this
repository carries it on. It is **not the original**, and not an official version of anything.

## What's here

| Commits | Whose | What |
|---|---|---|
| Initial version 1.6-beta to Version 1.26.1 | **Alexei Hmelnov**, from Saro G's mirror (`sarog/DCU32INT`) | the program as released, Delphi 2 to 11; licence in [`README.TXT`](README.TXT), "Important note" |
| Delphi 11, 12 and 13 support from CnWizards | **CnPack Team** (`cnpack/cnwizards`, `Source/ThirdParty/DCU32_110`) | Delphi 11 Alexandria, 12 Athens, 13 Florence; their licence in [`CNPACK-LICENSE.txt`](CNPACK-LICENSE.txt) |
| the three after that | this repository (9 Dec 2026) | fixes for Delphi 12 and 13, below; each change marked in the source |

## The fixes (9 Dec 2026)

1. **Delphi 13 recognised.** `verD_13` was 37, Delphi 13's magic byte, but the reader's version
   number for it is 30 (`byte + (verD_XE2 - $17)`): no version check ever matched Delphi 13, and
   its name was read from past the end of a table ("Delphi Win32 (Win64)").
2. **Delphi 12 and 13 exports.** One more index follows an export's symbol and index. Without it
   `SysInit.dcu` failed with "stop tag", and every unit using SysInit showed imported names with
   their unit.
3. **`class abstract` isn't in a DCU.** The flag shown as `abstract` is set alike for a class
   declared `class abstract`, a class with an abstract method, and every descendant of that one
   (overriding or not). Shown now as `class{abstract, or with abstract methods}`.
   [`tests/AbstractFlags.pas`](tests/AbstractFlags.pas) has one class of each kind.

Checked on the RTL's own DCUs: `SysInit` and `System.Classes` of Delphi 10.3, 11, 12 and 13
(Win64), and of 12 and 13 (Win32), all read and named right. Against its source, every name in
Delphi 13's `System.Classes` interface (2,281) is in the output, as are those of 11 and 12.

## Building

Delphi 13 (dcc32 37.0) builds it as it is: `dcc32 -DI64 DCU32INT.dpr` (`I64` turns on 64-bit
support, as `dcu32int.dproj` does).

## Using

```
DCU32INT <file.dcu> -I -U<folder of the DCUs it uses> <out.int>
```

`-h` lists the options; [`README.TXT`](README.TXT) is the author's documentation.

## Not done

- The output isn't compilable Pascal: generics as `TList`1`, an open array as `array[$0..-$1]`.
- "Skipped embedded lists" warnings in `System`.
- What Delphi 12's extra export index means.
