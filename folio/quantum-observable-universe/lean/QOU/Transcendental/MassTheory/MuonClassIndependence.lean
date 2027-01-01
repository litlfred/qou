/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.MassTheory.MuonShapeCubic
import QOU.MassTheory.PreBlochHomMap
import QOU.Transcendental.MassTheory.BlochWignerPositive.RegulatorMuClassPos
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure

/-!
# The class of the muon word and the class of the figure-eight knot are independent

The muon word `σ₀⁴σ₁⁻¹` has the class `∑ [zᵢ]` of the bundle `R⁴L`, with shapes in the field of `s³ − 6s² + 8s − 4 = 0`. The step from the
electron to the muon has the class `2[ω]` of the figure-eight knot, `ω² − ω + 1 = 0`. Both are taken in the pre-Bloch group of the algebraic
numbers.

`classes_independent`: for every pair of real numbers a combination of two Bloch–Wigner regulators, taken at two embeddings of the algebraic
numbers, has the first value on the figure-eight class and the second on the muon class. It is additive and respects the five-term relation. So no whole multiples of the two classes cancel.

The proof compares two embeddings of the algebraic numbers in `ℂ`. One sends `s` to the root in the upper half plane, where the muon class has
a positive value. The other sends `s` to the real root: all shapes of the muon become real and the Bloch–Wigner function vanishes on them,
while the figure-eight class keeps a nonzero value.

The theorem does not say that the ratio of the two volumes is irrational, which is not known. No measured value enters.

Archimedean step: T3 classes_independent
-/

namespace QOU.Archimedean.MuonClassIndependence

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmBlochBridge QOU.Archimedean.LeptonBundleNahm
open QOU.Archimedean.NahmRegulator QOU.Archimedean.LeptonBundleRegulator QOU.Archimedean.BlochWignerPositive
open QOU.Archimedean.PreBlochHomMap QOU.MassTheory.MuonShapeCubic
open QOU.Archimedean.FiveTermProof _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

noncomputable section

/-- **The two classes are independent.** A combination of the Bloch–Wigner regulators at two embeddings can take any two real values on the
figure-eight class and on the class of the muon word, and no whole multiples of the two classes cancel. -/
theorem classes_independent [DecidableEq (AlgebraicClosure ℚ)] {ω s : AlgebraicClosure ℚ} (hω : ω ^ 2 - ω + 1 = 0)
    (hs : s ^ 3 - 6 * s ^ 2 + 8 * s - 4 = 0) :
    (∃ φ ψ : AlgebraicClosure ℚ →+* ℂ, ∀ x y : ℝ, ∃ (m : PreBloch (AlgebraicClosure ℚ) →+ ℝ) (a b : ℝ),
      (∀ c, m c = a * regulator (homMap φ c) + b * regulator (homMap ψ c)) ∧ m (fig8Class ω) = x ∧ m (nahmClass (muSolution hs)) = y) ∧
      ∀ i j : ℤ, i • fig8Class ω + j • nahmClass (muSolution hs) = 0 → i = 0 ∧ j = 0 := by
  have roots : ∃ (r : ℝ) (z : ℂ), (r : ℂ) ^ 3 - 6 * (r : ℂ) ^ 2 + 8 * r - 4 = 0 ∧ z ^ 3 - 6 * z ^ 2 + 8 * z - 4 = 0 ∧ 0 < z.im := by
    have hc : ContinuousOn (fun r : ℝ => r ^ 3 - 6 * r ^ 2 + 8 * r - 4) (Set.Icc (87 / 20) 5) := by fun_prop
    obtain ⟨r, ⟨h1, _⟩, hr⟩ := intermediate_value_Icc (by norm_num) hc (show (0 : ℝ) ∈ Set.Icc _ _ by constructor <;> norm_num)
    simp only at hr
    have hd : 0 < 3 * r ^ 2 - 12 * r - 4 := by nlinarith
    have hq := Real.sq_sqrt hd.le
    refine ⟨r, ⟨(6 - r) / 2, √(3 * r ^ 2 - 12 * r - 4) / 2⟩, by exact_mod_cast congrArg ((↑) : ℝ → ℂ) hr, ?_,
      by simpa using Real.sqrt_pos.2 hd⟩
    set t := √(3 * r ^ 2 - 12 * r - 4)
    apply Complex.ext
    · simp [pow_succ, Complex.mul_re, Complex.mul_im]
      linear_combination (-(3 * (6 - r) / 8) + 3 / 2) * hq + hr
    · simp [pow_succ, Complex.mul_re, Complex.mul_im]
      linear_combination (-(t / 8)) * hq
  -- the roots of the cubic are conjugate
  have hom_of_root : ∀ {c : ℂ}, c ^ 3 - 6 * c ^ 2 + 8 * c - 4 = 0 → ∃ φ : AlgebraicClosure ℚ →+* ℂ, φ s = c := by
    intro c hc
    obtain ⟨φ, hφ⟩ := IntermediateField.exists_algHom_of_splits_of_aeval
      (fun a => ⟨Algebra.IsIntegral.isIntegral a, IsAlgClosed.splits _⟩)
      (show Polynomial.aeval c (minpoly ℚ s) = 0 by rw [minpoly_eq hs, ← minpoly_eq hc, minpoly.aeval])
    exact ⟨φ.toRingHom, hφ⟩
  -- at a real root every shape of the muon is real, and the value is zero
  have real_zero : ∀ {r : ℝ} {c : ℂ} (hc : c ^ 3 - 6 * c ^ 2 + 8 * c - 4 = 0), c = r → regulator (nahmClass (muSolution hc)) = 0 := by
    rintro r _ hr rfl
    have hA : muA (r : ℂ) = ((1 / 2 + r - r ^ 2 / 4 : ℝ) : ℂ) := by rw [muA, invOf_eq_inv]; push_cast; ring
    have hB : muB (r : ℂ) = ((2 * r - r ^ 2 : ℝ) : ℂ) := by rw [muB]; push_cast; ring
    rw [regulator_muClass, hA, hB, blochD_ofReal, blochD_ofReal, blochD_ofReal]
    norm_num
  -- the figure-eight class has a positive value at a root in the upper half plane
  have fig8_pos : ∀ {w : ℂ}, 0 < w.im → 0 < regulator (fig8Class w) := by
    intro w hw
    rw [fig8Class, map_nsmul, regulator_mk_gen (by rintro rfl; simp at hw) (by rintro rfl; simp at hw), nsmul_eq_mul]
    exact mul_pos (by norm_num) (blochD_pos hw)
  have free : ∃ φ ψ : AlgebraicClosure ℚ →+* ℂ, ∀ x y : ℝ, ∃ (m : PreBloch (AlgebraicClosure ℚ) →+ ℝ) (a b : ℝ),
      (∀ c, m c = a * regulator (homMap φ c) + b * regulator (homMap ψ c)) ∧ m (fig8Class ω) = x ∧ m (nahmClass (muSolution hs)) = y := by
    obtain ⟨r, z, hr, hz, him⟩ := roots
    obtain ⟨φ, rfl⟩ := hom_of_root hz
    obtain ⟨ψ₀, hψ₀⟩ := hom_of_root hr
    have him0 : (ψ₀ ω).im ≠ 0 := by
      have h : ψ₀ ω ^ 2 - ψ₀ ω + 1 = 0 := by simpa only [map_sub, map_add, map_pow, map_one, map_zero] using congrArg ψ₀ hω
      intro h0
      have hre := congrArg Complex.re h
      simp only [pow_two, Complex.add_re, Complex.sub_re, Complex.mul_re, h0, Complex.one_re, Complex.zero_re] at hre
      nlinarith [sq_nonneg (2 * (ψ₀ ω).re - 1)]
    -- conjugation leaves a real value of `s` and turns `ω` into the upper half plane
    obtain ⟨ψ, hψ, hup⟩ : ∃ ψ : AlgebraicClosure ℚ →+* ℂ, ψ s = r ∧ 0 < (ψ ω).im := by
      rcases lt_or_gt_of_ne him0 with h1 | h1
      · exact ⟨(starRingEnd ℂ).comp ψ₀, by rw [RingHom.comp_apply, hψ₀, Complex.conj_ofReal],
          by rw [RingHom.comp_apply, Complex.conj_im]; exact neg_pos.2 h1⟩
      · exact ⟨ψ₀, hψ₀, h1⟩
    have h1 : regulator (homMap φ (nahmClass (muSolution hs))) ≠ 0 := by
      rw [homMap_muClass]; exact (regulator_muClass_pos (map_root φ hs) him).ne'
    have h2 : regulator (homMap ψ (nahmClass (muSolution hs))) = 0 := by
      rw [homMap_muClass]; exact real_zero _ hψ
    have h3 : regulator (homMap ψ (fig8Class ω)) ≠ 0 := by rw [homMap_fig8Class]; exact (fig8_pos hup).ne'
    set a := regulator (homMap φ (nahmClass (muSolution hs)))
    set b := regulator (homMap φ (fig8Class ω))
    set c := regulator (homMap ψ (fig8Class ω))
    refine ⟨φ, ψ, fun x y => ?_⟩
    refine ⟨(AddMonoidHom.mulLeft (y / a)).comp (regulator.comp (homMap φ)) +
      (AddMonoidHom.mulLeft ((x - y / a * b) / c)).comp (regulator.comp (homMap ψ)), y / a, (x - y / a * b) / c,
      fun _ => rfl, ?_, ?_⟩
    · change y / a * b + (x - y / a * b) / c * c = x
      rw [div_mul_cancel₀ _ h3]; ring
    · change y / a * a + (x - y / a * b) / c * regulator (homMap ψ (nahmClass (muSolution hs))) = y
      rw [h2, div_mul_cancel₀ _ h1, mul_zero, add_zero]
  refine ⟨free, fun i j h => ?_⟩
  have key : ∀ x y : ℝ, (i : ℝ) * x + j * y = 0 := by
    intro x y
    obtain ⟨φ, ψ, hm⟩ := free
    obtain ⟨m, a, b, -, rfl, rfl⟩ := hm x y
    simpa only [map_add, map_zsmul, zsmul_eq_mul, map_zero] using congrArg m h
  exact ⟨by simpa using key 1 0, by simpa using key 0 1⟩

end

end QOU.Archimedean.MuonClassIndependence
