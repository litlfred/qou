import QOU.Transcendental.Nuclear.EdgeShare.AngleFractionIrrational
import QOU.Transcendental.Nuclear.EdgeShare.GeometricShareNotRational

/-!
# The angle-fraction TF rule is no Hecke/Markov trace value

For every partly closed FCC edge class (`t ≠ o`) and every `N ≥ 1`, the scored TF rule
`z_D^(1−φ) b^φ` with the dihedral-angle fraction `φ` is not a rational function of `q^(1/N)`,
for each closed endpoint the corpus has used: `1/2`, `1/[2]_q`, the bar mean. A Hecke/Markov
trace value with a rational trace parameter is a rational function of `q` (Ocneanu trace over
`ℤ[q^(±1)]`), so the angle-fraction rule is not one.

Issue qou#12781; audit `docs/audits/2026-12-07-tf-edge-share-gluing.md`. No measured value
appears.
-/

namespace QOU.Nuclear.EdgeShareTraceNoGo

open Polynomial

/-- **The angle-fraction TF rule is no rational function of `q^(1/N)`**, for each of the three
closed endpoints the corpus has used: `1/2` (PR 12667), `1/[2]_q` (mirror, PR 12776) and the bar
average. Here `t ≠ o` is every partly closed FCC edge class (t1o0, t2o0, t2o1). -/
theorem tf_angle_not_rational {t o : ℕ} (hto : t ≠ o) {N : ℕ} (hN : 0 < N) :
    (¬ ∃ P Q : ℝ[X], Q ≠ 0 ∧ ∀ s : ℝ, 0 < s →
      zD (s ^ N) ^ (1 - angleFraction t o) * (fun _ : ℝ => (1 / 2 : ℝ)) (s ^ N) ^ angleFraction t o
        * Q.eval s = P.eval s) ∧
    (¬ ∃ P Q : ℝ[X], Q ≠ 0 ∧ ∀ s : ℝ, 0 < s →
      zD (s ^ N) ^ (1 - angleFraction t o) * invQ2 (s ^ N) ^ angleFraction t o
        * Q.eval s = P.eval s) ∧
    (¬ ∃ P Q : ℝ[X], Q ≠ 0 ∧ ∀ s : ℝ, 0 < s →
      zD (s ^ N) ^ (1 - angleFraction t o) * barMean (s ^ N) ^ angleFraction t o
        * Q.eval s = P.eval s) := by
  have hφ := angleFraction_irrational hto
  have zD_factor : ∀ s : ℝ, 0 < s → zD (s ^ N) = s ^ ((3 * N : ℕ) : ℤ) * (1 / ((s ^ N) ^ 2 + 1)) := by
    intro s hs; unfold zD; rw [zpow_natCast, pow_mul']; field_simp
  have invQ2_factor : ∀ s : ℝ, 0 < s → invQ2 (s ^ N) = s ^ ((N : ℕ) : ℤ) * (1 / ((s ^ N) ^ 2 + 1)) := by
    intro s hs; unfold invQ2; rw [zpow_natCast]; field_simp
  have barMean_factor : ∀ s : ℝ, 0 < s → barMean (s ^ N) =
      s ^ (-((N : ℕ) : ℤ)) * (((s ^ N) ^ 4 + 1) / (2 * ((s ^ N) ^ 2 + 1))) := by
    intro s hs
    have hsN : s ^ N ≠ 0 := pow_ne_zero _ hs.ne'
    unfold barMean; rw [zpow_neg, zpow_natCast]; field_simp
  have cont_inv : ContinuousWithinAt (fun t : ℝ => 1 / ((t ^ N) ^ 2 + 1)) (Set.Ioi 0) 0 :=
    (Continuous.div continuous_const (by fun_prop) (fun t => by positivity)).continuousWithinAt
  have hN' : (N : ℤ) ≠ 0 := by exact_mod_cast hN.ne'
  have hbm : ∀ x : ℝ, 0 < (x ^ 4 + 1) / (2 * (x ^ 2 + 1)) := fun x => by positivity
  refine ⟨?_, ?_, ?_⟩
  · refine no_rational_share (α := ((3 * N : ℕ) : ℤ)) (β := 0) (B := fun _ => 1 / 2) ?_ hφ
      zD_factor (gB := fun _ => 1 / 2) (fun s _ => by simp)
      (fun s _ => by positivity) (fun _ _ => by norm_num) (by positivity) (by norm_num)
      cont_inv continuousWithinAt_const
    push_cast; omega
  · refine no_rational_share (α := ((3 * N : ℕ) : ℤ)) (β := ((N : ℕ) : ℤ)) ?_ hφ
      zD_factor invQ2_factor
      (fun s _ => by positivity) (fun s _ => by positivity) (by positivity) (by positivity)
      cont_inv cont_inv
    push_cast; omega
  · refine no_rational_share (α := ((3 * N : ℕ) : ℤ)) (β := -((N : ℕ) : ℤ)) ?_ hφ
      zD_factor barMean_factor
      (fun s _ => by positivity) (fun s _ => hbm _) (by positivity) (hbm _)
      cont_inv
      ((Continuous.div (by fun_prop) (by fun_prop) (fun t => by positivity)).continuousWithinAt)
    push_cast; omega

end QOU.Nuclear.EdgeShareTraceNoGo
