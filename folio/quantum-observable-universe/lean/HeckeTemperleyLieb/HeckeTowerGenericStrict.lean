/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.HeckeTowerWitness
import HeckeTemperleyLieb.MarkovTraceRadical

/-!
# The presented Hecke tower at generic `(R, h)`: strict growth and non-faithfulness

Bean `qou-styr`. `HeckeTowerWitnessStrict.twH_lt_succ` proves `twH n < twH (n+1)` only over a
characteristic-zero field at `h = q - q⁻¹`, `q` generic, because its separator is the colimit of
semisimple Hecke algebras. `HeckeTowerWitnessStrict.eq_of_braid_of_comm` shows a separator must
be non-commutative. This file gives one over **every nontrivial commutative ring `R` and every
`h : R`**.

## The model: the coset (permutation) representation, with scalars extended by a root

Let `R' = Hecke2 R h = R[z]/(z² - h z - 1)` (`HeckeRankTwoMarkov`), so `z = sigma` is a root of
the Hecke quadratic; `R'` is commutative and free of rank 2 over `R`. On `V = ℕ →₀ R'` (basis
`e_j`) let the `m`-th generator act by

  `T_m e_m = e_{m+1}`,  `T_m e_{m+1} = e_m + h e_{m+1}`,  `T_m e_j = z e_j` otherwise.

This is the representation on the cosets `H_∞ / H_{1..∞}` (induced from the one-dimensional
representation `T ↦ z`). It satisfies the quadratic, braid and far relations
(`T_quad`, `T_braid`, `T_far`), so the tower maps to `Module.End R' V` (`rep`), an `R`-algebra
that is **not** commutative.

## Results

* `twH_lt_succ_generic`: `twH h n < twH h (n+1)` for every `n`, every nontrivial `CommRing R`,
  every `h`. Every element of `twH h n` sends `e_{n+1}` into `R'·e_{n+1}` (generators `m < n`
  act on it by `z`), while `T_n e_{n+1} = e_n + h e_{n+1}` does not.
* `not_isFaithful_generic`: `heckeTowerMarkovTrace h z hz` is not faithful for every
  nontrivial `R`, every `h` and every root `z`. Witness `σ₀ - σ₁` (radical: the trace factors
  through `collapse`; nonzero: `T_0 e_0 = e_1` but `T_1 e_0 = z e_0`).

These are the two legs of `qou-styr`. No field, no characteristic, no genericity on `h`.

-- Ref: [geckpfeiffer2000] Geck–Pfeiffer, *Characters of Finite Coxeter Groups and
--      Iwahori–Hecke Algebras*, §4.4 (Hecke relations), §9.1 (induced modules).
-/

namespace QOU.MathlibExt.HeckeTowerGenericStrict

open QOU.MathlibExt.HeckeTowerWitness QOU.MathlibExt.HeckeRankTwoMarkov
open QOU.MathlibExt.HeckeRankTwoMarkov.Hecke2
open QOU.MathlibExt.MarkovTraceRadical

variable {R : Type*} [CommRing R] (h : R)

/-- The scalar ring `R' = R[z]/(z² - h z - 1)`. -/
abbrev R' := Hecke2 R h

/-- The root `z` of the Hecke quadratic in `R'`. -/
abbrev zr : R' h := (sigma : Hecke2 R h)

/-- The parameter `h` in `R'`. -/
abbrev hr : R' h := algebraMap R (R' h) h

theorem zr_sq : zr h * zr h = hr h * zr h + 1 := by
  rw [sigma_sq, Algebra.smul_def]

/-- The module `V = ℕ →₀ R'`, basis `e_j = single j 1`. -/
abbrev V := ℕ →₀ R' h

/-- The basis vector `e_j`. -/
noncomputable abbrev e (j : ℕ) : V h := Finsupp.single j 1

/-- The image of `e_j` under the `m`-th generator. -/
noncomputable def img (m j : ℕ) : V h :=
  if j = m then e h (m + 1) else if j = m + 1 then e h m + hr h • e h (m + 1) else zr h • e h j

/-- The `m`-th generator acting on `V`. -/
noncomputable def T (m : ℕ) : Module.End (R' h) (V h) :=
  Finsupp.linearCombination (R' h) (img h m)

theorem T_e (m j : ℕ) : T h m (e h j) = img h m j := by
  simp [T, e, Finsupp.linearCombination_single]

theorem ext_e {f g : Module.End (R' h) (V h)} (H : ∀ j, f (e h j) = g (e h j)) : f = g :=
  Finsupp.basisSingleOne.ext fun j => by simpa [e] using H j

theorem smul_e_smul (a b : R' h) (j : ℕ) : a • b • e h j = (a * b) • e h j := smul_smul _ _ _

theorem img_self (m : ℕ) : img h m m = e h (m + 1) := by simp [img]
theorem img_succ (m : ℕ) : img h m (m + 1) = e h m + hr h • e h (m + 1) := by simp [img]
theorem img_other (m j : ℕ) (h1 : j ≠ m) (h2 : j ≠ m + 1) : img h m j = zr h • e h j := by
  simp [img, h1, h2]

/-- **Quadratic relation** `T_m² = h T_m + 1`. -/
theorem T_quad (m : ℕ) : T h m * T h m = h • T h m + 1 := by
  refine ext_e h fun j => ?_
  have hz := zr_sq h
  simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply,
    Module.End.one_apply, T_e]
  rw [← algebraMap_smul (R' h) h]
  rcases eq_or_ne j m with rfl | h1
  · simp only [img_self, T_e, img_succ]
    module
  rcases eq_or_ne j (m + 1) with rfl | h2
  · simp only [img_succ, map_add, map_smul, T_e, img_self]
    module
  · simp only [img_other h m j h1 h2, map_smul, T_e]
    linear_combination (norm := module) hz • e h j

/-- **Braid relation** `T_{m+1} T_m T_{m+1} = T_m T_{m+1} T_m`. -/
theorem T_braid (m : ℕ) :
    T h (m + 1) * T h m * T h (m + 1) = T h m * T h (m + 1) * T h m := by
  refine ext_e h fun j => ?_
  have hz := zr_sq h
  simp only [Module.End.mul_apply]
  rcases eq_or_ne j m with rfl | h1
  · simp only [T_e, img_self, img_succ, map_add, map_smul,
      img_other h (j + 1) j (by omega) (by omega),
      img_other h j (j + 1 + 1) (by omega) (by omega)]
    try module
  rcases eq_or_ne j (m + 1) with rfl | h2
  · simp only [T_e, img_self, img_succ, map_add, map_smul,
      img_other h m (m + 1 + 1) (by omega) (by omega),
      img_other h (m + 1) m (by omega) (by omega)]
    try module
  rcases eq_or_ne j (m + 2) with rfl | h3
  · have hz2 : hr h * (zr h * zr h) = hr h * (hr h * zr h + 1) := by rw [hz]
    simp only [T_e, img_self, img_succ, map_add, map_smul,
      img_other h m (m + 2) (by omega) (by omega),
      img_other h (m + 1) m (by omega) (by omega),
      show m + 1 + 1 = m + 2 from rfl]
    linear_combination (norm := module) hz2.symm • e h (m + 2)
  · simp only [T_e, map_smul, img_other h m j h1 h2,
      img_other h (m + 1) j h2 (by omega)]
    try module

/-- **Far commutation** `T_m T_k = T_k T_m` for `k + 1 < m`. -/
theorem T_far (m k : ℕ) (hk : k + 1 < m) : T h m * T h k = T h k * T h m := by
  refine ext_e h fun j => ?_
  simp only [Module.End.mul_apply]
  rcases eq_or_ne j k with rfl | h1
  · simp only [T_e, img_self, map_smul, img_other h m j (by omega) (by omega),
      img_other h m (j + 1) (by omega) (by omega)]
    try module
  rcases eq_or_ne j (k + 1) with rfl | h2
  · simp only [T_e, img_succ, map_add, map_smul, img_other h m k (by omega) (by omega),
      img_other h m (k + 1) (by omega) (by omega)]
    try module
  rcases eq_or_ne j m with rfl | h3
  · simp only [T_e, img_self, map_smul, img_other h k j (by omega) (by omega),
      img_other h k (j + 1) (by omega) (by omega)]
    try module
  rcases eq_or_ne j (m + 1) with rfl | h4
  · simp only [T_e, img_succ, map_add, map_smul, img_other h k m (by omega) (by omega),
      img_other h k (m + 1) (by omega) (by omega)]
    try module
  · simp only [T_e, map_smul, img_other h m j h3 h4, img_other h k j h1 h2]
    try module

/-- **The coset representation of the presented tower**, at any `(R, h)`. -/
noncomputable def rep : HeckeTower R h →ₐ[R] Module.End (R' h) (V h) :=
  RingQuot.liftAlgHom R
    ⟨FreeAlgebra.lift R (T h), by
      intro x y hxy
      induction hxy with
      | quad m =>
          simp only [fgen, map_mul, FreeAlgebra.lift_ι_apply, map_add, map_smul, map_one]
          exact T_quad h m
      | braid m =>
          simp only [fgen, map_mul, FreeAlgebra.lift_ι_apply]
          exact T_braid h m
      | far m k hk =>
          simp only [fgen, map_mul, FreeAlgebra.lift_ι_apply]
          exact T_far h m k hk⟩

@[simp] theorem rep_twGen (m : ℕ) : rep h (twGen h m) = T h m := by
  simp [rep, twGen, fgen]

theorem one_ne_zero' [Nontrivial R] : (1 : R' h) ≠ 0 := by
  intro h01
  have := congrArg Hecke2.const h01
  exact one_ne_zero this

/-- The operators that send `e_{n+1}` into the line `R'·e_{n+1}`: an `R`-subalgebra. -/
noncomputable def lineStab (n : ℕ) : Subalgebra R (Module.End (R' h) (V h)) where
  carrier := {f | ∃ c : R' h, f (e h (n + 1)) = c • e h (n + 1)}
  mul_mem' := by
    rintro f g ⟨c, hc⟩ ⟨d, hd⟩
    exact ⟨d * c, by rw [Module.End.mul_apply, hd, map_smul, hc, smul_smul]⟩
  add_mem' := by
    rintro f g ⟨c, hc⟩ ⟨d, hd⟩
    exact ⟨c + d, by rw [LinearMap.add_apply, hc, hd, add_smul]⟩
  algebraMap_mem' := by
    intro r
    exact ⟨algebraMap R (R' h) r, by
      rw [Module.algebraMap_end_apply, algebraMap_smul]⟩

theorem twH_le_lineStab (n : ℕ) : twH h n ≤ (lineStab h n).comap (rep h) := by
  refine Algebra.adjoin_le ?_
  rintro _ ⟨m, hm, rfl⟩
  have hm' : m < n := hm
  refine ⟨zr h, ?_⟩
  show rep h (twGen h m) (e h (n + 1)) = _
  rw [rep_twGen, T_e, img_other h m (n + 1) (by omega) (by omega)]

theorem T_notMem_lineStab [Nontrivial R] (n : ℕ) : T h n ∉ lineStab h n := by
  rintro ⟨c, hc⟩
  rw [T_e, img_succ] at hc
  have := congrArg (fun v : V h => v n) hc
  simp [e, Finsupp.single_apply] at this
  exact one_ne_zero' h this

/-- **Strict growth of the presented tower at generic `(R, h)`.** For every nontrivial
commutative ring `R`, every `h : R` and every `n`, `twH h n < twH h (n + 1)`. -/
theorem twH_lt_succ_generic [Nontrivial R] (n : ℕ) : twH h n < twH h (n + 1) := by
  refine lt_of_le_of_ne (twH_mono h (Nat.le_succ n)) fun heq => ?_
  have hmem : twGen h n ∈ twH h n := heq ▸ twGen_mem h n
  have := twH_le_lineStab h n hmem
  simp only [Subalgebra.mem_comap, rep_twGen] at this
  exact T_notMem_lineStab h n this

/-- `σ₀ - σ₁` lies in the radical of the presented tower trace (any `R`, `h`, root `z`). -/
theorem twGen_sub_mem_rad (z : R) (hz : z * z = h * z + 1) :
    twGen h 0 - twGen h 1 ∈ rad (heckeTowerMarkovTrace h z hz) := by
  intro b
  change towerTrace h z ((twGen h 0 - twGen h 1) * b) = 0
  rw [towerTrace_apply, map_mul, map_sub, collapse_twGen, collapse_twGen, sub_self,
    zero_mul, map_zero]

/-- `σ₀ ≠ σ₁` in the presented tower at any nontrivial `R` and any `h`. -/
theorem twGen_zero_ne_one [Nontrivial R] : twGen h 0 ≠ twGen h 1 := by
  intro heq
  have h1 := congrArg (fun x => rep h x (e h 0)) heq
  simp only [rep_twGen, T_e, img_self, img_other h 1 0 (by omega) (by omega)] at h1
  have := congrArg (fun v : V h => v 1) h1
  simp [e, Finsupp.single_apply] at this
  exact one_ne_zero' h this

/-- **The presented tower's Markov trace is not faithful, at generic `(R, h)`**, for every
root `z` of `z² = h z + 1`. Witness `σ₀ - σ₁`. -/
theorem not_isFaithful_generic [Nontrivial R] (z : R) (hz : z * z = h * z + 1) :
    ¬ IsFaithful (heckeTowerMarkovTrace h z hz) :=
  not_isFaithful _ (twGen_sub_mem_rad h z hz) (sub_ne_zero.mpr (twGen_zero_ne_one h))

end QOU.MathlibExt.HeckeTowerGenericStrict
