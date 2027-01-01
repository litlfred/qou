---
# qou-vm1x
$schema: bean/1.0.0
title: 'Verma slot: braided exterior cube vanishes at every depth at λ = −1 (conjecture V / V′)'
status: todo
type: task
created_at: 2026-12-27T04:15:00Z
updated_at: 2027-01-01T23:45:00Z
parent: qou-mfx2
---

Owner thread "Narrow the mass tower's unknowns" (N18 level premise). Audit:
docs/audits/2026-12-27-verma-exterior-cube-every-depth.md (PR 20405).

Proved: for each depth n, Λ³_σ M(λ) = 0 at depth n for all but finitely many t = q^λ. The proof
specialises to t = q^ℓ, ℓ ≥ n, where the cube matches that of V_ℓ, and then cites
Berenstein–Zwicknagl Thm 2.35. Exceptions are real: at depth 5 and q = 2 the quartic factor has roots
λ ≈ −0.38 and λ ≈ 4.38.

Open:
- (V): the depth-n block determinant det_n has no zero at t = q⁻¹, for every n.
- (V′): no zero for 0 < t ≤ q⁻¹ (every real λ ≤ −1).

Evidence: λ = −1 exact to depth 40 (q = 2, mod p). Every integer λ from −1 to −8 vanishes to depth
15 (preregistered). Real roots at depths 3 and 5 all lie above λ = −1. The sign scan on (0, 1/2] is
clean at depths 3, 5 and 7.

Tried:
- Degenerations q = 1, t → ∞ and the crystal limit all lose rank.
- Positivity (2026-12-27). For real q > 1 the braiding is self-adjoint for the tensor Shapovalov form,
  so S²/Λ² are orthogonal complements and Λ³ = 0 ⟺ (Λ² ⊗ M) ∩ (M ⊗ Λ²) = 0, two orthogonal
  projections on a definite space. But the Shapovalov form of M(λ) is definite up to the sign
  (−1)^depth for every real λ < 0, and λ ≈ −0.38 is exceptional. So positivity alone cannot give V′.
  It would need a quantitative bound on the angle between the two projections that holds exactly
  for λ ≤ −1.

Next routes:
1. A closed product formula for det_n. The symbolic computation at depth 7 did not finish in 40 min
   with sympy, so it needs a faster exact method (interpolation in t mod p).
2. The angle bound above.
3. A t → 0 limit plus control of the roots on (0, q⁻¹].

## 2026-12-28: reflection lead
- Observation: after removing the even-multiplicity factor (t² ∓ q)² at λ = 1/2, the block determinant at depths 1, 3 and 5 is invariant up to a unit under t ↦ q^{n−1}/t (λ ↦ n − 1 − λ). The exact real roots at depths 5 and 7 pair under it.
- Reduction: that symmetry at every depth, together with Berenstein–Zwicknagl at λ = n, gives (V), and in fact every integer λ ≤ −1.
- The preregistered mod-p test (H4) failed as written, because the λ = 1/2 point has no partner. Recorded in PREREGISTRATION.md on PR 20405.
- Literature: the classical recoupling coefficients are Racah polynomials R_y(x; 2k−1, 2k−1, −n−1, 4k+n−1) with λ = −2k (Groenevelt, math/0501511 §2.3). The 4F3 is balanced. No reflection is stated in Groenevelt or in Liskova–Kirillov (hep-th/9212064).
- Next: test whether a Sears transformation (q-Racah version, Koekoek–Lesky–Swarttouw §14.2) carries k to (1 − n)/2 − k.
- 2026-12-28 later: the recoupling matrix is a q-Racah ₄φ₃ in base q², with α = β = b^{−λ−1}, γ = b^{−n−1} and δ = b^{n−1−2λ}. This was checked exactly at n = 4 and 5.
- Two Sears transformations prove the matrix reflection (i, j, λ) ↦ (n − i, n − j, n − 1 − λ). With orthogonality and Jacobi's identity this gives λ = −1, and every integer λ ≤ −1, at every depth, subject to two gaps: (a) a citation or proof of the q-6j identification, with its normalisations nonzero at t = q^n and t = q^{−1}; (b) the written orthogonality. See the audit on PR 20405.
- 2026-12-28 22:5xZ: proof chain complete at λ = −1 for every depth (audit on PR 20405, head dc604e6a60).
  - The Askey–Wilson relations for (Ω₁₂, Ω₂₃) are proved by an exact PBW computation in U_q(sl₂)^{⊗3}. They give tridiagonality, and a recurrence equal to the q-Racah recurrence as identities in q, t, q^{2j} and q^{2n}.
  - Sears ×2 gives the reflection; Berenstein–Zwicknagl at λ = n then transfers to λ = −1.
  - Remaining: an independent check of the computer-algebra step (second implementation or Lean); endpoint checks for the other integers λ ≤ −1.
  - A math PR waits on Carl's card.
- 2026-12-28 23:0xZ: proved for generic q, and an independent recheck plus a referee read passed. At fixed q the statement FAILS:
  - At depth 5, the factor q⁶+q⁵−q⁴−q³−q²+q+1 (real root ≈ 1.5560) gives Λ³_σ M(−1) ≠ 0 (exact mod p, 3 primes). Depth 7 has further roots ≈ 1.4452 and 1.6635.
  - Corrected statement: vanishing at every depth holds iff q ∉ Z, a countable set of algebraic numbers.
  - OPEN item: is q₀ ∉ Z? The block is nonzero at q₀ for depths ≤ 23 (numerical, 60 digits). Settling it depends on the arithmetic nature of q₀.

## 2026-12-29 status
Carl tapped "Paper and Lean PR" (08:00Z). PR #21499 (stacked on #20405, ready): prop:verma-cube-lambda-minus-one, proof, remark on fixed-q exceptions. Lean: AskeyWilsonTridiagonal (tridiagonality), QRacahJacobiData (q-Racah data solve both AW recursions, reflection symmetry, recurrence uniqueness). Two independent reviews, all fixes applied, verdict recorded. Main (Lean 4.35) merged into #20394, #20405, #21499; all Lean compiles on 4.35; gates pass. Open: q₀ ∉ Z (exact full rank to depth 23 at the 16-digit value). Next: merge manager lands #20405 then #21499.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from task `qou-nyo9` to nearest legal ancestor `qou-mfx2` (`task` cannot have a `task` parent).

## 2027-01-01: where the bad q lie (claimed by the mass-tower thread)
Preregistered probe, files /mnt/project-files/verma-cube-bad-q-2027-01-01/ (RESULT.md).
- Smallest bad real q at odd depth falls toward 1 (1.556, 1.445, 1.373, 1.126, 1.113 at depths 5 to 13), so no interval bound settles q0 ∉ Z.
- Exact: at depths 3 to 11 each determinant numerator has leading and trailing coefficient ±1, so no rational q ≠ ±1 is in Z there. Open: prove this at every depth (the naive q → 0 argument cancels at order 0).
- The comparison with q0 stays separate from any proof.
- 2027-01-01 later: PROVED (hand proof, every depth): every bad q is an algebraic unit, so no rational q ≠ ±1 and no transcendental q is bad. Audit docs/audits/2027-01-01-verma-cube-bad-q-algebraic-units.md on branch claude/verma-cube-bad-q-units-2027-01-01 (no PR yet; needs Carl's tap). Lean for the generic steps (MathlibExt.UnitEnds); entry valuations not yet in Lean. Says nothing about q0 unless q0 is taken rational.

## 2027-01-01 evening: does Z accumulate at q = 1? (mass-tower thread)
- Exact, preregistered (PR 22526, computations/probes/n18_braided_fock_levels/bad_q_units/, RESULT.md exact addendum): real bad q > 1 isolated in rational intervals for n = 4..15.
- Smallest bad q falls on both parities (odd 1.556 → 1.102 at n = 15; even 1.220 at n = 8 → 1.085 at n = 14); counts grow; largest stays < 1.75. If that continues, no interval (1, 1 + c) is free of bad q and no size condition on q could exclude Z; this is not proved.
- Correction: even depths DO have real bad q (n = 8: q ≈ 1.220191, common zero of all maximal minors, checked directly).
- Odd n: all real roots > 1 sit on one irreducible factor of the numerator.
- Open: prove inf(Z ∩ (1, ∞)) = 1. The algebraic-unit theorem (PR 22526) is what is proved.
- 18:21:23Z Carl tapped "Yes, add it to PR 22526": one sentence on the fixed-q page, data only. The wrong even-depth line was only in the probe RESULT.md (checked: no page, Lean, accuracy row or merged PR carried it).
- Exact sign scan (PR 22526 head c7d9110e21): smallest certified real bad q 1.061 (n=17), 1.057 (19), 1.053 (21), 1.039 (23). n log r_n drops each time a new root enters (no fixed scaling limit s*). Accumulation at 1 still not proved; no lower bound found. Proof lead left: principal angles between the odd span and its image under the recoupling matrix (C² = I).
- Structure (PR 22526 head 4b827f7509, RESULT.md): R symmetric, orthogonality weights positive, h·w constant (exact, n=3..7), so M = W^½RW^½/√c is a symmetric involution; at odd depth Z = q where an eigenphase of P·M(q) passes 0 or π; at q=∞ phases are ±π/2. Proof of accumulation stalled: needs the phase speed near q=1 (lead: Casimir rate ~n², would give r_n−1 ~ 1/n²). Left open.

## 2027-01-01 late: q = 1 structure (mass-tower thread, coordinator ask 23:18Z)
- Exact (n = 3..21 odd): B_n(1) singular with nullity floor((n+3)/6); det B_n(1+u) vanishes to order 2·floor((n+3)/6); at q = 1, (PM)^3 = −I.
- Hand proof: at q = 1, P and MPM are the two transpositions of S3, so PM is a 3-cycle up to sign; the −1 multiplicity is the count of 1-dim S3 summands, m0 = (n+1+2t)/3 with t = [3|n] − [3|n−1].
- Consequence: phases of PM go from {π, ±π/3} (q = 1) to {±π/2} (q = ∞), so no crossing is forced; every bad q > 1 is a phase turning back. Accumulation is a phase-speed question.
- n(r_n − 1) = 1.39, 1.06, 0.89; n²(r_n − 1) = 15.3, 17.9, 20.5 (n = 11, 17, 23).
- Still open. Note: /mnt/project-files/verma-cube-bad-q-2027-01-01/accumulation/NOTE.md. Next: perturbation of the phase-π cluster at q = 1 + u.
