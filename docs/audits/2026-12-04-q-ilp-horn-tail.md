# q-ILP partition function: horn split and certified tail (2026-12-04)

Owner card (20:21Z, "Which sieve should the horn speed up?"): **q-tetrahedra ILP partition sum**.
Probe: `computations/probes/q_ilp/q_ilp_horn_tail.py` (+ witness). Builds on PR 11348 (`q_ilp_partition_probe.py`,
`q_ilp_ehrhart_extend.py`, box k ≤ 12, m ≤ 4, 770 feasible states).

## Split

`Z(q) = Σ_feasible q^{−cost}`, `cost = 2(k₀+k₁+k₂) + 4(m₀+m₁)`.

* **Area**: the free sum over states that pass only the single-strand test (`2T_k(−s/2) ≥ 0`, closed form),
  `A = (Σ_{k passes} q^{−2k})³ · (Σ_{m≥1} q^{−4m})²`, a product of geometric series: closed form, diverges as `q → 1`
  like a q-Pochhammer (the horn's divergent area).
* **Volume**: the feasible density `Z/A` on the box, in `[0, 1]` (the block constraints). At q₀ on the k ≤ 12, m ≤ 4
  box it is 0.6368.

## Certified tail (all terms positive, block constraints dropped)

`Z − Z_box ≤ A_all − A_box`. At q₀:

| box (K, M) | tail bound / Z_box |
|---|---|
| (12, 4) — the PR 11348 box | 1.65 |
| (24, 8) | 0.35 |
| (48, 16) | 9.0e−3 |
| (96, 32) | 1.0e−5 |
| (200, 64) | 1.6e−11 |
| (400, 128) | 4.1e−23 |

## Findings

1. **The k ≤ 12, m ≤ 4 value of Z(q₀) is not converged.** The certified bound allows the true Z to be up to 2.65× the box
   value (the decreasing ILP share 15.7% → 4.8% → 2.4% across caps is the same effect). Any spread read off Z(q₀)
   (Ruling A, probe B) needs a box of at least (48, 16) for 1% or (96, 32) for 1e−5.
2. **Speed.** The tail bound is closed form, so the enumerator can stop at the first box whose bound meets the target,
   instead of sweeping caps. The block check is the cost: `|passing k ≤ K|³ · M²` states, each with five 27-term
   polynomials.
3. **Single strand at q₀** passes k ∈ {3, 6, …, 21, 23, 24, 26, 27, …}: multiples of 3 up to 21, then the Sturmian
   pattern (as recorded in PR 11348).

## Literature

Chapoton's q-Ehrhart polynomials (already ingested, `reading3_closed_form.segment_L`); the area/volume split is the
q-analogue of Ehrhart's leading coefficient (volume) times the cone's generating function (area).

## Recompute on larger boxes (fast certified enumerator)

`computations/probes/q_ilp/q_ilp_box_fast.py`: TL block characters from integer letter matrices, then powers and
`trace(L·R)` in arb balls (3000 bits); the block test is contracted one strand at a time. Every sign is decided by its
ball (`undecided: []` in every witness). Reproduces the k ≤ 12, m ≤ 4 feasible set exactly (770 states) and the PR 11348
P7 numbers on the k ≤ 6, m ≤ 3 box exactly (tr_D mean 0.3864651804, spread 0.3228777226). k ≤ 12 box: 13 s.

| box (K, M) | feasible states | Z_box(q₀) | certified Z − Z_box ≤ | P7 weight 1: ⟨tr_D⟩ ± spread | ⟨cost⟩ ± spread |
|---|---|---|---|---|---|
| (6, 3) | 40 | — | — | 0.386 ± 0.323 | 39.0 ± 6.0 |
| (12, 4) | 770 | 1.8374 | 3.04 | — | — |
| (24, 8) | 21 088 | 2.9475 | 0.652 | 0.518 ± 0.457 | 59.5 ± 17.7 |
| (48, 16) | 1 264 930 | 3.2084 | 0.0166 | 0.564 ± 0.594 | 62.8 ± 21.1 |

So **Z(q₀) ∈ [3.2084, 3.2250]** (0.5 % certified), versus 1.84 on the old box. The ILP optimum (cost 30) is unchanged:
every state outside the old box costs at least 46.

Probe B (labelled, not production) moved: ⟨tr_D⟩ 0.386 → 0.564 and ⟨cost⟩ 39 → 63 under weight 1; under the trace weight
⟨tr_D⟩ 0.66 → 1.19. The Z tail bound certifies Z, not these averages: tr_D grows with the state, so ⟨tr_D⟩ needs its own
tail bound (|tr_D(s)| ≤ Σ_λ y_λ dim_λ · ‖ρ(word_s)‖) before it can be quoted. Production values are unaffected.

## Spectral relation: the k₂ loop is an arc test (Carl, Dec 4 4:20 PM ET)

The single-strand recurrence (A, B, C) → (C, A + XC, B − XC), X = h², has characteristic polynomial
(λ − 1)(λ² + (X + 1)λ + 1). At q₀ the quadratic factor has roots e^{±iθ} with cos θ = −(X + 1)/2 (θ = 2.11981820…), so
every strand vector is CO[k] = U · (1, cos kθ, sin kθ) for a fixed 3×3 matrix U (solved in arb from k = 0, 1, 2 and
checked at k = 7). For fixed (m, k₀, k₁) each of the five block tests is therefore c₀ + c₁ cos(k₂θ) + c₂ sin(k₂θ) > 0,
i.e. k₂θ mod 2π lies in an arc. The feasible k₂ are the intersection of ≤ 5 arcs, read off a pre-sorted angle list by
bisection; Z picks them up from prefix sums of q^{−2k₂}. Every arc endpoint's two neighbours are re-tested directly,
and the arc radius is asserted below a quarter of the minimal angular gap, so the count is certified, not sampled.
Blocks with c₀ − |c| > 0 (or c₀ + |c| < 0) are decided for every angle using a rigorous upper bound on |c|.

`computations/probes/q_ilp/q_ilp_box_spectral.py` reproduces the fast enumerator exactly:

| box (K, M) | feasible | Z_box(q₀) | fast enumerator | spectral |
|---|---|---|---|---|
| (24, 8) | 21 088 | 2.9475218582891568805 | — | 0.3 s |
| (48, 16) | 1 264 930 | 3.2084170975678741253 | 1338 s | 6 s |
| (96, 32) | 26 669 001 | 3.2144216115071331062 | — | 86 s |
| (200, 64) | 1 057 012 163 | 3.2144281252088358437 | — | 1763 s (768 bits) |

With the certified tail at (96, 32) (1.0242 × 10⁻⁵ · Z_box(12, 4) = 1.88 × 10⁻⁵):
**Z(q₀) ∈ [3.214422, 3.214441]** (relative width 6 × 10⁻⁶). The ILP optimum is still cost 30.
Precision: 512 bits at (96, 32); every sign decided by its ball, no direct-scan fallbacks.

With the certified tail at (200, 64) (2.97 × 10⁻¹¹): **Z(q₀) ∈ [3.21442812520884, 3.21442812523855]**,
inside the (96, 32) interval. Probe B (labelled, weight 1) ⟨tr_D⟩ on the box: 0.5642 (48,16), 0.5767 (96,32),
0.5772 (200,64), now computed from prefix sums of w, w·cos, w·sin over the same arcs. Its m-direction
tail converges (block ratio ≤ 8.2 × 10⁻⁶ at M = 64), but the Frobenius-norm bound (±8.0) is far too
loose to quote; a sharp bound needs the bond-matrix eigenvalues.

## The m direction: an exact cubic (Carl, "Go", Dec 4 6 PM ET)

Every bond matrix (each TL block, both bonds) satisfies **(B − 1)(B + q²)(B + q⁻²) = 0** exactly over ℚ at q₀
(`computations/probes/q_ilp/q_ilp_bond_minpoly.py`, fmpq arithmetic). Hence

    B^m = P₁ + (−q²)^m P₊ + (−q⁻²)^m P₋,      P_j = Lagrange projectors (polynomials in B over ℚ(q)),

and every block character is χ(L B₀^{m₀} B₁^{m₁}) = Σ_{j,l} λ_j^{m₀} λ_l^{m₁} tr(L P_j Q_l). The quadratic
factor B² + (q² + q⁻²)B + 1 has the same shape as the strand's λ² + (X + 1)λ + 1, but with
q² + q⁻² > 2 its roots are real: the m direction is the hyperbolic twin of the elliptic k direction
(cos kθ). The sign (−1)^m of the dominant root is the origin of the P8 parity pattern in m.

**Sharp probe-B tail.** With the exact coefficients |tr(L P_j Q_l)| in place of Frobenius norms, and k sums
restricted to single-strand passers, the certified error on ⟨tr_D⟩ drops from ±68 to ±0.0089 at (96, 32).
The m-direction ratio is q⁻² ≈ 0.8117 per step.

| box (K, M) | feasible | Z_box(q₀) | Z tail ≤ | ⟨tr_D⟩ on box (probe B, weight 1) | certified error ≤ |
|---|---|---|---|---|---|
| (96, 32) | 26 669 001 | 3.2144216115 | 1.9 × 10⁻⁵ | 0.576685 | 8.9 × 10⁻³ |
| (120, 96) | 492 968 779 | 3.2144281249 | 6.4 × 10⁻¹⁰ | 0.577163593869 | 1.5 × 10⁻⁸ |

So **probe B ⟨tr_D⟩ = 0.57716359 ± 2 × 10⁻⁸** (labelled probe, weight 1, Ruling A: not production), certified,
versus 0.386 on the original (6, 3) box. The (120, 96) Z interval contains the (200, 64) one.

**Why the cubic holds (Lean, `QOU/Core/BondCubic.lean`, sorry-free).** The bond word is
σ₂σ₃⁻¹σ₁σ₂⁻¹ = σ₂(σ₁σ₃⁻¹)σ₂⁻¹. σ₁ and σ₃⁻¹ commute and satisfy the Hecke quadratics (a − q)(a + q⁻¹) = 0,
(b − q⁻¹)(b + q) = 0, so their product has eigenvalues {q, −q⁻¹}·{q⁻¹, −q} = {1, −q², −q⁻²}:
`cubic_of_quadratics` (explicit `linear_combination` certificate, no inverse of δ, so it holds at
roots of unity too), `cubic_of_commute` (in any R-algebra, via the commutative subalgebra generated by
a, b), `cubic_conj` (conjugation by the unit σ₂). Checked at q = 3/2, 7/5, 11/3, 2/9 and q₀ in all five
TL₉ blocks. The enumerator now builds the character table from the three projectors
(`char_table_proj`: 0.7 s instead of 12 s at M = 16, identical balls).
