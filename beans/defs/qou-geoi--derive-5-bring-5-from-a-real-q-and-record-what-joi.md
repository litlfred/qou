---
# qou-geoi
$schema: bean/1.0.0
title: 'Derive ε = 5 (Bring √5) from a real q₀, and record what joins δ = 1 to δ = φ'
status: completed
type: task
priority: normal
tags:
    - bring-geometry
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T05:10:00Z
parent: qou-geoc
---

Open in `2026-12-07-torus-twists-and-bring-rulings.md` §4. Bring's two rulings are the ε = 5 twist of the family that has arctan at ε = −1 and tanh at ε = 1 (`TorusTwistsAndBringRulings`). From q, √5 appears only at the tenth roots of unity, while q₀ is real.
In the vacuum ring, δ = 1 at q = e^{iπ/3} and δ = φ at q = e^{iπ/5}. Nothing in the paper joins the two beyond the value of δ.
**No fitting:** do not choose q to produce 5.

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Verdict 2026-12-27

**Impossible for an indeterminate q (Lean); a specific real q gives √5 only by being chosen (q = φ), which is excluded.** Lean: no polynomial over ℤ squares to 5 (`no_sqrt_five`); |q + q⁻¹| ≥ 2 for real q ≠ 0, so δ = φ is impossible at any real q (`delta_ge_two`, `delta_ne_golden`); the real q with δ = √5 is q = φ (`golden_delta`), and choosing it would be selection, so it is not used. By hand: over ℝ, 5 is a square, so ε = 5 and the split form ε = +1 of real q₀ are the same real form; the difference is arithmetic (ℚ, the primes 2 and 5). This corrects the torus audit §3.4 reading. ε = 5 is derived from the A₄ discriminant (`clifford_z_sq`), not from q.
**What joins √−3 to √5 (the open question of pre-archimedean.md §6c): the figure-eight knot, not δ.** Dehornoy (arXiv:2409.06543, Thm 1) gives T¹O₂₄₅ minus one closed geodesic = the figure-eight complement. Lean: a = φ + i + j, b = φ + φi + j + k in (−1, φ) satisfy the figure-eight relation and kill slope ±2; the image is Δ(2,4,5) (by hand; the two rotations turn the same way, +π/2 and +2π/5, computed in orient.py). Computed (SnapPy): the S₅-cover of 4₁ has 20 cusps and volume 120·Vol(4₁), and after filling, H₁ = ℤ⁸ ⊕ ℤ/6 = H₁(UT(Σ₄)). So UT(Bring) minus 20 closed geodesics (each of length 6·arccosh φ) is hyperbolic with volume 120·Vol(4₁), trace field ℚ(√−3). On the Chinburg–Reid–Stover character curve y² = z³ − 2z + 1 (conductor 40, not isogenous to 50.a) the holonomy point (ℚ(√−3)) and the Bring point (ℚ(√5)) both lie (Lean), and the Azumaya algebra at the Bring point is (−1, φ). Not a derivation of the muon coefficient, of q₀ or of the 12.

Notes: `/mnt/project-files/bring-primes-2026-12-27/results.md` (thread "Connect Bring's surface through its primes"); Lean `BringFigureEightBridge.lean` in the same folder (no sorry, standard axioms, commutative rings).

## Done when

ε = 5 is derived without choosing q, or the impossibility at real q is proved.
