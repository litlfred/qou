/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.RingTheory.AdicCompletion.Basic
import Mathlib.RingTheory.Flat.Basic
import Mathlib.LinearAlgebra.TensorProduct.RightExactness
import Mathlib.Algebra.Algebra.Operations

/-!
# Deformations of a commutative algebra over an adic parameter algebra

Let `R` be a commutative ring and `𝔞` an ideal of `R`, for example the maximal ideal of a
complete Noetherian local ring. An associative `R`-algebra `A` is a deformation of a commutative
`R`-algebra `O` when it is flat over `R`, `𝔞`-adically complete, and `A/𝔞A = O`
(`IsAdicDeformation`).

* `IsAdicDeformation.isUnit_of_sub_one_mem`: elements congruent to `1` modulo `𝔞A` are invertible.
* `IsAdicDeformation.symbol`: the symbol `𝔞ⁿA → (𝔞ⁿ/𝔞ⁿ⁺¹) ⊗ O`, with kernel `𝔞ⁿ⁺¹A`
  (`symbol_eq_zero`), onto (`exists_symbol_eq`), insensitive to multiplication by elements
  congruent to `1` (`symbol_mul_mul`) and natural (`symbol_map`). Flatness is what makes it well
  defined.

`R` is not assumed Noetherian or local, nor `𝔞` finitely generated.

-- Ref: [yekutieli2015-twisted-dq] §1 (associative deformations over a parameter algebra)
-/

set_option autoImplicit false

open TensorProduct

namespace MathlibExt.AdicDeformation

universe u v w

variable {R : Type u} [CommRing R] (𝔞 : Ideal R)

/-- `A` is an associative deformation of the commutative algebra `O` over `R`, with respect to the
ideal `𝔞`: flat, `𝔞`-adically complete, with reduction `O` modulo `𝔞`. -/
structure IsAdicDeformation {A : Type v} {O : Type w} [Ring A] [Algebra R A] [CommRing O]
    [Algebra R O] (π : A →ₐ[R] O) : Prop where
  flat : Module.Flat R A
  complete : IsAdicComplete 𝔞 A
  surj : Function.Surjective π
  ker : ∀ x, π x = 0 ↔ x ∈ (𝔞 • ⊤ : Submodule R A)

/-- The `n`-th step `𝔞ⁿA` of the adic filtration. -/
abbrev fil (A : Type v) [Ring A] [Algebra R A] (n : ℕ) : Submodule R A := 𝔞 ^ n • ⊤

/-- The graded piece `𝔞ⁿ/𝔞ⁿ⁺¹` of the parameter algebra. -/
abbrev grPiece (n : ℕ) : Type u := (𝔞 ^ n : Ideal R) ⧸ (𝔞 • ⊤ : Submodule R (𝔞 ^ n : Ideal R))

section Filtration

variable {A : Type v} [Ring A] [Algebra R A] {𝔞}

theorem fil_zero : fil 𝔞 A 0 = ⊤ := by rw [fil, pow_zero, Ideal.one_eq_top, Submodule.top_smul]

theorem fil_succ_le (n : ℕ) : fil 𝔞 A (n + 1) ≤ fil 𝔞 A n :=
  Submodule.smul_mono_left (Ideal.pow_le_pow_right n.le_succ)

theorem fil_mul {m n : ℕ} {x y : A} (hx : x ∈ fil 𝔞 A m) (hy : y ∈ fil 𝔞 A n) :
    x * y ∈ fil 𝔞 A (m + n) := by
  induction hx using Submodule.smul_induction_on' with
  | smul r hr a _ =>
    induction hy using Submodule.smul_induction_on' with
    | smul s hs b _ =>
      rw [smul_mul_smul_comm]
      exact Submodule.smul_mem_smul (pow_add 𝔞 m n ▸ Ideal.mul_mem_mul hr hs) trivial
    | add b _ c _ hb hc => rw [mul_add]; exact add_mem hb hc
  | add a _ b _ ha hb => rw [add_mul]; exact add_mem ha hb

theorem fil_mul_left {n : ℕ} (x : A) {y : A} (hy : y ∈ fil 𝔞 A n) : x * y ∈ fil 𝔞 A n := by
  have h := fil_mul (m := 0) (x := x) (by rw [fil_zero]; trivial) hy
  rwa [zero_add] at h

theorem fil_mul_right {n : ℕ} {x : A} (y : A) (hx : x ∈ fil 𝔞 A n) : x * y ∈ fil 𝔞 A n :=
  fil_mul (n := 0) hx (by rw [fil_zero]; trivial)

theorem smul_mem_fil_succ {n : ℕ} {r : R} (hr : r ∈ 𝔞 ^ n) {x : A}
    (hx : x ∈ (𝔞 • ⊤ : Submodule R A)) : r • x ∈ fil 𝔞 A (n + 1) := by
  induction hx using Submodule.smul_induction_on' with
  | smul s hs a _ =>
    rw [smul_smul]
    exact Submodule.smul_mem_smul (pow_succ 𝔞 n ▸ Ideal.mul_mem_mul hr hs) trivial
  | add a _ b _ ha hb => rw [smul_add]; exact add_mem ha hb

theorem fil_map {B : Type*} [Ring B] [Algebra R B] (φ : A →ₐ[R] B) {n : ℕ} {x : A}
    (hx : x ∈ fil 𝔞 A n) : φ x ∈ fil 𝔞 B n := by
  induction hx using Submodule.smul_induction_on' with
  | smul r hr a _ => rw [map_smul]; exact Submodule.smul_mem_smul hr trivial
  | add a _ b _ ha hb => rw [map_add]; exact add_mem ha hb

theorem fil_pow {x : A} (hx : x ∈ fil 𝔞 A 1) (n : ℕ) : x ^ n ∈ fil 𝔞 A n := by
  induction n with
  | zero => rw [fil_zero]; trivial
  | succ n ih => rw [pow_succ]; exact fil_mul ih hx

end Filtration

section Symbol

variable (A : Type v) (O : Type w) [Ring A] [Algebra R A] [CommRing O] [Algebra R O]

/-- `𝔞ⁿ ⊗ A → A`, `r ⊗ x ↦ r x`. -/
noncomputable def toFil (n : ℕ) : (𝔞 ^ n : Ideal R) ⊗[R] A →ₗ[R] A :=
  (TensorProduct.lid R A).toLinearMap ∘ₗ (Submodule.subtype (𝔞 ^ n)).rTensor A

@[simp] theorem toFil_tmul (n : ℕ) (r : (𝔞 ^ n : Ideal R)) (x : A) :
    toFil 𝔞 A n (r ⊗ₜ x) = r.1 • x := rfl

theorem range_toFil (n : ℕ) : LinearMap.range (toFil 𝔞 A n) = fil 𝔞 A n := by
  refine le_antisymm ?_ (Submodule.smul_le.mpr fun r hr x _ => ⟨⟨r, hr⟩ ⊗ₜ x, rfl⟩)
  rintro _ ⟨t, rfl⟩
  induction t with
  | zero => rw [map_zero]; exact zero_mem _
  | add x y hx hy => rw [map_add]; exact add_mem hx hy
  | tmul r x => exact Submodule.smul_mem_smul r.2 trivial

theorem toFil_injective [Module.Flat R A] (n : ℕ) : Function.Injective (toFil 𝔞 A n) :=
  (TensorProduct.lid R A).injective.comp
    (Module.Flat.rTensor_preserves_injective_linearMap _ (Submodule.subtype_injective _))

variable {A O}

/-- `𝔞ⁿ ⊗ A → (𝔞ⁿ/𝔞ⁿ⁺¹) ⊗ O`. -/
noncomputable def grMap (π : A →ₐ[R] O) (n : ℕ) :
    (𝔞 ^ n : Ideal R) ⊗[R] A →ₗ[R] grPiece 𝔞 n ⊗[R] O :=
  TensorProduct.map (Submodule.mkQ _) π.toLinearMap

/-- The symbol of an element of `𝔞ⁿA`: `Σ rᵢ xᵢ ↦ Σ [rᵢ] ⊗ π(xᵢ)`. -/
noncomputable def symbol (π : A →ₐ[R] O) (n : ℕ) : A → grPiece 𝔞 n ⊗[R] O :=
  Function.extend (toFil 𝔞 A n) (grMap 𝔞 π n) 0

variable {𝔞} {π : A →ₐ[R] O}

namespace IsAdicDeformation

variable (H : IsAdicDeformation 𝔞 π)

include H

theorem symbol_toFil {n : ℕ} (t : (𝔞 ^ n : Ideal R) ⊗[R] A) :
    symbol 𝔞 π n (toFil 𝔞 A n t) = grMap 𝔞 π n t :=
  haveI := H.flat
  (toFil_injective 𝔞 A n).extend_apply _ _ t

omit H [CommRing O] [Algebra R O] in
theorem exists_toFil {n : ℕ} {x : A} (hx : x ∈ fil 𝔞 A n) : ∃ t, toFil 𝔞 A n t = x := by
  rwa [← range_toFil] at hx

theorem symbol_add {n : ℕ} {x y : A} (hx : x ∈ fil 𝔞 A n) (hy : y ∈ fil 𝔞 A n) :
    symbol 𝔞 π n (x + y) = symbol 𝔞 π n x + symbol 𝔞 π n y := by
  obtain ⟨s, rfl⟩ := exists_toFil hx
  obtain ⟨t, rfl⟩ := exists_toFil hy
  rw [← map_add, H.symbol_toFil, H.symbol_toFil, H.symbol_toFil, map_add]

theorem symbol_eq_zero_of_mem {n : ℕ} {x : A} (hx : x ∈ fil 𝔞 A (n + 1)) :
    symbol 𝔞 π n x = 0 := by
  induction hx using Submodule.smul_induction_on' with
  | smul r hr a _ =>
    rw [pow_succ] at hr
    induction hr using Submodule.mul_induction_on' with
    | mem_mul_mem r hr s hs =>
      have h := H.symbol_toFil (n := n) (⟨r, hr⟩ ⊗ₜ (s • a))
      rw [toFil_tmul, smul_smul] at h
      rw [h, grMap, TensorProduct.map_tmul, AlgHom.toLinearMap_apply,
        (H.ker _).2 (Submodule.smul_mem_smul hs trivial), tmul_zero]
    | add r hr s hs h1 h2 =>
      rw [← pow_succ] at hr hs
      rw [add_smul, H.symbol_add (fil_succ_le n (Submodule.smul_mem_smul hr trivial))
        (fil_succ_le n (Submodule.smul_mem_smul hs trivial)), h1, h2, add_zero]
  | add a ha b hb h1 h2 =>
    rw [H.symbol_add (fil_succ_le n ha) (fil_succ_le n hb), h1, h2, add_zero]

/-- **The kernel of the symbol on `𝔞ⁿA` is `𝔞ⁿ⁺¹A`.** -/
theorem symbol_eq_zero {n : ℕ} {x : A} (hx : x ∈ fil 𝔞 A n) :
    symbol 𝔞 π n x = 0 ↔ x ∈ fil 𝔞 A (n + 1) := by
  refine ⟨fun h => ?_, H.symbol_eq_zero_of_mem⟩
  obtain ⟨t, rfl⟩ := exists_toFil hx
  rw [H.symbol_toFil] at h
  have hk : t ∈ LinearMap.ker (TensorProduct.map (Submodule.mkQ
      (𝔞 • ⊤ : Submodule R (𝔞 ^ n : Ideal R))) π.toLinearMap) := h
  rw [TensorProduct.map_ker (f := Submodule.subtype _)
    (f' := (LinearMap.ker π.toLinearMap).subtype)
    (LinearMap.exact_subtype_mkQ _) (Submodule.mkQ_surjective _)
    (LinearMap.exact_subtype_ker_map _) H.surj] at hk
  obtain ⟨a, ⟨s, rfl⟩, b, ⟨s', rfl⟩, rfl⟩ := Submodule.mem_sup.mp hk
  clear hk h hx
  rw [map_add]
  refine add_mem ?_ ?_
  · induction s with
    | zero => rw [map_zero, map_zero]; exact zero_mem _
    | add x y hx hy => rw [map_add, map_add]; exact add_mem hx hy
    | tmul r x =>
      rw [LinearMap.lTensor_tmul, toFil_tmul]
      exact smul_mem_fil_succ r.2 ((H.ker _).1 x.2)
  · induction s' with
    | zero => rw [map_zero, map_zero]; exact zero_mem _
    | add x y hx hy => rw [map_add, map_add]; exact add_mem hx hy
    | tmul r x =>
      rw [LinearMap.rTensor_tmul, toFil_tmul]
      have hr : (r.1 : (𝔞 ^ n : Ideal R)).1 ∈ 𝔞 ^ (n + 1) := by
        have h := Submodule.mem_map_of_mem (f := (𝔞 ^ n : Ideal R).subtype) r.2
        rwa [Submodule.map_smul'', Submodule.map_top, Submodule.range_subtype, smul_eq_mul,
          ← pow_succ'] at h
      exact Submodule.smul_mem_smul hr trivial

/-- **The symbol is onto.** -/
theorem exists_symbol_eq (n : ℕ) (l : grPiece 𝔞 n ⊗[R] O) :
    ∃ x ∈ fil 𝔞 A n, symbol 𝔞 π n x = l := by
  obtain ⟨t, rfl⟩ := TensorProduct.map_surjective (Submodule.mkQ_surjective
    (𝔞 • ⊤ : Submodule R (𝔞 ^ n : Ideal R))) (g' := π.toLinearMap) H.surj l
  exact ⟨toFil 𝔞 A n t, by rw [← range_toFil]; exact ⟨t, rfl⟩, H.symbol_toFil t⟩

/-- Multiplying by elements congruent to `1` does not change the symbol. -/
theorem symbol_mul_mul {n : ℕ} {x : A} (hx : x ∈ fil 𝔞 A n) (a b : A) (h : π a * π b = 1) :
    symbol 𝔞 π n (a * x * b) = symbol 𝔞 π n x := by
  obtain ⟨t, rfl⟩ := exists_toFil hx
  have e : a * toFil 𝔞 A n t * b =
      toFil 𝔞 A n ((LinearMap.mulLeftRight R (a, b)).lTensor _ t) := by
    clear hx
    induction t with
    | zero => simp
    | add x y hx hy =>
      rw [map_add, mul_add, add_mul, hx, hy, map_add, map_add]
    | tmul r x => simp [LinearMap.mulLeftRight_apply]
  rw [e, H.symbol_toFil, H.symbol_toFil]
  clear e hx
  induction t with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul r x =>
    simp only [LinearMap.lTensor_tmul, grMap, TensorProduct.map_tmul, AlgHom.toLinearMap_apply,
      LinearMap.mulLeftRight_apply, map_mul]
    rw [mul_right_comm, h, one_mul]

/-- The symbol is natural in the deformation. -/
theorem symbol_map {B : Type*} {P : Type*} [Ring B] [Algebra R B] [CommRing P] [Algebra R P]
    {ρ : B →ₐ[R] P} (H' : IsAdicDeformation 𝔞 ρ) (φ : A →ₐ[R] B) (f : O →ₐ[R] P)
    (e : ∀ x, ρ (φ x) = f (π x)) {n : ℕ} {x : A} (hx : x ∈ fil 𝔞 A n) :
    symbol 𝔞 ρ n (φ x) = f.toLinearMap.lTensor _ (symbol 𝔞 π n x) := by
  obtain ⟨t, rfl⟩ := exists_toFil hx
  have e' : φ (toFil 𝔞 A n t) = toFil 𝔞 B n (φ.toLinearMap.lTensor _ t) := by
    clear hx
    induction t with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul r x => simp
  rw [e', H'.symbol_toFil, H.symbol_toFil]
  clear e' hx
  induction t with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul r x => simp [grMap, e]

/-! ### Completeness -/

theorem separated {x : A} (hx : ∀ n, x ∈ fil 𝔞 A n) : x = 0 :=
  haveI := H.complete
  IsHausdorff.haus (I := 𝔞) inferInstance x fun n => SModEq.zero.mpr (hx n)

/-- A sequence whose `n`-th difference lies in `𝔞ⁿ⁺¹A` converges. -/
theorem exists_lim (s : ℕ → A) (hs : ∀ n, s (n + 1) - s n ∈ fil 𝔞 A (n + 1)) :
    ∃ x, ∀ n, x - s n ∈ fil 𝔞 A (n + 1) := by
  haveI := H.complete
  have mono : ∀ {m n : ℕ}, m ≤ n → fil 𝔞 A n ≤ fil 𝔞 A m := fun h =>
    Submodule.smul_mono_left (Ideal.pow_le_pow_right h)
  have hs' : ∀ m k, s (m + k) - s m ∈ fil 𝔞 A (m + 1) := fun m k => by
    induction k with
    | zero => rw [add_zero, sub_self]; exact zero_mem _
    | succ k ih =>
      have h := add_mem (mono (by omega) (hs (m + k))) ih
      rwa [sub_add_sub_cancel] at h
  obtain ⟨x, hx⟩ := IsPrecomplete.prec (I := 𝔞) (M := A) inferInstance (f := s) fun {m n} h => by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [SModEq.sub_mem, ← neg_mem_iff, neg_sub]
    exact mono m.le_succ (hs' m k)
  refine ⟨x, fun n => ?_⟩
  have h1 := SModEq.sub_mem.mp (hx (n + 1))
  have h2 := add_mem (neg_mem h1) (hs n)
  rwa [neg_sub, sub_add_sub_cancel] at h2

/-- **Elements congruent to `1` modulo `𝔞A` are invertible.** -/
theorem isUnit_of_sub_one_mem {x : A} (hx : x - 1 ∈ fil 𝔞 A 1) : IsUnit x := by
  set t : A := 1 - x with ht
  have htm : t ∈ fil 𝔞 A 1 := by rw [ht, ← neg_sub]; exact neg_mem hx
  obtain ⟨z, hz⟩ := H.exists_lim (fun n => ∑ m ∈ Finset.range (n + 1), t ^ m) fun n => by
    dsimp only
    rw [Finset.sum_range_succ _ (n + 1), add_sub_cancel_left]
    exact fil_pow htm (n + 1)
  have e1 : x = 1 - t := by rw [ht, sub_sub_cancel]
  refine isUnit_iff_exists.2 ⟨z, ?_, ?_⟩ <;> rw [← sub_eq_zero] <;>
    refine H.separated fun n => fil_succ_le n ?_
  · have h1 : (1 - t) * (∑ m ∈ Finset.range (n + 1), t ^ m) = 1 - t ^ (n + 1) := mul_neg_geom_sum t _
    have h2 := sub_mem (fil_mul_left (1 - t) (hz n)) (fil_pow htm (n + 1))
    rw [mul_sub, h1] at h2
    rw [e1]
    convert h2 using 1
    abel
  · have h1 : (∑ m ∈ Finset.range (n + 1), t ^ m) * (1 - t) = 1 - t ^ (n + 1) := geom_sum_mul_neg t _
    have h2 := sub_mem (fil_mul_right (1 - t) (hz n)) (fil_pow htm (n + 1))
    rw [sub_mul, h1] at h2
    rw [e1]
    convert h2 using 1
    abel

theorem mem_fil_one {x : A} : π x = 0 ↔ x ∈ fil 𝔞 A 1 := by rw [H.ker, fil, pow_one]

end IsAdicDeformation

end Symbol

end MathlibExt.AdicDeformation
