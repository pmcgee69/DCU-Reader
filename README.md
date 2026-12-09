# DCU-Reader: DCU32INT continues

**Alexei Hmelnov's** program (http://hmelnov.icc.ru/DCU/). His site no longer
answers and his GitHub repository (`hmelnov/dcu32int`) is empty, so it can't be forked; this
repository is a fork of Saro G's mirror of his releases (`sarog/DCU32INT`).
It is **not the original**, not an official version. The program itself is still `DCU32INT.exe`.

Archive.org - November 2019
https://web.archive.org/web/20191124010218/https://hmelnov.icc.ru/DCU/

**DCU-Reader** is DCU32INT for Delphi 10.3 to 13, with tests. **DCU32INT** reads
Delphi's compiled units (`.dcu`) and writes back their interface as near-Pascal:
types, routines, fields, properties, constants with their values, default parameters, generics,
and more than the interface shows (private members, `class var`s, virtual-table slots).

Related: [`VoSs2o0o/dcu32int`](https://github.com/VoSs2o0o/dcu32int), another line of work (to
Delphi 11.3), which adds extracting the DCUs from a package (`.dcp`); its other fixes are in this
repository through CnWizards' copy.

## What's here

| Commits | Whose | What |
|---|---|---|
| Initial version 1.6-beta to Version 1.26.1 | **Alexei Hmelnov**, from Saro G's mirror (`sarog/DCU32INT`) | the program as released, Delphi 2 to 11; licence in [`README.TXT`](README.TXT), "Important note" |
| Delphi 11, 12 and 13 support from CnWizards | **CnPack Team** (`cnpack/cnwizards`, `Source/ThirdParty/DCU32_110`) | Delphi 11 Alexandria, 12 Athens, 13 Florence; their licence in [`CNPACK-LICENSE.txt`](CNPACK-LICENSE.txt) |
| the commits after that | this repository (9 Dec 2026) | **version 1.30.1** (1.30.0 without fix 9): the fixes below and the tests; each change marked in the source |

**Version numbers.** Hmelnov's last release is 1.26.1. Another line of work
([`VoSs2o0o/dcu32int`](https://github.com/VoSs2o0o/dcu32int), after Hunter342's) numbered its
releases 1.26.2 to 1.28.1, so this repository starts at **1.30**, clear of both. `DCU32INT -h`
shows it, and so do the program's file properties ([`DCU32INT.rc`](DCU32INT.rc), compiled with
`brcc32 DCU32INT.rc`).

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
   [`tests/units/AbstractFlags.pas`](tests/units/AbstractFlags.pas) has one class of each kind.

Found by the tests, each with a failing test committed first:

4. **Turbo Pascal-style `object` with alignment 2 or 8.** A one-byte value (log2 of the alignment) was
   read as a compressed index, so an object with a Word, Double, Int64 field (or, on Win64, a
   pointer) failed with "Wrong/Negative block size", on Win32 and Win64. Older than Delphi 12.
5. **`out` parameters** were shown as `var` (an out parameter has bit `$80` in its flags).
6. **`class property`** was shown as a plain property. No flag says so, but a plain property
   can't use a class var or a static method as its accessor; such an accessor makes it one.
7. **`default $0`** was shown on a property whose type can't have a default (a string, a float,
   a class). Now only on ordinal and set properties. (`nodefault` isn't in a DCU at all.)
8. **Abstract methods** were shown without `abstract` (bit `$20` in the procedure's flags).

Found by running the tests with the reader built for 64 bits:

9. **The 64-bit build of the program.** A property's "no index" and "no default" mark is -2^31,
   read as a 32-bit value into a native-size one; it was compared with `$80000000`, which is
   +2^31 on 64 bits, so every property showed `index $FFFFFFFF80000000`. And a real constant is
   10 bytes (Extended80) in a DCU, but `Extended` is 8 bytes on 64 bits, so constants and default
   values of real type came out wrong (`Pi2 = 6.28318` as `-8.87E43`).

Checked on the RTL's own DCUs: `SysInit` and `System.Classes` of Delphi 10.3, 11, 12 and 13
(Win64), and of 12 and 13 (Win32), all read and named right. Against its source, every name in
Delphi 13's `System.Classes` interface (2,281) is in the output, as are those of 11 and 12.

## Building

Delphi 13 builds it as it is, for 32 bits, `dcc32 -DI64 DCU32INT.dpr`, or for 64 bits,
`dcc64 -DI64 DCU32INT.dpr` (`I64` turns on 64-bit support, as `dcu32int.dproj` does). Both
builds read Win32 and Win64 DCUs alike.

## Usage

```
DCU32INT <Source file> <Flags> [<Destination file>]
```

- **Source file**: a unit (`.dcu`, `.dpu`, `.dcuil`) or a package (`.dcp`, `.dcpil`).
- **Destination file**: may contain `*`, replaced by the unit's name (or name and extension);
  `-` writes to the console. Flags start with `-` or `/`.

The usual run, a unit's interface with its imported names resolved:

```
DCU32INT MyUnit.dcu -I "-UC:\path\of\my\dcus;C:\Program Files (x86)\Embarcadero\Studio\37.0\lib\win64\release" MyUnit.int
```

Without `-S` the output is as close to Pascal source as it gets; with `-S` it shows the DCU's
inner workings as well (aux values, VMTs, address tables): useful when working on the reader.

| Flag | Meaning |
|---|---|
| `-I` | interface part only |
| `-U<paths>` | folders of the DCUs used (`;` between them); `*` autodetects by the unit's version |
| `-LF[<file>]` | libraries' Config.ini (for `-U*`) |
| `-LD` | the debug libraries (for `-U*`) |
| `-P<paths>` | Pascal source folders (`-P` alone: next to the unit), to report source lines |
| `-S<flags>` | show more; `-S` alone, all. Flags below |
| `-O<options>` | `V` typed constants as variables; `S` check unit stamps |
| `-R<Alias>=<unit>[;...]` | unit aliases |
| `-N<Prefix>` | no-name prefix (`%` is the scope char) |
| `-D<Prefix>` | dot-name prefix (`%` is the scope char) |
| `-F<FMT>` | output format: `T` text (default), `H` HTML |
| `-Q<flags>` | query: `F` class fields, `V` class virtual methods |
| `-A<mode>[X]` | disassembler: `S` sequential (default), `C` control flow, `D` control and data flow; `X` extra x86 information |
| `-h`, `-?` | help, with the version |

`-S` flags (all off, except `H` and `I`):

| | | | |
|---|---|---|---|
| `A` address table | `C` don't resolve constant values | `c` don't fix comment chars | `D` data block |
| `d` dot types | `F` fixups | `H` heuristic strings (on) | `I` imported names (on) |
| `L` local variables | `M` don't resolve class methods | `O` file offsets | `S` Self arguments, 2nd call flags of `structors |
| `T` type table | `U` units of imported names | `V` auxiliary values | `v` VMT |

[`README.TXT`](README.TXT) is the author's documentation, with the history of every version to
1.26.1 and what a DCU doesn't keep.

## Tests

A DUnitX suite, one fixture per Delphi version (10.3, 11, 12, 13), each test for Win32 and
Win64: 216 tests. They read DCUs of **our own code only**, kept in `tests/dcu/<version>/<platform>`:
seven made-up units in [`tests/units`](tests/units) (types, generics, routines and an `exports`
clause, attributes, the abstract flags, Turbo Pascal-style objects, and one case per gap fixed above) and
two of DCU32INT's own units (`DCU_In`, `FixUp`). No
DCU of Embarcadero's is in this repository; imported names are resolved from the RTL of the
same version where it is installed, and the comparisons that need it are skipped where it isn't.

- `tests\build-dcus.cmd` builds the DCUs with every Delphi version installed.
- `tests\run-tests.cmd` builds the suite twice, with the reader built for 64 bits and for 32
  bits, and runs both.
- `DCU32INTTests --write-expected` writes `tests/expected` anew (review the difference before
  committing it). A unit that fails to read gets no expected output.

The tests: each unit reads without an error; its output matches the expected; the version is
named right; `class abstract` is a comment; the `exports` clause reads; and what only some
versions have is there only there (a managed record from 10.4, a conditional expression in 13);
Turbo Pascal-style objects read; and one test per fix 5 to 8, saying what the output should be. All 216
pass, in both builds. (The first 144, run against the reader without the first three fixes: 64
fail. The 64-bit build, before fix 9: 64 of 216 fail.)

## Not done

- The output isn't compilable Pascal: generics as `TList`1`, an open array as `array[$0..-$1]`.
- `nodefault` can't be shown: a DCU doesn't record it.
- "Skipped embedded lists" warnings in `System`.
- What Delphi 12's extra export index means.
