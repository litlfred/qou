# Nucleon-level spin-isospin (Wigner SU(4)) character table (2026-12-05)

Proposal 1 of `2026-12-05-dropped-shape-audit-and-proposals.md`, aimed at campaign gap 2 (asymmetry roughly half missing,
no pairing). Preregistered in `computations/probes/nucleon_su4_character_table/PREREGISTRATION.md` before any number. AME2020
enters only through (Z, N); no binding value is read. Nothing wired. Literature first: Wigner 1937 (supermultiplet), Franzini
and Radicati 1963 (SU(4) broken by spin-orbit in heavy nuclei), Racah 1943 (Casimir operators), Talmi 1993.

## Table

For A nucleons with spin S and isospin T (T ≥ S), the most symmetric spin-isospin shape has rows (a+u, a+v, a−v, a−u),
a = A/4, u = (S+T)/2, v = (T−S)/2. Its SU(4) Casimir is exactly **C = S² + T² + 2S + 4T** (checked exactly on a 64-point
grid; for S = 0 it is T² + 4T). Isospin alone gives T(T+1).

| T (S = 0) | C (SU(4)) | T(T+1) | ratio |
|---|---|---|---|
| 1 | 5 | 2 | 5/2 |
| 2 | 12 | 6 | 2 |
| 3 | 21 | 12 | 7/4 |
| 4 | 32 | 20 | 8/5 |
| 5 | 45 | 30 | 3/2 |
| large | T² + 4T | T² + T | → 1 |

## Chart-wide ratio C / T(T+1), AME2020 nuclides with T ≥ 1 (S = 0 for even A, 1/2 for odd A)

| A band | nuclides (|N−Z| ≥ 2) | median ratio |
|---|---|---|
| 2–16 | 54 | 2.25 |
| 17–59 | 414 | 1.75 |
| 60–149 | 1328 | 1.33 |
| 150–300 | 1601 | 1.14 |

All 3397 with T ≥ 1: median 1.23, mean 1.39. For A ≥ 60 (2929): median 1.20, mean 1.31.

## Verdict against the preregistered predictions

P1 holds (closed form exact). P2 holds (overall median 1.23 < 1.6; A ≥ 60 median 1.20 < 1.25, a narrow margin). P3 holds: the
extra content is linear in T. **Scope (a): the spin character does not supply a uniform factor 2 over the chart.** It does
supply roughly a factor 2 in the light band (A < 60), where the production binding already overbinds (+17 % for A ≤ 16), so
that is the wrong place for extra symmetry energy to help. Heavy nuclei, where most of the asymmetry error sits (2929 of 3397),
get a ratio near 1.2, and there SU(4) is the weakest approximation (Franzini–Radicati), so the 1.2 is an upper bound on the
SU(4) content.

**Not excluded:** the linear-in-T term (4T against T) is a pairing- or Wigner-cusp-shaped object, relevant to gap 2's pairing
half. Using it needs a derived coefficient, which this table does not give (the Casimir fixes a shape, not an energy scale).

## What this means for the binding thread

Base: the symmetric placement of the binding thread (PR 12049) can take C as a character label per nuclide. Any energy built
on it would need the coefficient derived from the strand-level trace, as a Conditional row behind a compiled Lean class that
states "the isospin edge classes extend to the SU(4) supermultiplet". No such class exists yet, so nothing is wired.

## Verification

`python3 -I computations/probes/nucleon_su4_character_table/nucleon_su4_character_table.py` exits 0 (output in `out.txt`).
No Lean, content block or witness changed.
