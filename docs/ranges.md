# Local data and unresolved ranges

These are the **Other** bytes in the [coverage table](report.md). Ranges use inclusive hexadecimal file offsets. Single offsets denote one byte. See the linked assembly for the bytes and surrounding code, and the [asset guide](assets.md) for separately encoded regions. Treat fields without a documented use as unresolved.

| File | Bytes | Offsets |
|---|---:|---|
| [U1.SYSTEM](../src/U1.SYSTEM.s) | 357 | 0003–0005, 0006, 0007–0087, 02CE–02D9, 058F, 05BF–0691 |
| [U1.INTRO](../src/U1.INTRO.s) | 557 | 0007–01E5, 0857–08A4 |
| [MAKE.INDATA](../src/MAKE.INDATA.s) | 23 | 01D8–01DF, 01FD–01FF, 0263–026E |
| [MI.U1](../src/MI.U1.s) | 831 | 06A8–06D5, 086F–0916, 0DCE, 0DF9–0E04, 0E16–0E37, 0E38–0E52, 0E53–0E6C, 0E6D–0EB7, 0EB8–1036, 10B5, 1204–1206, 1248–1249, 12E3, 148C–1496, 14C4–14DE, 15A1, 16C7–16D3 |
| [STUPH](../src/STUPH.s) | 1441 | 0A00–0D82, 0F03–0F18, 0F4B–0F69, 1284, 1618–17FF |
| [GEN](../src/GEN.s) | 330 | 06E9–0780, 0A8D–0AA0, 17B3–17C2, 1833–1841, 18B5–18B6, 1920, 192C–192F, 193A–193F, 1981, 1E6F–1EA9, 21E1–21E3, 21F5–220C, 22C9–22E3 |
| [OUT](../src/OUT.s) | 121 | 06C4–06E9, 0AE8–0AFC, 0D30–0D3A, 0D78–0D82, 1446–146D |
| [TWN](../src/TWN.s) | 318 | 03A9–03B3, 0508–0521, 05E8, 1684, 1A97–1A9F, 1FD7–2084, 20AD–210C |
| [CAS](../src/CAS.s) | 139 | 0546–0550, 069D–06B6, 077D, 0C80–0C87, 14CE–14E8, 1552–1593 |
| [DNG](../src/DNG.s) | 532 | 05ED–05EF, 0DFB–0E11, 141C–142A, 14EC–15AD, 1A98–1A9C, 1B92–1BE1, 1C68–1D3B |
| [SPA](../src/SPA.s) | 311 | 02F1–02F8, 05EA–05F5, 069E–06A5, 06F0–06F7, 0860–0866, 08C3–0941, 0A88–0AA7, 0B40, 0F9B, 1274, 12A9–12FC, 1331–133B, 1431–1432, 1444–1447, 1627–1628, 17AE–17B0 |
| [TM](../src/TM.s) | 787 | 0107–010A, 0179–0180, 07FA–0818, 0B17–0B1E, 0C55, 0ED0, 0EED, 13D4–1405, 14DB–14EE, 155D–155E, 1818–181D, 19A6–1A97, 1AD8–1ADF, 1B1A–1B27, 1E34–1FBA |

## Identified uses within these ranges

* U1.SYSTEM includes the startup name and padding at 0007, disk service state at 02CE, and MLI offsets, buffers and parameter lists at 05BF.
* U1.INTRO starts its row address tables at 0007, followed by frame pointers and motion state.
* STUPH includes HGR scanline addresses, pixel masks and flags from 0A00.
* MI.U1 holds outdoor coordinates for locations at 086F, overlay names at 0E16, command keys at 0E53 and the 458-byte player record at 0E6D–1036. The isolated bytes at 0DCE, 10B5 and 12E3 are opcodes that consume bytes from alternate paths.

The remaining entries include local constants, initial state and possible unused values. Their placement and contents are verified. Their individual meanings have only been recovered in part.
