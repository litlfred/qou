import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import MathlibExt.LieCohomology.TraceFrame

/-!
# The curvature operator is at least `-2`

Let `u` be the unit of a factor of a star algebra `A` with a trace frame, over an ordered commutative
ring `R`, and `e` a self-dual family of the self-adjoint elements of the factor. Let `w` be a tensor
in `W ⊗ P ⊗ P`, given by its values `w (b, z)` at pairs of members of `e`. Then

  `∑ τ([[e_a, e_b], e_z] e_c) ⟨w (b, z), w (a, c)⟩ ≥ -2 ∑ ‖w (b, z)‖²`:

`IsTraceFrame.curvature_bound`. The trace has four terms. Two of them are sums of squares, and each
of the other two is at most `‖w‖²`.
-/

set_option autoImplicit false

namespace LieCohomology

open Finset

section PSD

variable {R W T I : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [AddCommGroup W]
variable [Module R W] [Fintype T] [Fintype I]

/-- A sum of squares is nonnegative. -/
theorem sum_gram_nonneg {g : LinearMap.BilinForm R W} (hpos : ∀ w, 0 ≤ g w w) (φ : T → I → R)
    (w : I → W) : 0 ≤ ∑ i, ∑ j, (∑ t, φ t i * φ t j) * g (w i) (w j) := by
  have h : ∑ i, ∑ j, (∑ t, φ t i * φ t j) * g (w i) (w j) =
      ∑ t, g (∑ i, φ t i • w i) (∑ i, φ t i • w i) := by
    simp only [map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul, sum_mul]
    rw [sum_congr rfl fun i _ => sum_comm, sum_comm]
    refine sum_congr rfl fun t _ => ?_
    rw [sum_comm]
    refine sum_congr rfl fun i _ => ?_
    rw [mul_sum]
    exact sum_congr rfl fun j _ => by ring
  rw [h]
  exact sum_nonneg fun t _ => hpos _

end PSD

variable {R A W : Type*} [CommRing R] [Ring A] [StarRing A] [Algebra R A]
variable {μ σ β : Type*} [Fintype μ] [Fintype σ] [DecidableEq σ] [Fintype β]

namespace IsTraceFrame

variable {τ : A →ₗ[R] R} {u : A} {m : μ → A} {s : σ → A} {i₀ : σ} {ε : R}
  (h : IsTraceFrame τ u m s i₀ ε) {e : β → A} (he : IsHermFrame τ u e)
include h

theorem star_scalar_comm (i : σ) (x : A) : star (s i) * x = x * star (s i) := by
  rw [← star_star x, ← star_mul, ← star_mul, h.scalar_comm]

include he

/-- Moving the scalars to the right. -/
theorem scalar_move (i j : σ) (a : β) (x : A) :
    u * (star (s i) * e a) * (x * s j) = e a * x * (s j * star (s i)) := by
  rw [← mul_assoc u, h.unit_comm (star (s i)), mul_assoc (star (s i)), he.unit_mul,
    h.star_scalar_comm, mul_assoc, h.star_scalar_comm, mul_assoc x, ← mul_assoc]

theorem trace_scalar_move (i j : σ) (a b : β) :
    τ (u * (star (s i) * e a) * (e b * s j)) = if i = j then τ (e a * e b) else 0 := by
  rw [h.scalar_move he, h.orthonormal j i _ _ (he.star_eq a) (he.star_eq b), ← mul_assoc,
    he.unit_mul]
  exact if_congr eq_comm rfl rfl

omit he [Fintype β] in
theorem trace_scalar_mul (i : σ) (x : A) (c : β) : τ (s i * x * e c) = τ (x * (e c * s i)) := by
  rw [mul_assoc, h.trace_mul_comm, mul_assoc]

/-- The first family of coefficients: `∑ₘₙ τ(b m z n*) τ(a m c n*) = d τ(b a) τ(z c)`. -/
theorem sum_coeff_left (b z a c : β) :
    ∑ p : μ × μ, τ (e b * m p.1 * e z * star (m p.2)) * τ (e a * m p.1 * e c * star (m p.2)) =
      Fintype.card σ * (τ (e b * e a) * τ (e z * e c)) := by
  have h1 : ∀ k, ∑ l, τ (e b * m k * e z * star (m l)) * τ (e a * m k * e c * star (m l)) =
      τ (m k * (e z * e c) * star (m k) * (e a * e b)) := fun k => by
    rw [h.sum_mul_star, star_mul, star_mul, he.star_eq, he.star_eq, ← mul_assoc u, ← mul_assoc u,
      he.unit_mul]
    simp only [mul_assoc]
    rw [h.trace_mul_comm]
    simp only [mul_assoc]
  rw [Fintype.sum_prod_type, sum_congr rfl fun k _ => h1 k, ← map_sum, ← sum_mul, h.sum_conj,
    smul_mul_assoc, sum_mul, map_smul, map_sum, smul_eq_mul]
  have h2 : ∀ i, τ (τ (e z * e c * star (s i)) • s i * (e a * e b)) =
      if i = i₀ then τ (e b * e a) * τ (e z * e c) else 0 := fun i => by
    rw [smul_mul_assoc, map_smul, h.trace_mul_comm (s i), h.trace_mul_scalar (he.star_eq a)
      (he.star_eq b), smul_eq_mul]
    split_ifs with hi
    · rw [hi, h.scalar_zero, h.star_unit, ← h.unit_comm, ← mul_assoc, ← mul_assoc, he.unit_mul,
        he.unit_mul, h.trace_mul_comm (e a), mul_comm]
    · rw [mul_zero]
  rw [sum_congr rfl fun i _ => h2 i, sum_ite_eq' univ i₀, if_pos (mem_univ _)]

/-- The second family of coefficients. -/
theorem sum_coeff_right (b z a c : β) :
    ∑ p : μ × μ, (∑ i, τ (star (m p.1) * star (s i) * e b) * τ (s i * m p.2 * e z)) *
        (∑ i, τ (star (m p.1) * star (s i) * e a) * τ (s i * m p.2 * e c)) =
      Fintype.card σ * (τ (e b * e a) * τ (e z * e c)) := by
  have h1 : ∀ i j, ∑ k, τ (star (m k) * star (s i) * e b) * τ (star (m k) * star (s j) * e a) =
      if i = j then τ (e b * e a) else 0 := fun i j => by
    have h0 : ∀ i a k, τ (star (m k) * star (s i) * e a) = τ (star (s i) * e a * star (m k)) :=
      fun i a k => by rw [mul_assoc, h.trace_mul_comm]
    simp only [h0]
    rw [h.sum_mul_star, star_mul, star_star, he.star_eq, h.trace_scalar_move he]
  have h2 : ∀ i j, ∑ k, τ (s i * m k * e z) * τ (s j * m k * e c) =
      if i = j then τ (e z * e c) else 0 := fun i j => by
    simp only [h.trace_scalar_mul]
    rw [h.sum_mul_mul, star_mul, he.star_eq, h.trace_scalar_move he]
  have h3 : ∀ p : μ × μ, (∑ i, τ (star (m p.1) * star (s i) * e b) * τ (s i * m p.2 * e z)) *
        (∑ i, τ (star (m p.1) * star (s i) * e a) * τ (s i * m p.2 * e c)) =
      ∑ i, ∑ j, (τ (star (m p.1) * star (s i) * e b) * τ (star (m p.1) * star (s j) * e a)) *
        (τ (s i * m p.2 * e z) * τ (s j * m p.2 * e c)) := fun p => by
    rw [sum_mul_sum]
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
  rw [sum_congr rfl fun p _ => h3 p, sum_comm, sum_congr rfl fun i _ => sum_comm]
  simp only [Fintype.sum_prod_type, ← mul_sum, ← sum_mul, h1, h2]
  simp

/-- The product of the two families: `∑ φ φ' = d τ(b a z c)`. -/
theorem sum_coeff_mixed (b z a c : β) :
    ∑ p : μ × μ, τ (e b * m p.1 * e z * star (m p.2)) *
        (∑ i, τ (star (m p.1) * star (s i) * e a) * τ (s i * m p.2 * e c)) =
      Fintype.card σ * τ (e b * e a * e z * e c) := by
  have h1 : ∀ i, ∑ p : μ × μ, τ (e b * m p.1 * e z * star (m p.2)) *
      (τ (star (m p.1) * star (s i) * e a) * τ (s i * m p.2 * e c)) =
        τ (e b * e a * e z * e c) := fun i => by
    have h2 : ∀ k, ∑ l, τ (e b * m k * e z * star (m l)) * τ (s i * m l * e c) =
        τ (m k * (e z * e c * e b * s i)) := fun k => by
      simp only [h.trace_scalar_mul]
      rw [h.sum_mul_left, ← mul_assoc u, ← mul_assoc u, he.unit_mul, mul_assoc (e b),
        mul_assoc (e b), h.trace_mul_comm]
      congr 1
      simp only [mul_assoc]
      rw [h.scalar_comm i (e b)]
    rw [Fintype.sum_prod_type]
    have h3 : ∀ k, ∑ l, τ (e b * m k * e z * star (m l)) *
        (τ (star (m k) * star (s i) * e a) * τ (s i * m l * e c)) =
        τ (star (s i) * e a * star (m k)) * τ (m k * (e z * e c * e b * s i)) := fun k => by
      rw [← h2 k, mul_sum, mul_assoc (star (m k)), h.trace_mul_comm (star (m k))]
      exact sum_congr rfl fun l _ => by ring
    rw [sum_congr rfl fun k _ => h3 k, h.sum_mul_left, h.scalar_move he,
      h.scalar_mul_star, ← h.unit_comm, ← mul_assoc, he.unit_mul, ← mul_assoc, h.trace_mul_comm]
    simp only [mul_assoc]
  simp only [mul_sum]
  rw [sum_comm, sum_congr rfl fun i _ => h1 i, sum_const, card_univ, nsmul_eq_mul]

variable [LinearOrder R] [IsStrictOrderedRing R] [AddCommGroup W] [Module R W]
variable {g : LinearMap.BilinForm R W}

/-- A permutation of the matrix indices does not increase the norm. -/
theorem mixed_bound (hpos : ∀ w, 0 ≤ g w w) {w : β × β → W}
    (hw₁ : ∀ b z, ∑ a, τ (e b * e a) • w (a, z) = w (b, z))
    (hw₂ : ∀ b z, ∑ c, τ (e z * e c) • w (b, c) = w (b, z)) :
    ∑ i, ∑ j, τ (e i.1 * e j.1 * e i.2 * e j.2) * g (w i) (w j) ≤ ∑ i, g (w i) (w i) := by
  let U : β × β → β × β → R := fun i j => τ (e i.1 * e j.1 * e i.2 * e j.2)
  let N : β × β → β × β → R := fun i j => τ (e i.1 * e j.1) * τ (e i.2 * e j.2)
  let d : R := Fintype.card σ
  have hd : 0 < d := Nat.cast_pos.mpr (Fintype.card_pos_iff.mpr ⟨i₀⟩)
  have hU : ∀ i j, U j i = U i j := fun i j => by
    change τ _ = τ _
    rw [← h.trace_star, star_mul, star_mul, star_mul, he.star_eq, he.star_eq, he.star_eq,
      he.star_eq, ← mul_assoc, h.trace_mul_comm]
    simp only [mul_assoc]
  have hN : ∑ i, ∑ j, N i j * g (w i) (w j) = ∑ i, g (w i) (w i) :=
    sum_congr rfl fun i _ => by
      have h1 : ∑ j, N i j • w j = w i := by
        rw [Fintype.sum_prod_type]
        simp only [N, mul_smul, ← smul_sum, hw₂, hw₁]
      have h2 := congrArg (g (w i)) h1
      rw [map_sum] at h2
      rw [← h2]
      exact sum_congr rfl fun j _ => by rw [map_smul, smul_eq_mul]
  have h0 := sum_gram_nonneg hpos (fun (p : μ × μ) (i : β × β) =>
    τ (e i.1 * m p.1 * e i.2 * star (m p.2)) -
      ∑ k, τ (star (m p.1) * star (s k) * e i.1) * τ (s k * m p.2 * e i.2)) w
  have h1 : ∀ i j : β × β, ∑ p : μ × μ, (τ (e i.1 * m p.1 * e i.2 * star (m p.2)) -
      ∑ k, τ (star (m p.1) * star (s k) * e i.1) * τ (s k * m p.2 * e i.2)) *
      (τ (e j.1 * m p.1 * e j.2 * star (m p.2)) -
      ∑ k, τ (star (m p.1) * star (s k) * e j.1) * τ (s k * m p.2 * e j.2)) =
      2 * d * (N i j - U i j) := fun i j => by
    have e1 := h.sum_coeff_left he i.1 i.2 j.1 j.2
    have e2 := h.sum_coeff_right he i.1 i.2 j.1 j.2
    have e3 := h.sum_coeff_mixed he i.1 i.2 j.1 j.2
    have e4 := (h.sum_coeff_mixed he j.1 j.2 i.1 i.2).trans (congrArg _ (hU i j))
    simp only [sub_mul, mul_sub, sum_sub_distrib]
    rw [e1, e2, e3, sum_congr rfl fun p _ => mul_comm _ _, e4]
    ring
  simp only [h1, mul_assoc (2 * d), ← mul_sum] at h0
  rw [mul_assoc] at h0
  have h2 := nonneg_of_mul_nonneg_right (nonneg_of_mul_nonneg_right h0 two_pos) hd
  simp only [sub_mul, sum_sub_distrib] at h2
  rw [hN] at h2
  exact sub_nonneg.mp h2

/-- **The curvature operator is at least `-2`.** -/
theorem curvature_bound (hpos : ∀ w, 0 ≤ g w w) {w : β × β → W}
    (hw₁ : ∀ b z, ∑ a, τ (e b * e a) • w (a, z) = w (b, z))
    (hw₂ : ∀ b z, ∑ c, τ (e z * e c) • w (b, c) = w (b, z)) :
    -2 * ∑ i, g (w i) (w i) ≤
      ∑ i, ∑ j, τ (⁅⁅e j.1, e i.1⁆, e i.2⁆ * e j.2) * g (w i) (w j) := by
  have h1 := h.mixed_bound he hpos hw₁ hw₂
  have h2 := h.mixed_bound he hpos (w := w ∘ Prod.swap) (fun b z => hw₂ z b) fun b z => hw₁ z b
  have h3 := sum_gram_nonneg hpos (fun (k : μ) (i : β × β) => τ (e i.1 * e i.2 * star (m k))) w
  have h4 := sum_gram_nonneg hpos (fun (k : μ) (i : β × β) => τ (e i.2 * e i.1 * star (m k))) w
  have hs : ∑ i, g ((w ∘ Prod.swap) i) ((w ∘ Prod.swap) i) = ∑ i, g (w i) (w i) :=
    (Equiv.prodComm β β).sum_comp fun i => g (w i) (w i)
  have hs' : ∑ i, ∑ j, τ (e i.1 * e j.1 * e i.2 * e j.2) *
      g ((w ∘ Prod.swap) i) ((w ∘ Prod.swap) j) =
        ∑ i, ∑ j, τ (e i.2 * e j.1 * e i.1 * e j.2) * g (w i) (w j) := by
    refine ((Equiv.prodComm β β).sum_comp fun i => ∑ j, τ (e i.2 * e j.1 * e i.1 * e j.2) *
      g (w i) (w (Prod.swap j))).trans (sum_congr rfl fun i _ => ?_)
    refine ((Equiv.prodComm β β).sum_comp fun j => τ (e i.2 * e j.2 * e i.1 * e j.1) *
      g (w i) (w j)).trans (sum_congr rfl fun j _ => congrArg (· * _) ?_)
    rw [← h.trace_star, star_mul, star_mul, star_mul, he.star_eq, he.star_eq, he.star_eq,
      he.star_eq, ← mul_assoc, ← mul_assoc, h.trace_mul_comm]
    simp only [mul_assoc]
  rw [hs, hs'] at h2
  have h5 : ∀ i j : β × β, τ (⁅⁅e j.1, e i.1⁆, e i.2⁆ * e j.2) =
      ∑ k, τ (e i.1 * e i.2 * star (m k)) * τ (e j.1 * e j.2 * star (m k)) +
      ∑ k, τ (e i.2 * e i.1 * star (m k)) * τ (e j.2 * e j.1 * star (m k)) -
      τ (e i.1 * e j.1 * e i.2 * e j.2) - τ (e i.2 * e j.1 * e i.1 * e j.2) := fun i j => by
    rw [h.sum_mul_star, h.sum_mul_star, star_mul, star_mul, he.star_eq, he.star_eq, ← mul_assoc u,
      ← mul_assoc u, he.unit_mul, he.unit_mul]
    have e1 : τ (e j.1 * e i.1 * e i.2 * e j.2) = τ (e i.1 * e i.2 * (e j.2 * e j.1)) := by
      simp only [mul_assoc]
      rw [h.trace_mul_comm]
      simp only [mul_assoc]
    have e2 : τ (e i.2 * (e j.1 * e i.1) * e j.2) = τ (e i.2 * e j.1 * e i.1 * e j.2) := by
      simp only [mul_assoc]
    have e3 : τ (e i.2 * (e i.1 * e j.1) * e j.2) = τ (e i.2 * e i.1 * (e j.1 * e j.2)) := by
      simp only [mul_assoc]
    simp only [Ring.lie_def, sub_mul, mul_sub, map_sub]
    rw [e1, e2, e3]
    ring
  simp only [h5, add_mul, sub_mul, sum_add_distrib, sum_sub_distrib]
  linarith

end IsTraceFrame

end LieCohomology
