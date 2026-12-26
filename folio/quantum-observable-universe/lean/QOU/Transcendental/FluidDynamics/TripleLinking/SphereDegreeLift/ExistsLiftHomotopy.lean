import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift.OneSubNe
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift.RotToMul
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift.RotToSelf

/-!
# Homotopies of maps into the 2-sphere lift to the 3-sphere: `exists_lift_homotopy`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift`.

Archimedean step: T2 `exists_lift_homotopy`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **A homotopy of `w G w̄` lifts to a homotopy of `w`.** -/
lemma exists_lift_homotopy {w G : E3 → ℍ[ℝ]} (hw : Continuous w) (pw : IsPer w) (w1 : ∀ x, ‖w x‖ = 1)
    {H : ℝ × E3 → ℍ[ℝ]} (hH : Continuous H) (pH : ∀ t, IsPer fun x => H (t, x)) (H1 : ∀ q, ‖H q‖ = 1) (H2 : ∀ q, H q * H q = -1)
    (h0 : ∀ x, w x * G x = H (0, x) * w x) :
    ∃ W : ℝ × E3 → ℍ[ℝ], Continuous W ∧ (∀ t, IsPer fun x => W (t, x)) ∧ (∀ q, ‖W q‖ = 1) ∧ (∀ x, W (0, x) = w x) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, ∀ x, W (t, x) * G x = H (t, x) * W (t, x) := by
  obtain ⟨N, hN, h⟩ := exists_step hH pH (ε := 1) one_pos
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have cc : Continuous (cla : ℝ → ℝ) := continuous_const.max (continuous_id.min continuous_const)
  have key : ∀ k : ℕ, k ≤ N → ∃ W : ℝ × E3 → ℍ[ℝ], Continuous W ∧ (∀ t, IsPer fun x => W (t, x)) ∧ (∀ q, ‖W q‖ = 1) ∧ (∀ x, W (0, x) = w x) ∧
      ∀ t x, W (t, x) * G x = H (min (cla t) (k / N), x) * W (t, x) := by
    intro k
    induction k with
    | zero =>
      refine fun _ => ⟨fun q => w q.2, hw.comp continuous_snd, fun _ => pw, fun q => w1 _, fun _ => rfl, fun t x => ?_⟩
      rw [Nat.cast_zero, zero_div, min_eq_right (cla_mem t).1]; exact h0 x
    | succ k ih =>
      intro hk
      obtain ⟨W, cW, pW, W1, W0, WG⟩ := ih (Nat.le_of_succ_le hk)
      let u : ℕ → ℝ × E3 → ℍ[ℝ] := fun j q => H (min (cla q.1) (j / N), q.2)
      have cu : ∀ j, Continuous (u j) := fun j => hH.comp (((cc.comp continuous_fst).min continuous_const).prodMk continuous_snd)
      have near : ∀ q, ‖u k q - u (k + 1) q‖ ≤ 1 := fun q => by
        have a := cla_mem q.1
        have b : ∀ j : ℕ, (0 : ℝ) ≤ j / N := fun j => by positivity
        refine h _ ⟨le_min a.1 (b _), (min_le_left _ _).trans a.2⟩ _ ⟨le_min a.1 (b _), (min_le_left _ _).trans a.2⟩ ?_ _
        refine (abs_min_sub_min_le_max _ _ _ _).trans ?_
        rw [sub_self, abs_zero, ← sub_div, abs_div, abs_of_pos hN']; push_cast; simp
      have ne : ∀ q, 1 - u (k + 1) q * u k q ≠ 0 := fun q => one_sub_ne (H2 _) (H1 _) (near q)
      refine ⟨fun q => rotTo (u k q) (u (k + 1) q) * W q, ?_, fun t x i => ?_, fun q => ?_, fun x => ?_, fun t x => ?_⟩
      · refine Continuous.mul (continuous_iff_continuousAt.2 fun q => ?_) cW
        exact ContinuousAt.comp (f := fun q => 1 - u (k + 1) q * u k q) (contDiffAt_nrmQ (ne q)).continuousAt
          (continuous_const.sub ((cu _).mul (cu _))).continuousAt
      · simp only [u]
        have eH : ∀ s, H (s, x + Pi.single i 1) = H (s, x) := fun s => pH s x i
        have eW : W (t, x + Pi.single i 1) = W (t, x) := pW t x i
        rw [eH, eH, eW]
      · rw [norm_mul, W1, mul_one]; exact norm_nrmQ (ne q)
      · have e : ∀ j : ℕ, u j (0, x) = H (0, x) := fun j => by
          have : min (cla 0) ((j : ℝ) / N) = 0 := by
            rw [show cla (0 : ℝ) = 0 by simp [cla]]; exact min_eq_left (by positivity)
          simp only [u, this]
        simp only [e, rotTo_self (H2 _), one_mul, W0]
      · show rotTo (u k (t, x)) (u (k + 1) (t, x)) * W (t, x) * G x = u (k + 1) (t, x) * _
        rw [mul_assoc, WG, ← mul_assoc, ← mul_assoc]
        exact congrArg (· * W (t, x)) (rotTo_mul (H2 _) (H2 _))
  obtain ⟨W, cW, pW, W1, W0, WG⟩ := key N le_rfl
  refine ⟨W, cW, pW, W1, W0, fun t ht x => ?_⟩
  have := WG t x
  rwa [div_self hN'.ne', show cla t = t by simp [cla, ht.1, ht.2], min_eq_left ht.2] at this

end QOU.TripleLinking
