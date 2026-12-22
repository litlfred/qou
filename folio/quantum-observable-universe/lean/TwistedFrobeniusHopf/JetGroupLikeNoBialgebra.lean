/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import TwistedFrobeniusHopf.JetNoBialgebra
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra

/-!
# The jet module of `k[t, 1/t]` does not inherit a bialgebra structure

`QOU.LiftingDescent.jet_polynomial_no_bialgebra` shows that `J¹(k[X])`, `X` primitive, carries no
multiplicative comultiplication compatible with both jet sections. That algebra has no normalised
invariant integral (`integral_one_eq_zero_of_primitive`), so it is not the coordinate algebra of a
compact group. This file proves the same obstruction for `k[t, 1/t]` with `t` group-like, the
coordinate algebra of the multiplicative group, which has one: the coefficient of `t⁰`
(`laurent_integral_left_invariant`, `laurent_integral_right_invariant`,
`laurent_integral_one`).

1. If `g` is group-like with group-like inverse `g'` and both jet sections intertwine the
   comultiplications, then `h = [g' ⊗ g]` is group-like in `J¹(S)`. So `e = h − 1` has
   `Δ e = e ⊗ 1 + 1 ⊗ e + e ⊗ e`. Since `e² = 0`, squaring gives `2 e ⊗ e = 0`, and `e = 0`
   in characteristic zero (`eq_zero_of_groupLike_sub_one_sq_eq_zero`).
2. For `S = k[t, 1/t]` the functional `a ⊗ b ↦ a · t b'` kills `I²` and sends `t⁻¹ ⊗ t − 1` to
   `1`, so `e ≠ 0` (`laurent_tmul_sub_not_mem_sq`, `jet_laurent_no_bialgebra`).

## References
- [leitner2026] §3 Lifting and Descent
-/

namespace QOU.LiftingDescent
open _root_.JetModuleSplitting

open TensorProduct

section Primitive

variable {k S : Type*} [Field k] [Ring S] [Algebra k S]

/-- **A nonzero primitive element forces every invariant functional to vanish at `1`**, so there is
no normalised invariant integral. -/
theorem integral_one_eq_zero_of_primitive (ΔS : S →ₗ[k] S ⊗[k] S) (φ : S →ₗ[k] k) (x : S)
    (hx : ΔS x = x ⊗ₜ 1 + 1 ⊗ₜ x) (hx0 : x ≠ 0)
    (hφ : ∀ a, TensorProduct.rid k S (φ.lTensor S (ΔS a)) = algebraMap k S (φ a)) :
    φ 1 = 0 := by
  have h := hφ x
  simp only [hx, map_add, LinearMap.lTensor_tmul, TensorProduct.rid_tmul,
    Algebra.algebraMap_eq_smul_one, add_eq_right] at h
  exact (smul_eq_zero.mp h).resolve_right hx0

end Primitive

section GroupLike

variable {k B : Type*} [Field k] [CharZero k] [Ring B] [Algebra k B]

/-- If `1 + e` is group-like and `e² = 0`, then `e = 0`, in characteristic zero. -/
theorem eq_zero_of_groupLike_sub_one_sq_eq_zero (Δ : B →ₗ[k] B ⊗[k] B) (e : B)
    (hmul : Δ (e * e) = Δ e * Δ e) (he : Δ e = e ⊗ₜ 1 + 1 ⊗ₜ e + e ⊗ₜ e) (h2 : e * e = 0) :
    e = 0 := by
  have h : e ⊗ₜ[k] e + e ⊗ₜ[k] e = 0 := by
    have := hmul
    rw [h2, map_zero, he] at this
    simp only [add_mul, mul_add, Algebra.TensorProduct.tmul_mul_tmul, h2, mul_one, one_mul,
      TensorProduct.zero_tmul, TensorProduct.tmul_zero, zero_add, add_zero] at this
    exact this.symm
  have hee : e ⊗ₜ[k] e = 0 := by
    rw [← two_smul k] at h
    exact (smul_eq_zero.mp h).resolve_left two_ne_zero
  rw [← Module.forall_dual_apply_eq_zero_iff k e]
  intro φ
  have := congrArg (fun t => TensorProduct.lid k k (TensorProduct.map φ φ t)) hee
  simp only [TensorProduct.map_tmul, TensorProduct.lid_tmul, smul_eq_mul, map_zero] at this
  exact mul_self_eq_zero.mp this

/-- If `u` and `v` are group-like and `(u v − 1)² = 0`, then `u v = 1`, in characteristic zero. -/
theorem mul_sub_one_eq_zero_of_groupLike (Δ : B →ₗ[k] B ⊗[k] B)
    (hmul : ∀ a b, Δ (a * b) = Δ a * Δ b) (h1 : Δ 1 = 1 ⊗ₜ 1) (u v : B)
    (hu : Δ u = u ⊗ₜ u) (hv : Δ v = v ⊗ₜ v) (h2 : (u * v - 1) * (u * v - 1) = 0) :
    u * v - 1 = 0 := by
  refine eq_zero_of_groupLike_sub_one_sq_eq_zero Δ (u * v - 1) (hmul _ _) ?_ h2
  rw [map_sub, hmul, hu, hv, h1, Algebra.TensorProduct.tmul_mul_tmul]
  simp only [TensorProduct.sub_tmul, TensorProduct.tmul_sub]
  abel

end GroupLike

section Sections

variable (k S : Type*) [Field k] [CharZero k] [CommRing S] [Algebra k S]

/-- **If both jet sections intertwine the comultiplications, every group-like `g` with group-like
inverse `g'` has `g' ⊗ g − 1 ∈ I²`**, i.e. `g' dg = 0`. -/
theorem groupLike_mem_sq_of_sections
    (Δ : jetModule k S →ₗ[k] jetModule k S ⊗[k] jetModule k S)
    (hmul : ∀ a b, Δ (a * b) = Δ a * Δ b)
    (ΔS : S →ₗ[k] S ⊗[k] S) (h1 : ΔS 1 = 1 ⊗ₜ 1)
    (hl : ∀ a, Δ (jetSection k S a) =
      TensorProduct.map (jetSection k S).toLinearMap (jetSection k S).toLinearMap (ΔS a))
    (hr : ∀ a, Δ (jetSectionRight k S a) =
      TensorProduct.map (jetSectionRight k S).toLinearMap (jetSectionRight k S).toLinearMap (ΔS a))
    (g g' : S) (hgg : g' * g = 1) (hg : ΔS g = g ⊗ₜ g) (hg' : ΔS g' = g' ⊗ₜ g') :
    (g' ⊗ₜ[k] g - 1 ⊗ₜ 1) ∈ KaehlerDifferential.ideal k S ^ 2 := by
  have hI : (g' ⊗ₜ[k] g - 1 ⊗ₜ 1) ∈ KaehlerDifferential.ideal k S := by
    rw [KaehlerDifferential.ideal, RingHom.mem_ker]
    simp [hgg]
  have he_mk : jetSection k S g' * jetSectionRight k S g - 1 =
      Ideal.Quotient.mk _ (g' ⊗ₜ[k] g - 1 ⊗ₜ 1) := by
    have hl' : jetSection k S g' = Ideal.Quotient.mk _ (g' ⊗ₜ[k] (1 : S)) := rfl
    have hr' : jetSectionRight k S g = Ideal.Quotient.mk _ ((1 : S) ⊗ₜ[k] g) := rfl
    rw [hl', hr', ← RingHom.map_mul, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul,
      RingHom.map_sub, ← Algebra.TensorProduct.one_def, RingHom.map_one]
  have hΔ1 : Δ 1 = 1 ⊗ₜ 1 := by
    rw [← map_one (jetSection k S), hl, h1]; rfl
  have hu : Δ (jetSection k S g') = jetSection k S g' ⊗ₜ jetSection k S g' := by
    rw [hl, hg']; rfl
  have hv : Δ (jetSectionRight k S g) = jetSectionRight k S g ⊗ₜ jetSectionRight k S g := by
    rw [hr, hg]; rfl
  have hsq : (jetSection k S g' * jetSectionRight k S g - 1) *
      (jetSection k S g' * jetSectionRight k S g - 1) = 0 := by
    rw [he_mk, ← RingHom.map_mul, Ideal.Quotient.eq_zero_iff_mem, ← pow_two]
    exact Ideal.pow_mem_pow hI 2
  have := mul_sub_one_eq_zero_of_groupLike Δ hmul hΔ1 _ _ hu hv hsq
  rwa [he_mk, Ideal.Quotient.eq_zero_iff_mem] at this

end Sections

section Laurent

open LaurentPolynomial

variable (k : Type*) [Field k]

/-- The derivation `t d/dt` of `k[t, 1/t]`, `tⁿ ↦ n tⁿ`. -/
noncomputable def laurentEuler : k[T;T⁻¹] →ₗ[k] k[T;T⁻¹] :=
  Finsupp.lsum k fun n : ℤ => (n : k) • Finsupp.lsingle n

@[simp]
theorem laurentEuler_T (n : ℤ) : laurentEuler k (T n) = (n : k) • T n := by
  unfold laurentEuler T
  erw [Finsupp.lsum_single]
  rfl

theorem laurentEuler_mul (a b : k[T;T⁻¹]) :
    laurentEuler k (a * b) = a * laurentEuler k b + b * laurentEuler k a := by
  induction a using LaurentPolynomial.induction_on' with
  | add p q hp hq => simp only [add_mul, map_add, hp, hq]; ring
  | C_mul_T n r =>
    induction b using LaurentPolynomial.induction_on' with
    | add p q hp hq => simp only [mul_add, map_add, hp, hq]; ring
    | C_mul_T m s =>
      have e : ∀ (c : k) (f : k[T;T⁻¹]), C c * f = c • f := fun c f => by
        rw [← LaurentPolynomial.smul_eq_C_mul]
      simp only [e, map_smul, laurentEuler_T, smul_mul_smul_comm, ← T_add, smul_smul,
        add_comm m n, ← add_smul]
      congr 1
      push_cast
      ring

/-- The coefficient of `t⁰`. -/
noncomputable def laurentIntegral : k[T;T⁻¹] →ₗ[k] k := Finsupp.lapply 0

theorem laurentIntegral_T (n : ℤ) : laurentIntegral k (T n) = if n = 0 then 1 else 0 := by
  unfold laurentIntegral T
  exact Finsupp.single_apply

/-- The integral is normalised. -/
theorem laurent_integral_one : laurentIntegral k 1 = 1 := by
  rw [← T_zero, laurentIntegral_T, if_pos rfl]

/-- The integral is invariant on one side: `(id ⊗ ∫) Δ = η ∫`. -/
theorem laurent_integral_right_invariant (a : k[T;T⁻¹]) :
    TensorProduct.rid k _ ((laurentIntegral k).lTensor _ (Coalgebra.comul (R := k) a)) =
      algebraMap k _ (laurentIntegral k a) := by
  induction a using LaurentPolynomial.induction_on' with
  | add p q hp hq => simp only [map_add, hp, hq]
  | C_mul_T n r =>
    rw [← LaurentPolynomial.smul_eq_C_mul, map_smul, map_smul, map_smul, map_smul, comul_T,
      LinearMap.lTensor_tmul, TensorProduct.rid_tmul, laurentIntegral_T, smul_eq_mul, map_mul,
      ← Algebra.smul_def]
    split_ifs with h
    · simp [h]
    · simp

/-- The integral is invariant on the other side: `(∫ ⊗ id) Δ = η ∫`. -/
theorem laurent_integral_left_invariant (a : k[T;T⁻¹]) :
    TensorProduct.lid k _ ((laurentIntegral k).rTensor _ (Coalgebra.comul (R := k) a)) =
      algebraMap k _ (laurentIntegral k a) := by
  induction a using LaurentPolynomial.induction_on' with
  | add p q hp hq => simp only [map_add, hp, hq]
  | C_mul_T n r =>
    rw [← LaurentPolynomial.smul_eq_C_mul, map_smul, map_smul, map_smul, map_smul, comul_T,
      LinearMap.rTensor_tmul, TensorProduct.lid_tmul, laurentIntegral_T, smul_eq_mul, map_mul,
      ← Algebra.smul_def]
    split_ifs with h
    · simp [h]
    · simp

/-- **`t⁻¹ dt ≠ 0`**: `t⁻¹ ⊗ t − 1 ∉ I²` in `k[t, 1/t] ⊗ k[t, 1/t]`. -/
theorem laurent_tmul_sub_not_mem_sq :
    ((T (-1) : k[T;T⁻¹]) ⊗ₜ[k] (T 1 : k[T;T⁻¹]) - 1 ⊗ₜ 1) ∉
      KaehlerDifferential.ideal k k[T;T⁻¹] ^ 2 := by
  intro h
  have h0 := derivFunctional_eq_zero_of_mem_sq (laurentEuler k) (laurentEuler_mul k) h
  have h1 : laurentEuler k 1 = 0 := by rw [← T_zero, laurentEuler_T]; simp
  rw [map_sub] at h0
  simp only [derivFunctional, TensorProduct.lift.tmul, LinearMap.compl₂_apply,
    LinearMap.mul_apply', h1, laurentEuler_T, Int.cast_one, one_smul, mul_zero, sub_zero] at h0
  rw [← T_add, neg_add_cancel, T_zero] at h0
  exact one_ne_zero h0

variable [CharZero k]

/-- **No bialgebra structure on `J¹(k[t, 1/t])` is compatible with both jet sections**, for the
comultiplication `t ↦ t ⊗ t`. -/
theorem jet_laurent_no_bialgebra
    (Δ : jetModule k k[T;T⁻¹] →ₗ[k] jetModule k k[T;T⁻¹] ⊗[k] jetModule k k[T;T⁻¹])
    (hmul : ∀ a b, Δ (a * b) = Δ a * Δ b)
    (hl : ∀ a, Δ (jetSection k k[T;T⁻¹] a) =
      TensorProduct.map (jetSection k k[T;T⁻¹]).toLinearMap (jetSection k k[T;T⁻¹]).toLinearMap
        (Coalgebra.comul (R := k) a))
    (hr : ∀ a, Δ (jetSectionRight k k[T;T⁻¹] a) =
      TensorProduct.map (jetSectionRight k k[T;T⁻¹]).toLinearMap
        (jetSectionRight k k[T;T⁻¹]).toLinearMap (Coalgebra.comul (R := k) a)) : False :=
  laurent_tmul_sub_not_mem_sq k <|
    groupLike_mem_sq_of_sections k k[T;T⁻¹] Δ hmul Coalgebra.comul
      (by rw [← T_zero, comul_T]) hl hr (T 1) (T (-1))
      (by rw [← T_add]; simp) (comul_T 1) (comul_T (-1))

end Laurent

end QOU.LiftingDescent
