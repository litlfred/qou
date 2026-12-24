import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift.ContinuousChB
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift.ContinuousCirc
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift.ContinuousSwing
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift.ExistsAngleComm
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift.IsPerChB
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift.IsUIChB
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift.SwingAddOne

/-!
# Lifts of families of loops in the complement of two curves: `exists_param_lift`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift`.

Archimedean step: T2 `exists_param_lift`

-- Ref: [dgkmsv2009] §3 and §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **Families of loops lift.** -/
theorem exists_param_lift {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} (hb : b ∈ Off X Y) {C : ℝ × ℝ → S3} (cC : Continuous C) (oC : ∀ q, C q ∈ Off X Y)
    (C0 : ∀ τ, C (τ, 0) = b) (C1 : ∀ τ, C (τ, 1) = b) :
    ∃ (a : Fin 3 → ℤ) (K : ℝ × (ℝ × E3) → UQ), IsParamLift X Y b (fun q => C (swing (q.1 / 2), q.2)) a K := by
  have uf := isUI_chB h hb
  have cf : Continuous (chB X Y b) := continuous_chB h continuous_const continuous_id fun _ => hb
  have pf := isPer_chB h b
  have cH : Continuous fun q : ℝ × E3 => chB X Y (C (swing (q.2 2), q.1)) q.2 :=
    continuous_chB h (cC.comp ((continuous_swing.comp ((continuous_apply 2).comp continuous_snd)).prodMk continuous_fst)) continuous_snd fun _ => oC _
  obtain ⟨W, cW, pW, W1, W0, WG⟩ := exists_lift_homotopy (w := fun _ => 1) (G := chB X Y b) continuous_const (fun _ _ => rfl) (fun _ => norm_one)
    (H := fun q => chB X Y (C (swing (q.2 2), q.1)) q.2) cH (fun t x i => by
      have : swing ((x + Pi.single i 1 : E3) 2) = swing (x 2) := by
        rw [Pi.add_apply, Pi.single_apply]; split_ifs
        · exact swing_add_one _
        · rw [add_zero]
      simp only [this, isPer_chB h _ x i]) (fun _ => (isUI_chB h (oC _) _).unit) (fun _ => (isUI_chB h (oC _) _).sq) fun x => by
        simp only [C0, one_mul, mul_one]
  obtain ⟨a, ψ, cψ, pψ, hψ⟩ := exists_angle_comm (v := fun x => W (1, x)) cf pf uf
    ⟨cW.comp (continuous_const.prodMk continuous_id), pW 1, fun _ => W1 _⟩ fun x => by
      have := WG 1 (right_mem_Icc.2 zero_le_one) x
      simpa only [C1] using this
  let e : ℝ → E3 → E3 := fun τ x => Function.update x 2 (τ / 2)
  have ce : Continuous fun q : ℝ × E3 => e q.1 q.2 := continuous_snd.update 2 (continuous_fst.div_const 2)
  have pe : ∀ {A : Type} {G : E3 → A}, IsPer G → ∀ τ x (i : Fin 3), G (e τ (x + Pi.single i 1)) = G (e τ x) := fun {A G} hG τ x i => by
    by_cases hi : i = 2
    · subst hi
      congr 1; ext k
      by_cases hk : k = 2
      · subst hk; simp [e]
      · simp [e, hk]
    · rw [show e τ (x + Pi.single i 1) = e τ x + Pi.single i 1 from ?_, hG]
      ext k
      by_cases hk : k = 2
      · subst hk; simp [e, Ne.symm hi]
      · simp [e, hk]
  have ch : ∀ z τ x, chB X Y z (e τ x) = chB X Y z x := fun z τ x => by simp [chB, e]
  let θ : ℝ → E3 → ℝ := fun τ x => π * a 2 * τ + ψ (e τ x)
  have cθ : Continuous fun q : ℝ × E3 => θ q.1 q.2 := (continuous_const.mul continuous_fst).add (cψ.comp ce)
  have la : ∀ τ x, linAng a (e τ x) + ψ (e τ x) = linAng (Function.update a 2 0) x + θ τ x := fun τ x => by
    simp [linAng, Fin.sum_univ_three, e, θ]; ring
  let K : ℝ × (ℝ × E3) → ℍ[ℝ] := fun q => W (q.2.1, e q.1 q.2.2) * circ (cos (-(q.2.1 * θ q.1 q.2.2))) (sin (-(q.2.1 * θ q.1 q.2.2))) (chB X Y b q.2.2)
  have cK : Continuous K := (cW.comp ((continuous_fst.comp continuous_snd).prodMk (ce.comp (continuous_fst.prodMk (continuous_snd.comp continuous_snd))))).mul
    (continuous_circ (((continuous_fst.comp continuous_snd).mul (cθ.comp (continuous_fst.prodMk (continuous_snd.comp continuous_snd)))).neg)
      (cf.comp (continuous_snd.comp continuous_snd)))
  have uK : ∀ q, ‖K q‖ = 1 := fun q => by
    simp only [K]
    rw [norm_mul, W1, norm_circ (uf _).im (uf _).unit (cos_sq_add_sin_sq _), one_mul]
  refine ⟨Function.update a 2 0, fun q => toUQ (K q) (uK q), cK.subtype_mk _, fun τ t x i => Subtype.ext ?_, fun τ x => Subtype.ext ?_, fun τ x => ?_,
    fun τ t ht x => ?_, by simp⟩
  · show K _ = K _
    simp only [K, θ, pe (pW t), pe pψ, pf x i]
  · show K _ = 1
    simp [K, W0, circ]
  · show K _ = _
    simp only [K, one_mul]
    rw [hψ, la, ch, circ_mul (uf x).sq, expMap, ← cos_add, ← sin_add]
    simp
  · show K _ * _ = _ * K _
    have := WG t ht (e τ x)
    simp only [ch, show e τ x 2 = τ / 2 by simp [e]] at this
    simp only [K]
    rw [mul_assoc, circ_comm, ← mul_assoc, this, mul_assoc]

end QOU.TripleLinking
