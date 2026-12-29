/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Abel

/-!
# The Weitzenböck formula in a ring of operators

Everything happens in a ring `E`: the endomorphisms of a module of spinors, or of an object of a
preadditive category. There is no inner product, no manifold and no division.

**Necessity.** `Weitzenbock.symbol_eq`: if `D` is of first order for `f` and `g`, and
`D² = Δ + C` with `C` commuting with `f`, then `[[Δ, f], g] = [D, f][D, g] + [D, g][D, f]`.
So a formula `D² = Laplacian + (term of order zero)` forces the commutators `[D, f]` to satisfy the
Clifford relations of the symbol of the Laplacian.

**The formula.** Let `c a` be anticommuting elements, and let `N a` be operators with
`[N a, c b] = Σ_d G a b d c d` and `G a b d = -G a d b`: the covariant derivatives along a frame,
the Clifford action of the frame, and the Christoffel symbols of a metric connection. Put
`hess a b = N a N b - Σ_d G a b d N d`, the second covariant derivative. Then

* `dirac_sq_hess`: `D² = Σ c a c b hess a b` for `D = Σ c a N a`;
* `weitzenbock_torsion`: `D² = Σ (c a)² hess a a + Σ_{a<b} c a c b (curv a b - tors a b)`, where the
  curvature `curv` and the torsion `tors` are defined from the connection and the structure
  functions of the frame, with no reference to `D`;
* `weitzenbock`: without torsion the correction is `cliff c curv`, the Clifford image of the
  curvature.

**The classical value.** `cliff_riemann`: if `4 F a b = Σ R a b i j c i c j`, for `R` with the
symmetries of a Riemann tensor, then `4 cliff c F = Σ R a b b a η b η a`, a quarter of the scalar
curvature. The identity is proved after multiplication by `12`; the hypothesis `h12` cancels it.

## References

- [lichnerowicz1963] Lichnerowicz, *Spineurs harmoniques*
- [mesland-rennie2024] Mesland–Rennie, arXiv 2406.18483 (the Podleś sphere)
-/

set_option autoImplicit false

namespace Weitzenbock

open Finset

variable {E : Type*} [Ring E]

/-! ### The symbol of the square -/

/-- **A Weitzenböck formula forces the Clifford relations.** -/
theorem symbol_eq {D Δ C f g : E} (h1 : (D * f - f * D) * g = g * (D * f - f * D))
    (hC : C * f = f * C) (hW : D * D = Δ + C) :
    (Δ * f - f * Δ) * g - g * (Δ * f - f * Δ) =
      (D * f - f * D) * (D * g - g * D) + (D * g - g * D) * (D * f - f * D) := by
  have hΔ : Δ = D * D - C := eq_sub_of_add_eq hW.symm
  have e1 : Δ * f - f * Δ = D * (D * f - f * D) + (D * f - f * D) * D := by
    rw [hΔ, sub_mul, hC]; noncomm_ring
  rw [e1]
  generalize D * f - f * D = u at h1 ⊢
  calc (D * u + u * D) * g - g * (D * u + u * D)
      = D * (u * g) + u * D * g - g * D * u - g * u * D := by noncomm_ring
    _ = u * (D * g - g * D) + (D * g - g * D) * u := by
        rw [h1, ← h1]
        have : D * (u * g) = D * (g * u) := by rw [h1]
        rw [this]; noncomm_ring

/-! ### The formula -/

variable {ι : Type*} [Fintype ι]

/-- The Dirac operator `Σ c a N a`. -/
def dirac (c N : ι → E) : E := ∑ a, c a * N a

/-- The second covariant derivative along the frame. -/
def hess (G : ι → ι → ι → E) (N : ι → E) (a b : ι) : E := N a * N b - ∑ d, G a b d * N d

/-- The curvature of the connection: `[N a, N b] - N [e a, e b]`, for a frame with
`[e a, e b] = Σ_d s a b d e d`. -/
def curv (s : ι → ι → ι → E) (N : ι → E) (a b : ι) : E :=
  N a * N b - N b * N a - ∑ d, s a b d * N d

/-- The derivative along the torsion of the connection, `Σ_d (G a b d - G b a d - s a b d) N d`. -/
def tors (G s : ι → ι → ι → E) (N : ι → E) (a b : ι) : E :=
  ∑ d, (G a b d - G b a d - s a b d) * N d

/-- The Clifford image `Σ_{a<b} c a c b F a b` of a two-form with values in operators. -/
def cliff [LinearOrder ι] (c : ι → E) (F : ι → ι → E) : E :=
  ∑ p ∈ (univ : Finset (ι × ι)).filter (fun p => p.1 < p.2), c p.1 * c p.2 * F p.1 p.2

theorem hess_sub (G s : ι → ι → ι → E) (N : ι → E) (a b : ι) :
    hess G N a b - hess G N b a = curv s N a b - tors G s N a b := by
  simp only [hess, curv, tors, sub_mul, sum_sub_distrib]; abel

/-- **The square of the Dirac operator of a metric connection.** -/
theorem dirac_sq_hess {c N : ι → E} {G : ι → ι → ι → E}
    (hN : ∀ a b, N a * c b = c b * N a + ∑ d, G a b d * c d)
    (hG : ∀ a b d, G a b d = -G a d b) (hGc : ∀ a b d i, G a b d * c i = c i * G a b d) :
    dirac c N * dirac c N = ∑ a, ∑ b, c a * c b * hess G N a b := by
  have h : ∀ a, ∑ b, c a * (∑ d, G a b d * c d) * N b
      = -∑ b, c a * c b * ∑ d, G a b d * N d := by
    intro a
    have l : ∑ b, c a * (∑ d, G a b d * c d) * N b
        = ∑ b, ∑ d, c a * (G a b d * c d) * N b := by
      simp only [mul_sum, sum_mul]
    rw [l, sum_comm, ← sum_neg_distrib]
    refine sum_congr rfl fun d _ => ?_
    rw [mul_sum, ← sum_neg_distrib]
    refine sum_congr rfl fun b _ => ?_
    rw [hGc, hG a b d]; noncomm_ring
  rw [dirac, sum_mul]
  refine sum_congr rfl fun a _ => ?_
  calc c a * N a * ∑ b, c b * N b
      = ∑ b, (c a * c b * (N a * N b) + c a * (∑ d, G a b d * c d) * N b) := by
        rw [mul_sum]
        refine sum_congr rfl fun b _ => ?_
        have : c a * N a * (c b * N b) = c a * (N a * c b) * N b := by noncomm_ring
        rw [this, hN]; noncomm_ring
    _ = ∑ b, c a * c b * hess G N a b := by
        rw [sum_add_distrib, h a, ← sub_eq_add_neg, ← sum_sub_distrib]
        exact sum_congr rfl fun b _ => by rw [hess, mul_sub]

/-- A double sum against anticommuting elements is its diagonal plus the antisymmetric part. -/
theorem sum_clifford [LinearOrder ι] {c : ι → E}
    (hc : ∀ a b, a ≠ b → c a * c b = -(c b * c a)) (H : ι → ι → E) :
    ∑ a, ∑ b, c a * c b * H a b =
      ∑ a, c a * c a * H a a + cliff c fun a b => H a b - H b a := by
  have split : ∀ F : ι × ι → E, ∑ p, F p = ∑ p ∈ univ.filter (fun p : ι × ι => p.1 = p.2), F p
      + (∑ p ∈ univ.filter (fun p : ι × ι => p.1 < p.2), F p
        + ∑ p ∈ univ.filter (fun p : ι × ι => p.2 < p.1), F p) := by
    intro F
    rw [← sum_filter_add_sum_filter_not univ (fun p : ι × ι => p.1 = p.2)]
    congr 1
    rw [← sum_filter_add_sum_filter_not (univ.filter fun p : ι × ι => ¬p.1 = p.2)
      (fun p : ι × ι => p.1 < p.2), filter_filter, filter_filter]
    congr 1 <;> refine sum_congr (filter_congr fun p _ => ?_) fun _ _ => rfl
    · exact ⟨fun h => h.2, fun h => ⟨h.ne, h⟩⟩
    · exact ⟨fun h => lt_of_le_of_ne (not_lt.1 h.2) (Ne.symm h.1), fun h => ⟨h.ne', h.not_gt⟩⟩
  have swap : ∑ p ∈ univ.filter (fun p : ι × ι => p.2 < p.1), c p.1 * c p.2 * H p.1 p.2
      = ∑ p ∈ univ.filter (fun p : ι × ι => p.1 < p.2), c p.2 * c p.1 * H p.2 p.1 :=
    sum_nbij' Prod.swap Prod.swap (by simp) (by simp) (by simp) (by simp) (by simp)
  have diag : ∑ p ∈ univ.filter (fun p : ι × ι => p.1 = p.2), c p.1 * c p.2 * H p.1 p.2
      = ∑ a, c a * c a * H a a :=
    sum_nbij' Prod.fst (fun a => (a, a)) (by simp) (by simp)
      (by rintro ⟨a, b⟩ h; simp_all) (by simp) (by rintro ⟨a, b⟩ h; simp_all)
  rw [← Fintype.sum_prod_type', split, diag, swap, ← sum_add_distrib, cliff]
  congr 1
  refine sum_congr rfl fun p hp => ?_
  rw [hc p.2 p.1 (mem_filter.1 hp).2.ne', mul_sub]; noncomm_ring

/-- **The Weitzenböck formula with torsion.** The torsion term is of first order. -/
theorem weitzenbock_torsion [LinearOrder ι] {c N : ι → E} {G : ι → ι → ι → E}
    (s : ι → ι → ι → E) (hc : ∀ a b, a ≠ b → c a * c b = -(c b * c a))
    (hN : ∀ a b, N a * c b = c b * N a + ∑ d, G a b d * c d)
    (hG : ∀ a b d, G a b d = -G a d b) (hGc : ∀ a b d i, G a b d * c i = c i * G a b d) :
    dirac c N * dirac c N =
      ∑ a, c a * c a * hess G N a a + (cliff c (curv s N) - cliff c (tors G s N)) := by
  rw [dirac_sq_hess hN hG hGc, sum_clifford hc, cliff, cliff, cliff, ← sum_sub_distrib]
  congr 1
  exact sum_congr rfl fun p _ => by rw [hess_sub G s, mul_sub]

/-- **The Weitzenböck formula.** For a metric connection without torsion the square of the Dirac
operator is the connection Laplacian plus the Clifford image of the curvature. -/
theorem weitzenbock [LinearOrder ι] {c N : ι → E} {G s : ι → ι → ι → E}
    (hc : ∀ a b, a ≠ b → c a * c b = -(c b * c a))
    (hN : ∀ a b, N a * c b = c b * N a + ∑ d, G a b d * c d)
    (hG : ∀ a b d, G a b d = -G a d b) (hGc : ∀ a b d i, G a b d * c i = c i * G a b d)
    (hs : ∀ a b d, s a b d = G a b d - G b a d) :
    dirac c N * dirac c N = ∑ a, c a * c a * hess G N a a + cliff c (curv s N) := by
  rw [weitzenbock_torsion s hc hN hG hGc]
  have : cliff c (tors G s N) = 0 := by simp [cliff, tors, hs]
  rw [this, sub_zero]

/-! ### The classical value of the curvature term -/

variable [DecidableEq ι]

/-- The Clifford relations of the diagonal form `η`, whose values commute with the `c a`. -/
structure IsClifford (c η : ι → E) : Prop where
  /-- the relations -/
  rel : ∀ a b, c a * c b + c b * c a = if a = b then 2 * η a else 0
  /-- the form is central in the algebra generated by the `c a` -/
  comm : ∀ a b, η a * c b = c b * η a

/-- The algebraic symmetries of a Riemann tensor, with values that commute with the `c a`. -/
structure IsRiemann (c : ι → E) (R : ι → ι → ι → ι → E) : Prop where
  /-- antisymmetry in the first pair -/
  anti₁ : ∀ a b i j, R a b i j = -R b a i j
  /-- antisymmetry in the second pair -/
  anti₂ : ∀ a b i j, R a b i j = -R a b j i
  /-- the first Bianchi identity -/
  bianchi : ∀ a b i j, R a b i j + R a i j b + R a j b i = 0
  /-- the symmetry of the two pairs -/
  pair : ∀ a b i j, R a b i j = R i j a b
  /-- values commute with the Clifford elements -/
  comm : ∀ a b i j k, R a b i j * c k = c k * R a b i j

omit [DecidableEq ι] in
theorem sum_cyc (F : ι → ι → ι → E) :
    ∑ b, ∑ i, ∑ j, F i j b = ∑ b, ∑ i, ∑ j, F b i j := by
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_comm

/-- **The Bianchi step**: the cubic contraction of a Riemann tensor with the Clifford elements is
linear, `3 Σ R a b i j c b c i c j = -6 Σ R a b i b η b c i`. -/
theorem bianchi_contraction {c η : ι → E} {R : ι → ι → ι → ι → E} (hc : IsClifford c η)
    (hR : IsRiemann c R) (a : ι) :
    3 * ∑ b, ∑ i, ∑ j, R a b i j * (c b * c i * c j) =
      -(6 * ∑ b, ∑ i, R a b i b * (η b * c i)) := by
  have h0 : ∑ b, ∑ i, ∑ j, (R a b i j * (c b * c i * c j) + R a b i j * (c j * c b * c i)
      + R a b i j * (c i * c j * c b)) = 0 := by
    simp only [sum_add_distrib]
    rw [← sum_cyc fun b i j => R a b i j * (c j * c b * c i),
      ← sum_cyc fun b i j => R a b i j * (c i * c j * c b),
      ← sum_cyc fun b i j => R a i j b * (c j * c b * c i)]
    simp only [← sum_add_distrib]
    refine sum_eq_zero fun b _ => sum_eq_zero fun i _ => sum_eq_zero fun j _ => ?_
    rw [← add_mul, ← add_mul, hR.bianchi a b i j, zero_mul]
  have pt : ∀ b i j, R a b i j * (c b * c i * c j) + R a b i j * (c j * c b * c i)
      + R a b i j * (c i * c j * c b) = 3 * (R a b i j * (c b * c i * c j))
      + (2 * (R a b i j * ((if j = b then 2 * η j else 0) * c i))
        - R a b i j * (c b * (if j = i then 2 * η j else 0))
        - R a b i j * ((if i = b then 2 * η i else 0) * c j)) := by
    intro b i j
    have hcomm : (if j = b then 2 * η j else 0) * c i = c i * (if j = b then 2 * η j else 0) := by
      split_ifs
      · rw [mul_assoc, hc.comm, two_mul, two_mul, mul_add]
      · simp
    have e1 : c j * c b * c i = (if j = b then 2 * η j else 0) * c i
        - c b * (if j = i then 2 * η j else 0) + c b * c i * c j := by
      rw [← hc.rel j b, ← hc.rel j i]; noncomm_ring
    have e2 : c i * c j * c b = c i * (if j = b then 2 * η j else 0)
        - (if i = b then 2 * η i else 0) * c j + c b * c i * c j := by
      rw [← hc.rel j b, ← hc.rel i b]; noncomm_ring
    rw [e1, e2, ← hcomm]; noncomm_ring
  simp only [pt, sum_add_distrib, sum_sub_distrib, ← mul_sum] at h0
  have s1 : ∑ b, ∑ i, ∑ j, R a b i j * ((if j = b then 2 * η j else 0) * c i)
      = 2 * ∑ b, ∑ i, R a b i b * (η b * c i) := by
    simp only [mul_sum]
    refine sum_congr rfl fun b _ => sum_congr rfl fun i _ => ?_
    simp only [ite_mul, zero_mul, mul_ite, mul_zero, sum_ite_eq', mem_univ, if_true]
    simp only [two_mul, mul_add, add_mul]
  have s2 : ∑ b, ∑ i, ∑ j, R a b i j * (c b * (if j = i then 2 * η j else 0)) = 0 := by
    refine sum_eq_zero fun b _ => sum_eq_zero fun i _ => ?_
    simp only [mul_ite, mul_zero, sum_ite_eq', mem_univ, if_true]
    have h2 : R a b i i + R a b i i = 0 := by
      nth_rewrite 1 [hR.anti₂ a b i i]; exact neg_add_cancel _
    calc R a b i i * (c b * (2 * η i)) = (R a b i i + R a b i i) * (c b * η i) := by
          simp only [two_mul, mul_add, add_mul]
      _ = 0 := by rw [h2, zero_mul]
  have s3 : ∑ b, ∑ i, ∑ j, R a b i j * ((if i = b then 2 * η i else 0) * c j)
      = -(2 * ∑ b, ∑ i, R a b i b * (η b * c i)) := by
    rw [mul_sum, ← sum_neg_distrib]
    refine sum_congr rfl fun b _ => ?_
    rw [sum_comm, mul_sum, ← sum_neg_distrib]
    refine sum_congr rfl fun j _ => ?_
    simp only [ite_mul, zero_mul, mul_ite, mul_zero, sum_ite_eq', mem_univ, if_true]
    rw [hR.anti₂ a b b j]
    simp only [two_mul, mul_add, add_mul, neg_mul]; abel
  rw [s1, s2, s3] at h0
  rw [eq_neg_iff_add_eq_zero, ← h0]; noncomm_ring

/-- **The Clifford image of a Riemann tensor is a scalar.** If `4 F a b = Σ R a b i j c i c j`, the
form of the curvature of a spinor connection, then `4 cliff c F` is the scalar curvature
`Σ R a b b a η b η a`. -/
theorem cliff_riemann [LinearOrder ι] {c η : ι → E} {R : ι → ι → ι → ι → E} {F : ι → ι → E}
    (hc : IsClifford c η) (hR : IsRiemann c R)
    (hF : ∀ a b, 4 * F a b = ∑ i, ∑ j, R a b i j * (c i * c j))
    (h12 : ∀ x : E, 12 * x = 0 → x = 0) :
    4 * cliff c F = ∑ a, ∑ b, R a b b a * (η b * η a) := by
  have h6 : ∀ x y : E, x * (6 * y) = 6 * (x * y) := fun x y => by
    have := (Commute.ofNat_left 6 x).eq
    rw [← mul_assoc, ← mul_assoc, this]
  have h3 : ∀ x y : E, x * (3 * y) = 3 * (x * y) := fun x y => by
    have := (Commute.ofNat_left 3 x).eq
    rw [← mul_assoc, ← mul_assoc, this]
  have t1 : ∑ a, ∑ b, c a * c b * (4 * F a b)
      = ∑ a, c a * ∑ b, ∑ i, ∑ j, R a b i j * (c b * c i * c j) := by
    refine sum_congr rfl fun a _ => ?_
    rw [mul_sum]
    refine sum_congr rfl fun b _ => ?_
    rw [hF, mul_assoc, mul_sum]
    congr 1
    refine sum_congr rfl fun i _ => ?_
    rw [mul_sum]
    refine sum_congr rfl fun j _ => ?_
    rw [← mul_assoc, ← hR.comm, mul_assoc, mul_assoc]
  have t2 : 3 * ∑ a, ∑ b, c a * c b * (4 * F a b)
      = -(6 * ∑ a, ∑ i, (∑ b, R a b i b * η b) * (c a * c i)) := by
    rw [t1, mul_sum, mul_sum, ← sum_neg_distrib]
    refine sum_congr rfl fun a _ => ?_
    rw [← h3, bianchi_contraction hc hR, mul_neg, h6, sum_comm, mul_sum]
    congr 2
    refine sum_congr rfl fun i _ => ?_
    rw [mul_sum, sum_mul]
    refine sum_congr rfl fun b _ => ?_
    calc c a * (R a b i b * (η b * c i)) = c a * R a b i b * (η b * c i) := by rw [mul_assoc]
      _ = R a b i b * (c a * η b) * c i := by rw [← hR.comm]; noncomm_ring
      _ = R a b i b * η b * (c a * c i) := by rw [← hc.comm]; noncomm_ring
  have t3 : 2 * ∑ a, ∑ i, (∑ b, R a b i b * η b) * (c a * c i)
      = 2 * ∑ a, ∑ b, R a b a b * (η b * η a) := by
    have sw : ∑ a, ∑ i, (∑ b, R a b i b * η b) * (c a * c i)
        = ∑ a, ∑ i, (∑ b, R a b i b * η b) * (c i * c a) := by
      rw [sum_comm]
      refine sum_congr rfl fun i _ => sum_congr rfl fun a _ => ?_
      congr 1
      exact sum_congr rfl fun b _ => by rw [hR.pair]
    calc _ = ∑ a, ∑ i, (∑ b, R a b i b * η b) * (c a * c i + c i * c a) := by
          rw [two_mul]; nth_rewrite 2 [sw]
          simp only [← sum_add_distrib, ← mul_add]
      _ = _ := by
          simp only [hc.rel, mul_ite, mul_zero, sum_ite_eq, mem_univ, if_true]
          simp only [two_mul, mul_add, sum_add_distrib, sum_mul, mul_assoc]
  have t4 : 2 * ∑ a, ∑ b, c a * c b * (4 * F a b) = 16 * cliff c F := by
    have h2 : ∀ a, 2 * (4 * F a a) = 0 := fun a => by
      rw [hF, mul_sum]
      refine sum_eq_zero fun i _ => ?_
      rw [mul_sum]
      refine sum_eq_zero fun j _ => ?_
      have : R a a i j + R a a i j = 0 := by
        nth_rewrite 1 [hR.anti₁ a a i j]; exact neg_add_cancel _
      rw [← mul_assoc, two_mul, this, zero_mul]
    have an : ∀ a b, 4 * F b a = -(4 * F a b) := fun a b => by
      rw [hF, hF, ← sum_neg_distrib]
      refine sum_congr rfl fun i _ => ?_
      rw [← sum_neg_distrib]
      exact sum_congr rfl fun j _ => by rw [hR.anti₁ b a, neg_mul]
    rw [sum_clifford (H := fun a b => 4 * F a b)
      fun a b h => eq_neg_of_add_eq_zero_left (by rw [hc.rel, if_neg h]), mul_add, mul_sum,
      sum_eq_zero, zero_add, cliff, cliff, mul_sum, mul_sum]
    · refine sum_congr rfl fun p _ => ?_
      have h4 : c p.1 * c p.2 * (4 * F p.1 p.2) = 4 * (c p.1 * c p.2 * F p.1 p.2) := by
        rw [← mul_assoc, ← mul_assoc, (Commute.ofNat_left 4 (c p.1 * c p.2)).eq]
      rw [an p.1 p.2, sub_neg_eq_add, mul_add, h4]; noncomm_ring
    · intro a _
      calc 2 * (c a * c a * (4 * F a a)) = c a * c a * (2 * (4 * F a a)) := by
            rw [← mul_assoc, ← mul_assoc _ 2, (Commute.ofNat_left 2 (c a * c a)).eq]
        _ = 0 := by rw [h2, mul_zero]
  have t5 : ∑ a, ∑ b, R a b b a * (η b * η a) = -∑ a, ∑ b, R a b a b * (η b * η a) := by
    simp only [← sum_neg_distrib]
    exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => by rw [hR.anti₂ a b b a, neg_mul]
  refine sub_eq_zero.1 (h12 _ ?_)
  rw [t5]
  generalize ∑ a, ∑ b, c a * c b * (4 * F a b) = T at t2 t4
  generalize ∑ a, ∑ i, (∑ b, R a b i b * η b) * (c a * c i) = W at t2 t3
  generalize ∑ a, ∑ b, R a b a b * (η b * η a) = S at t3 ⊢
  calc 12 * (4 * cliff c F - -S) = 3 * (16 * cliff c F) + 6 * (2 * S) := by noncomm_ring
    _ = 2 * (3 * T) + 6 * (2 * W) := by rw [← t4, ← t3]; noncomm_ring
    _ = 0 := by rw [t2]; noncomm_ring

end Weitzenbock
