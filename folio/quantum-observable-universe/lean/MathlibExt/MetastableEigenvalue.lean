/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.ReversibleChainPotential
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.InvariantBasisNumber
import Mathlib.LinearAlgebra.Matrix.Spectrum

/-!
# The small eigenvalues of a finite reversible Markov chain

Let `L = 1 - P` for an irreducible reversible chain. An eigenbasis is a basis of eigenvectors of `L`
that is orthonormal for the invariant weights; `exists_isEigenbasis` provides one over `ℝ`.

* `sum_sq_le_dirichlet`: a function that vanishes on `C` has `∑ μ g² ≤ W ∑ μ g L g`, where `W`
  bounds the mean time to reach `C`.
* `card_low_le`: at most `|C|` eigenvalues, with multiplicity, are smaller than `1 / W`.
* `exists_eigenvalue_near`: let `h` be the potential of `x` against `J`, let `T` be the mean of `h`
  summed over the time before `J`, from `x`, and let `W` bound the mean time to reach `x` or `J`.
  Then some eigenvalue `ev` has `(ev T - 1)² ≤ (W / T)² + β`, where `β` bounds
  `(∑ μ h)² / (μ j ∑ μ h²)` for `j ∈ J`.
* `low_spectrum`: if the times `T` of the points of `M` are separated, then these eigenvalues and
  `0` are all the eigenvalues smaller than `1 / W`, and each is simple.

This is the eigenvalue part of the theorem on metastable chains, with explicit errors.

-- Ref: [bovier-eckhoff-gayrard-klein2002] A. Bovier, M. Eckhoff, V. Gayrard, M. Klein,
--      Metastability and low lying spectra in reversible Markov chains, Commun. Math. Phys. 228
--      (2002), 219–255, Theorem 1.3 (ii).
-/

set_option autoImplicit false

namespace MathlibExt.ReversibleChain

open Finset

variable {Γ R : Type*} [Fintype Γ] [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
  {P : Γ → Γ → R} {μ : Γ → R}

/-! ### The Dirichlet form -/

omit [IsStrictOrderedRing R] in
/-- **The ground state identity.** -/
theorem two_mul_dirichlet (hμ : IsReversible P μ) (w u : Γ → R) :
    2 * ∑ x, μ x * (w x * u x * (w x * u x - step P (fun y => w y * u y) x)) =
      2 * ∑ x, μ x * (w x * u x ^ 2 * (w x - step P w x)) +
        ∑ x, ∑ y, μ x * P x y * (w x * w y * (u x - u y) ^ 2) := by
  have h1 : ∑ x, ∑ y, μ x * P x y * (w x * w y * u y ^ 2) =
      ∑ x, ∑ y, μ x * P x y * (w x * w y * u x ^ 2) := by
    rw [sum_comm]
    exact sum_congr rfl fun x _ => sum_congr rfl fun y _ => by rw [hμ.symm]; ring
  have h2 : ∑ x, ∑ y, μ x * P x y * (w x * w y * (u x - u y) ^ 2) =
      ∑ x, ∑ y, μ x * P x y * (w x * w y * u x ^ 2) +
        ∑ x, ∑ y, μ x * P x y * (w x * w y * u y ^ 2) -
        2 * ∑ x, ∑ y, μ x * P x y * (w x * w y * (u x * u y)) := by
    simp only [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
    exact sum_congr rfl fun x _ => sum_congr rfl fun y _ => by ring
  have h3 : ∑ x, μ x * (w x * u x * (w x * u x - step P (fun y => w y * u y) x)) =
      ∑ x, μ x * (w x * u x) ^ 2 - ∑ x, ∑ y, μ x * P x y * (w x * w y * (u x * u y)) := by
    rw [← sum_sub_distrib]
    refine sum_congr rfl fun x _ => ?_
    have : ∑ y, μ x * P x y * (w x * w y * (u x * u y)) =
        μ x * (w x * u x) * step P (fun y => w y * u y) x := by
      rw [step, mul_sum]; exact sum_congr rfl fun y _ => by ring
    rw [this]; ring
  have h4 : ∑ x, μ x * (w x * u x ^ 2 * (w x - step P w x)) =
      ∑ x, μ x * (w x * u x) ^ 2 - ∑ x, ∑ y, μ x * P x y * (w x * w y * u x ^ 2) := by
    rw [← sum_sub_distrib]
    refine sum_congr rfl fun x _ => ?_
    have : ∑ y, μ x * P x y * (w x * w y * u x ^ 2) = μ x * (w x * u x ^ 2) * step P w x := by
      rw [step, mul_sum]; exact sum_congr rfl fun y _ => by ring
    rw [this]; ring
  rw [h2, h3, h4, h1]; ring

/-- **The Dirichlet eigenvalue bound**: `W` bounds the mean time to reach `C` and `g` vanishes on
`C`. -/
theorem sum_sq_le_dirichlet [IsArtinianRing R] (hP : IsChain P) (hμ : IsReversible P μ)
    {C : Finset Γ} (hC : C.Nonempty) {w : Γ → R} (hw : IsMeanTime P C w) {W : R}
    (hW : ∀ y, w y ≤ W) {g : Γ → R} (hg : ∀ y ∈ C, g y = 0) :
    ∑ x, μ x * g x ^ 2 ≤ W * ∑ x, μ x * (g x * (g x - step P g x)) := by
  have hw0 := hw.nonneg hP hC
  have hex : ∀ y, ∃ u, g y = w y * u := fun y => by
    by_cases hy : y ∈ C
    · exact ⟨0, by rw [hg y hy, mul_zero]⟩
    · have h1 : 0 < w y := by
        have := (hP.step_mono (f := fun _ => 0) hw0 y).trans_eq' (hP.step_const 0 y).symm
        linarith [hw.first_step y hy]
      obtain ⟨v, hv⟩ := IsArtinianRing.isUnit_of_mem_nonZeroDivisors
        (mem_nonZeroDivisors_of_ne_zero h1.ne')
      exact ⟨↑v⁻¹ * g y, by rw [← hv, Units.mul_inv_cancel_left]⟩
  choose u hu using hex
  obtain rfl : g = fun y => w y * u y := funext hu
  have hW0 : 0 ≤ W := (hw0 hC.choose).trans (hW _)
  have h1 := two_mul_dirichlet hμ w u
  have h2 : 0 ≤ ∑ x, ∑ y, μ x * P x y * (w x * w y * (u x - u y) ^ 2) :=
    sum_nonneg fun x _ => sum_nonneg fun y _ => mul_nonneg
      (mul_nonneg (hμ.pos x).le (hP.nonneg x y))
      (mul_nonneg (mul_nonneg (hw0 x) (hw0 y)) (sq_nonneg _))
  have h3 : ∑ x, μ x * (w x * u x) ^ 2 ≤ W * ∑ x, μ x * (w x * u x ^ 2 * (w x - step P w x)) := by
    rw [mul_sum]
    refine sum_le_sum fun x _ => ?_
    by_cases hx : x ∈ C
    · rw [hw.zero x hx]; simp
    · have h4 : w x - step P w x = 1 := by linarith [hw.first_step x hx]
      have h5 : 0 ≤ μ x * (w x * u x ^ 2) :=
        mul_nonneg (hμ.pos x).le (mul_nonneg (hw0 x) (sq_nonneg _))
      rw [h4]
      calc μ x * (w x * u x) ^ 2 = w x * (μ x * (w x * u x ^ 2)) := by ring
        _ ≤ W * (μ x * (w x * u x ^ 2)) := mul_le_mul_of_nonneg_right (hW x) h5
        _ = _ := by ring
  exact h3.trans (mul_le_mul_of_nonneg_left (by linarith) hW0)

/-- **The resolvent bound**: `g` vanishes on `C` and `L g = k` off `C`. -/
theorem sum_sq_le_of_sub_step [IsArtinianRing R] (hP : IsChain P) (hμ : IsReversible P μ)
    {C : Finset Γ} (hC : C.Nonempty) {w : Γ → R} (hw : IsMeanTime P C w) {W : R}
    (hW : ∀ y, w y ≤ W) {g k : Γ → R} (hg : ∀ y ∈ C, g y = 0)
    (hk : ∀ y, y ∉ C → g y - step P g y = k y) :
    ∑ x, μ x * g x ^ 2 ≤ W ^ 2 * ∑ x, μ x * k x ^ 2 := by
  have h1 := sum_sq_le_dirichlet hP hμ hC hw hW hg
  have h2 : ∑ x, μ x * (g x * (g x - step P g x)) = ∑ x, μ x * (g x * k x) :=
    sum_congr rfl fun x _ => by
      by_cases hx : x ∈ C
      · rw [hg x hx]; ring
      · rw [hk x hx]
  have h3 : 0 ≤ ∑ x, μ x * (g x - W * k x) ^ 2 :=
    sum_nonneg fun x _ => mul_nonneg (hμ.pos x).le (sq_nonneg _)
  have h4 : ∑ x, μ x * (g x - W * k x) ^ 2 = ∑ x, μ x * g x ^ 2 -
      2 * (W * ∑ x, μ x * (g x * k x)) + W ^ 2 * ∑ x, μ x * k x ^ 2 := by
    simp only [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
    exact sum_congr rfl fun x _ => by ring
  rw [h2] at h1
  linarith

/-! ### Eigenbases -/

/-- `φ` is a basis of eigenvectors of `1 - P` with eigenvalues `ev`, orthonormal for `μ`. -/
structure IsEigenbasis [DecidableEq Γ] (P : Γ → Γ → R) (μ : Γ → R) (φ : Γ → Γ → R) (ev : Γ → R) :
    Prop where
  sub_step : ∀ i x, φ i x - step P (φ i) x = ev i * φ i x
  orthonormal : ∀ i j, ∑ x, μ x * (φ i x * φ j x) = if i = j then 1 else 0

variable [DecidableEq Γ] {φ : Γ → Γ → R} {ev : Γ → R}

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- Every function is the combination of the eigenvectors with its coefficients. -/
theorem IsEigenbasis.expand (hφ : IsEigenbasis P μ φ ev) (f : Γ → R) (y : Γ) :
    ∑ i, (∑ x, μ x * (φ i x * f x)) * φ i y = f y := by
  let A : Matrix Γ Γ R := fun i x => φ i x
  let B : Matrix Γ Γ R := fun x j => μ x * φ j x
  have hAB : A * B = 1 := by
    ext i j
    rw [Matrix.mul_apply, Matrix.one_apply, ← hφ.orthonormal i j]
    exact sum_congr rfl fun x _ => by simp only [A, B]; ring
  have hBA : B * A = 1 := Matrix.mul_eq_one_comm.1 hAB
  have h1 : ∀ x, ∑ i, μ x * φ i x * φ i y = if x = y then 1 else 0 := fun x => by
    have := congrFun (congrFun hBA x) y
    rwa [Matrix.mul_apply, Matrix.one_apply] at this
  calc ∑ i, (∑ x, μ x * (φ i x * f x)) * φ i y = ∑ x, f x * ∑ i, μ x * φ i x * φ i y := by
        simp only [sum_mul, mul_sum]; rw [sum_comm]
        exact sum_congr rfl fun x _ => sum_congr rfl fun i _ => by ring
    _ = f y := by simp [h1]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **Parseval's identity.** -/
theorem IsEigenbasis.parseval (hφ : IsEigenbasis P μ φ ev) (f : Γ → R) :
    ∑ i, (∑ x, μ x * (φ i x * f x)) ^ 2 = ∑ x, μ x * f x ^ 2 := by
  calc ∑ i, (∑ x, μ x * (φ i x * f x)) ^ 2
      = ∑ y, μ y * f y * ∑ i, (∑ x, μ x * (φ i x * f x)) * φ i y := by
        simp only [mul_sum]; rw [sum_comm]
        refine sum_congr rfl fun i _ => ?_
        rw [sq, mul_sum]
        exact sum_congr rfl fun x _ => by ring
    _ = _ := sum_congr rfl fun y _ => by rw [hφ.expand]; ring

omit [IsStrictOrderedRing R] in
/-- The coefficients of `L f`. -/
theorem IsEigenbasis.coeff_sub_step (hμ : IsReversible P μ) (hφ : IsEigenbasis P μ φ ev)
    (f : Γ → R) (i : Γ) : ∑ x, μ x * (φ i x * (f x - step P f x)) =
      ev i * ∑ x, μ x * (φ i x * f x) := by
  rw [green hμ, mul_sum]
  exact sum_congr rfl fun x _ => by rw [hφ.sub_step]; ring

/-- **An approximate eigenvector has an eigenvalue nearby.** -/
theorem IsEigenbasis.exists_near (hμ : IsReversible P μ) (hφ : IsEigenbasis P μ φ ev) {f : Γ → R}
    (hf : f ≠ 0) (T : R) : ∃ i, (ev i * T - 1) ^ 2 * ∑ x, μ x * f x ^ 2 ≤
      ∑ x, μ x * (T * (f x - step P f x) - f x) ^ 2 := by
  obtain ⟨y, hy⟩ := Function.ne_iff.1 hf
  obtain ⟨i, -, hi⟩ := exists_min_image univ (fun i => (ev i * T - 1) ^ 2) ⟨y, mem_univ y⟩
  refine ⟨i, ?_⟩
  rw [← hφ.parseval f, ← hφ.parseval, mul_sum]
  refine sum_le_sum fun j _ => ?_
  have h1 : ∑ x, μ x * (φ j x * (T * (f x - step P f x) - f x)) =
      (ev j * T - 1) * ∑ x, μ x * (φ j x * f x) := by
    have h2 := hφ.coeff_sub_step hμ f j
    have h3 : ∑ x, μ x * (φ j x * (T * (f x - step P f x) - f x)) =
        T * ∑ x, μ x * (φ j x * (f x - step P f x)) - ∑ x, μ x * (φ j x * f x) := by
      rw [mul_sum, ← sum_sub_distrib]
      exact sum_congr rfl fun x _ => by ring
    rw [h3, h2]; ring
  rw [h1, mul_pow]
  exact mul_le_mul_of_nonneg_right (hi j (mem_univ j)) (sq_nonneg _)

/-- Zero is an eigenvalue. -/
theorem IsEigenbasis.exists_eq_zero [Nonempty Γ] (hP : IsChain P) (hμ : IsReversible P μ)
    (hφ : IsEigenbasis P μ φ ev) : ∃ i, ev i = 0 := by
  by_contra! hne
  have h1 : ∀ i, ∑ x, μ x * (φ i x * 1) = 0 := fun i => by
    have := hφ.coeff_sub_step hμ (fun _ => 1) i
    simp only [hP.step_const, sub_self, mul_zero, sum_const_zero] at this
    exact (mul_eq_zero.1 this.symm).resolve_left (hne i)
  have h2 := hφ.expand (fun _ => 1) (Classical.arbitrary Γ)
  simp only [h1, zero_mul, sum_const_zero] at h2
  exact zero_ne_one h2

/-- **At most `|C|` eigenvalues are smaller than `1 / W`**, counted with multiplicity. -/
theorem IsEigenbasis.card_low_le [IsArtinianRing R] (hP : IsChain P) (hμ : IsReversible P μ)
    (hφ : IsEigenbasis P μ φ ev) {C : Finset Γ} (hC : C.Nonempty) {w : Γ → R}
    (hw : IsMeanTime P C w) {W : R} (hW : ∀ y, w y ≤ W) :
    (univ.filter fun i => ev i * W < 1).card ≤ C.card := by
  set I := univ.filter fun i => ev i * W < 1 with hI
  let F : (I → R) →ₗ[R] (C → R) := (Matrix.of fun (y : C) (i : I) => φ i y).mulVecLin
  have hF : Function.Injective F := by
    rw [injective_iff_map_eq_zero]
    intro a ha
    let c : Γ → R := fun i => if h : i ∈ I then a ⟨i, h⟩ else 0
    let g : Γ → R := fun y => ∑ i, c i * φ i y
    have hg : ∀ y ∈ C, g y = 0 := fun y hy => by
      have h1 : ∑ i : I, φ i y * a i = 0 := congrFun ha ⟨y, hy⟩
      calc ∑ i, c i * φ i y = ∑ i ∈ I, c i * φ i y :=
            (sum_subset (subset_univ I) fun i _ hi => by simp [c, hi]).symm
        _ = ∑ i : I, c i * φ i y := (sum_coe_sort I _).symm
        _ = ∑ i : I, φ i y * a i := sum_congr rfl fun i _ => by simp [c, mul_comm]
        _ = 0 := h1
    have hcoef : ∀ i, ∑ x, μ x * (φ i x * g x) = c i := fun i => by
      calc ∑ x, μ x * (φ i x * g x) = ∑ j, c j * ∑ x, μ x * (φ i x * φ j x) := by
            simp only [g, mul_sum]; rw [sum_comm]
            exact sum_congr rfl fun j _ => sum_congr rfl fun x _ => by ring
        _ = c i := by simp [hφ.orthonormal]
    have h1 := sum_sq_le_dirichlet hP hμ hC hw hW hg
    have h2 : ∑ x, μ x * (g x * (g x - step P g x)) = ∑ i, ev i * c i ^ 2 := by
      calc ∑ x, μ x * (g x * (g x - step P g x))
          = ∑ i, c i * ∑ x, μ x * (φ i x * (g x - step P g x)) := by
            simp only [mul_sum]; rw [sum_comm]
            refine sum_congr rfl fun x _ => ?_
            simp only [g, sum_mul, mul_sum]
            exact sum_congr rfl fun j _ => by ring
        _ = _ := sum_congr rfl fun i _ => by rw [hφ.coeff_sub_step hμ, hcoef]; ring
    rw [← hφ.parseval g, h2, mul_sum] at h1
    simp only [hcoef] at h1
    have h3 : ∀ i ∈ univ, 0 ≤ (1 - ev i * W) * c i ^ 2 := fun i _ => by
      by_cases hi : i ∈ I
      · have := (mem_filter.1 hi).2
        exact mul_nonneg (by linarith) (sq_nonneg _)
      · simp [c, hi]
    have h4 : ∑ i, (1 - ev i * W) * c i ^ 2 = 0 := by
      refine le_antisymm ?_ (sum_nonneg h3)
      have : ∑ i, (1 - ev i * W) * c i ^ 2 = ∑ i, c i ^ 2 - ∑ i, W * (ev i * c i ^ 2) := by
        rw [← sum_sub_distrib]; exact sum_congr rfl fun i _ => by ring
      linarith
    funext ⟨i, hi⟩
    have h5 := (sum_eq_zero_iff_of_nonneg h3).1 h4 i (mem_univ i)
    have h6 := (mem_filter.1 hi).2
    have h7 := pow_eq_zero_iff (two_ne_zero) |>.1
      ((mul_eq_zero.1 h5).resolve_left (by linarith : 0 < 1 - ev i * W).ne')
    simpa [c, hi] using h7
  simpa using card_le_of_injective R F hF

/-! ### The eigenvalue of a metastable point -/

omit [IsStrictOrderedRing R] in
/-- The time `T` of `exists_eigenvalue_near`: `f` is the mean of `h` summed over the time before
`J`. -/
theorem mul_potentialTime (hμ : IsReversible P μ) {x : Γ} {J : Finset Γ} {h f : Γ → R}
    (hh : IsPotential P {x} J h) (hf0 : ∀ y ∈ J, f y = 0)
    (hf : ∀ y, y ∉ J → f y - step P f y = h y) :
    μ x * (1 - step P h x) * f x = ∑ y, μ y * h y ^ 2 := by
  have h1 := green hμ f h
  rw [sum_eq_single x] at h1
  · rw [hh.one x (mem_singleton_self x)] at h1
    rw [mul_assoc, mul_comm (1 - step P h x), h1]
    refine sum_congr rfl fun y _ => ?_
    by_cases hy : y ∈ J
    · rw [hh.zero y hy]; ring
    · rw [hf y hy]; ring
  · intro y _ hyx
    by_cases hy : y ∈ J
    · rw [hf0 y hy]; ring
    · rw [hh.sub_step (by simp [hyx, hy])]; ring
  · exact fun h => absurd (mem_univ x) h

/-- **The eigenvalue of a metastable point.** Let `h` be the potential of `x` against `J`, let `f` be
the mean of `h` summed over the time before `J`, and let `W` bound the mean time to reach `x` or `J`.
Then an eigenvalue is close to `1 / f x`. -/
theorem IsEigenbasis.exists_eigenvalue_near [IsArtinianRing R] (hP : IsChain P)
    (hμ : IsReversible P μ) (hφ : IsEigenbasis P μ φ ev) {x : Γ} {J : Finset Γ} (hJ : J.Nonempty)
    {h f v : Γ → R} (hh : IsPotential P {x} J h) (hf0 : ∀ y ∈ J, f y = 0)
    (hf : ∀ y, y ∉ J → f y - step P f y = h y) (hv : IsMeanTime P (insert x J) v) {W β : R}
    (hW : ∀ y, v y ≤ W)
    (hβ : ∀ j ∈ J, (∑ y, μ y * h y) ^ 2 ≤ β * (μ j * ∑ y, μ y * h y ^ 2)) :
    ∃ i, (ev i * f x - 1) ^ 2 * f x ^ 2 ≤ W ^ 2 + β * f x ^ 2 := by
  have hne : ({x} ∪ J : Finset Γ).Nonempty := ⟨x, by simp⟩
  have hh0 := hh.nonneg hP hne
  set T := f x with hT
  set N := ∑ y, μ y * h y ^ 2 with hN
  have hterm : ∀ y ∈ univ, 0 ≤ μ y * h y ^ 2 := fun y _ => mul_nonneg (hμ.pos y).le (sq_nonneg _)
  have hN0 : 0 < N := by
    refine lt_of_lt_of_le ?_ (single_le_sum hterm (mem_univ x))
    rw [hh.one x (mem_singleton_self x)]; simpa using hμ.pos x
  -- the part of `f` beyond `T h`
  have hg0 : ∀ y ∈ insert x J, f y - T * h y = 0 := fun y hy => by
    rcases mem_insert.1 hy with rfl | hy
    · rw [hh.one y (mem_singleton_self y)]; ring
    · rw [hf0 y hy, hh.zero y hy]; ring
  have hgs : ∀ y, y ∉ insert x J →
      (f y - T * h y) - step P (fun z => f z - T * h z) y = h y := fun y hy => by
    rw [mem_insert, not_or] at hy
    have h1 := hh.sub_step (x := y) (by simp [hy.1, hy.2])
    rw [step_sub, step_mul]
    linear_combination hf y hy.2 - T * h1
  have hg2 := sum_sq_le_of_sub_step hP hμ ⟨x, mem_insert_self x J⟩ hv hW hg0 hgs
  have hgnn : ∀ y, 0 ≤ f y - T * h y :=
    nonneg_of_superharmonic hP ⟨x, mem_insert_self x J⟩
      (fun y hy => by linarith [hgs y hy, hh0 y]) fun y hy => (hg0 y hy).ge
  have hf1 : ∀ y, 0 ≤ f y := nonneg_of_superharmonic hP hJ
    (fun y hy => by linarith [hf y hy, hh0 y]) fun y hy => (hf0 y hy).ge
  have hTe : 0 ≤ T := hf1 x
  have hfN : T ^ 2 * N ≤ ∑ y, μ y * f y ^ 2 := by
    rw [hN, mul_sum]
    refine sum_le_sum fun y _ => ?_
    have h1 : 0 ≤ T * h y := mul_nonneg hTe (hh0 y)
    calc T ^ 2 * (μ y * h y ^ 2) = μ y * (T * h y) ^ 2 := by ring
      _ ≤ μ y * f y ^ 2 := mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ h1 (by linarith [hgnn y]) 2) (hμ.pos y).le
  -- the flow into `J`
  set S := ∑ y, μ y * h y with hS
  have hp0 : ∀ y, 0 ≤ step P f y := fun y =>
    (hP.step_const 0 y).symm.trans_le (hP.step_mono hf1 y)
  have hSJ : ∑ j ∈ J, μ j * step P f j = S := by
    have h1 := green hμ (fun _ => 1) f
    simp only [hP.step_const, sub_self, mul_zero, sum_const_zero, one_mul] at h1
    rw [← sum_add_sum_compl J] at h1
    have h2 : ∑ y ∈ J, μ y * (f y - step P f y) = -∑ j ∈ J, μ j * step P f j := by
      rw [← sum_neg_distrib]
      exact sum_congr rfl fun y hy => by rw [hf0 y hy]; ring
    have h3 : ∑ y ∈ Jᶜ, μ y * (f y - step P f y) = S := by
      rw [hS, ← sum_add_sum_compl J, sum_eq_zero (s := J) fun y hy => by
        rw [hh.zero y hy, mul_zero], zero_add]
      exact sum_congr rfl fun y hy => by rw [hf y (mem_compl.1 hy)]
    linarith
  have hS0 : 0 < S := by
    refine lt_of_lt_of_le ?_ (single_le_sum
      (fun y _ => mul_nonneg (hμ.pos y).le (hh0 y)) (mem_univ x))
    rw [hh.one x (mem_singleton_self x)]; simpa using hμ.pos x
  have hJ2 : ∑ j ∈ J, μ j * step P f j ^ 2 ≤ β * N := by
    refine le_of_mul_le_mul_right ?_ hS0
    calc (∑ j ∈ J, μ j * step P f j ^ 2) * S = ∑ j ∈ J, μ j * step P f j * (step P f j * S) := by
          rw [sum_mul]; exact sum_congr rfl fun j _ => by ring
      _ ≤ ∑ j ∈ J, μ j * step P f j * (β * N) := by
          refine sum_le_sum fun j hj => mul_le_mul_of_nonneg_left ?_
            (mul_nonneg (hμ.pos j).le (hp0 j))
          refine le_of_mul_le_mul_left ?_ (hμ.pos j)
          have h1 : μ j * step P f j ≤ S := by
            rw [← hSJ]
            exact single_le_sum (f := fun j => μ j * step P f j)
              (fun j _ => mul_nonneg (hμ.pos j).le (hp0 j)) hj
          calc μ j * (step P f j * S) = μ j * step P f j * S := by ring
            _ ≤ S * S := mul_le_mul_of_nonneg_right h1 hS0.le
            _ = S ^ 2 := by ring
            _ ≤ β * (μ j * N) := hβ j hj
            _ = _ := by ring
      _ = β * N * S := by rw [← sum_mul, hSJ]; ring
  have hres : ∑ y, μ y * (T * (f y - step P f y) - f y) ^ 2 =
      ∑ y, μ y * (f y - T * h y) ^ 2 + T ^ 2 * ∑ j ∈ J, μ j * step P f j ^ 2 := by
    have h1 : T ^ 2 * ∑ j ∈ J, μ j * step P f j ^ 2 =
        ∑ y, if y ∈ J then T ^ 2 * (μ y * step P f y ^ 2) else 0 := by
      rw [mul_sum, sum_ite_mem, univ_inter]
    rw [h1, ← sum_add_distrib]
    refine sum_congr rfl fun y _ => ?_
    split_ifs with hy
    · rw [hf0 y hy, hh.zero y hy]; ring
    · rw [hf y hy]; ring
  have hfne : f ≠ 0 := fun h0 => by
    have h1 : ∑ j ∈ J, μ j * step P f j = 0 := by
      rw [h0]; exact sum_eq_zero fun j _ => by simp [step]
    exact hS0.ne' (hSJ.symm.trans h1)
  obtain ⟨i, hi⟩ := hφ.exists_near hμ hfne T
  refine ⟨i, le_of_mul_le_mul_right ?_ hN0⟩
  rw [hres] at hi
  have h1 := mul_le_mul_of_nonneg_left hfN (sq_nonneg (ev i * T - 1))
  have h2 := mul_le_mul_of_nonneg_left hJ2 (sq_nonneg T)
  calc (ev i * T - 1) ^ 2 * T ^ 2 * N = (ev i * T - 1) ^ 2 * (T ^ 2 * N) := by ring
    _ ≤ W ^ 2 * N + T ^ 2 * (β * N) := by linarith
    _ = _ := by ring

/-- **The low spectrum.** Let `W` bound the mean time to reach `M`, and suppose that every `m ∈ M`
other than `z` has an eigenvalue close to `1 / T m`, with relative error `η`, as in
`exists_eigenvalue_near`. If the times `T m` exceed `W` and are separated, then `0` and these
eigenvalues are all the eigenvalues smaller than `1 / W`, and each is simple. -/
theorem IsEigenbasis.low_spectrum [IsArtinianRing R] (hP : IsChain P) (hμ : IsReversible P μ)
    (hφ : IsEigenbasis P μ φ ev) {M : Finset Γ} {z : Γ} (hz : z ∈ M) {w : Γ → R}
    (hw : IsMeanTime P M w) {W η : R} (hW : ∀ y, w y ≤ W) (hη0 : 0 ≤ η) (hη1 : η < 1) {T : Γ → R}
    (hT : ∀ m ∈ M, m ≠ z → W * (1 + η) < T m)
    (hsep : ∀ m ∈ M, ∀ n ∈ M, m ≠ z → n ≠ z → m ≠ n →
      T m * (1 + η) < T n * (1 - η) ∨ T n * (1 + η) < T m * (1 - η))
    (hev : ∀ m ∈ M, m ≠ z → ∃ i, (ev i * T m - 1) ^ 2 ≤ η ^ 2) :
    ∃ i : Γ → Γ, ev (i z) = 0 ∧ (∀ m ∈ M, m ≠ z → (ev (i m) * T m - 1) ^ 2 ≤ η ^ 2) ∧
      Set.InjOn i M ∧ (univ.filter fun j => ev j * W < 1) = M.image i := by
  haveI : Nonempty Γ := ⟨z⟩
  obtain ⟨i₀, hi₀⟩ := hφ.exists_eq_zero hP hμ
  have hW0 : 0 ≤ W := (hw.nonneg hP ⟨z, hz⟩ z).trans (hW z)
  have hex : ∀ m, ∃ i, (m = z → ev i = 0) ∧ (m ∈ M → m ≠ z → (ev i * T m - 1) ^ 2 ≤ η ^ 2) := by
    intro m
    by_cases hm : m ∈ M ∧ m ≠ z
    · obtain ⟨i, hi⟩ := hev m hm.1 hm.2
      exact ⟨i, fun h => absurd h hm.2, fun _ _ => hi⟩
    · exact ⟨i₀, fun _ => hi₀, fun h1 h2 => absurd ⟨h1, h2⟩ hm⟩
  choose i hiz him using hex
  have hTpos : ∀ m ∈ M, m ≠ z → 0 < T m := fun m hm hmz =>
    (mul_nonneg hW0 (by linarith)).trans_lt (hT m hm hmz)
  have habs : ∀ m ∈ M, m ≠ z → 1 - η ≤ ev (i m) * T m ∧ ev (i m) * T m ≤ 1 + η :=
    fun m hm hmz => by
      have := abs_le.1 (abs_le_of_sq_le_sq (him m hm hmz) hη0)
      constructor <;> linarith
  have hpos : ∀ m ∈ M, m ≠ z → 0 < ev (i m) := fun m hm hmz =>
    pos_of_mul_pos_left (by linarith [(habs m hm hmz).1]) (hTpos m hm hmz).le
  have hdist : ∀ m ∈ M, ∀ n ∈ M, m ≠ z → n ≠ z → T m * (1 + η) < T n * (1 - η) → i m ≠ i n := by
    intro m hm n hn hmz hnz hlt h
    have h1 := (habs m hm hmz).1
    have h2 := (habs n hn hnz).2
    rw [← h] at h2
    have h3 := mul_le_mul_of_nonneg_left h1 (hTpos n hn hnz).le
    have h4 := mul_le_mul_of_nonneg_left h2 (hTpos m hm hmz).le
    have h5 : T n * (ev (i m) * T m) = T m * (ev (i m) * T n) := by ring
    linarith
  have hinj : Set.InjOn i M := by
    intro m hm n hn h
    by_contra hmn
    by_cases hmz : m = z
    · have h1 := hpos n hn fun h => hmn (hmz.trans h.symm)
      rw [← h, hiz m hmz] at h1
      exact lt_irrefl _ h1
    by_cases hnz : n = z
    · have h1 := hpos m hm hmz
      rw [h, hiz n hnz] at h1
      exact lt_irrefl _ h1
    rcases hsep m hm n hn hmz hnz hmn with h1 | h1
    · exact hdist m hm n hn hmz hnz h1 h
    · exact hdist n hn m hm hnz hmz h1 h.symm
  refine ⟨i, hiz z rfl, him, hinj, (eq_of_subset_of_card_le (fun j hj => ?_) ?_).symm⟩
  · obtain ⟨m, hm, rfl⟩ := mem_image.1 hj
    refine mem_filter.2 ⟨mem_univ _, ?_⟩
    by_cases hmz : m = z
    · rw [hiz m hmz, zero_mul]; exact zero_lt_one
    · refine lt_of_mul_lt_mul_right (a := T m) ?_ (hTpos m hm hmz).le
      have h1 := mul_le_mul_of_nonneg_left (habs m hm hmz).2 hW0
      calc ev (i m) * W * T m = W * (ev (i m) * T m) := by ring
        _ < 1 * T m := by linarith [hT m hm hmz]
  · rw [card_image_of_injOn hinj]
    exact hφ.card_low_le hP hμ ⟨z, hz⟩ hw hW

/-- **An eigenbasis exists** over the real numbers. -/
theorem exists_isEigenbasis {P : Γ → Γ → ℝ} {μ : Γ → ℝ} (hμ : IsReversible P μ) :
    ∃ φ ev, IsEigenbasis P μ φ ev := by
  let d : Γ → ℝ := fun x => Real.sqrt (μ x)
  have hd : ∀ x, d x * d x = μ x := fun x => Real.mul_self_sqrt (hμ.pos x).le
  have hd0 : ∀ x, d x ≠ 0 := fun x => (Real.sqrt_pos.2 (hμ.pos x)).ne'
  let A : Matrix Γ Γ ℝ := fun x y => d x * ((if x = y then 1 else 0) - P x y) * (d y)⁻¹
  have hA : A.IsHermitian := by
    refine Matrix.IsHermitian.ext fun x y => ?_
    simp only [A, star_trivial]
    refine mul_right_cancel₀ (hd0 x) (mul_right_cancel₀ (hd0 y) ?_)
    have h1 := hμ.symm x y
    rw [← hd x, ← hd y] at h1
    by_cases hxy : x = y
    · subst hxy; rfl
    · have e1 : (d x)⁻¹ * d x = 1 := inv_mul_cancel₀ (hd0 x)
      have e2 : (d y)⁻¹ * d y = 1 := inv_mul_cancel₀ (hd0 y)
      rw [if_neg hxy, if_neg (Ne.symm hxy)]
      linear_combination h1 - d y * d y * P y x * e1 + d x * d x * P x y * e2
  let b := hA.eigenvectorBasis
  refine ⟨fun i x => b i x * (d x)⁻¹, hA.eigenvalues, fun i x => ?_, fun i j => ?_⟩
  · have h1 := congrFun (hA.mulVec_eigenvectorBasis i) x
    have h2 : ∑ y, A x y * b i y = hA.eigenvalues i * b i x := h1
    have h3 : ∑ y, A x y * b i y =
        d x * (b i x * (d x)⁻¹ - step P (fun y => b i y * (d y)⁻¹) x) := by
      simp only [A, step, mul_sub, sub_mul, sum_sub_distrib, mul_sum]
      congr 1
      · rw [sum_eq_single x (fun y _ hy => by simp [hy.symm]) (by simp)]
        rw [if_pos rfl]; ring
      · exact sum_congr rfl fun y _ => by ring
    refine mul_left_cancel₀ (hd0 x) ?_
    rw [← h3, h2]
    rw [show d x * (hA.eigenvalues i * (b i x * (d x)⁻¹)) =
      hA.eigenvalues i * b i x * (d x * (d x)⁻¹) by ring, mul_inv_cancel₀ (hd0 x), mul_one]
  · have h1 := (orthonormal_iff_ite.1 b.orthonormal) i j
    rw [← h1, PiLp.inner_apply]
    refine sum_congr rfl fun x _ => ?_
    have e : d x * (d x)⁻¹ = 1 := mul_inv_cancel₀ (hd0 x)
    rw [← hd x]
    simp only [RCLike.inner_apply, conj_trivial]
    linear_combination (b i x * b j x) * (d x * (d x)⁻¹ + 1) * e

end MathlibExt.ReversibleChain
