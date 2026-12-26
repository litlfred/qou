/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.AdicDeformation
import MathlibExt.FlatOfRegularComplete
import Mathlib.Algebra.Category.CommAlgCat.Basic

/-!
# One-parameter formal deformations

* `IsFormalDeformation h π`: the elementwise form of a deformation with one central parameter `h`.
* `IsFormalDeformation.isAdicDeformation`: for algebras over `k[[X]]`, with `k` a Noetherian ring,
  `O` flat over `k` and `h` the image of `X`, it implies the general form `IsAdicDeformation` for
  the ideal `(X)`. So star products over `k[[h]]` are deformations in the general sense.
* `isAdicDeformation_series`: the undeformed example, `O[[X]]` over a flat `k`-algebra `O`.

Flatness of `O` over `k` is necessary, because `O = A/hA` and flatness is stable under base change.
Over a field it always holds. Every `k`, Noetherian or not, has the elementwise form
(`isFormalDeformation_powerSeries`).

-- Ref: [yekutieli2015-twisted-dq] §1
-/

set_option autoImplicit false

namespace MathlibExt.AdicDeformation

universe w

/-- `A` is a formal deformation of the commutative ring `O` with parameter `h`: `h` is central
and not a zero divisor, `A/hA = O`, and `A` is `h`-adically complete and separated. -/
structure IsFormalDeformation {A O : Type w} [Ring A] [CommRing O] (h : A) (π : A →+* O) :
    Prop where
  central : ∀ x, h * x = x * h
  regular : ∀ x, h * x = 0 → x = 0
  surj : Function.Surjective π
  ker : ∀ x, π x = 0 ↔ ∃ y, x = h * y
  complete : ∀ s : ℕ → A, (∀ n, ∃ y, s (n + 1) - s n = h ^ (n + 1) * y) →
    ∃ x, ∀ n, ∃ y, x - s n = h ^ (n + 1) * y
  separated : ∀ x, (∀ n, ∃ y, x = h ^ (n + 1) * y) → x = 0

namespace IsFormalDeformation

variable {A O : Type w} [Ring A] [CommRing O] {h : A} {π : A →+* O}
  (H : IsFormalDeformation h π)

include H

theorem pow_central (n : ℕ) (x : A) : h ^ n * x = x * h ^ n :=
  ((show Commute h x from H.central x).pow_left n).eq

theorem pow_regular (n : ℕ) {x y : A} (e : h ^ n * x = h ^ n * y) : x = y := by
  induction n with
  | zero => simpa using e
  | succ n ih =>
    refine ih (sub_eq_zero.1 (H.regular _ ?_))
    rw [mul_sub, ← mul_assoc, ← mul_assoc, ← pow_succ', e, sub_self]

theorem map_h : π h = 0 := (H.ker h).2 ⟨1, (mul_one h).symm⟩

theorem map_pow_mul (n : ℕ) (x : A) : π (h ^ (n + 1) * x) = 0 := by
  rw [map_mul, map_pow, H.map_h, zero_pow (Nat.succ_ne_zero n), zero_mul]

end IsFormalDeformation

namespace IsFormalDeformation

variable {k A O : Type w} [CommRing k] [Ring A] [Algebra (PowerSeries k) A] [CommRing O]
  [Algebra (PowerSeries k) O]

theorem mem_fil_iff (n : ℕ) (x : A) :
    x ∈ (Ideal.span {(PowerSeries.X : PowerSeries k)} ^ n • ⊤ : Submodule (PowerSeries k) A) ↔
      ∃ y, x = algebraMap (PowerSeries k) A PowerSeries.X ^ n * y := by
  rw [Ideal.span_singleton_pow, Submodule.ideal_span_singleton_smul]
  constructor
  · rintro ⟨y, _, rfl⟩
    exact ⟨y, by rw [← map_pow, ← Algebra.smul_def]; rfl⟩
  · rintro ⟨y, rfl⟩
    exact ⟨y, trivial, by rw [← map_pow, ← Algebra.smul_def]; rfl⟩

omit [Algebra (PowerSeries k) O] in
/-- The adic form of completeness and separation, from the elementwise one. -/
theorem isAdicComplete {π : A →+* O}
    (H : IsFormalDeformation (algebraMap (PowerSeries k) A PowerSeries.X) π) :
    IsAdicComplete (Ideal.span {(PowerSeries.X : PowerSeries k)}) A where
  haus' := fun x hx => H.separated x fun n =>
    (mem_fil_iff _ _).1 (SModEq.zero.1 (hx (n + 1)))
  prec' := fun f hf => by
    obtain ⟨x, hx⟩ := H.complete (fun n => f (n + 1)) fun n => by
      obtain ⟨y, hy⟩ := (mem_fil_iff (n + 1) _).1 (SModEq.sub_mem.1 (hf (n + 1).le_succ))
      exact ⟨-y, by rw [mul_neg, ← hy, neg_sub]⟩
    refine ⟨x, fun n => ?_⟩
    refine (hf n.le_succ).trans (SModEq.sub_mem.2 ?_)
    have h1 := neg_mem ((mem_fil_iff (n + 1) _).2 (hx n))
    rw [neg_sub] at h1
    exact Submodule.smul_mono_left (Ideal.pow_le_pow_right n.le_succ) h1

end IsFormalDeformation

/-! ### The undeformed product -/

/-- Power series over `O` are a formal deformation of `O`, with the undeformed product. -/
theorem isFormalDeformation_powerSeries (O : Type w) [CommRing O] :
    IsFormalDeformation (PowerSeries.X : PowerSeries O) (PowerSeries.constantCoeff (R := O)) where
  central x := mul_comm _ _
  regular x hx := by
    ext n
    have := congrArg (PowerSeries.coeff (n + 1)) hx
    rwa [PowerSeries.coeff_succ_X_mul, map_zero] at this
  surj x := ⟨PowerSeries.C x, PowerSeries.constantCoeff_C x⟩
  ker x := PowerSeries.X_dvd_iff.symm
  complete s hs := by
    have stable : ∀ n k, ∀ m < n + 1,
        PowerSeries.coeff m (s (n + k)) = PowerSeries.coeff m (s n) := by
      intro n k m hm
      induction k with
      | zero => rfl
      | succ k ih =>
        have h := PowerSeries.X_pow_dvd_iff.1 (hs (n + k)) m (by omega)
        rw [map_sub, sub_eq_zero] at h
        exact h.trans ih
    refine ⟨PowerSeries.mk fun n => PowerSeries.coeff n (s n), fun n =>
      PowerSeries.X_pow_dvd_iff.2 fun m hm => ?_⟩
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 hm)
    rw [map_sub, PowerSeries.coeff_mk, stable m k m (Nat.lt_succ_self m), sub_self]
  separated x hx := by
    ext n
    rw [map_zero]
    exact PowerSeries.X_pow_dvd_iff.1 (hx n) n (Nat.lt_succ_self n)

/-! ### The general form -/

/-- Power series over a Noetherian ring form a Noetherian ring. -/
theorem isNoetherianRing_powerSeries (k : Type w) [CommRing k] [IsNoetherianRing k] :
    IsNoetherianRing (PowerSeries k) :=
  haveI : IsAdicComplete (Ideal.span {(PowerSeries.X : PowerSeries k)}) (PowerSeries k) :=
    IsFormalDeformation.isAdicComplete (isFormalDeformation_powerSeries k)
  RegularComplete.isNoetherianRing_of_complete (isFormalDeformation_powerSeries k).surj
    (isFormalDeformation_powerSeries k).ker

/-- **A one-parameter formal deformation is an adic deformation**, over a Noetherian ring `k`, if
`O` is flat over `k`. -/
theorem IsFormalDeformation.isAdicDeformation {k A O : Type w} [CommRing k] [IsNoetherianRing k]
    [Ring A] [Algebra (PowerSeries k) A] [CommRing O] [Algebra (PowerSeries k) O] [Algebra k O]
    [IsScalarTower k (PowerSeries k) O] [Module.Flat k O] {π : A →ₐ[PowerSeries k] O}
    (H : IsFormalDeformation (algebraMap (PowerSeries k) A PowerSeries.X) (π : A →+* O)) :
    IsAdicDeformation (Ideal.span {(PowerSeries.X : PowerSeries k)}) π where
  flat := by
    haveI := isNoetherianRing_powerSeries k
    haveI := H.isAdicComplete
    have hX : algebraMap (PowerSeries k) O PowerSeries.X = 0 := by
      rw [← π.commutes]; exact H.map_h
    -- `k[[X]]` acts on `O` through the constant coefficient
    have hsmul : ∀ (s : PowerSeries k) (o : O), s • o = PowerSeries.constantCoeff s • o := by
      intro s o
      obtain ⟨t, ht⟩ := PowerSeries.X_dvd_iff.2 (show PowerSeries.constantCoeff
        (s - algebraMap k (PowerSeries k) (PowerSeries.constantCoeff s)) = 0 by
          rw [map_sub, sub_eq_zero]; exact (PowerSeries.constantCoeff_C _).symm)
      rw [← algebraMap_smul (PowerSeries k) (PowerSeries.constantCoeff s) o, ← sub_eq_zero,
        ← sub_smul, ht, mul_smul, Algebra.smul_def, hX, zero_mul]
    let π' : A →ₛₗ[(PowerSeries.constantCoeff : PowerSeries k →+* k)] O :=
      { toFun := π, map_add' := map_add π,
        map_smul' := fun s a => (map_smul π s a).trans (hsmul s _) }
    refine RegularComplete.flat_of_regular_complete (x := PowerSeries.X) (fun a ha => ?_)
      (isFormalDeformation_powerSeries k).surj
      (fun s hs => ((isFormalDeformation_powerSeries k).ker s).1 hs) (π := π') H.surj fun a ha => ?_
    · exact H.regular a (by rwa [Algebra.smul_def] at ha)
    · obtain ⟨y, hy⟩ := (H.ker a).1 ha
      exact ⟨y, by rw [Algebra.smul_def]; exact hy⟩
  complete := H.isAdicComplete
  surj := H.surj
  ker x := by
    have h := IsFormalDeformation.mem_fil_iff (k := k) 1 x
    rw [pow_one, pow_one] at h
    exact (H.ker x).trans h.symm

/-! ### `O[[X]]` as an algebra over `k[[X]]` -/

section Series

variable (k : Type w) [CommRing k] (O P : Type w) [CommRing O] [Algebra k O] [CommRing P]
  [Algebra k P]

/-- `O` as an algebra over `k[[X]]` on which `X` acts as zero. -/
def AtZero (_ : Type w) (O : Type w) : Type w := O

/-- `O[[X]]` as an algebra over `k[[X]]`. -/
def Series (_ : Type w) (O : Type w) : Type w := PowerSeries O

instance : CommRing (AtZero k O) := inferInstanceAs (CommRing O)

noncomputable instance : Algebra (PowerSeries k) (AtZero k O) :=
  ((algebraMap k O).comp PowerSeries.constantCoeff).toAlgebra

instance : Algebra k (AtZero k O) := inferInstanceAs (Algebra k O)

instance : IsScalarTower k (PowerSeries k) (AtZero k O) :=
  .of_algebraMap_eq fun r => (congrArg (algebraMap k O) (PowerSeries.constantCoeff_C r)).symm

instance [h : Module.Flat k O] : Module.Flat k (AtZero k O) := h

noncomputable instance : CommRing (Series k O) := inferInstanceAs (CommRing (PowerSeries O))

noncomputable instance : Algebra (PowerSeries k) (Series k O) :=
  (PowerSeries.map (algebraMap k O)).toAlgebra

variable {O P}

/-- Functoriality of `AtZero`. -/
def AtZero.map (f : O →ₐ[k] P) : AtZero k O →ₐ[PowerSeries k] AtZero k P :=
  { (f : O →+* P) with commutes' := fun r => f.commutes (PowerSeries.constantCoeff r) }

/-- Functoriality of `Series`. -/
noncomputable def Series.map (f : O →ₐ[k] P) : Series k O →ₐ[PowerSeries k] Series k P :=
  { PowerSeries.map (f : O →+* P) with
    commutes' := fun r => PowerSeries.ext fun n => by
      change PowerSeries.coeff n (PowerSeries.map (f : O →+* P) (PowerSeries.map _ r)) =
        PowerSeries.coeff n (PowerSeries.map _ r)
      rw [PowerSeries.coeff_map, PowerSeries.coeff_map, PowerSeries.coeff_map]
      exact f.commutes _ }

theorem Series.coeff_map (f : O →ₐ[k] P) (x : Series k O) (n : ℕ) :
    PowerSeries.coeff n (Series.map k f x : PowerSeries P) =
      f (PowerSeries.coeff n (x : PowerSeries O)) := PowerSeries.coeff_map _ _ _

variable (O)

/-- The constant coefficient. -/
noncomputable def Series.eval : Series k O →ₐ[PowerSeries k] AtZero k O :=
  { (PowerSeries.constantCoeff : PowerSeries O →+* O) with
    commutes' := fun r => by
      change PowerSeries.constantCoeff (PowerSeries.map (algebraMap k O) r) = _
      rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, PowerSeries.coeff_map,
        PowerSeries.coeff_zero_eq_constantCoeff_apply]
      rfl }

theorem Series.eval_map (f : O →ₐ[k] P) (x : Series k O) :
    Series.eval k P (Series.map k f x) = AtZero.map k f (Series.eval k O x) := by
  change PowerSeries.constantCoeff (PowerSeries.map (f : O →+* P) x) = f (PowerSeries.constantCoeff x)
  rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, PowerSeries.coeff_map,
    PowerSeries.coeff_zero_eq_constantCoeff_apply]
  rfl

/-- **The undeformed product**: `O[[X]]` is a deformation of `O` over `k[[X]]`, for
`O` flat over the Noetherian ring `k`. -/
theorem isAdicDeformation_series [IsNoetherianRing k] [Module.Flat k O] :
    IsAdicDeformation (Ideal.span {(PowerSeries.X : PowerSeries k)}) (Series.eval k O) := by
  refine IsFormalDeformation.isAdicDeformation ?_
  have e : algebraMap (PowerSeries k) (Series k O) PowerSeries.X = (PowerSeries.X : PowerSeries O) :=
    PowerSeries.map_X _
  rw [e]
  exact isFormalDeformation_powerSeries O

/-- A presheaf of commutative algebras over `k` is flat if its sections are flat over `k`. -/
def IsFlatPresheaf {C : Type*} [CategoryTheory.Category C]
    (𝒪 : CategoryTheory.Functor C (CommAlgCat.{w} k)) : Prop :=
  ∀ T, Module.Flat k (𝒪.obj T)

variable {k} in
/-- The undeformed product, on the sections of a flat presheaf. -/
theorem IsFlatPresheaf.isAdicDeformation_series [IsNoetherianRing k] {C : Type*}
    [CategoryTheory.Category C] {𝒪 : CategoryTheory.Functor C (CommAlgCat.{w} k)}
    (h : IsFlatPresheaf k 𝒪) (T : C) :
    IsAdicDeformation (Ideal.span {(PowerSeries.X : PowerSeries k)}) (Series.eval k (𝒪.obj T)) :=
  haveI := h T
  AdicDeformation.isAdicDeformation_series k (𝒪.obj T)

end Series

end MathlibExt.AdicDeformation
