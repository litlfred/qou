import MathlibExt.MixingRephasing
import Mathlib.Analysis.Complex.Basic
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# `prop:mixing-phase-three-generations`

A mixing matrix with at most two generations can be made real by rephasing; from three
generations on this fails. The ring statements are in `MathlibExt/MixingRephasing.lean`; here they
are put together with the case of complex unitary matrices.

Archimedean step: T3 mixing_phase_three_generations
-/

set_option autoImplicit false

open MathlibExt.MixingRephasing

namespace QOU.MixingPhase

/-- **A phase needs three generations.** -/
theorem mixing_phase_three_generations :
    (∀ (R : Type) [CommRing R] [StarRing R] (n : ℕ) (V W : Fin n → Fin n → R),
      (IsRephasing V W → ∀ i j k l, quartet W i j k l = quartet V i j k l) ∧
      ((∀ i j, IsSelfAdjoint (W i j)) → ∀ i j k l, IsSelfAdjoint (quartet W i j k l)) ∧
      (n ≤ 2 → UnitaryRows V → ∀ i j k l, IsSelfAdjoint (quartet V i j k l))) ∧
    (∀ (R : Type) [CommRing R] [StarRing R] (w r : R), 1 + w + w ^ 2 = 0 → star w = w ^ 2 →
      3 * (r * star r) = 1 → w ≠ w ^ 2 → ∀ n, 3 ≤ n →
      ∃ V : Fin n → Fin n → R, UnitaryRows V ∧
        ¬ ∃ W, IsRephasing V W ∧ ∀ i j, IsSelfAdjoint (W i j)) ∧
    ∀ n : ℕ, n ≤ 2 ↔ ∀ V : Fin n → Fin n → ℂ, UnitaryRows V →
      ∃ a b : Fin n → ℂ, (∀ i, ‖a i‖ = 1) ∧ (∀ j, ‖b j‖ = 1) ∧
        ∀ i j, (a i * V i j * b j).im = 0 := by
  have hnorm : ∀ z : ℂ, z * star z = 1 ↔ ‖z‖ = 1 := fun z => by
    rw [Complex.star_def, Complex.mul_conj, Complex.normSq_eq_norm_sq]
    norm_cast
    exact pow_eq_one_iff_of_nonneg (norm_nonneg z) two_ne_zero
  have him : ∀ z : ℂ, IsSelfAdjoint z ↔ z.im = 0 := fun z => Complex.conj_eq_iff_im
  refine ⟨fun R _ _ n V W => ⟨quartet_rephase, quartet_selfAdjoint, fun hn hV =>
    quartet_selfAdjoint_of_card_le_two (by simpa using hn) hV.orthogonal⟩,
    fun R _ _ w r h1 h2 h3 h4 n hn => exists_not_rephasable h1 h2 h3 h4 hn, fun n => ⟨?_, ?_⟩⟩
  · intro hn V hV
    have hpol : ∀ z : ℂ, ∃ u, u * star u = 1 ∧ IsSelfAdjoint (u * z) := fun z => by
      by_cases hz : z = 0
      · exact ⟨1, by simp, by simp [hz]⟩
      have hz' : (‖z‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.mpr hz
      refine ⟨star z / ‖z‖, (hnorm _).mpr ?_, (him _).mpr ?_⟩
      · rw [norm_div, norm_star, Complex.norm_real, norm_norm,
          div_self (norm_ne_zero_iff.mpr hz)]
      · rw [div_mul_eq_mul_div, mul_comm, Complex.star_def, Complex.mul_conj]
        rw [← Complex.ofReal_div, Complex.ofReal_im]
    obtain ⟨W, ⟨a, b, ha, hb, h⟩, hs⟩ := exists_rephasing hpol (by simpa using hn) hV
    exact ⟨a, b, fun i => (hnorm _).mp (ha i), fun j => (hnorm _).mp (hb j),
      fun i j => by rw [← h]; exact (him _).mp (hs i j)⟩
  · intro h
    by_contra hn
    have hw := Complex.isPrimitiveRoot_exp 3 (by norm_num)
    set w := Complex.exp (2 * Real.pi * Complex.I / (3 : ℕ)) with hwdef
    have hw3 : w ^ 3 = 1 := hw.pow_eq_one
    have hw1 : w ≠ 1 := hw.ne_one (by norm_num)
    have hsum : 1 + w + w ^ 2 = 0 := by
      refine (mul_eq_zero.mp ?_).resolve_left (sub_ne_zero.mpr hw1)
      linear_combination hw3
    have hunit : w * star w = 1 := (hnorm w).mpr (Complex.norm_eq_one_of_pow_eq_one hw3 (by norm_num))
    have hstar : star w = w ^ 2 := by
      linear_combination w ^ 2 * hunit - star w * hw3
    have hne : w ≠ w ^ 2 := fun h' => hw1 (by linear_combination hw3 - (w + 1) * (- h'))
    have h3 : ((Real.sqrt 3 : ℝ) : ℂ) ^ 2 = 3 := by
      rw [← Complex.ofReal_pow, Real.sq_sqrt (by norm_num)]; norm_num
    have h30 : ((Real.sqrt 3 : ℝ) : ℂ) ≠ 0 := fun h0 => by rw [h0] at h3; norm_num at h3
    obtain ⟨V, hV, hcon⟩ := exists_not_rephasable (r := ((Real.sqrt 3 : ℝ) : ℂ)⁻¹) hsum hstar
      (by
        rw [star_inv₀, Complex.star_def, Complex.conj_ofReal, ← mul_inv, ← sq, h3]
        norm_num) hne (show 3 ≤ n by omega)
    obtain ⟨a, b, ha, hb, hr⟩ := h V hV
    exact hcon ⟨fun i j => a i * V i j * b j, ⟨a, b, fun i => (hnorm _).mpr (ha i),
      fun j => (hnorm _).mpr (hb j), fun _ _ => rfl⟩, fun i j => (him _).mpr (hr i j)⟩

end QOU.MixingPhase
