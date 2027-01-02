/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import TwistedFrobeniusHopf.JetNoBialgebra
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra

/-!
# The jet modules of `k[t, 1/t]` and `k[X]` do not inherit a bialgebra structure

Let `k` be a commutative ring with `2 ≠ 0`. No multiplicative comultiplication on
`J¹(S) = (S ⊗ S)/I²` is compatible with both jet sections when `S = k[t, 1/t]` with `t` group-like
(`jet_laurent_no_bialgebra`), or `S = k[X]` with `X` primitive (`jet_polynomial_no_bialgebra_ring`,
which extends `jet_polynomial_no_bialgebra` from fields of characteristic zero).

1. If `g` is group-like with group-like inverse `g'`, then `[g' ⊗ g]` is group-like in `J¹(S)`, so
   `e = [g' ⊗ g] − 1` has `Δ e = e ⊗ 1 + 1 ⊗ e + e ⊗ e`. For `x` primitive, `e = [x ⊗ 1 − 1 ⊗ x]`
   is primitive. In both cases `e² = 0`, and squaring `Δ e` gives `2 e ⊗ e = 0`.
2. A derivation `D` of `S` gives a functional `[a ⊗ b] ↦ a · D b` on `J¹(S)`. For `D = t d/dt` it
   sends `[t⁻¹ ⊗ t] − 1` to `1`, and for `D = d/dX` it sends `[X ⊗ 1 − 1 ⊗ X]` to `−1`.
   Applied to both factors of `2 e ⊗ e = 0`, it gives `2 = 0` in `k` (`two_eq_zero_of_detect`).

`k[t, 1/t]` is the coordinate algebra of the multiplicative group. It has a normalised two-sided
invariant integral, the coefficient of `t⁰` (`laurent_integral_one`,
`laurent_integral_left_invariant`, `laurent_integral_right_invariant`). `k[X]` has none
(`integral_one_eq_zero_of_primitive`).

## References
- [leitner2026] §3 Lifting and Descent
-/

namespace QOU.LiftingDescent
open _root_.JetModuleSplitting

open TensorProduct

section Primitive

variable {k S : Type*} [CommRing k] [Ring S] [Algebra k S]

/-- **A torsion-free primitive element forces every invariant functional to vanish at `1`**, so
there is no normalised invariant integral. -/
theorem integral_one_eq_zero_of_primitive (ΔS : S →ₗ[k] S ⊗[k] S) (φ : S →ₗ[k] k) (x : S)
    (hx : ΔS x = x ⊗ₜ 1 + 1 ⊗ₜ x) (hx0 : ∀ r : k, r • x = 0 → r = 0)
    (hφ : ∀ a, TensorProduct.rid k S (φ.lTensor S (ΔS a)) = algebraMap k S (φ a)) :
    φ 1 = 0 := by
  have h := hφ x
  simp only [hx, map_add, LinearMap.lTensor_tmul, TensorProduct.rid_tmul,
    Algebra.algebraMap_eq_smul_one, add_eq_right] at h
  exact hx0 _ h

end Primitive

section Square

variable {k B : Type*} [CommRing k] [Ring B] [Algebra k B]

/-- If `1 + e` is group-like and `e² = 0`, then `2 e ⊗ e = 0`. -/
theorem add_tmul_self_eq_zero_of_groupLike (Δ : B →ₗ[k] B ⊗[k] B) (e : B)
    (hmul : Δ (e * e) = Δ e * Δ e) (he : Δ e = e ⊗ₜ 1 + 1 ⊗ₜ e + e ⊗ₜ e) (h2 : e * e = 0) :
    e ⊗ₜ[k] e + e ⊗ₜ[k] e = 0 := by
  rw [h2, map_zero, he] at hmul
  simp only [add_mul, mul_add, Algebra.TensorProduct.tmul_mul_tmul, h2, mul_one, one_mul,
    TensorProduct.zero_tmul, TensorProduct.tmul_zero, zero_add, add_zero] at hmul
  exact hmul.symm

/-- If `e` is primitive and `e² = 0`, then `2 e ⊗ e = 0`. -/
theorem add_tmul_self_eq_zero_of_primitive (Δ : B →ₗ[k] B ⊗[k] B) (e : B)
    (hmul : Δ (e * e) = Δ e * Δ e) (he : Δ e = e ⊗ₜ 1 + 1 ⊗ₜ e) (h2 : e * e = 0) :
    e ⊗ₜ[k] e + e ⊗ₜ[k] e = 0 := by
  rw [h2, map_zero, he] at hmul
  simp only [add_mul, mul_add, Algebra.TensorProduct.tmul_mul_tmul, h2, mul_one, one_mul,
    TensorProduct.zero_tmul, TensorProduct.tmul_zero, zero_add, add_zero] at hmul
  exact hmul.symm

/-- If `2 e ⊗ e = 0` and a functional takes a value of square one at `e`, then `2 = 0`. -/
theorem two_eq_zero_of_detect (e : B) (h : e ⊗ₜ[k] e + e ⊗ₜ[k] e = 0) (φ : B →ₗ[k] k)
    (hφ : φ e * φ e = 1) : (2 : k) = 0 := by
  have := congrArg (fun t => TensorProduct.lid k k (TensorProduct.map φ φ t)) h
  simp only [map_add, TensorProduct.map_tmul, TensorProduct.lid_tmul, smul_eq_mul, map_zero,
    hφ] at this
  rw [← this, one_add_one_eq_two]

/-- If `u` and `v` are group-like and `(u v − 1)² = 0`, then `2 (u v − 1) ⊗ (u v − 1) = 0`. -/
theorem add_tmul_self_eq_zero_of_mul (Δ : B →ₗ[k] B ⊗[k] B)
    (hmul : ∀ a b, Δ (a * b) = Δ a * Δ b) (h1 : Δ 1 = 1 ⊗ₜ 1) (u v : B)
    (hu : Δ u = u ⊗ₜ u) (hv : Δ v = v ⊗ₜ v) (h2 : (u * v - 1) * (u * v - 1) = 0) :
    (u * v - 1) ⊗ₜ[k] (u * v - 1) + (u * v - 1) ⊗ₜ[k] (u * v - 1) = 0 := by
  refine add_tmul_self_eq_zero_of_groupLike Δ (u * v - 1) (hmul _ _) ?_ h2
  rw [map_sub, hmul, hu, hv, h1, Algebra.TensorProduct.tmul_mul_tmul]
  simp only [TensorProduct.sub_tmul, TensorProduct.tmul_sub]
  abel

end Square

section Jet

variable (k S : Type*) [CommRing k] [CommRing S] [Algebra k S]

/-- The second jet section `a ↦ [1 ⊗ a]`, over a commutative ring. -/
noncomputable def jetSectionRight' : S →ₐ[k] jetModule k S :=
  (Ideal.Quotient.mkₐ k _).comp Algebra.TensorProduct.includeRight

variable {S} in
theorem mk_mul_self_eq_zero {t : S ⊗[k] S} (ht : t ∈ KaehlerDifferential.ideal k S) :
    (Ideal.Quotient.mk (KaehlerDifferential.ideal k S ^ 2) t) *
      Ideal.Quotient.mk (KaehlerDifferential.ideal k S ^ 2) t = 0 := by
  rw [← RingHom.map_mul, Ideal.Quotient.eq_zero_iff_mem, ← pow_two]
  exact Ideal.pow_mem_pow ht 2

/-- The quotient map `S ⊗ S → J¹(S)`, as a `k`-linear map. -/
noncomputable def jetMk : S ⊗[k] S →ₗ[k] jetModule k S := (Ideal.Quotient.mkₐ k _).toLinearMap

variable {S} in
/-- The functional `[a ⊗ b] ↦ a · D b` on `J¹(S)`, for a derivation `D`. -/
noncomputable def jetDeriv (D : S →ₗ[k] S) (hD : ∀ a b, D (a * b) = a * D b + b * D a) :
    jetModule k S →ₗ[k] S :=
  ((LinearMap.ker (jetMk k S)).liftQ (derivFunctional D) fun _ ht =>
    derivFunctional_eq_zero_of_mem_sq D hD (Ideal.Quotient.eq_zero_iff_mem.mp ht)) ∘ₗ
    ((jetMk k S).quotKerEquivOfSurjective Ideal.Quotient.mk_surjective).symm.toLinearMap

variable {S} in
theorem jetDeriv_mk (D : S →ₗ[k] S) (hD : ∀ a b, D (a * b) = a * D b + b * D a) (t : S ⊗[k] S) :
    jetDeriv k D hD (Ideal.Quotient.mk _ t) = derivFunctional D t := by
  have h : ((jetMk k S).quotKerEquivOfSurjective Ideal.Quotient.mk_surjective).symm
      (jetMk k S t) = Submodule.Quotient.mk t := by
    rw [LinearEquiv.symm_apply_eq]; rfl
  exact (congrArg _ h).trans rfl

variable {S} in
/-- **Group-like case.** If both jet sections intertwine the comultiplications, `g` is group-like
with group-like inverse `g'`, and `φ` takes a value of square one at `g' · D g`, then `2 = 0`. -/
theorem two_eq_zero_of_groupLike
    (Δ : jetModule k S →ₗ[k] jetModule k S ⊗[k] jetModule k S)
    (hmul : ∀ a b, Δ (a * b) = Δ a * Δ b)
    (ΔS : S →ₗ[k] S ⊗[k] S) (h1 : ΔS 1 = 1 ⊗ₜ 1)
    (hl : ∀ a, Δ (jetSection k S a) =
      TensorProduct.map (jetSection k S).toLinearMap (jetSection k S).toLinearMap (ΔS a))
    (hr : ∀ a, Δ (jetSectionRight' k S a) = TensorProduct.map (jetSectionRight' k S).toLinearMap
      (jetSectionRight' k S).toLinearMap (ΔS a))
    (g g' : S) (hgg : g' * g = 1) (hg : ΔS g = g ⊗ₜ g) (hg' : ΔS g' = g' ⊗ₜ g')
    (D : S →ₗ[k] S) (hD : ∀ a b, D (a * b) = a * D b + b * D a) (φ : S →ₗ[k] k)
    (hφ : φ (derivFunctional D (g' ⊗ₜ g - 1 ⊗ₜ 1)) * φ (derivFunctional D (g' ⊗ₜ g - 1 ⊗ₜ 1)) = 1) :
    (2 : k) = 0 := by
  have hI : (g' ⊗ₜ[k] g - 1 ⊗ₜ 1) ∈ KaehlerDifferential.ideal k S := by
    rw [KaehlerDifferential.ideal, RingHom.mem_ker]
    simp [hgg]
  have he : jetSection k S g' * jetSectionRight' k S g - 1 =
      Ideal.Quotient.mk _ (g' ⊗ₜ[k] g - 1 ⊗ₜ 1) := by
    have hl' : jetSection k S g' = Ideal.Quotient.mk _ (g' ⊗ₜ[k] (1 : S)) := rfl
    have hr' : jetSectionRight' k S g = Ideal.Quotient.mk _ ((1 : S) ⊗ₜ[k] g) := rfl
    rw [hl', hr', ← RingHom.map_mul, Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul,
      RingHom.map_sub, ← Algebra.TensorProduct.one_def, RingHom.map_one]
  have hΔ1 : Δ 1 = 1 ⊗ₜ 1 := by
    rw [← map_one (jetSection k S), hl, h1]; rfl
  have hu : Δ (jetSection k S g') = jetSection k S g' ⊗ₜ jetSection k S g' := by
    rw [hl, hg']; rfl
  have hv : Δ (jetSectionRight' k S g) = jetSectionRight' k S g ⊗ₜ jetSectionRight' k S g := by
    rw [hr, hg]; rfl
  have h := add_tmul_self_eq_zero_of_mul Δ hmul hΔ1 _ _ hu hv
    (by rw [he]; exact mk_mul_self_eq_zero k hI)
  exact two_eq_zero_of_detect _ h (φ ∘ₗ jetDeriv k D hD)
    (by rw [he, LinearMap.comp_apply, jetDeriv_mk]; exact hφ)

variable {S} in
/-- **Primitive case.** If both jet sections intertwine the comultiplications, `x` is primitive,
and `φ` takes a value of square one at `D x`, up to sign, then `2 = 0`. -/
theorem two_eq_zero_of_primitive
    (Δ : jetModule k S →ₗ[k] jetModule k S ⊗[k] jetModule k S)
    (hmul : ∀ a b, Δ (a * b) = Δ a * Δ b)
    (ΔS : S →ₗ[k] S ⊗[k] S)
    (hl : ∀ a, Δ (jetSection k S a) =
      TensorProduct.map (jetSection k S).toLinearMap (jetSection k S).toLinearMap (ΔS a))
    (hr : ∀ a, Δ (jetSectionRight' k S a) = TensorProduct.map (jetSectionRight' k S).toLinearMap
      (jetSectionRight' k S).toLinearMap (ΔS a))
    (x : S) (hx : ΔS x = x ⊗ₜ 1 + 1 ⊗ₜ x)
    (D : S →ₗ[k] S) (hD : ∀ a b, D (a * b) = a * D b + b * D a) (φ : S →ₗ[k] k)
    (hφ : φ (derivFunctional D (x ⊗ₜ 1 - 1 ⊗ₜ x)) * φ (derivFunctional D (x ⊗ₜ 1 - 1 ⊗ₜ x)) = 1) :
    (2 : k) = 0 := by
  have hI : (x ⊗ₜ[k] (1 : S) - 1 ⊗ₜ x) ∈ KaehlerDifferential.ideal k S := by
    rw [KaehlerDifferential.ideal, RingHom.mem_ker]
    simp
  have he : jetSection k S x - jetSectionRight' k S x =
      Ideal.Quotient.mk _ (x ⊗ₜ[k] (1 : S) - 1 ⊗ₜ x) := by
    rw [RingHom.map_sub]; rfl
  have hprim : Δ (jetSection k S x - jetSectionRight' k S x) =
      (jetSection k S x - jetSectionRight' k S x) ⊗ₜ 1 +
        1 ⊗ₜ (jetSection k S x - jetSectionRight' k S x) := by
    rw [map_sub, hl, hr, hx]
    simp only [map_add, TensorProduct.map_tmul, AlgHom.toLinearMap_apply, map_one,
      TensorProduct.sub_tmul, TensorProduct.tmul_sub]
    abel
  have h := add_tmul_self_eq_zero_of_primitive Δ _ (hmul _ _) hprim
    (by rw [he]; exact mk_mul_self_eq_zero k hI)
  exact two_eq_zero_of_detect _ h (φ ∘ₗ jetDeriv k D hD)
    (by rw [he, LinearMap.comp_apply, jetDeriv_mk]; exact hφ)

end Jet

section Laurent

open LaurentPolynomial

variable (k : Type*) [CommRing k]

/-- The derivation `t d/dt` of `k[t, 1/t]`, `tⁿ ↦ n tⁿ`. -/
noncomputable def laurentEuler : k[T;T⁻¹] →ₗ[k] k[T;T⁻¹] :=
  (AddMonoidAlgebra.coeffLinearEquiv k).symm.toLinearMap ∘ₗ
    (Finsupp.lsum k fun n : ℤ => (n : k) • Finsupp.lsingle n) ∘ₗ
      (AddMonoidAlgebra.coeffLinearEquiv k).toLinearMap

@[simp]
theorem laurentEuler_T (n : ℤ) : laurentEuler k (T n) = (n : k) • T n := by
  unfold laurentEuler
  rw [LinearMap.comp_apply, LinearMap.comp_apply]
  erw [show (AddMonoidAlgebra.coeffLinearEquiv k) (T n : k[T;T⁻¹]) = Finsupp.single n 1 from rfl,
    Finsupp.lsum_single]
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
noncomputable def laurentIntegral : k[T;T⁻¹] →ₗ[k] k :=
  Finsupp.lapply (0 : ℤ) ∘ₗ (AddMonoidAlgebra.coeffLinearEquiv k).toLinearMap

theorem laurentIntegral_T (n : ℤ) : laurentIntegral k (T n) = if n = 0 then 1 else 0 := by
  unfold laurentIntegral
  rw [LinearMap.comp_apply]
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

/-- `a ⊗ b ↦ a · t b'` sends `t⁻¹ ⊗ t − 1` to `1`. -/
theorem derivFunctional_laurent :
    derivFunctional (laurentEuler k) ((T (-1) : k[T;T⁻¹]) ⊗ₜ[k] (T 1 : k[T;T⁻¹]) - 1 ⊗ₜ 1) = 1 := by
  have h1 : laurentEuler k 1 = 0 := by rw [← T_zero, laurentEuler_T]; simp
  rw [map_sub]
  simp only [derivFunctional, TensorProduct.lift.tmul, LinearMap.compl₂_apply,
    LinearMap.mul_apply', h1, laurentEuler_T, Int.cast_one, one_smul, mul_zero, sub_zero]
  rw [← T_add, neg_add_cancel, T_zero]

/-- **No bialgebra structure on `J¹(k[t, 1/t])` is compatible with both jet sections**, for the
comultiplication `t ↦ t ⊗ t`, when `2 ≠ 0` in `k`. -/
theorem jet_laurent_no_bialgebra (h2 : (2 : k) ≠ 0)
    (Δ : jetModule k k[T;T⁻¹] →ₗ[k] jetModule k k[T;T⁻¹] ⊗[k] jetModule k k[T;T⁻¹])
    (hmul : ∀ a b, Δ (a * b) = Δ a * Δ b)
    (hl : ∀ a, Δ (jetSection k k[T;T⁻¹] a) =
      TensorProduct.map (jetSection k k[T;T⁻¹]).toLinearMap (jetSection k k[T;T⁻¹]).toLinearMap
        (Coalgebra.comul (R := k) a))
    (hr : ∀ a, Δ (jetSectionRight' k k[T;T⁻¹] a) =
      TensorProduct.map (jetSectionRight' k k[T;T⁻¹]).toLinearMap
        (jetSectionRight' k k[T;T⁻¹]).toLinearMap (Coalgebra.comul (R := k) a)) : False :=
  h2 <| two_eq_zero_of_groupLike k Δ hmul Coalgebra.comul
    (by rw [← T_zero, comul_T]) hl hr (T 1) (T (-1))
    (by rw [← T_add]; simp) (comul_T 1) (comul_T (-1)) (laurentEuler k) (laurentEuler_mul k)
    (laurentIntegral k) (by rw [derivFunctional_laurent, laurent_integral_one, mul_one])

end Laurent

section Polynomial

open Polynomial

variable (k : Type*) [CommRing k]

/-- **No bialgebra structure on `J¹(k[X])` is compatible with both jet sections**, when `X` is
primitive and `2 ≠ 0` in `k`. -/
theorem jet_polynomial_no_bialgebra_ring (h2 : (2 : k) ≠ 0)
    (Δ : jetModule k k[X] →ₗ[k] jetModule k k[X] ⊗[k] jetModule k k[X])
    (hmul : ∀ a b, Δ (a * b) = Δ a * Δ b)
    (ΔS : k[X] →ₗ[k] k[X] ⊗[k] k[X]) (hX : ΔS X = X ⊗ₜ 1 + 1 ⊗ₜ X)
    (hl : ∀ a, Δ (jetSection k k[X] a) =
      TensorProduct.map (jetSection k k[X]).toLinearMap (jetSection k k[X]).toLinearMap (ΔS a))
    (hr : ∀ a, Δ (jetSectionRight' k k[X] a) =
      TensorProduct.map (jetSectionRight' k k[X]).toLinearMap
        (jetSectionRight' k k[X]).toLinearMap (ΔS a)) : False := by
  have hD : ∀ a b : k[X], derivative (a * b) = a * derivative b + b * derivative a := by
    intro a b; rw [derivative_mul]; ring
  refine h2 (two_eq_zero_of_primitive k Δ hmul ΔS hl hr X hX derivative hD (lcoeff k 0) ?_)
  simp [derivFunctional]

end Polynomial

end QOU.LiftingDescent
