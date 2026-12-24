/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic
import Mathlib.LinearAlgebra.CliffordAlgebra.Basic
import Mathlib.LinearAlgebra.QuadraticForm.Basic
import QOU.BraidsAndKnots.HeckeQuantumInvolution

/-!
# The ± twists of the one-dimensional torus, and which one is Bring's

Owner, 2026-12-07 (08:37–08:47Z, thread "Find Bring's surface as a categorical deformation"):
*"is may more than one ± deformation in QOU categorically? one of which is brings?"*,
*"its some how wrapped up in U1, G_m, hat(G_m)"*, *"and probably the 1 dim formal group laws"*,
*"see if we can lean prove at categorical level"*. Audit:
`docs/audits/2026-12-07-torus-twists-and-bring-rulings.md`.

Everything is over a commutative ring `R`, or in an arbitrary `R`-algebra `A` (the endomorphism
algebra of an object in an `R`-linear category). No field, no ordering, no division, no measured
value. The chart algebra `R[x]/(x² − ε)` is written on pairs `(a, b) = b + a·x`, exactly as in
`ChartAlgebraCommRing` and `TanhChartGroupLaw`.

## Results

* **S1, the twist class.** `scale_mul`, `nrm_scale`: rescaling the `x`-coordinate by `u` is a ring
  map from the `ε·u²` chart to the `ε` chart, and an isomorphism when `u` is a unit
  (`scale_scale_inv`). So the chart depends on `ε` only modulo squares of units: the ± is a
  quadratic twist. `split_mul`, `split_unsplit`, `unsplit_split`: when `ε = s²` with `2` and `s`
  units, the pair of characters `b ± s·a` is an isomorphism onto `R × R` with componentwise
  product (the split torus `G_m`); `ε = 1` is the tanh chart, `ε = −1` over `R[i]` the arctan
  chart (`U(1)` becomes `G_m` after adjoining `i`). `mul_zero_eps`: at `ε = 0` the law on
  `(a, 1)` is addition (`Ĝ_a`).
* **S2, Bring's rulings.** With `ζ` a root of `Φ₅` and `e j = (ζ^{jk})ₖ`, every `e j` lies in
  `Σx = 0` (`e_mem_W_1` … `e_mem_W_4`), and the quadratic form `Σ xₖ yₖ` vanishes on `e j, e j'` for the
  pairs `{1,1},{1,2},{1,3},{2,2},{2,4},{3,3},{3,4},{4,4}` (`B_e_*`). So `span(e₁,e₂)`,
  `span(e₁,e₃)`, `span(e₂,e₄)`, `span(e₃,e₄)` are lines on Bring's quadric
  `{Σx = Σx² = 0} ≅ ℙ¹ × ℙ¹`. `e_perm`: the coordinate permutation `k ↦ m·k` sends `e j` to
  `e (j·m)`. `ruling_*` (by `decide` on `ZMod 5`): multiplying the indices by `m` keeps the two
  ruling classes `{{1,2},{3,4}}`, `{{1,3},{2,4}}` when `m ∈ {1,4}` (the squares) and swaps them
  when `m ∈ {2,3}`; `perm_two_odd`: `k ↦ 2k` (`timesTwo`) is an odd permutation of five points.
* **S3, the √5 chart inside `ℤ[q]/Φ₁₀`.** With `Φ₁₀(q) = 0` and `r = q + q⁹ − q³ − q⁷`
  (`= [2]_q − [2]_{q³}`, written with `q⁻¹ = q⁹`): `r_sq`: `r² = 5`; `chart5_hom`: `(a, b) ↦ b + a·r`
  is multiplicative from the `ε = 5` chart; `r_galois`: `r(q³) = −r(q)`, so `q ↦ q³` acts as the
  chart conjugation; `zeta_of_q`: `q²` is a root of `Φ₅`, so the S2 vectors exist with `ζ = q²`,
  and `q ↦ q³` is `ζ ↦ ζ³`, a ruling swap by S2.
* **S4, genus by counting.** `hilb_bidegree`: `(n+1)² − (n+1−d)² = 2d·n + 1 − (d−1)²` (a curve of
  bidegree `(d,d)` on `ℙ¹ × ℙ¹`: degree `2d`, arithmetic genus `(d−1)²`); `hilb_ci23`: the Hilbert
  function of a `(2,3)` complete intersection in `ℙ³` is `6n − 3` for `n ≥ 2`, the same as
  bidegree `(3,3)`; arithmetic genus `4`. These are the counting identities only; that they
  compute the Hilbert function needs the Koszul resolution (cited: Hartshorne III Ex. 5.5).
* **S5, categorical `q` against categorical `i`.** In any `R`-algebra, for a Hecke pair `s₀, s₁`
  and `J` with `J sᵢ = −sᵢ⁻¹ J` and `J² = ε·1`: `K_sq_eps`: `K² = −ε·1` for `K = s₀J`. So
  `ε = −1` gives the dihedral `ℤ₃ ⋊ ℤ₂ = S₃` (corpus `dihedral_relations`), and `ε = 1`
  (`dicyclic_relations`) gives `K⁴ = 1`, `K²` central, `K c = c² K`: the dicyclic
  `ℤ₃ ⋊ ℤ₄`. The sign of `ε` is the same twist as in S1.
* **S6, the two tori of the arctan tower.** `param_*`: for a unit `q`, the pair
  `(h, [2]) = (q − q⁻¹, q + q⁻¹)` lies on the `ε = 1` norm-4 hyperbola, its characters are
  `2q, 2q⁻¹`, and `q ↦ (h, [2])` is multiplicative up to the factor `2`. So the deformation
  parameter is a point of the split torus `G_m`, while the coordinates `X = α + δ`,
  `Y = α − δ` it deforms (`FormalProjectiveCayley.circle_relation`, `cayley_commutator`) are the
  compact `U(1)` chart. Read together (no new theorem), those two corpus lemmas give the stage-2
  corrections as `2βγ · ([2], −h)`: the parameter point, conjugated.

## Not shown here

Linear independence of `e₁,…,e₄` (Vandermonde), so that the incidence pattern is the geometric
one; that the ruling families are defined over `ℚ(√5)` because the `A₄` discriminant is `5`
(cited: the centre of the even Clifford algebra is `R[x]/(x² − disc)`); smoothness of the
`(3,3)` curve; any derivation of `ε = 5` from the real `q₀ > 1` (open).
-/

set_option autoImplicit false

namespace QOU.BringsSurface.TorusTwists

/-! ## S1: the chart algebra, its twist class, and the split case -/

section Chart

variable {R : Type*} [CommRing R]

/-- The chart law on pairs `(a, b) = b + a x` in `R[x]/(x² − ε)`. -/
def mul (e : R) (p q : R × R) : R × R := (p.1 * q.2 + q.1 * p.2, p.2 * q.2 + e * (p.1 * q.1))

/-- The norm `b² − ε a²`. -/
def nrm (e : R) (p : R × R) : R := p.2 * p.2 - e * (p.1 * p.1)

/-- Rescale the `x`-coordinate. -/
def scale (u : R) (p : R × R) : R × R := (u * p.1, p.2)

theorem scale_mul (e u : R) (p q : R × R) :
    scale u (mul (e * u * u) p q) = mul e (scale u p) (scale u q) := by
  simp only [scale, mul, Prod.mk.injEq]; constructor <;> ring

theorem nrm_scale (e u : R) (p : R × R) : nrm e (scale u p) = nrm (e * u * u) p := by
  simp only [nrm, scale]; ring

theorem scale_scale_inv (u w : R) (h : u * w = 1) (p : R × R) :
    scale u (scale w p) = p ∧ scale w (scale u p) = p := by
  obtain ⟨a, b⟩ := p
  simp only [scale, Prod.mk.injEq, and_true]
  constructor
  · rw [← mul_assoc, h, one_mul]
  · rw [← mul_assoc, mul_comm w u, h, one_mul]

/-- The two characters `b ± s a` (boundary points of the split chart). -/
def split (s : R) (p : R × R) : R × R := (p.2 + s * p.1, p.2 - s * p.1)

theorem split_mul (s : R) (p q : R × R) :
    split s (mul (s * s) p q) = ((split s p).1 * (split s q).1, (split s p).2 * (split s q).2) := by
  simp only [split, mul, Prod.mk.injEq]; constructor <;> ring

/-- The inverse of `split`, when `2 t = 1` and `s w = 1`. -/
def unsplit (t w : R) (x : R × R) : R × R := (t * w * (x.1 - x.2), t * (x.1 + x.2))

theorem split_unsplit (s t w : R) (ht : 2 * t = 1) (hw : s * w = 1) (x : R × R) :
    split s (unsplit t w x) = x := by
  obtain ⟨x, y⟩ := x
  simp only [split, unsplit, Prod.mk.injEq]
  constructor
  · linear_combination (x - y) * t * hw + (x + 0) * ht - (0 : R) * ht
  · linear_combination -(x - y) * t * hw + y * ht

theorem unsplit_split (s t w : R) (ht : 2 * t = 1) (hw : s * w = 1) (p : R × R) :
    unsplit t w (split s p) = p := by
  obtain ⟨a, b⟩ := p
  simp only [split, unsplit, Prod.mk.injEq]
  constructor
  · linear_combination 2 * t * a * hw + a * ht
  · linear_combination b * ht

/-- The norm is the product of the two characters. -/
theorem split_nrm (s : R) (p : R × R) : (split s p).1 * (split s p).2 = nrm (s * s) p := by
  simp only [split, nrm]; ring

/-- At `ε = 0` the law on `(a, 1)` is addition: the additive group `Ĝ_a`. -/
theorem mul_zero_eps (a a' : R) : mul 0 (a, 1) (a', 1) = (a + a', 1) := by
  simp only [mul, Prod.mk.injEq]; constructor <;> ring

end Chart

/-! ## S2: lines on Bring's quadric over `Φ₅` -/

section Rulings

variable {R : Type*} [CommRing R]

/-- `e j = (ζ^{j k})ₖ`. -/
def e (ζ : R) (j : ℕ) : Fin 5 → R := fun k => ζ ^ (j * (k : ℕ))

/-- The bilinear form `Σ xₖ yₖ`. -/
def B (x y : Fin 5 → R) : R := ∑ k, x k * y k

variable {ζ : R} (hζ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0)
include hζ

theorem zeta_pow_five : ζ ^ 5 = 1 := by linear_combination (ζ - 1) * hζ

theorem e_mem_W_1 : ∑ k, e ζ 1 k = 0 := by
  simp only [e, Fin.sum_univ_five, Fin.val_zero, Fin.val_one, Fin.val_two, Fin.isValue]
  norm_num
  linear_combination ((1) * ζ^0) * hζ

theorem e_mem_W_2 : ∑ k, e ζ 2 k = 0 := by
  simp only [e, Fin.sum_univ_five, Fin.val_zero, Fin.val_one, Fin.val_two, Fin.isValue]
  norm_num
  linear_combination ((1) * ζ^0 + (-1) * ζ^1 + (1) * ζ^2 + (-1) * ζ^3 + (1) * ζ^4) * hζ

theorem e_mem_W_3 : ∑ k, e ζ 3 k = 0 := by
  simp only [e, Fin.sum_univ_five, Fin.val_zero, Fin.val_one, Fin.val_two, Fin.isValue]
  norm_num
  linear_combination ((1) * ζ^0 + (-1) * ζ^1 + (1) * ζ^3 + (-1) * ζ^4 + (1) * ζ^5 + (-1) * ζ^7 + (1) * ζ^8) * hζ

theorem e_mem_W_4 : ∑ k, e ζ 4 k = 0 := by
  simp only [e, Fin.sum_univ_five, Fin.val_zero, Fin.val_one, Fin.val_two, Fin.isValue]
  norm_num
  linear_combination ((1) * ζ^0 + (-1) * ζ^1 + (1) * ζ^4 + (-1) * ζ^6 + (1) * ζ^8 + (-1) * ζ^11 + (1) * ζ^12) * hζ

theorem B_e_1_1 : B (e ζ 1) (e ζ 1) = 0 := by
  simp only [B, e, Fin.sum_univ_five, Fin.val_zero, Fin.val_one, Fin.val_two, Fin.isValue]
  norm_num
  linear_combination ((1) * ζ^0 + (-1) * ζ^1 + (1) * ζ^2 + (-1) * ζ^3 + (1) * ζ^4) * hζ

theorem B_e_1_2 : B (e ζ 1) (e ζ 2) = 0 := by
  simp only [B, e, Fin.sum_univ_five, Fin.val_zero, Fin.val_one, Fin.val_two, Fin.isValue]
  norm_num
  linear_combination ((1) * ζ^0 + (-1) * ζ^1 + (1) * ζ^3 + (-1) * ζ^4 + (1) * ζ^5 + (-1) * ζ^7 + (1) * ζ^8) * hζ

theorem B_e_1_3 : B (e ζ 1) (e ζ 3) = 0 := by
  simp only [B, e, Fin.sum_univ_five, Fin.val_zero, Fin.val_one, Fin.val_two, Fin.isValue]
  norm_num
  linear_combination ((1) * ζ^0 + (-1) * ζ^1 + (1) * ζ^4 + (-1) * ζ^6 + (1) * ζ^8 + (-1) * ζ^11 + (1) * ζ^12) * hζ

theorem B_e_2_2 : B (e ζ 2) (e ζ 2) = 0 := by
  simp only [B, e, Fin.sum_univ_five, Fin.val_zero, Fin.val_one, Fin.val_two, Fin.isValue]
  norm_num
  linear_combination ((1) * ζ^0 + (-1) * ζ^1 + (1) * ζ^4 + (-1) * ζ^6 + (1) * ζ^8 + (-1) * ζ^11 + (1) * ζ^12) * hζ

theorem B_e_2_4 : B (e ζ 2) (e ζ 4) = 0 := by
  simp only [B, e, Fin.sum_univ_five, Fin.val_zero, Fin.val_one, Fin.val_two, Fin.isValue]
  norm_num
  linear_combination ((1) * ζ^0 + (-1) * ζ^1 + (1) * ζ^5 + (-1) * ζ^7 + (1) * ζ^10 + (-1) * ζ^13 + (1) * ζ^15 + (-1) * ζ^19 + (1) * ζ^20) * hζ

theorem B_e_3_3 : B (e ζ 3) (e ζ 3) = 0 := by
  simp only [B, e, Fin.sum_univ_five, Fin.val_zero, Fin.val_one, Fin.val_two, Fin.isValue]
  norm_num
  linear_combination ((1) * ζ^0 + (-1) * ζ^1 + (1) * ζ^5 + (-1) * ζ^7 + (1) * ζ^10 + (-1) * ζ^13 + (1) * ζ^15 + (-1) * ζ^19 + (1) * ζ^20) * hζ

theorem B_e_3_4 : B (e ζ 3) (e ζ 4) = 0 := by
  simp only [B, e, Fin.sum_univ_five, Fin.val_zero, Fin.val_one, Fin.val_two, Fin.isValue]
  norm_num
  linear_combination ((1) * ζ^0 + (-1) * ζ^1 + (1) * ζ^5 + (-1) * ζ^6 + (1) * ζ^7 + (-1) * ζ^8 + (1) * ζ^10 + (-1) * ζ^11 + (1) * ζ^12 + (-1) * ζ^13 + (1) * ζ^14 + (-1) * ζ^16 + (1) * ζ^17 + (-1) * ζ^18 + (1) * ζ^19 + (-1) * ζ^23 + (1) * ζ^24) * hζ

theorem B_e_4_4 : B (e ζ 4) (e ζ 4) = 0 := by
  simp only [B, e, Fin.sum_univ_five, Fin.val_zero, Fin.val_one, Fin.val_two, Fin.isValue]
  norm_num
  linear_combination ((1) * ζ^0 + (-1) * ζ^1 + (1) * ζ^5 + (-1) * ζ^6 + (1) * ζ^8 + (-1) * ζ^9 + (1) * ζ^10 + (-1) * ζ^11 + (1) * ζ^13 + (-1) * ζ^14 + (1) * ζ^15 + (-1) * ζ^17 + (1) * ζ^18 + (-1) * ζ^19 + (1) * ζ^20 + (-1) * ζ^22 + (1) * ζ^23 + (-1) * ζ^27 + (1) * ζ^28) * hζ

/-- The coordinate permutation `k ↦ m k` sends `e j` to `e (j m)`. -/
theorem e_perm (j m : ℕ) (k : Fin 5) :
    e ζ j ⟨(m * k) % 5, Nat.mod_lt _ (by norm_num)⟩ = e ζ (j * m) k := by
  have h5 := zeta_pow_five hζ
  simp only [e]
  have key : ∀ n : ℕ, ζ ^ n = ζ ^ (n % 5) := fun n => by
    conv_lhs => rw [← Nat.div_add_mod n 5, pow_add, pow_mul, h5, one_pow, one_mul]
  rw [key (j * ((m * k) % 5)), key (j * m * k)]
  congr 1
  rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod, mul_assoc]

omit hζ in
/-- The four lines, as index pairs in `ZMod 5`. -/
def lines : List (ZMod 5 × ZMod 5) := [(1, 2), (3, 4), (1, 3), (2, 4)]

omit hζ in
/-- Ruling class of a line: `true` for `{1,2},{3,4}`, `false` for `{1,3},{2,4}`. -/
def ruling (l : ZMod 5 × ZMod 5) : Bool := decide (l.1 + l.2 = 3 ∨ l.1 + l.2 = 2)

omit hζ in
/-- Lines in the same ruling are disjoint, lines in different rulings share one index. -/
theorem ruling_incidence : ∀ l ∈ lines, ∀ l' ∈ lines, l ≠ l' →
    (ruling l = ruling l' ↔
      (l.1 ≠ l'.1 ∧ l.1 ≠ l'.2 ∧ l.2 ≠ l'.1 ∧ l.2 ≠ l'.2)) := by decide

omit hζ in
/-- Multiplying indices by a square `m ∈ {1, 4}` keeps each ruling; by `m ∈ {2, 3}` swaps them. -/
theorem ruling_mul : ∀ l ∈ lines, ∀ m : ZMod 5, m ≠ 0 →
    (ruling (m * l.1, m * l.2) = ruling l ↔ (m = 1 ∨ m = 4)) := by decide

omit hζ in
/-- `k ↦ 2k` on five points, as a permutation of `Fin 5` (inverse `k ↦ 3k`). -/
def timesTwo : Equiv.Perm (Fin 5) where
  toFun k := ⟨(2 * k) % 5, Nat.mod_lt _ (by norm_num)⟩
  invFun k := ⟨(3 * k) % 5, Nat.mod_lt _ (by norm_num)⟩
  left_inv := by decide
  right_inv := by decide

omit hζ in
/-- `k ↦ 2k` is the 4-cycle `(1 2 4 3)`, an odd permutation. -/
theorem perm_two_odd : Equiv.Perm.sign timesTwo = -1 := by decide

end Rulings

/-! ## S3: the `√5` chart inside `ℤ[q]/Φ₁₀` -/

section Golden

variable {R : Type*} [CommRing R] {q : R} (hq : q ^ 4 - q ^ 3 + q ^ 2 - q + 1 = 0)
include hq

/-- `r = [2]_q − [2]_{q³}` with `q⁻¹ = q⁹`. -/
def r (q : R) : R := q + q ^ 9 - q ^ 3 - q ^ 7

theorem r_sq : r q * r q = 5 := by
  simp only [r]
  linear_combination ((-5) * q^0 + (-5) * q^1 + (1) * q^2 + (1) * q^3 + (-2) * q^4 + (3) * q^5 + (6) * q^6 + (-3) * q^8 + (1) * q^10 + (-2) * q^11 + (-2) * q^12 + (1) * q^13 + (1) * q^14) * hq

theorem chart5_hom (p p' : R × R) :
    (mul 5 p p').2 + (mul 5 p p').1 * r q = (p.2 + p.1 * r q) * (p'.2 + p'.1 * r q) := by
  have h := r_sq hq
  simp only [mul]
  linear_combination (-(p.1 * p'.1)) * h

theorem r_galois : r (q ^ 3) = - r q := by
  simp only [r]
  linear_combination ((1) * q^1 + (1) * q^2 + (-1) * q^6 + (-2) * q^7 + (-1) * q^8 + (1) * q^11 + (2) * q^12 + (1) * q^13 + (-1) * q^16 + (-2) * q^17 + (-1) * q^18 + (1) * q^22 + (1) * q^23) * hq

theorem zeta_of_q : 1 + q ^ 2 + (q ^ 2) ^ 2 + (q ^ 2) ^ 3 + (q ^ 2) ^ 4 = 0 := by
  linear_combination (1 + q + q ^ 2 + q ^ 3 + q ^ 4) * hq

end Golden

/-! ## S4: genus by counting -/

theorem hilb_bidegree (n d : ℤ) :
    (n + 1) ^ 2 - (n + 1 - d) ^ 2 = 2 * d * n + 1 - (d - 1) ^ 2 := by ring

theorem genus_three_three : ((3 : ℤ) - 1) ^ 2 = 4 := by norm_num

theorem hilb_ci23 (n : ℕ) :
    ((n + 5).choose 3 : ℤ) - (n + 3).choose 3 - (n + 2).choose 3 + n.choose 3 = 6 * (n + 2) - 3 := by
  have c : ∀ m : ℕ, (6 : ℤ) * (m.choose 3) = m * (m - 1) * (m - 2) := by
    intro m
    have := Nat.descFactorial_eq_factorial_mul_choose m 3
    rw [show Nat.factorial 3 = 6 by rfl] at this
    have hd : ((m.descFactorial 3 : ℕ) : ℤ) = m * (m - 1) * (m - 2) := by
      rcases m with _ | _ | _ | m
      · simp
      · simp [Nat.descFactorial]
      · simp [Nat.descFactorial]
      · simp [Nat.descFactorial_succ]; ring
    rw [← hd, this]; push_cast; ring
  have h6 : (6 : ℤ) * (((n + 5).choose 3 : ℤ) - (n + 3).choose 3 - (n + 2).choose 3 + n.choose 3)
      = 6 * (6 * (n + 2) - 3) := by
    rw [mul_add, mul_sub, mul_sub, c, c, c, c]; push_cast; ring
  linarith

/-! ## S5: categorical `q` against categorical `i`, with `J² = ε` -/

section Semidirect

open QOU.BraidsAndKnots.HeckeQuantumInvolution

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

theorem K_sq_eps {h ε : R} {s₀ J : A} (hs : s₀ * s₀ = h • s₀ + 1)
    (hJ₀ : J * s₀ = theta h s₀ * J) (hJJ : J * J = ε • 1) :
    (s₀ * J) * (s₀ * J) = (-ε) • 1 := by
  rw [K_sq hs hJ₀, hJJ, neg_smul]

/-- `ε = 1`: the dicyclic relations `K⁴ = 1`, `K² = −1` central, `K c = c² K`. -/
theorem dicyclic_relations {h : R} {s₀ s₁ J : A} (p : HeckePair h s₀ s₁)
    (hJ₀ : J * s₀ = theta h s₀ * J) (hJ₁ : J * s₁ = theta h s₁ * J)
    (hJJ : J * J = 1) (hc : (s₀ * s₁) * (s₀ * s₁) * (s₀ * s₁) = 1) :
    (s₀ * J) * (s₀ * J) = -1 ∧
    ((s₀ * J) * (s₀ * J)) * ((s₀ * J) * (s₀ * J)) = 1 ∧
    (s₀ * J) * (s₀ * s₁) = ((s₀ * s₁) * (s₀ * s₁)) * (s₀ * J) := by
  have hK : (s₀ * J) * (s₀ * J) = -1 := by rw [K_sq p.quad₀ hJ₀, hJJ]
  refine ⟨hK, by rw [hK]; simp, ?_⟩
  have hinv : (s₁ - h • 1) * (s₀ - h • 1) = (s₀ * s₁) * (s₀ * s₁) := by
    have h1 : ((s₁ - h • 1) * (s₀ - h • 1)) * (s₀ * s₁) = 1 := by
      calc ((s₁ - h • 1) * (s₀ - h • 1)) * (s₀ * s₁)
          = (s₁ - h • 1) * (((s₀ - h • 1) * s₀) * s₁) := by simp only [mul_assoc]
        _ = 1 := by rw [sub_mul_self p.quad₀, one_mul, sub_mul_self p.quad₁]
    calc (s₁ - h • 1) * (s₀ - h • 1)
        = ((s₁ - h • 1) * (s₀ - h • 1)) * ((s₀ * s₁) * (s₀ * s₁) * (s₀ * s₁)) := by
          rw [hc, mul_one]
      _ = (((s₁ - h • 1) * (s₀ - h • 1)) * (s₀ * s₁)) * ((s₀ * s₁) * (s₀ * s₁)) := by
          simp only [mul_assoc]
      _ = (s₀ * s₁) * (s₀ * s₁) := by rw [h1, one_mul]
  rw [swap_conj p hJ₀ hJ₁, hinv]

end Semidirect

/-! ## S6: the two tori of the arctan tower -/

section Param

variable {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1)
include hq

/-- The parameter point `(h, [2]) = (q − q⁻¹, q + q⁻¹)`. -/
def par (q qi : R) : R × R := (q - qi, q + qi)

theorem param_norm : nrm 1 (par q qi) = 4 := by
  simp only [nrm, par]; linear_combination 4 * hq

omit hq in
theorem param_split : split 1 (par q qi) = (2 * q, 2 * qi) := by
  simp only [split, par, Prod.mk.injEq]; constructor <;> ring

omit hq in
theorem param_mul {q' qi' : R} :
    mul 1 (par q qi) (par q' qi') = (2 * (q * q' - qi * qi'), 2 * (q * q' + qi * qi')) := by
  simp only [mul, par, Prod.mk.injEq]; constructor <;> ring

end Param

/-! ## T2: a photon along one generator is a point of the split torus

`(c + a σ)(c' + a' σ) = (cc' + aa') + (ac' + a'c + h aa') σ` when `σ² = hσ + 1`: the chart law of
`R[x]/(x² − hx − 1)`. Its two characters send `σ` to the Hecke eigenvalues `q` and `−q⁻¹`. At
`h = 0` the law is the tanh law (`ε = 1`); its first-order part is `PhotonTangent`'s addition. -/

section PhotonLine

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The Hecke chart law on pairs `(a, c) = c + a σ`. -/
def hmul (h : R) (p p' : R × R) : R × R := (p.1 * p'.2 + p'.1 * p.2 + h * (p.1 * p'.1), p.2 * p'.2 + p.1 * p'.1)

theorem photon_line_mul {h : R} {σ : A} (hs : σ * σ = h • σ + 1) (p p' : R × R) :
    (p.2 • (1 : A) + p.1 • σ) * (p'.2 • (1 : A) + p'.1 • σ)
      = (hmul h p p').2 • (1 : A) + (hmul h p p').1 • σ := by
  simp only [hmul, add_mul, mul_add, smul_mul_smul_comm, one_mul, mul_one, hs, smul_add,
    add_smul, mul_smul]
  simp only [smul_smul]
  abel_nf
  module

/-- The two characters: `σ ↦ q` and `σ ↦ −q⁻¹` (`h = q − qi`, `q qi = 1`). -/
theorem photon_line_characters {q qi : R} (hq : q * qi = 1) (p p' : R × R) :
    (hmul (q - qi) p p').2 + (hmul (q - qi) p p').1 * q = (p.2 + p.1 * q) * (p'.2 + p'.1 * q) ∧
    (hmul (q - qi) p p').2 - (hmul (q - qi) p p').1 * qi = (p.2 - p.1 * qi) * (p'.2 - p'.1 * qi) := by
  simp only [hmul]
  constructor
  · linear_combination (-(p.1 * p'.1)) * hq
  · linear_combination (-(p.1 * p'.1)) * hq

/-- At `h = 0` the Hecke chart law is the tanh chart law (`ε = 1`). -/
theorem photon_line_tanh (p p' : R × R) : hmul 0 p p' = mul 1 p p' := by
  simp only [hmul, mul, Prod.mk.injEq]; constructor <;> ring

end PhotonLine

/-! ## T1: the `S₅` Coxeter complex on `S³`: 120 tetrahedra

The hyperplanes `xᵢ = xⱼ` cut `S³ = {Σx = 0, Σx² = 1}` into the Coxeter complex of `A₄`, which is the
barycentric subdivision of the boundary of the 4-simplex (cited: Abramenko–Brown, *Buildings*,
§1.5, §3.1). Its `k`-simplices are chains of `k+1` proper nonempty subsets of a 5-set. Subsets are
5-bit masks; `chains m a` counts strictly increasing chains of length `m` of proper subsets above `a`. -/

section Coxeter

/-- `a ⊊ b` on bit masks. -/
def ssub (a b : ℕ) : Bool := (a &&& b == a) && (a != b)

/-- Proper and nonempty subset of `{0,…,4}`. -/
def proper (b : ℕ) : Bool := (b != 0) && (b != 31)

/-- Strictly increasing chains of `m` proper subsets, each strictly containing `a`. -/
def chains : ℕ → ℕ → ℕ
  | 0, _ => 1
  | m + 1, a => ((List.range 32).filter (fun b => proper b && ssub a b)).foldl
      (fun acc b => acc + chains m b) 0

/-- f-vector `(30, 150, 240, 120)`: vertices, edges, triangles, tetrahedra. -/
theorem coxeter_f_vector : chains 1 0 = 30 ∧ chains 2 0 = 150 ∧ chains 3 0 = 240 ∧ chains 4 0 = 120 := by
  decide

/-- Euler characteristic `0`, as for `S³`. -/
theorem coxeter_euler : (30 : ℤ) - 150 + 240 - 120 = 0 := by norm_num

/-- One tetrahedron per element of `S₅`. -/
theorem coxeter_chambers : Fintype.card (Equiv.Perm (Fin 5)) = chains 4 0 := by
  rw [Fintype.card_perm, Fintype.card_fin]; decide

/-- The link of a simplex vertex (the singleton `{0}`, mask `1`) is the barycentric subdivision of a
tetrahedron's boundary: 14 vertices, 36 edges, 24 triangles, Euler characteristic 2 (`S²`). This is
the `S₄` (tetrahedral, `A₃`) Coxeter complex. -/
theorem coxeter_vertex_link : chains 1 1 = 14 ∧ chains 2 1 = 36 ∧ chains 3 1 = 24 ∧
    (14 : ℤ) - 36 + 24 = 2 := by
  refine ⟨by decide, by decide, by decide, by norm_num⟩

end Coxeter

/-! ## T3: tracking a photon through the quantum involution `θ : σ ↦ −σ⁻¹`

The photon is `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·V` with `V = σ₀σ₁⁻¹ = σ₀(σ₁ − h)`. Any algebra map realising
`θ` on generators sends it to `c·1 + (photon directions)`, with `c = 1 + h(φ₀ + φ₁)`: the span
`R·1 ⊕ W` is `θ`-stable, and `θ(V) = V + h(σ₀ − σ₁)`. No relation is needed beyond `θ`'s values. -/

section PhotonTheta

open QOU.BraidsAndKnots.HeckeQuantumInvolution

variable {R : Type*} [CommRing R] {A A' : Type*} [Ring A] [Algebra R A] [Ring A'] [Algebra R A']

/-- The photon with `V = σ₀(σ₁ − h)`. -/
def photonV (h : R) (s₀ s₁ : A) (φ₀ φ₁ φ₀₁ : R) : A :=
  1 + φ₀ • s₀ + φ₁ • s₁ + φ₀₁ • (s₀ * (s₁ - h • 1))

theorem theta_V (h : R) (t₀ t₁ : A') :
    theta h t₀ * (theta h t₁ - h • 1) = t₀ * (t₁ - h • 1) + h • t₀ - h • t₁ := by
  have e : theta h t₁ - h • (1 : A') = -t₁ := by unfold theta; abel
  rw [e]; unfold theta
  rw [mul_sub t₀, mul_smul_comm, mul_one, sub_mul, smul_mul_assoc, one_mul]
  simp only [mul_neg, smul_neg]
  abel

/-- **The photon is tracked through `θ`:** its image is `c·1` plus a photon direction, with
`c = 1 + h(φ₀ + φ₁)` and new weights `(−φ₀ + hφ₀₁, −φ₁ − hφ₀₁, φ₀₁)`. -/
theorem photon_theta (h : R) (f : A →ₐ[R] A') (s₀ s₁ : A) (t₀ t₁ : A')
    (h₀ : f s₀ = theta h t₀) (h₁ : f s₁ = theta h t₁) (φ₀ φ₁ φ₀₁ : R) :
    f (photonV h s₀ s₁ φ₀ φ₁ φ₀₁) =
      (1 + h * (φ₀ + φ₁)) • (1 : A') + (-φ₀ + h * φ₀₁) • t₀ + (-φ₁ - h * φ₀₁) • t₁
        + φ₀₁ • (t₀ * (t₁ - h • 1)) := by
  simp only [photonV, map_add, map_smul, map_mul, map_sub, map_one, h₀, h₁]
  rw [theta_V]
  unfold theta
  module

end PhotonTheta

/-! ## D1: the Dirac bridge as a deformation linear in `ℏ_q`

With `ℏ_q = 1 − q⁻¹`, the corpus candidate `q⁻¹D + ℏ_q ∂` is `D + ℏ_q(∂ − D)` in any module. -/

theorem dirac_bridge_linear {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (qi : R) (D d : M) : qi • D + (1 - qi) • d = D + (1 - qi) • (d - D) := by
  module

/-! ## V1: the four lines are independent (Vandermonde) -/

section Vandermonde

variable {R : Type*} [CommRing R]

/-- The `4 × 4` minor `[ζ^{jk}]`, `j, k ∈ {1,2,3,4}`, of the vectors `e₁, …, e₄`. -/
theorem minor_det (ζ : R) :
    (Matrix.of fun j k : Fin 4 => ζ ^ (((j : ℕ) + 1) * ((k : ℕ) + 1))).det =
      ζ ^ 10 * ((ζ ^ 2 - ζ) * (ζ ^ 3 - ζ) * (ζ ^ 4 - ζ) * (ζ ^ 3 - ζ ^ 2) * (ζ ^ 4 - ζ ^ 2)
        * (ζ ^ 4 - ζ ^ 3)) := by
  simp [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Fin.succAbove]
  ring

/-- Over a domain with `5 ≠ 0`, a root of `Φ₅` has `ζ^a ≠ ζ^b` for `1 ≤ a < b ≤ 4`, so the minor is
nonzero and `e₁, …, e₄` are linearly independent. -/
theorem minor_ne_zero [IsDomain R] (h5 : (5 : R) ≠ 0) {ζ : R}
    (hζ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) :
    (Matrix.of fun j k : Fin 4 => ζ ^ (((j : ℕ) + 1) * ((k : ℕ) + 1))).det ≠ 0 := by
  have h5' : ζ ^ 5 = 1 := zeta_pow_five hζ
  have hz0 : ζ ≠ 0 := by
    intro h; rw [h] at hζ; norm_num at hζ
  have hz1 : ζ ≠ 1 := by
    intro h; rw [h] at hζ; norm_num at hζ; exact h5 (by linear_combination hζ)
  have hz2 : ζ ^ 2 ≠ 1 := by
    intro h; apply hz1; linear_combination h5' - (ζ ^ 2 + 1) * ζ * h
  have hz3 : ζ ^ 3 ≠ 1 := by
    intro h; apply hz2; linear_combination h5' - ζ ^ 2 * h
  have d : ∀ a m : ℕ, ζ ^ m ≠ 1 → ζ ^ (a + m) - ζ ^ a ≠ 0 := by
    intro a m hm h
    have : ζ ^ a * (ζ ^ m - 1) = 0 := by rw [mul_sub, ← pow_add, mul_one]; linear_combination h
    rcases mul_eq_zero.mp this with h' | h'
    · exact pow_ne_zero a hz0 h'
    · exact hm (sub_eq_zero.mp h')
  rw [minor_det]
  refine mul_ne_zero (pow_ne_zero _ hz0) ?_
  have p1 : ζ ^ 1 ≠ 1 := by simpa using hz1
  refine mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero ?_ ?_) ?_) ?_) ?_) ?_
  · simpa using d 1 1 p1
  · simpa using d 1 2 hz2
  · simpa using d 1 3 hz3
  · simpa using d 2 1 p1
  · simpa using d 2 2 hz2
  · simpa using d 3 1 p1

end Vandermonde

/-! ## C1: the discriminant of Bring's quadric is `5` up to squares (Clifford algebra)

In `Σx = 0` the vectors `u₁ = e₀ − e₁`, `u₂ = e₀ + e₁ − 2e₂`, `u₃ = e₀ + e₁ + e₂ − 3e₃`,
`u₄ = e₀ + ⋯ + e₃ − 4e₄` are pairwise orthogonal for `Σx²`, with `Q(uᵢ) = 2, 6, 12, 20`. In the
Clifford algebra, `z = u₁u₂u₃u₄` satisfies `z² = 2·6·12·20 = 5·24²` and anticommutes with each `uᵢ`,
so it commutes with the even part: the centre of the even Clifford algebra contains `R[z]` with
`(z/24)² = 5`. (That this centre's quadratic algebra is the field of definition of the two rulings
is cited: Knus, IV.) -/

section Clifford

/-- Four pairwise anticommuting elements with central squares: `(abcd)² = αβγδ`. -/
theorem sq_of_anticomm {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {a b c d : A}
    {α β γ δ : R} (ha : a * a = algebraMap R A α) (hb : b * b = algebraMap R A β)
    (hc : c * c = algebraMap R A γ) (hd : d * d = algebraMap R A δ)
    (hab : b * a = -(a * b)) (hac : c * a = -(a * c)) (had : d * a = -(a * d))
    (hbc : c * b = -(b * c)) (hbd : d * b = -(b * d)) (hcd : d * c = -(c * d)) :
    (a * b * c * d) * (a * b * c * d) = algebraMap R A (α * β * γ * δ) := by
  have s : ∀ {x y : A}, y * x = -(x * y) → ∀ X : A, y * (x * X) = -(x * (y * X)) := by
    intro x y hxy X; rw [← mul_assoc, hxy, neg_mul, mul_assoc]
  have q : ∀ {x : A} {ξ : R}, x * x = algebraMap R A ξ → ∀ X : A, x * (x * X) = ξ • X := by
    intro x ξ hx X; rw [← mul_assoc, hx, Algebra.smul_def]
  simp only [mul_assoc]
  rw [s had]; (try simp only [mul_neg, smul_neg, neg_neg])
  rw [s hac]; (try simp only [mul_neg, smul_neg, neg_neg])
  rw [s hab]; (try simp only [mul_neg, smul_neg, neg_neg])
  rw [q ha]; (try simp only [mul_neg, smul_neg, neg_neg])
  rw [s hbd]; (try simp only [mul_neg, smul_neg, neg_neg])
  rw [s hbc]; (try simp only [mul_neg, smul_neg, neg_neg])
  rw [q hb]; (try simp only [mul_neg, smul_neg, neg_neg])
  rw [s hcd]; (try simp only [mul_neg, smul_neg, neg_neg])
  rw [q hc, hd]
  simp only [Algebra.smul_def, map_mul, mul_assoc]

variable {R : Type*} [CommRing R]

/-- The quadratic form `Σ xᵢ²` on `R⁵`. -/
def Q5 : QuadraticForm R (Fin 5 → R) := QuadraticMap.weightedSumSquares R (fun _ : Fin 5 => (1 : R))

def u1 : Fin 5 → R := ![1, -1, 0, 0, 0]
def u2 : Fin 5 → R := ![1, 1, -2, 0, 0]
def u3 : Fin 5 → R := ![1, 1, 1, -3, 0]
def u4 : Fin 5 → R := ![1, 1, 1, 1, -4]

theorem u_mem_W : (∑ i, (u1 : Fin 5 → R) i = 0) ∧ (∑ i, (u2 : Fin 5 → R) i = 0) ∧
    (∑ i, (u3 : Fin 5 → R) i = 0) ∧ (∑ i, (u4 : Fin 5 → R) i = 0) := by
  simp [u1, u2, u3, u4, Fin.sum_univ_five]; norm_num

private theorem Q5_apply (v : Fin 5 → R) : (Q5 : QuadraticForm R _) v = ∑ i, v i * v i := by
  simp [Q5, QuadraticMap.weightedSumSquares_apply]

private theorem ortho_iff (a b : Fin 5 → R) :
    (Q5 : QuadraticForm R _).IsOrtho a b ↔ (Q5 : QuadraticForm R _) (a + b) = Q5 a + Q5 b :=
  Iff.rfl

theorem u_sq : (Q5 : QuadraticForm R _) u1 = 2 ∧ (Q5 : QuadraticForm R _) u2 = 6 ∧
    (Q5 : QuadraticForm R _) u3 = 12 ∧ (Q5 : QuadraticForm R _) u4 = 20 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [Q5_apply, u1, u2, u3, u4, Fin.sum_univ_five] <;> norm_num

theorem u_ortho : (Q5 : QuadraticForm R _).IsOrtho u1 u2 ∧ (Q5 : QuadraticForm R _).IsOrtho u1 u3 ∧
    (Q5 : QuadraticForm R _).IsOrtho u1 u4 ∧ (Q5 : QuadraticForm R _).IsOrtho u2 u3 ∧
    (Q5 : QuadraticForm R _).IsOrtho u2 u4 ∧ (Q5 : QuadraticForm R _).IsOrtho u3 u4 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [ortho_iff, Q5_apply, u1, u2, u3, u4, Fin.sum_univ_five] <;> norm_num

/-- `z = ι u₁ ι u₂ ι u₃ ι u₄` in the Clifford algebra of `Σx²`. -/
noncomputable def zC (R : Type*) [CommRing R] : CliffordAlgebra (Q5 (R := R)) :=
  CliffordAlgebra.ι (Q5 (R := R)) (u1 (R := R)) * CliffordAlgebra.ι (Q5 (R := R)) (u2 (R := R)) *
    CliffordAlgebra.ι (Q5 (R := R)) (u3 (R := R)) * CliffordAlgebra.ι (Q5 (R := R)) (u4 (R := R))

open CliffordAlgebra in
/-- **`z² = 5·24²`**. -/
theorem clifford_z_sq : zC R * zC R = algebraMap R (CliffordAlgebra (Q5 (R := R))) (5 * 24 ^ 2) := by
  obtain ⟨s1, s2, s3, s4⟩ := u_sq (R := R)
  obtain ⟨o12, o13, o14, o23, o24, o34⟩ := u_ortho (R := R)
  have e := sq_of_anticomm (R := R) (A := CliffordAlgebra (Q5 (R := R)))
    (ι_sq_scalar (Q5 (R := R)) (u1 (R := R))) (ι_sq_scalar (Q5 (R := R)) (u2 (R := R)))
    (ι_sq_scalar (Q5 (R := R)) (u3 (R := R))) (ι_sq_scalar (Q5 (R := R)) (u4 (R := R)))
    (ι_mul_ι_comm_of_isOrtho o12.symm) (ι_mul_ι_comm_of_isOrtho o13.symm)
    (ι_mul_ι_comm_of_isOrtho o14.symm) (ι_mul_ι_comm_of_isOrtho o23.symm)
    (ι_mul_ι_comm_of_isOrtho o24.symm) (ι_mul_ι_comm_of_isOrtho o34.symm)
  rw [s1, s2, s3, s4] at e
  unfold zC; rw [e]; norm_num

end Clifford

/-! ## SM: Bring's curve `{p₁ = p₂ = p₃ = 0} ⊂ ℙ⁴` is smooth (Jacobian criterion)

The Jacobian rows of `(p₁, p₂, p₃)` at `x` are `(1)ᵢ, (2xᵢ)ᵢ, (3xᵢ²)ᵢ`. Its `3 × 3` minor on columns
`i, j, k` is `6(xⱼ − xᵢ)(xₖ − xᵢ)(xₖ − xⱼ)` (`jacobian_minor`). Over a domain of characteristic `0` (ring-first: no field),
if all these minors vanish at a point with `p₁ = p₂ = 0`, the point is `0`
(`bring_jacobian_full_rank`): no point of `ℙ⁴` on the curve has Jacobian rank below 3, so the curve
is a smooth complete intersection (the Jacobian criterion itself is cited: Hartshorne I.5). Only
`p₁` and `p₂` are used: the quadric surface is already smooth along the whole curve. -/

section Smooth

theorem jacobian_minor {R : Type*} [CommRing R] (xi xj xk : R) :
    (Matrix.of ![![1, 1, 1], ![2 * xi, 2 * xj, 2 * xk], ![3 * xi ^ 2, 3 * xj ^ 2, 3 * xk ^ 2]]).det
      = 6 * ((xj - xi) * (xk - xi) * (xk - xj)) := by
  simp [Matrix.det_fin_three]; ring

variable {K : Type*} [CommRing K] [IsDomain K] [CharZero K]

private theorem two_valued_zero (x : Fin 5 → K) (b : K)
    (h1 : x 0 + x 1 + x 2 + x 3 + x 4 = 0)
    (hx : ∀ i, x i = 0 ∨ x i = b) : ∀ i, x i = 0 := by
  rcases hx 0 with h0 | h0 <;> rcases hx 1 with h1' | h1' <;> rcases hx 2 with h2 | h2 <;>
    rcases hx 3 with h3 | h3 <;> rcases hx 4 with h4 | h4 <;>
    · rw [h0, h1', h2, h3, h4] at h1
      ring_nf at h1
      (try simp only [mul_eq_zero, OfNat.ofNat_ne_zero, false_or, or_false] at h1)
      intro i; fin_cases i <;> simp_all

theorem bring_jacobian_full_rank (x : Fin 5 → K) (hp1 : ∑ i, x i = 0) (hp2 : ∑ i, x i ^ 2 = 0)
    (hmin : ∀ i j k : Fin 5, (x j - x i) * (x k - x i) * (x k - x j) = 0) : x = 0 := by
  rw [Fin.sum_univ_five] at hp1 hp2
  by_cases hall : ∀ i, x i = x 0
  · have h5 : (5 : K) * x 0 = 0 := by
      have := hp1; rw [hall 1, hall 2, hall 3, hall 4] at this; linear_combination this
    have hx0 : x 0 = 0 := by simpa using h5
    funext i; rw [hall i, hx0]; rfl
  · push_neg at hall
    obtain ⟨j, hj⟩ := hall
    set a := x 0 with ha
    set b := x j with hb
    have hab : b - a ≠ 0 := sub_ne_zero.mpr hj
    have two : ∀ i, (x i - a) * (x i - b) = 0 := by
      intro i
      have := hmin 0 j i
      have e : (x j - x 0) * (x i - x 0) * (x i - x j) = (b - a) * ((x i - a) * (x i - b)) := by
        rw [← ha, ← hb]; ring
      rw [e] at this
      exact (mul_eq_zero.mp this).resolve_left hab
    have hsum : (5 : K) * (a * b) = 0 := by
      have t0 := two 0; have t1 := two 1; have t2 := two 2; have t3 := two 3; have t4 := two 4
      linear_combination t0 + t1 + t2 + t3 + t4 - hp2 + (a + b) * hp1
    have hab0 : a * b = 0 := by simpa using hsum
    have mem : ∀ i, x i = a ∨ x i = b := fun i => by
      rcases mul_eq_zero.mp (two i) with h | h
      · exact Or.inl (sub_eq_zero.mp h)
      · exact Or.inr (sub_eq_zero.mp h)
    rcases mul_eq_zero.mp hab0 with h0 | h0
    · have := two_valued_zero x b hp1 (fun i => by rw [← h0]; exact mem i)
      funext i; exact this i
    · have := two_valued_zero x a hp1 (fun i => by rw [← h0]; exact (mem i).symm)
      funext i; exact this i

end Smooth

/-! ## C2: `z` is central in the even part

Four pairwise anticommuting elements: `z = abcd` anticommutes with each of them
(`anticomm_z`), hence commutes with every product of two (`z_comm_pair`). With `C1` this puts
`R[z]`, `z² = 5·24²`, in the centre of the even Clifford algebra generated by `u₁, …, u₄`. -/

section Centre

variable {A : Type*} [Ring A] {a b c d : A}

private theorem sw {x y : A} (hxy : y * x = -(x * y)) (X : A) : y * (x * X) = -(x * (y * X)) := by
  rw [← mul_assoc, hxy, neg_mul, mul_assoc]

theorem anticomm_z
    (hab : b * a = -(a * b)) (hac : c * a = -(a * c)) (had : d * a = -(a * d))
    (hbc : c * b = -(b * c)) (hbd : d * b = -(b * d)) (hcd : d * c = -(c * d)) :
    (a * b * c * d) * a = -(a * (a * b * c * d)) ∧ (a * b * c * d) * b = -(b * (a * b * c * d)) ∧
    (a * b * c * d) * c = -(c * (a * b * c * d)) ∧ (a * b * c * d) * d = -(d * (a * b * c * d)) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp only [mul_assoc, sw hab, sw hac, sw had, sw hbc, sw hbd, sw hcd, hab, hac, had, hbc, hbd,
      hcd, mul_neg, neg_mul, neg_neg]

/-- An element anticommuting with `x` and with `y` commutes with `x y`. -/
theorem z_comm_pair {z x y : A} (hx : z * x = -(x * z)) (hy : z * y = -(y * z)) :
    z * (x * y) = (x * y) * z := by
  rw [← mul_assoc, hx, neg_mul, mul_assoc, hy, mul_neg, neg_neg, mul_assoc]

end Centre

/-! ## C3: the two rulings are the `±24√5` eigenspaces of `z`

Abstractly (`Anti4`): four pairwise anticommuting elements with scalar squares. `star`: `z = abcd`
sends each `xy` to `± (squares) · (complement)`. `mul_vec`: the product of two vectors is its scalar
part plus its bivector (Plücker coordinates). Concretely, for `ζ` a root of `Φ₅` and `Vⱼ` the
Clifford image of `240 eⱼ` (`vec4_cv_eq`), `z(V₁V₂) = −24√5·V₁V₂` and `z(V₁V₃) = +24√5·V₁V₃`
(`ruling_eigen_12`, `ruling_eigen_13`), with `√5 = 1 + 2(ζ + ζ⁴)`. So `z` separates the two ruling
classes of S2 by the sign of `√5`: the Galois swap `√5 ↦ −√5` is the ruling swap, with no cited
input. -/

section Ruling

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- Four pairwise anticommuting elements with scalar squares. -/
structure Anti4 (a b c d : A) (α β γ δ : R) : Prop where
  ha : a * a = α • (1 : A)
  hb : b * b = β • (1 : A)
  hc : c * c = γ • (1 : A)
  hd : d * d = δ • (1 : A)
  hab : b * a = -(a * b)
  hac : c * a = -(a * c)
  had : d * a = -(a * d)
  hbc : c * b = -(b * c)
  hbd : d * b = -(b * d)
  hcd : d * c = -(c * d)

variable {a b c d : A} {α β γ δ : R}

private theorem sq' {x : A} {ξ : R} (hx : x * x = ξ • (1 : A)) (X : A) : x * (x * X) = ξ • X := by
  rw [← mul_assoc, hx, smul_mul_assoc, one_mul]

theorem Anti4.star (h : Anti4 a b c d α β γ δ) :
    (a * b * c * d) * (a * b) = (-(α * β)) • (c * d) ∧
    (a * b * c * d) * (a * c) = (α * γ) • (b * d) ∧
    (a * b * c * d) * (a * d) = (-(α * δ)) • (b * c) ∧
    (a * b * c * d) * (b * c) = (-(β * γ)) • (a * d) ∧
    (a * b * c * d) * (b * d) = (β * δ) • (a * c) ∧
    (a * b * c * d) * (c * d) = (-(γ * δ)) • (a * b) := by
  obtain ⟨ha, hb, hc, hd, hab, hac, had, hbc, hbd, hcd⟩ := h
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp only [mul_assoc, sw hab, sw hac, sw had, sw hbc, sw hbd, sw hcd, hab, hac, had, hbc, hbd,
      hcd, sq' ha, sq' hb, sq' hc, sq' hd, ha, hb, hc, hd, mul_neg, neg_mul, neg_neg,
      mul_smul_comm, smul_mul_assoc, one_mul, mul_one, smul_neg] <;>
    module

/-- A vector `v₀a + v₁b + v₂c + v₃d`. -/
def vec4 (v : Fin 4 → R) (a b c d : A) : A := v 0 • a + v 1 • b + v 2 • c + v 3 • d

theorem Anti4.mul_vec (h : Anti4 a b c d α β γ δ) (v w : Fin 4 → R) :
    vec4 v a b c d * vec4 w a b c d =
      (v 0 * w 0 * α + v 1 * w 1 * β + v 2 * w 2 * γ + v 3 * w 3 * δ) • (1 : A) +
      ((v 0 * w 1 - v 1 * w 0) • (a * b) + (v 0 * w 2 - v 2 * w 0) • (a * c)
        + (v 0 * w 3 - v 3 * w 0) • (a * d) + (v 1 * w 2 - v 2 * w 1) • (b * c)
        + (v 1 * w 3 - v 3 * w 1) • (b * d) + (v 2 * w 3 - v 3 * w 2) • (c * d)) := by
  obtain ⟨ha, hb, hc, hd, hab, hac, had, hbc, hbd, hcd⟩ := h
  simp only [vec4, add_mul, mul_add, smul_mul_smul_comm, ha, hb, hc, hd, hab, hac, had, hbc, hbd,
    hcd, smul_neg]
  module

end Ruling

section RulingConcrete

variable {R : Type*} [CommRing R]

open CliffordAlgebra

theorem cliff_anti4 :
    Anti4 (ι (Q5 (R := R)) (u1 (R := R))) (ι (Q5 (R := R)) (u2 (R := R)))
      (ι (Q5 (R := R)) (u3 (R := R))) (ι (Q5 (R := R)) (u4 (R := R))) (2 : R) 6 12 20 := by
  obtain ⟨s1, s2, s3, s4⟩ := u_sq (R := R)
  obtain ⟨o12, o13, o14, o23, o24, o34⟩ := u_ortho (R := R)
  refine ⟨?_, ?_, ?_, ?_, ι_mul_ι_comm_of_isOrtho o12.symm, ι_mul_ι_comm_of_isOrtho o13.symm,
    ι_mul_ι_comm_of_isOrtho o14.symm, ι_mul_ι_comm_of_isOrtho o23.symm,
    ι_mul_ι_comm_of_isOrtho o24.symm, ι_mul_ι_comm_of_isOrtho o34.symm⟩ <;>
    rw [ι_sq_scalar, Algebra.algebraMap_eq_smul_one] <;> simp [s1, s2, s3, s4]

/-- Clifford coordinates of `240 eⱼ` in the basis `u₁, …, u₄`: `(120, 40, 20, 12)·⟨eⱼ, uᵢ⟩`. -/
def cv1 (ζ : R) : Fin 4 → R := ![((120) * ζ^0 + (-120) * ζ^1), ((40) * ζ^0 + (40) * ζ^1 + (-80) * ζ^2), ((20) * ζ^0 + (20) * ζ^1 + (20) * ζ^2 + (-60) * ζ^3), ((12) * ζ^0 + (12) * ζ^1 + (12) * ζ^2 + (12) * ζ^3 + (-48) * ζ^4)]
def cv2 (ζ : R) : Fin 4 → R := ![((120) * ζ^0 + (-120) * ζ^2), ((40) * ζ^0 + (40) * ζ^2 + (-80) * ζ^4), ((20) * ζ^0 + (20) * ζ^2 + (20) * ζ^4 + (-60) * ζ^6), ((12) * ζ^0 + (12) * ζ^2 + (12) * ζ^4 + (12) * ζ^6 + (-48) * ζ^8)]
def cv3 (ζ : R) : Fin 4 → R := ![((120) * ζ^0 + (-120) * ζ^3), ((40) * ζ^0 + (40) * ζ^3 + (-80) * ζ^6), ((20) * ζ^0 + (20) * ζ^3 + (20) * ζ^6 + (-60) * ζ^9), ((12) * ζ^0 + (12) * ζ^3 + (12) * ζ^6 + (12) * ζ^9 + (-48) * ζ^12)]

variable {ζ : R} (hζ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0)
include hζ

local notation "a" => ι (Q5 (R := R)) (u1 (R := R))
local notation "b" => ι (Q5 (R := R)) (u2 (R := R))
local notation "c" => ι (Q5 (R := R)) (u3 (R := R))
local notation "d" => ι (Q5 (R := R)) (u4 (R := R))

omit hζ in
theorem zC_eq : zC R = a * b * c * d := rfl


/-- **The line `span(e1, e2)` lies in the ruling where `z` acts by `−24√5`**
(`√5 = 1 + 2(ζ + ζ⁴)`): `z · (V1 V2) = −24√5 · (V1 V2)`, `Vⱼ` the Clifford image of `240 eⱼ`. -/
theorem ruling_eigen_12 :
    zC R * (vec4 (cv1 ζ) a b c d * vec4 (cv2 ζ) a b c d)
      = (-24 * (1 + 2 * ζ + 2 * ζ ^ 4)) • (vec4 (cv1 ζ) a b c d * vec4 (cv2 ζ) a b c d) := by
  have hsc : cv1 ζ 0 * cv2 ζ 0 * 2 + cv1 ζ 1 * cv2 ζ 1 * 6 + cv1 ζ 2 * cv2 ζ 2 * 12
      + cv1 ζ 3 * cv2 ζ 3 * 20 = 0 := by
    simp only [cv1, cv2, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    linear_combination ((46080) * ζ^0 + (-57600) * ζ^1 + (-11520) * ζ^2 + (57600) * ζ^3 + (-69120) * ζ^4 + (57600) * ζ^5 + (-11520) * ζ^6 + (-57600) * ζ^7 + (46080) * ζ^8) * hζ
  have r0 : (-24 * (1 + 2 * ζ + 2 * ζ ^ 4)) * (cv1 ζ 2 * cv2 ζ 3 - cv1 ζ 3 * cv2 ζ 2) = -(2 * 6) * (cv1 ζ 0 * cv2 ζ 1 - cv1 ζ 1 * cv2 ζ 0) := by
    simp only [cv1, cv2, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    linear_combination ((-115200) * ζ^1 + (345600) * ζ^2 + (-207360) * ζ^3 + (-230400) * ζ^4 + (299520) * ζ^5 + (-207360) * ζ^6 + (299520) * ζ^7 + (-230400) * ζ^8 + (-138240) * ζ^9 + (322560) * ζ^10 + (-138240) * ζ^11) * hζ
  have r1 : (-24 * (1 + 2 * ζ + 2 * ζ ^ 4)) * (cv1 ζ 1 * cv2 ζ 3 - cv1 ζ 3 * cv2 ζ 1) = (2 * 12) * (cv1 ζ 0 * cv2 ζ 2 - cv1 ζ 2 * cv2 ζ 0) := by
    simp only [cv1, cv2, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    linear_combination ((115200) * ζ^1 + (-138240) * ζ^2 + (-69120) * ζ^3 + (-46080) * ζ^4 + (253440) * ζ^5 + (138240) * ζ^6 + (-576000) * ζ^7 + (230400) * ζ^8 + (276480) * ζ^9 + (-184320) * ζ^10) * hζ
  have r2 : (-24 * (1 + 2 * ζ + 2 * ζ ^ 4)) * (cv1 ζ 1 * cv2 ζ 2 - cv1 ζ 2 * cv2 ζ 1) = -(2 * 20) * (cv1 ζ 0 * cv2 ζ 3 - cv1 ζ 3 * cv2 ζ 0) := by
    simp only [cv1, cv2, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    linear_combination ((-115200) * ζ^1 + (230400) * ζ^2 + (-115200) * ζ^3 + (230400) * ζ^4 + (-345600) * ζ^5 + (-230400) * ζ^6 + (576000) * ζ^7 + (-230400) * ζ^8) * hζ
  have r3 : (-24 * (1 + 2 * ζ + 2 * ζ ^ 4)) * (cv1 ζ 0 * cv2 ζ 3 - cv1 ζ 3 * cv2 ζ 0) = -(6 * 12) * (cv1 ζ 1 * cv2 ζ 2 - cv1 ζ 2 * cv2 ζ 1) := by
    simp only [cv1, cv2, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    linear_combination ((69120) * ζ^1 + (-138240) * ζ^2 + (207360) * ζ^3 + (-276480) * ζ^4 + (207360) * ζ^5 + (-138240) * ζ^6 + (-207360) * ζ^7 + (552960) * ζ^8 + (-276480) * ζ^9) * hζ
  have r4 : (-24 * (1 + 2 * ζ + 2 * ζ ^ 4)) * (cv1 ζ 0 * cv2 ζ 2 - cv1 ζ 2 * cv2 ζ 0) = (6 * 20) * (cv1 ζ 1 * cv2 ζ 3 - cv1 ζ 3 * cv2 ζ 1) := by
    simp only [cv1, cv2, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    linear_combination ((115200) * ζ^1 + (230400) * ζ^2 + (-576000) * ζ^3 + (-460800) * ζ^4 + (806400) * ζ^5 + (230400) * ζ^6 + (-345600) * ζ^7) * hζ
  have r5 : (-24 * (1 + 2 * ζ + 2 * ζ ^ 4)) * (cv1 ζ 0 * cv2 ζ 1 - cv1 ζ 1 * cv2 ζ 0) = -(12 * 20) * (cv1 ζ 2 * cv2 ζ 3 - cv1 ζ 3 * cv2 ζ 2) := by
    simp only [cv1, cv2, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    linear_combination ((230400) * ζ^1 + (-230400) * ζ^2 + (-1152000) * ζ^3 + (1843200) * ζ^4 + (230400) * ζ^5 + (-1612800) * ζ^6 + (691200) * ζ^7) * hζ
  obtain ⟨s1, s2, s3, s4, s5, s6⟩ := (cliff_anti4 (R := R)).star
  rw [zC_eq, (cliff_anti4 (R := R)).mul_vec, hsc, zero_smul, zero_add]
  simp only [mul_add, mul_smul_comm, s1, s2, s3, s4, s5, s6]
  linear_combination (norm := module) -(r0 • (c * d)) - r1 • (b * d) - r2 • (b * c) - r3 • (a * d) - r4 • (a * c) - r5 • (a * b)

/-- **The line `span(e1, e3)` lies in the ruling where `z` acts by `+24√5`**
(`√5 = 1 + 2(ζ + ζ⁴)`): `z · (V1 V3) = 24√5 · (V1 V3)`, `Vⱼ` the Clifford image of `240 eⱼ`. -/
theorem ruling_eigen_13 :
    zC R * (vec4 (cv1 ζ) a b c d * vec4 (cv3 ζ) a b c d)
      = (24 * (1 + 2 * ζ + 2 * ζ ^ 4)) • (vec4 (cv1 ζ) a b c d * vec4 (cv3 ζ) a b c d) := by
  have hsc : cv1 ζ 0 * cv3 ζ 0 * 2 + cv1 ζ 1 * cv3 ζ 1 * 6 + cv1 ζ 2 * cv3 ζ 2 * 12
      + cv1 ζ 3 * cv3 ζ 3 * 20 = 0 := by
    simp only [cv1, cv3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    linear_combination ((46080) * ζ^0 + (-57600) * ζ^1 + (-11520) * ζ^3 + (57600) * ζ^4 + (-69120) * ζ^6 + (57600) * ζ^8 + (-11520) * ζ^9 + (-57600) * ζ^11 + (46080) * ζ^12) * hζ
  have r0 : (24 * (1 + 2 * ζ + 2 * ζ ^ 4)) * (cv1 ζ 2 * cv3 ζ 3 - cv1 ζ 3 * cv3 ζ 2) = -(2 * 6) * (cv1 ζ 0 * cv3 ζ 1 - cv1 ζ 1 * cv3 ζ 0) := by
    simp only [cv1, cv3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    linear_combination ((-115200) * ζ^1 + (230400) * ζ^2 + (-23040) * ζ^3 + (-115200) * ζ^4 + (-46080) * ζ^5 + (-184320) * ζ^6 + (414720) * ζ^7 + (23040) * ζ^8 + (-207360) * ζ^9 + (-46080) * ζ^10 + (-23040) * ζ^11 + (276480) * ζ^12 + (-138240) * ζ^13 + (-184320) * ζ^14 + (138240) * ζ^15) * hζ
  have r1 : (24 * (1 + 2 * ζ + 2 * ζ ^ 4)) * (cv1 ζ 1 * cv3 ζ 3 - cv1 ζ 3 * cv3 ζ 1) = (2 * 12) * (cv1 ζ 0 * cv3 ζ 2 - cv1 ζ 2 * cv3 ζ 0) := by
    simp only [cv1, cv3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    linear_combination ((115200) * ζ^1 + (-92160) * ζ^2 + (-391680) * ζ^3 + (391680) * ζ^4 + (-23040) * ζ^5 + (115200) * ζ^6 + (69120) * ζ^7 + (-299520) * ζ^8 + (276480) * ζ^9 + (-299520) * ζ^10 + (230400) * ζ^11 + (-276480) * ζ^13 + (184320) * ζ^14) * hζ
  have r2 : (24 * (1 + 2 * ζ + 2 * ζ ^ 4)) * (cv1 ζ 1 * cv3 ζ 2 - cv1 ζ 2 * cv3 ζ 1) = -(2 * 20) * (cv1 ζ 0 * cv3 ζ 3 - cv1 ζ 3 * cv3 ζ 0) := by
    simp only [cv1, cv3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    linear_combination ((-115200) * ζ^1 + (115200) * ζ^3 + (345600) * ζ^4 + (-345600) * ζ^5 + (-115200) * ζ^6 + (115200) * ζ^7 + (115200) * ζ^8 + (-345600) * ζ^10 + (230400) * ζ^11) * hζ
  have r3 : (24 * (1 + 2 * ζ + 2 * ζ ^ 4)) * (cv1 ζ 0 * cv3 ζ 3 - cv1 ζ 3 * cv3 ζ 0) = -(6 * 12) * (cv1 ζ 1 * cv3 ζ 2 - cv1 ζ 2 * cv3 ζ 1) := by
    simp only [cv1, cv3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    linear_combination ((-69120) * ζ^1 + (-276480) * ζ^2 + (483840) * ζ^3 + (69120) * ζ^4 + (-207360) * ζ^5 + (345600) * ζ^6 + (-483840) * ζ^7 + (207360) * ζ^8 + (-276480) * ζ^9 + (207360) * ζ^10 + (276480) * ζ^11 + (-552960) * ζ^12 + (276480) * ζ^13) * hζ
  have r4 : (24 * (1 + 2 * ζ + 2 * ζ ^ 4)) * (cv1 ζ 0 * cv3 ζ 2 - cv1 ζ 2 * cv3 ζ 0) = (6 * 20) * (cv1 ζ 1 * cv3 ζ 3 - cv1 ζ 3 * cv3 ζ 1) := by
    simp only [cv1, cv3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    linear_combination ((-115200) * ζ^1 + (345600) * ζ^3 + (115200) * ζ^4 + (-345600) * ζ^5 + (-345600) * ζ^6 + (115200) * ζ^7 + (345600) * ζ^8 + (-115200) * ζ^10) * hζ
  have r5 : (24 * (1 + 2 * ζ + 2 * ζ ^ 4)) * (cv1 ζ 0 * cv3 ζ 1 - cv1 ζ 1 * cv3 ζ 0) = -(12 * 20) * (cv1 ζ 2 * cv3 ζ 3 - cv1 ζ 3 * cv3 ζ 2) := by
    simp only [cv1, cv3, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    linear_combination ((-230400) * ζ^1 + (691200) * ζ^3 + (230400) * ζ^4 + (-1382400) * ζ^5 + (921600) * ζ^7 + (691200) * ζ^8 + (-691200) * ζ^9 + (-921600) * ζ^10 + (691200) * ζ^11) * hζ
  obtain ⟨s1, s2, s3, s4, s5, s6⟩ := (cliff_anti4 (R := R)).star
  rw [zC_eq, (cliff_anti4 (R := R)).mul_vec, hsc, zero_smul, zero_add]
  simp only [mul_add, mul_smul_comm, s1, s2, s3, s4, s5, s6]
  linear_combination (norm := module) -(r0 • (c * d)) - r1 • (b * d) - r2 • (b * c) - r3 • (a * d) - r4 • (a * c) - r5 • (a * b)

/-- `V1` is the Clifford image of `240 e1`. -/
theorem vec4_cv1_eq : ι (Q5 (R := R)) ((240 : R) • e ζ 1) = vec4 (cv1 ζ) a b c d := by
  simp only [vec4, ← map_smul, ← map_add]
  congr 1
  funext k
  fin_cases k <;> simp [e, u1, u2, u3, u4, cv1] <;> ring_nf
  · linear_combination ((48) * ζ^0) * hζ
  · linear_combination ((48) * ζ^0) * hζ
  · linear_combination ((48) * ζ^0) * hζ
  · linear_combination ((48) * ζ^0) * hζ
  · linear_combination ((48) * ζ^0) * hζ

/-- `V2` is the Clifford image of `240 e2`. -/
theorem vec4_cv2_eq : ι (Q5 (R := R)) ((240 : R) • e ζ 2) = vec4 (cv2 ζ) a b c d := by
  simp only [vec4, ← map_smul, ← map_add]
  congr 1
  funext k
  fin_cases k <;> simp [e, u1, u2, u3, u4, cv2] <;> ring_nf
  · linear_combination ((48) * ζ^0 + (-48) * ζ^1 + (48) * ζ^2 + (-48) * ζ^3 + (48) * ζ^4) * hζ
  · linear_combination ((48) * ζ^0 + (-48) * ζ^1 + (48) * ζ^2 + (-48) * ζ^3 + (48) * ζ^4) * hζ
  · linear_combination ((48) * ζ^0 + (-48) * ζ^1 + (48) * ζ^2 + (-48) * ζ^3 + (48) * ζ^4) * hζ
  · linear_combination ((48) * ζ^0 + (-48) * ζ^1 + (48) * ζ^2 + (-48) * ζ^3 + (48) * ζ^4) * hζ
  · linear_combination ((48) * ζ^0 + (-48) * ζ^1 + (48) * ζ^2 + (-48) * ζ^3 + (48) * ζ^4) * hζ

/-- `V3` is the Clifford image of `240 e3`. -/
theorem vec4_cv3_eq : ι (Q5 (R := R)) ((240 : R) • e ζ 3) = vec4 (cv3 ζ) a b c d := by
  simp only [vec4, ← map_smul, ← map_add]
  congr 1
  funext k
  fin_cases k <;> simp [e, u1, u2, u3, u4, cv3] <;> ring_nf
  · linear_combination ((48) * ζ^0 + (-48) * ζ^1 + (48) * ζ^3 + (-48) * ζ^4 + (48) * ζ^5 + (-48) * ζ^7 + (48) * ζ^8) * hζ
  · linear_combination ((48) * ζ^0 + (-48) * ζ^1 + (48) * ζ^3 + (-48) * ζ^4 + (48) * ζ^5 + (-48) * ζ^7 + (48) * ζ^8) * hζ
  · linear_combination ((48) * ζ^0 + (-48) * ζ^1 + (48) * ζ^3 + (-48) * ζ^4 + (48) * ζ^5 + (-48) * ζ^7 + (48) * ζ^8) * hζ
  · linear_combination ((48) * ζ^0 + (-48) * ζ^1 + (48) * ζ^3 + (-48) * ζ^4 + (48) * ζ^5 + (-48) * ζ^7 + (48) * ζ^8) * hζ
  · linear_combination ((48) * ζ^0 + (-48) * ζ^1 + (48) * ζ^3 + (-48) * ζ^4 + (48) * ζ^5 + (-48) * ζ^7 + (48) * ζ^8) * hζ

end RulingConcrete

end QOU.BringsSurface.TorusTwists

