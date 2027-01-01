# The Turaev–Viro-type state sum on the figure-eight complement diverges at real q: proof

Date 2027-01-01. Bean `qou-xg15`. Owner ruling 2026-12-31 ("B Show, and test q₀"; "A Approve, standard sum
(Recommended)"). This note proves the divergence that the preregistered probe
`computations/probes/sixj/tv_figure_eight_register.md` reports. It concerns convergence only. No volume is
computed or compared.

Status of each part: the statement and the proof below are a paper proof. The abstract step is formalised in
Lean (`QOU.StateSum.not_summable_of_subseq_tendsto`). The exact identity (2), the limit (3) and the bound on
`K(p₀)` are not formalised; (2) and (3) are checked by exact rational computation and the bound on `K(p₀)` is an
exact rational enclosure, both in the probe.

## Statement

Let `q > 1` be real, `p = q⁻²`, `[n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`, `(p;p)_k = Π_{i=1}^{k} (1 − pⁱ)`.

The sum. Take the two-tetrahedron ideal triangulation of `S³ ∖ 4₁` (SnapPy's `4_1`). It has two edge classes
`a`, `b`. In each tetrahedron the opposite edge pairs are `(a,a)`, `(a,b)`, `(b,b)` and the faces are `(a,a,b)`
twice and `(a,b,b)` twice. A colouring gives `a, b ∈ ℕ` (twice the spins); admissibility of the faces forces
`a`, `b` even and `a/2 ≤ b ≤ 2a`. With one quantum dimension per edge class and the unitary `6j` symbol per
tetrahedron, the summand is

  `T(a,b) = [a+1] [b+1] {a a b; a b b}²`,  (1)

which is `≥ 0`: the two tetrahedra carry the same labels, and the symbol is real for real `q`.

**Theorem.** Put `K(p) = Σ_{j≥0} (−1)^j p^{j(3j+1)/2} / (p;p)_j³` and `L(q) = ((p;p)_∞ K(p))²`. Then
`T(2m,2m) → L(q)` as `m → ∞`. Hence, if `K(p) ≠ 0`, the family `T` is not summable over the admissible
colourings: its partial sums over any exhaustion are unbounded.

**Corollary.** At the proton-pinned `q₀` (taken as the rational interval `r ± 10⁻⁵⁰` around the value of
`qou_substrate.constants.q_at`), `K(p₀) ∈ −116.2100844830078916235908547917… ± 10⁻⁴⁴`, so `K(p₀) ≠ 0`,
`L(q₀) = 0.0588942281185630283668…` and the state sum diverges.

## Proof

*Step 1: the diagonal term in closed form.* For `a = b = 2m` all four faces are `(2m,2m,2m)`, with
`Δ(2m,2m,2m)² = [m]!³/[3m+1]!`. The face numbers are all `3m` and the pair numbers all `4m`, so the Racah sum
runs over `3m ≤ z ≤ 4m`. Writing `z = 4m − j`,

  `T(2m,2m) = [2m+1]² · ([m]!³/[3m+1]!)⁴ · ( Σ_{j=0}^{m} (−1)^j [4m−j+1]! / ([m−j]!⁴ [j]!³) )²`,

the sign `(−1)^z = (−1)^j` because `4m` is even.

*Step 2: all powers of `q` cancel.* Use `[k]! = q^{k(k+1)/2} (q − q⁻¹)^{−k} (p;p)_k` and
`[k] = q^{k} (q − q⁻¹)^{−1} (1 − p^k)`.

- Exponent of `q − q⁻¹`: `−2` from `[2m+1]²`; `4·(−3m + 3m + 1) = 4` from the four `Δ²`; and in the Racah sum
  `−(4m−j+1) + 4(m−j) + 3j = −1` for every `j`, so `−2` after squaring. Total `0`.
- Exponent of `q` in the `j`-th Racah term: `e_j = (4m−j+1)(4m−j+2)/2 − 2(m−j)(m−j+1) − 3j(j+1)/2`. A direct
  expansion gives `e_j − e_0 = −3j² − j` and `e_0 = 6m² + 4m + 1`.
- Exponent of `q` overall at `j = 0`: `2(2m+1) + 4(3m(m+1)/2 − (3m+1)(3m+2)/2) + 2e_0
  = (4m + 2) + (−12m² − 12m − 4) + (12m² + 8m + 2) = 0`.

Since `q^{−3j² − j} = p^{j(3j+1)/2}`, this gives the exact identity, for every `m ≥ 0`,

  `T(2m,2m) = (1 − p^{2m+1})² · ((p;p)_m³ / (p;p)_{3m+1})⁴ · S_m²`,
  `S_m = Σ_{j=0}^{m} (−1)^j p^{j(3j+1)/2} · (p;p)_{4m+1−j} / ((p;p)_{m−j}⁴ (p;p)_j³)`.  (2)

*Step 3: the limit, with a dominating series.* For `0 < p < 1` the sequence `(p;p)_k` decreases to
`(p;p)_∞ > 0`, so `(p;p)_∞ ≤ (p;p)_k ≤ 1` for all `k`. Hence for `0 ≤ j ≤ m`

  `0 < (p;p)_{4m+1−j} / ((p;p)_{m−j}⁴ (p;p)_j³) ≤ 1 / (p;p)_∞⁷`,

and the `j`-th term of `S_m` (set to `0` for `j > m`) is bounded in absolute value by

  `M_j = p^{j(3j+1)/2} / (p;p)_∞⁷`,  with `Σ_j M_j ≤ (p;p)_∞^{−7} Σ_j p^{j} < ∞`.

For fixed `j`, as `m → ∞` the term tends to `(−1)^j p^{j(3j+1)/2} (p;p)_∞ / ((p;p)_∞⁴ (p;p)_j³)`. By dominated
convergence for series (Tannery's theorem), `S_m → K(p) / (p;p)_∞³`. The prefactor of (2) tends to
`1 · ((p;p)_∞³/(p;p)_∞)⁴ = (p;p)_∞⁸`. Therefore

  `T(2m,2m) → (p;p)_∞⁸ · K(p)² / (p;p)_∞⁶ = ((p;p)_∞ K(p))² = L(q)`.  (3)

*Step 4: non-summability.* If `K(p) ≠ 0` then `L(q) > 0`. The map `m ↦ (2m, 2m)` is injective, and a summable
real family tends to `0` along every injective sequence. So `T` is not summable
(`QOU.StateSum.not_summable_of_subseq_tendsto` with `g m = (2m, 2m)`). Since `T ≥ 0`, this is the same as: the partial sums over
any exhaustion of the colourings are unbounded. ∎

*The corollary.* `K` is an alternating series whose terms have ratio
`t_{j+1}/t_j = p^{3j+2}/(1 − p^{j+1})³`, decreasing in `j`; once the ratio is below `1` the tail is enclosed by
two consecutive partial sums. Each term is increasing in `p`, so over an interval of `p` the even terms and the
odd terms are evaluated at opposite ends. With `(p;p)_∞` enclosed by
`P_N (1 − p^{N+1}/(1−p)) ≤ (p;p)_∞ ≤ P_N`, the probe gets the rational enclosures quoted above
(`tv_figure_eight_probe_run3.out.txt`). That `q_at` is accurate to 50 digits is the repo's claim and is not
proved here.

## Off the diagonal (not needed for the theorem)

For `a = 2m`, `b = 2n` with `m ≤ n ≤ 2m` the Racah summand's exponent is concave in `z` with its maximum at the
top `z = 3m + n` of the range, and the leading quadratic exponent of `T` is `−4(n − m)²`. So the terms decay like
`q^{−4(n−m)²}` away from the diagonal and the divergence comes from a band around it. This is a leading-order
analysis, not a proved bound, and the theorem does not use it.

## Where K vanishes

`K(p) > 0` for small `p` (`K(0) = 1`). The probe's certified sign table on `p = k/64` shows sign changes in
(27/64, 28/64), (44/64, 45/64), (50/64, 51/64), (53/64, 54/64), (55/64, 56/64), (57/64, 58/64), (60/64, 61/64) and
(61/64, 62/64): zeros of `K` near `q ≈ 1.53, 1.20, 1.13, 1.094, 1.075, 1.056, 1.028, 1.02`, crowding towards
`q = 1`. `p₀ = 0.81165…` lies strictly between the zeros in (50/64, 51/64) and (53/64, 54/64). At a zero of `K`
the diagonal terms tend to `0` and this proof gives no verdict; whether the sum then converges is open. The grid
finds sign changes only, so further zeros between grid points are not excluded.

## What this does not say

- Nothing about `Vol(4₁)`, and nothing about a regularised or differently weighted sum.
- Nothing at a root of unity, where the sum is finite (Turaev–Viro).
- The statement is for this triangulation and these weights (unitary `6j`, one quantum dimension per edge, no
  vertex factor).

## Literature

- Turaev, Viro, "State sum invariants of 3-manifolds and quantum 6j-symbols", Topology 31 (1992): the state sum,
  at a root of unity, where the label set is finite.
- Turaev, Virelizier (2010), as cited in `rem:tv-rt-string-net-root-of-unity-only`: the construction needs a
  spherical fusion category.
- Chen, Yang, "Volume conjectures for the Reshetikhin–Turaev and the Turaev–Viro invariants", Quantum Topol. 9
  (2018): the two-tetrahedron formula for `4₁` at roots of unity. Not used for the gluing, which is taken from
  SnapPy and recomputed in the probe.
- Kauffman, Lins (1994), Ch. 6–9: theta, tetrahedron and `6j` symbols.
- Tannery's theorem (dominated convergence for series): e.g. Bromwich, "An Introduction to the Theory of
  Infinite Series" (1908), §49.
- No source known to me states convergence or divergence of this sum at real `q > 1`; the corpus grep of
  2026-12-31 (bean `qou-xg15`) found none in the repo.
