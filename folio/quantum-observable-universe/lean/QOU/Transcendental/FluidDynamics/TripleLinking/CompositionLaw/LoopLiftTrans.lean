import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.LoopLiftStopU

/-!
# The composition law for Pontryagin's invariant: `trans`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw`.

Archimedean step: T2 `trans`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The product of two lifts is a lift of the composed loop**, up to a homotopy with fixed ends. -/
lemma LoopLift.trans {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} (hb : b ∈ Off X Y)
    {c c' e : ℝ → S3} {a a' : Fin 3 → ℤ} {W W' : pathGroup (chB X Y b)} (hW : LoopLift X Y b c a W) (hW' : LoopLift X Y b c' a' W')
    (e1 : ∀ t ∈ Icc (0 : ℝ) 1, t ≤ 1 / 2 → e t = c (2 * t)) (e2 : ∀ t ∈ Icc (0 : ℝ) 1, 1 / 2 ≤ t → e t = c' (2 * t - 1)) :
    ∃ V, LoopLift X Y b e (a + a') V ∧ ∀ M, W' * W * M ∈ loopGroup (chB X Y b) →
      V * M ∈ loopGroup (chB X Y b) ∧ D (closeUp (V * M).1) = D (closeUp (W' * W * M).1) := by
  have uf := isUI_chB h hb
  have cc : Continuous (cla : ℝ → ℝ) := continuous_const.max (continuous_id.min continuous_const)
  have c0 : ∀ t ≤ (0 : ℝ), cla t = 0 := fun t ht => by simp [cla, ht, ht.trans zero_le_one]
  have c1 : ∀ t ≥ (1 : ℝ), cla t = 1 := fun t ht => by simp [cla, ht]
  have cm : ∀ t ∈ Icc (0 : ℝ) 1, cla t = t := fun t ht => by simp [cla, ht.1, ht.2]
  let K : ℝ × (ℝ × E3) → UQ := fun q => W'.1 ((1 - q.1) * cla (2 * q.2.1 - 1) + q.1 * q.2.1, q.2.2) * W.1 ((1 - q.1) * cla (2 * q.2.1) + q.1 * q.2.1, q.2.2)
  have cK : Continuous K := by
    refine (W'.1.continuous.comp (Continuous.prodMk ?_ (continuous_snd.comp continuous_snd))).mul
      (W.1.continuous.comp (Continuous.prodMk ?_ (continuous_snd.comp continuous_snd)))
    · exact ((continuous_const.sub continuous_fst).mul (cc.comp (by fun_prop))).add (by fun_prop)
    · exact ((continuous_const.sub continuous_fst).mul (cc.comp (by fun_prop))).add (by fun_prop)
  have pK : ∀ (τ t : ℝ) (x : E3) (i : Fin 3), K (τ, (t, x + Pi.single i 1)) = K (τ, (t, x)) := fun τ t x i => by simp only [K, W.2.1, W'.2.1]
  have K0 : ∀ τ x, K (τ, (0, x)) = 1 := fun τ x => by
    simp only [K, mul_zero, zero_sub, c0 _ le_rfl, c0 (-1) (by norm_num), add_zero, hW.start, hW'.start, one_mul]
  have K1 : ∀ τ x, K (τ, (1, x)) = W'.1 (1, x) * W.1 (1, x) := fun τ x => by
    simp only [K, mul_one, c1 2 (by norm_num), show (2 : ℝ) - 1 = 1 by norm_num, c1 1 le_rfl, sub_add_cancel]
  have E : ∀ x, W'.1 (1, x) * W.1 (1, x) = expU uf x (Multiplicative.ofAdd (a + a')) := fun x => by
    rw [hW.stopU h hb, hW'.stopU h hb, ← map_mul, ← ofAdd_add, add_comm]
  have Kc : ∀ x, ((W'.1 (1, x) * W.1 (1, x) : UQ) : ℍ[ℝ]) * chB X Y b x = chB X Y b x * (W'.1 (1, x) * W.1 (1, x) : UQ) := fun x => by
    rw [E]; exact circ_comm _ _ _
  let V : pathGroup (chB X Y b) := ⟨⟨fun q => K (0, q), cK.comp (continuous_const.prodMk continuous_id)⟩, pK 0, fun x => by
    show (K (0, (0, x)) : ℍ[ℝ]) * _ = _ * (K (0, (0, x)) : ℍ[ℝ]); rw [K0]; simp, fun x => by
    show (K (0, (1, x)) : ℍ[ℝ]) * _ = _ * (K (0, (1, x)) : ℍ[ℝ]); rw [K1]; exact Kc x⟩
  have V0 : ∀ x, V.1 (0, x) = 1 := K0 0
  have V1 : ∀ x, V.1 (1, x) = W'.1 (1, x) * W.1 (1, x) := K1 0
  refine ⟨V, ⟨V0, fun x => by rw [V1, E]; rfl, fun t ht x => ?_, by simp [hW.flat, hW'.flat]⟩, fun M hM => ⟨⟨fun x => ?_, fun x => ?_⟩, ?_⟩⟩
  · show (K (0, (t, x)) : ℍ[ℝ]) * _ = _ * (K (0, (t, x)) : ℍ[ℝ])
    simp only [K, sub_zero, one_mul, zero_mul, add_zero]
    rcases le_total t (1 / 2) with h2 | h2
    · rw [c0 (2 * t - 1) (by linarith), cm (2 * t) ⟨by linarith [ht.1], by linarith⟩, hW'.start, one_mul, e1 t ht h2]
      exact hW.lift _ ⟨by linarith [ht.1], by linarith⟩ x
    · rw [c1 (2 * t) (by linarith), cm (2 * t - 1) ⟨by linarith, by linarith [ht.2]⟩, e2 t ht h2]
      show (W'.1 (2 * t - 1, x) : ℍ[ℝ]) * (W.1 (1, x) : ℍ[ℝ]) * _ = _ * ((W'.1 (2 * t - 1, x) : ℍ[ℝ]) * (W.1 (1, x) : ℍ[ℝ]))
      rw [mul_assoc, W.2.2.2 x, ← mul_assoc, hW'.lift _ ⟨by linarith, by linarith [ht.2]⟩ x, mul_assoc]
  · have := hM.1 x
    show V.1 _ * M.1 _ = 1
    rw [V0, one_mul]
    simpa [hW.start, hW'.start] using this
  · show V.1 _ * M.1 _ = 1
    rw [V1]; exact hM.2 x
  · have := hD.htp (uHtp_closeUp (K := fun q => K q * M.1 q.2) (cK.mul (M.1.continuous.comp continuous_snd)) (fun τ t x i => by simp only [pK, M.2.1])
      fun τ x => by
        have h0 : W'.1 (0, x) * W.1 (0, x) * M.1 (0, x) = 1 := hM.1 x
        have h1 : W'.1 (1, x) * W.1 (1, x) * M.1 (1, x) = 1 := hM.2 x
        rw [hW.start, hW'.start, one_mul] at h0
        simp only [K0, K1, h0, h1])
    refine Eq.trans this (congrArg D (funext fun x => ?_))
    simp only [closeUp, K, sub_self, zero_mul, one_mul, zero_add]
    rfl

end QOU.TripleLinking
