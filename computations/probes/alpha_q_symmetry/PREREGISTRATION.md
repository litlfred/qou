# Preregistration: averaging the placement over its symmetry orbit

**Date:** 2026-12-07 · **Scope:** (a) probe only; nothing wired, nothing fitted · **Follows:** [`docs/audits/2026-12-07-alpha-q-labelling.md`](../../../docs/audits/2026-12-07-alpha-q-labelling.md) (comparison arm B2) · Committed before any number of this probe. AME2020 is the comparison side only.

## Question
Production makes two arbitrary choices that the lattice does not: which two of the four FCC sublattices carry protons (6 orientations), and a coordinate tie-break when it orders sites of equal distance and equal contact count (taxicab of raw coordinates, then lexicographic). Averaging the six orientations already cut α from 128 % to 99 %. Does averaging over the whole orbit of both choices under the symmetry group of the centre do better, at no cost in binding?

## The group and the arm
The sites are ordered around the tetrahedral hole h = (½, ½, ½). In u = 2p − 1 coordinates, the FCC symmetries fixing h are the 24 maps u ↦ σ(u) with σ a coordinate permutation composed with an even number of sign changes (a single sign change breaks x + y + z even). This is T_d.

* **S (symmetry orbit).** For each g in T_d, build the production ordering with the tie-break key evaluated on g(u) instead of u (same greedy rule: shells about h, most contacts to the placed core first, then taxicab, then lexicographic, all on g(u)). For each of the 24 orderings and each of the 6 orientations, label protons as production does (min(Z, N) protons on the chosen sublattices in order, spilling to the others) and evaluate production's strong part. S's strong part is the mean of the 144 values. Coulomb (corpus formula, depends on Z and A only) and the shell term (production row, as in Amendment 1 of the labelling probe) are unchanged.
* **P (production)** and **B2 (six orientations, identity tie-break)** are recomputed as gates: P must reproduce `B_pred_MeV` to 1e-6 MeV; B2 must reproduce the labelling probe's B2 to 1e-6 MeV.

## Measures
As in the labelling probe: α median |ΔQ|/Q, signed, rough and smooth parts; β⁻ median; binding mean and median.

## Predictions (made now)
* P-S1: S α median between 85 % and 100 %.
* P-S2: S rough part between 2.0 and 2.7 MeV.
* P-S3: S binding mean within 0.3 points of production.

## Bar for a wiring card
All four: α median ≤ 90 %; α rough ≤ 2.5 MeV; binding mean ≤ production + 0.5 points; β⁻ median ≤ production + 5 points. A pass goes to the owner as a card; nothing is wired by this probe.
