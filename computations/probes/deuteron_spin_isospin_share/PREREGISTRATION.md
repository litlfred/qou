# Deuteron unlike-pair share from the spin–isospin channel split (preregistered 2026-12-13)

Issue #14126. Attack 4 of `docs/audits/2026-12-13-recent-results-vs-accuracy-gaps.md` §3.4 (PR #14125).
Scope (a). Comparison only: the committed model, `B_pred` and every witness are untouched; nothing is wired.
No measured value enters any derivation; AME2020 enters only in the final comparison column.

## Honesty note on what was seen before this file

The fitting value is known: the edge part of production ²H is `s · b_pair` with `b_pair = 2.27828 MeV`
(PR #13741), so share `s = 1/2` gives −48.8 % and `s = 1` gives +2.4 % against AME 2.22457 MeV. The two
committed inputs of every reading below (`b_pair` and `r = w_like_over_pn = 0.78809744`) were read before
this file, and each reading below is a closed form in them, so its rough value could be (and, for R1,
was) done mentally while writing. This preregistration therefore does **not** claim blindness to the
numbers. What it commits, before the probe is run, is (i) which reading is the derivation, chosen from the
Lean semantics and not from the number, (ii) that every reading is applied to **all** pairs of ²H, ³H,
³He and ⁴He, not only to the deuteron, and (iii) the pass criteria.

## Inputs (corpus, no fit)

* Lean `QOU.Nuclear.SpinIsospinEdgeChannelSplit` (main, #13407): with the edge weight read as the
  unpolarised mean of the even-channel contact force over the physical contact states of the edge class,
  `4 V₀₁ = 4 w_like` and `12 V₁₀ = 16 w_pn − 4 w_like`. So `V₀₁ = w_like`, `V₁₀ = (4 w_pn − w_like)/3`.
  The pn edge has 4 physical (st = −1) contact states, 3 in (S,T) = (1,0) and 1 in (0,1); the like edge has
  1, in (0,1).
* Production: `w_pn = b_pair`, `w_like = r · b_pair`, every edge carries share `s = 1/2`
  (`conj:bond-share-is-contact-count`, no instance), `strong_contact_budget_mev` in
  `computations/tetrahedral_3d_simplicial_binding.py`. Face, tetrahedron and hinge cells are not edges and
  are left alone.
* Pair channel occupations for a spatially symmetric A ≤ 4 ground state (standard spin algebra, Wigner
  1937): every pair is in the even (st = −1) sector, and the number of spin-triplet pairs is
  `n_t = C(A,2)/2 + S(S+1) − 3A/4`. So ²H (S = 1): `n_t = 1, n_s = 0`; ³H/³He (S = 1/2): `n_t = n_s = 3/2`;
  ⁴He (S = 0): `n_t = n_s = 3`. Triplet even pairs are (1,0), singlet even pairs are (0,1).

## Readings (the only ones)

* **R1 — channel-resolved weight, contact share kept (THE derivation).** The production edge weight is the
  unpolarised mean (exactly the Lean reading). A nucleus whose pairs sit in definite channel occupations
  replaces the sum of unpolarised edge weights by `V₁₀ n_t + V₀₁ n_s`, and keeps the share `s = 1/2`
  (the share is a geometric contact statement and the split says nothing about it). For ²H the effective
  unlike share is `s_u = (1/2)(4 − r)/3`.
  Rationale for choosing it: it changes nothing but the weight the Lean file is about; it introduces no
  new object.
* **R2 — contact-state fraction as the share (backup).** Read the bulk share 1/2 as the fraction of a free
  pn pair's spin–isospin basis that is in the contact sector (4 of 8). A pair in a definite contact channel
  then has fraction 1, and the weight is the channel weight. Applied consistently: every pair of an A ≤ 4
  spatially symmetric nucleus is in the contact sector with probability 1, so share 1 for all its pairs,
  with channel weights `V₁₀ n_t + V₀₁ n_s`. For ²H `s_u = (4 − r)/3`.
  Known defect stated in advance: for a free like pair the same count gives 1/4, not 1/2, so R2 does not
  reproduce the committed bulk share for like edges.
* **R3 — share 1 on the unpolarised weight (the known fitting cell, for reference only).** `s_u = 1`,
  weight `b_pair`. It takes the share from a definite state and the weight from the unpolarised mean at the
  same time, so it is not a reading of the split; it is listed only so the table shows the target cell.

## Predictions (stated before the run)

* **P1.** Under R1, ³H, ³He and ⁴He edge sums are **exactly** unchanged from production. Reason (algebra
  from `channel_split`): `V₁₀ + V₀₁ = (4 w_pn + 2 w_like)/3`, so `(3/2)Σ = 2 w_pn + w_like` (K3: 2 pn + 1 like)
  and `3Σ = 4 w_pn + 2 w_like` (K4: 4 pn + 2 like). Only ²H moves, by the factor `(4 − r)/3`.
* **P2.** R1 gives ²H between −50 % and −40 % against AME: the spin–isospin split does **not** derive share 1.
* **P3.** R2 gives ²H within +15 % but doubles the edge part of ³H, ³He and ⁴He, so at least one of them is
  worse than production by more than 20 points.
* **Pass criterion for "the +2.4 % is derived":** a reading that (a) follows from the Lean split with no
  new object, (b) is applied to all pairs of A ≤ 4, (c) puts ²H within ±5 % and (d) leaves ³H, ³He and ⁴He
  no worse than production. If none passes, the +2.4 % stays a choice (scope a).

## What would falsify P1–P3

P1 falsified if any A = 3, 4 edge sum moves under R1 by more than 1e-30 relative. P2 falsified if R1 lands
outside [−50 %, −40 %]. P3 falsified if R2 leaves every A = 3, 4 nucleus within 20 points of production.
