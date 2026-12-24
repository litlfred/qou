import QOU.Core.AngledGluingSymplectic
import Mathlib.Data.Complex.BigOperators
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Neumann's formula: the lengths of the added geodesics

Let `L` be the logarithms of the shape parameters of a gluing of ideal tetrahedra. They add up to `πi`
in every tetrahedron and to `2πi` around every edge. The holonomies of the curves `m j`, `l j` at the
cusp `j` are `u j`, `v j`.

* `IsFilling u v lam`: either the cusp is complete, `u = v = 0`, and `lam = 0`, or it is filled:
  `p u + q v = 2πi` with coprime `p`, `q`, and `lam` is **the complex length** of the added geodesic. The
  geodesic is the class `r m + s l` with `p s − q r = 1`, so its complex length is `r u + s v`; another
  choice of `r`, `s` changes it by a multiple of `2πi`. The real part, the length, is positive.
* `IsFilling.re_mul`: `2π Re lam = Im (u v̄)` (Lemma 3.1).
* `sum_length`: the sum of the lengths, from Lemma 3.2, for any solution `η` of the equations `(∗)`.

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for
--   hyperbolic 3-manifolds*, §3, Lemmas 3.1 and 3.2, equation (3.1).
-- Ref: [neumann-zagier-1985] Neumann, Zagier, *Volumes of hyperbolic three-manifolds*, Proposition 4.3.

Archimedean step: T3 sum_length
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.AngledGluing Complex Finset

variable {n : ℕ} {G : Gluing n}

/-- **The filling of a cusp** with holonomies `u`, `v`, and the complex length of its geodesic. -/
def IsFilling (u v lam : ℂ) : Prop :=
  (u = 0 ∧ v = 0 ∧ lam = 0) ∨
    ∃ p q r s : ℤ, p * s - q * r = 1 ∧ p * u + q * v = 2 * Real.pi * I ∧ lam = r * u + s * v ∧
      0 < lam.re

/-- **Lemma 3.1.** -/
theorem IsFilling.re_mul {u v lam : ℂ} (h : IsFilling u v lam) :
    2 * Real.pi * lam.re = (u * star v).im := by
  obtain ⟨rfl, rfl, rfl⟩ | ⟨p, q, r, s, h1, h2, rfl, -⟩ := h
  · simp
  · have h1' : (p * s - q * r : ℝ) = 1 := by exact_mod_cast h1
    have h3 := congrArg Complex.re h2
    have h4 := congrArg Complex.im h2
    simp at h3 h4 ⊢
    linear_combination (-(r * u.re + s * v.re)) * h4 + (r * u.im + s * v.im) * h3 +
      (u.im * v.re - u.re * v.im) * h1'

/-- **The numbers `η` of a solution `c = (c', c'')`** (2.8). -/
def eta (c' c'' : Fin n → ℂ) (x : Fin n × Fin 3) : ℂ :=
  ![c' x.1, -c'' x.1, 1 - c' x.1 + c'' x.1] x.2

/-- **The equation `(∗)`, `U c = d`**, in the form of Proposition 2.3: the sum around every edge is
`2`, and the sums along the curves `l j`, `m j` are `0`. -/
structure IsSolution (h : G.WellFormed) {ι : Type*} (l m : ι → (linkSides h).Curve)
    (c' c'' : Fin n → ℂ) : Prop where
  edge : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G (eta c' c'') φ = 2
  l : ∀ j, (l j).eval (linkCochain (eta c' c'')) = 0
  m : ∀ j, (m j).eval (linkCochain (eta c' c'')) = 0

/-- **The equations of the hyperbolic structure** for the logarithms of the shape parameters. -/
structure IsLogShape (G : Gluing n) (L : Fin n × Fin 3 → ℂ) : Prop where
  tet : ∀ i, ∑ c, L (i, c) = Real.pi * I
  edge : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G L φ = 2 * Real.pi * I

private theorem edgeSum_sub_mul (x y : Fin n × Fin 3 → ℂ) (r : ℂ) (φ : Flag n) :
    edgeSum G (fun k => x k - r * y k) φ = edgeSum G x φ - r * edgeSum G y φ := by
  simp only [edgeSum, cycleSum_eq_sum_range, sum_sub_distrib, mul_sum]

private theorem edgeSum_star (x : Fin n × Fin 3 → ℂ) (φ : Flag n) :
    edgeSum G (fun k => star (x k)) φ = star (edgeSum G x φ) := by
  simp only [edgeSum, cycleSum_eq_sum_range, star_sum]

theorem isTangent_star {x : Fin n × Fin 3 → ℂ} (hx : IsTangent G x) :
    IsTangent G fun k => star (x k) where
  tet i := by rw [← star_sum, hx.tet, star_zero]
  edge φ hφ := by rw [edgeSum_star, hx.edge φ hφ, star_zero]

theorem IsLogShape.isTangent {L : Fin n × Fin 3 → ℂ} (hL : IsLogShape G L) {h : G.WellFormed}
    {ι : Type*} {l m : ι → (linkSides h).Curve} {c' c'' : Fin n → ℂ}
    (hc : IsSolution h l m c' c'') :
    IsTangent G fun k => L k - Real.pi * I * eta c' c'' k where
  tet i := by
    have : ∑ c, eta c' c'' (i, c) = 1 := by
      rw [Fin.sum_univ_three]
      show c' i + -c'' i + (1 - c' i + c'' i) = 1
      ring
    rw [sum_sub_distrib, hL.tet, ← mul_sum, this, mul_one, sub_self]
  edge φ hφ := by
    rw [edgeSum_sub_mul, hL.edge φ hφ, hc.edge φ hφ]
    ring

private theorem eval_star (h : G.WellFormed) (C : (linkSides h).Curve) (x : Fin n × Fin 3 → ℂ) :
    C.eval (linkCochain fun k => star (x k)) = star (C.eval (linkCochain x)) := by
  simp only [Sides.Curve.eval, Sides.period, Sides.arc, linkCochain, star_sum, star_zsmul]

theorem eval_sub_mul (h : G.WellFormed) (C : (linkSides h).Curve)
    (x y : Fin n × Fin 3 → ℂ) (r : ℂ) :
    C.eval (linkCochain fun k => x k - r * y k) =
      C.eval (linkCochain x) - r * C.eval (linkCochain y) := by
  simp only [Sides.Curve.eval, Sides.period, Sides.arc, linkCochain, smul_sub, sum_sub_distrib,
    zsmul_eq_mul, mul_sum]
  congr 1
  exact sum_congr rfl fun _ _ => by ring

/-- **The sum of the lengths.** -/
theorem sum_length (h : G.WellFormed) {ι : Type*} [Fintype ι] {l m : ι → (linkSides h).Curve}
    (hB : Sides.IsSymplecticBasis ℂ l m) {L : Fin n × Fin 3 → ℂ} (hL : IsLogShape G L)
    {c' c'' : Fin n → ℂ} (hc : IsSolution h l m c' c'') {lam : ι → ℂ}
    (hlam : ∀ j, IsFilling ((m j).eval (linkCochain L)) ((l j).eval (linkCochain L)) (lam j)) :
    Real.pi * ∑ j, (lam j).re = -∑ i, ((L (i, 0) - Real.pi * I * c' i) *
      star (L (i, 1) + Real.pi * I * c'' i)).im := by
  have hx := hL.isTangent hc
  have h48 : IsLeftRegular (48 : ℂ) := IsLeftCancelMulZero.mul_left_cancel_of_ne_zero (by norm_num)
  have key := congrArg Complex.im (hx.symplectic h48 h hB (isTangent_star hx))
  simp only [eval_star, eval_sub_mul, hc.l, hc.m, mul_zero, sub_zero, omega] at key
  have h1 : ∀ j, ((m j).eval (linkCochain L) * star ((l j).eval (linkCochain L)) -
      (l j).eval (linkCochain L) * star ((m j).eval (linkCochain L))).im =
      4 * Real.pi * (lam j).re := fun j => by
    rw [show (4 : ℝ) * Real.pi * (lam j).re = 2 * (2 * Real.pi * (lam j).re) by ring,
      (hlam j).re_mul]
    simp
    ring
  rw [Complex.im_sum, sum_congr rfl fun j _ => h1 j, ← mul_sum] at key
  have h2 : ∀ i, eta c' c'' (i, 0) = c' i ∧ eta c' c'' (i, 1) = -c'' i := fun i => ⟨rfl, rfl⟩
  simp only [(h2 _).1, (h2 _).2, mul_neg, sub_neg_eq_add] at key
  have h3 : (2 * ∑ i, ((L (i, 1) + Real.pi * I * c'' i) * star (L (i, 0) - Real.pi * I * c' i) -
      (L (i, 0) - Real.pi * I * c' i) * star (L (i, 1) + Real.pi * I * c'' i))).im =
      -4 * ∑ i, ((L (i, 0) - Real.pi * I * c' i) * star (L (i, 1) + Real.pi * I * c'' i)).im := by
    rw [show (2 : ℂ) = ((2 : ℝ) : ℂ) by norm_num, Complex.im_ofReal_mul, Complex.im_sum, mul_sum,
      mul_sum]
    refine sum_congr rfl fun i _ => ?_
    generalize L (i, 1) + Real.pi * I * c'' i = a
    generalize L (i, 0) - Real.pi * I * c' i = b
    simp
    ring
  rw [h3] at key
  linear_combination (-1 / 4 : ℝ) * key

end QOU.HyperbolicVolume.Neumann
