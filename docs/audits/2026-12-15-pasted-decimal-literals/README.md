# Pasted decimal literals in high-dps computations: sampled defect rate (qou-q5pf)

**Date:** 2026-12-15. **Bean:** `qou-q5pf` ("second laundering surface"). **Main:** 129211883.
Audit only: no computation is changed here.

## Literature first

Nothing outside the corpus applies. The corpus precedent is `qou-b7cf` (the LAUNDERED-tier drain), whose
lesson the bean repeats: measure the instance before calling the shape a defect.

## Scan

[`scan.py`](scan.py) walks `computations/**/*.py` (skipping `_deprecated`). It reads the file's working precision
(the largest of `mp.dps = N`, `set_compute_dps(N)`, `WORK_DPS = N`, `QOU_COMPUTE_DPS` default) and lists every
`mpf("<decimal>")` whose significant-digit count is at least 8 below it.

    python3 docs/audits/2026-12-15-pasted-decimal-literals/scan.py .

| population | sites | files |
|---|---|---|
| every candidate (the bean's 2026-09 scan found 309 / 153) | 3,045 | 810 |
| candidates with ≥ 6 significant digits (short literals such as `"0.5"` are exact) | 750 | 370 |

## Sample and classes

40 sites drawn from the ≥ 6-digit population (`random.seed(20261215)`), each read in context. Classes:

* **D, computable value pasted.** The value is a model output or a closed form that the file could compute or read
  from a witness: for example a probe's own target `S_TARGET = {"muon": "0.00968298", ...}`, the tower `E0 =
  "4.2274833556…"`, `d* = "1.4746198"`, `A_D` periods "transcribed from" another module, or `LT1` "from …
  witness".
* **R, measured value typed instead of imported.** A genuine datum (CODATA, AME, PDG) typed into the file instead
  of imported from `codata_constants` or the AME tables. The value is legitimate, but its provenance can drift.
* **L, legitimate.** A regression assertion against a committed value, a published comparison value checked on
  purpose, a root-finder seed, a recorded q₀, a superseded coefficient kept as history, or an experimental datum
  with its own uncertainty.

Per-site verdicts: [`sample.json`](sample.json).

| class | count / 40 | rate (Wilson 95 %) | extrapolated to the 750 sites |
|---|---|---|---|
| D computable pasted | 13 | 0.33 (0.20–0.48) | about 240 (150–360) |
| R datum typed, not imported | 16 | 0.40 (0.26–0.55) | about 300 (200–410) |
| L legitimate | 11 | 0.28 (0.16–0.43) | about 205 |

## Finding that needs no sampling: a stale α

`137.035999084` (CODATA 2018 α⁻¹) is typed in **62** files, against 49 with the CODATA 2022 value
`137.035999177`. That is a class-R site that has already drifted. Some files are historical probes, but each one
needs checking against the precision ruling (the muon pin is CODATA 2022).

## What a drain would be

1. **R first, mechanical and safe.** Replace each typed datum with its import from `codata_constants` / the AME
   tables. A value change from 2018 to 2022 is a numeric change and has to be reported per file.
2. **D next, per site.** Read the value from the producing witness or compute it in place. Each site needs the
   check the bean demands (is it computable from something already in scope?), so this is triage, not a grep.
3. **Keep L.** The 2026-09 false positive (`borromean_volume_100dps.py:132`, pasted on purpose at published
   precision) is class L, and this sample has 11 more like it.

Not done here: no file is changed. A drain is a separate, owner-visible task because it touches many producers.
