# Fixed-Z curvature of the production binding, and what the Pauli ladder closes (beans `qou-o16c`, `qou-r6r0`)

Probe `computations/probes/fixedz_curvature_origin/curvature_origin_probe.py`; preregistration
`PREREGISTRATION.md` (P1–P3 written before the run, P4 added afterwards and marked exploratory).
Output `curvature-origin.out.json`. Nothing is wired; no AME value enters any proof. Follows the
far-from-N=Z audit of PR 11867 (read-only on its findings).

## Literature (first)
Same sources as `2026-12-04-pauli-ladder-asymmetry-and-odd-even.md` §2 (Neergård kinetic symmetry
energy ≈ ηT²/2; Satuła et al. 1998; Bohr–Mottelson–Pines 1958; Racah 1943). Nothing new is cited.

## Measured (mean fixed-Z second difference in N, |N−Z| ≥ 4, MeV)

| band | n | production strong | production Coulomb | production total | AME2020 |
|---|---|---|---|---|---|
| A 17–56 | 157 | +0.017 | −0.020 | −0.003 | −0.639 |
| A 57–150 | 925 | −0.112 | −0.010 | −0.122 | −0.293 |
| A 151–300 | 921 | +0.007 | −0.008 | −0.001 | −0.120 |

Production is flat at fixed Z; the data bend downward. The missing curvature is −0.64, −0.17, −0.12.

## Against the preregistration
* P1 (Coulomb part negative, −0.01 to −0.05): held (−0.020, −0.010, −0.008). Coulomb is not the
  compensating term.
* P2 (strong part carries +0.1 to +0.5 at A 17–56): **missed**. The strong part's net curvature is
  +0.017. So the "+0.25 of positive ladder curvature" of PR 11867 is internal to the strong part: it
  cancels the −0.25 that its own (N−Z)²/A slope projects, and the net is flat. Its origin is still
  undiagnosed.
* P3 (A-only removal): not informative; the per-chain cubic removal is ill-posed on short chains. Not used.

## P4 (exploratory, added after P1–P3): add the derived-Reading Pauli ladder
Adding the kinetic ladder `−a_kin (N−Z)²/A` with `a_kin = ε_F/3 = 8.025 MeV` (fixed in PR 11262 from the
corpus radius law and m_π, before this check; not tuned here) gives mean fixed-Z curvature

| band | production + ladder | AME2020 | share of the missing curvature closed |
|---|---|---|---|
| A 17–56 | −0.292 | −0.639 | 46 % |
| A 57–150 | −0.236 | −0.293 | 78 % |
| A 151–300 | −0.059 | −0.120 | 49 % |

So the derived ladder supplies roughly half to three quarters of the missing curvature where
the model is flat, with no new parameter. What stays missing is −0.35, −0.06, −0.06.

## What this settles and does not
* Far from N=Z the asymmetry gap is a **curvature gap of production**, and the Pauli ladder (Reading,
  conditional on `conj:pauli-ladder-fermi-spacing`) closes about half of it in the bands above. Nothing
  is added that would be a fit: a_kin is not re-chosen.
* Still open: the remaining −0.35 at A 17–56 (the 0p/sd shell band, where degenerate shells matter,
  `qou-jn4w`), the origin of the strong part's internal +0.25, and the pairing strength G (unchanged).
