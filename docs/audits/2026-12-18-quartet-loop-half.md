# The ½ in the quartet cell: the closed cup–cap loop (bean qou-h1e0)

Date 2026-12-18. Owner tap 15:57Z, "Both, half first". Lean `QOU/Nuclear/QuartetLoopHalf.lean` (no sorry, no axiom).
Preregistration `computations/probes/quartet_count_shape/PREREGISTRATION-loop-half.md` (commit 38992a6721);
results `RESULTS-loop-half.md`, witness `loop-half-rows.witness.json`.

## Literature
- Temperley and Lieb, Proc. R. Soc. A 322 (1971) 251; Kauffman, Topology 26 (1987) 395: a closed cup–cap loop
  evaluates to the loop value δ = [2]_q.
- Wigner, Phys. Rev. 51 (1937) 106: the SU(4) quartet (all four spin–isospin states) as the saturating unit.
- Corpus: `BondWordReadingsTrace.close_factor_E` (closing factor [2]); `ProjectorBondShare`, `TwoEndedProjectorShare`.

## Result
Reading L (`QuartetBondsCloseLoop`, no instance): a bulk bond end sees P₀ (tr P₀ = 1/[2]²), a quartet bond end sees
the closed cup–cap e (tr e = 1/[2]). Then u_Q = [2]·u_b, and the increment Δ = u_Q − u_b obeys
(q²+1)²(1 − 2Δ) = (q − 1)⁴. So Δ ≤ ½ for every q, with equality exactly at q = 1: the quartet cell's ½
(`QuartetCellTerm`) is the classical value of the loop increment. At q₀, Δ = 0.4999853.

Scored (preregistered, both predictions hit): QL-H 2.92 %, QL-L2 2.01 % mean |error| (H4 2.58 %, L4 2.09 %).

## Open
Why the loops close only when all four spin–isospin strands are present. This is the remaining premise.
