import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.HasDegsChB
import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.LoopLiftCongr
import QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw.LoopLiftStopU

/-!
# The composition law for Pontryagin's invariant: `unique`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.CompositionLaw`.

Archimedean step: T2 `unique`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- Two lifts of a loop differ by a map with a degree in `2 r ℤ`. -/
lemma LoopLift.unique {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} (hb : b ∈ Off X Y) {r : ℤ} (hr : IsLink X Y r)
    {c : ℝ → S3} {a : Fin 3 → ℤ} {W W' : pathGroup (chB X Y b)} (hW : LoopLift X Y b c a W) (hW' : LoopLift X Y b c a W') :
    W * W'⁻¹ ∈ loopGroup (chB X Y b) ∧ 2 * r ∣ D (closeUp (W * W'⁻¹).1) := by
  have uf := isUI_chB h hb
  have cd := isCommDeg_pathGroup hD uf
  have m : ∀ {V V' : pathGroup (chB X Y b)}, LoopLift X Y b c a V → LoopLift X Y b c a V' → V'⁻¹ * V ∈ loopGroup (chB X Y b) := fun {V V'} hV hV' =>
    ⟨fun x => by show (V'.1 _)⁻¹ * V.1 _ = 1; rw [hV.start, hV'.start, inv_one, one_mul],
      fun x => by show (V'.1 _)⁻¹ * V.1 _ = 1; rw [hV.stopU h hb, hV'.stopU h hb, inv_mul_cancel]⟩
  have m1 := m hW hW'
  have e : W * W'⁻¹ = W' * (W'⁻¹ * W) * W'⁻¹ := by group
  rw [e]
  refine ⟨cd.conj_mem _ m1, ?_⟩
  rw [cd.conj _ m1]
  have u : UMap (closeUp (W'⁻¹ * W).1) := uMap_closeUp (W'⁻¹ * W).2.1 fun x => (m1.1 x).trans (m1.2 x).symm
  have hd := hasDegs_chB hD h hb hr
  obtain ⟨a', ψ, cψ, pψ, hψ⟩ := exists_angle_comm hd.umap.1 hd.umap.2.1 uf u fun x => by
    have i : Int.fract (x 2) ∈ Icc (0 : ℝ) 1 := ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩
    have h1 := hW.lift _ i x
    have h2 := hW'.lift _ i x
    show star (W'.1 _ : ℍ[ℝ]) * (W.1 _ : ℍ[ℝ]) * _ = _ * (star (W'.1 _ : ℍ[ℝ]) * (W.1 _ : ℍ[ℝ]))
    have s1 := star_mul_self_of_norm (UQ.norm (W'.1 (Int.fract (x 2), x)))
    have s2 := mul_star_self_of_norm (UQ.norm (W'.1 (Int.fract (x 2), x)))
    rw [mul_assoc, h1, ← mul_assoc, ← mul_assoc]
    congr 1
    calc _ = star (W'.1 (Int.fract (x 2), x) : ℍ[ℝ]) * (chB X Y (c (Int.fract (x 2))) x * W'.1 (Int.fract (x 2), x)) * star (W'.1 (Int.fract (x 2), x) : ℍ[ℝ]) := by
          rw [mul_assoc, mul_assoc, s2, mul_one]
      _ = _ := by rw [← h2, ← mul_assoc, s1, one_mul]
  have cA : Continuous fun q : ℝ × E3 => linAng a' q.2 + (1 - q.1) * ψ q.2 :=
    ((contDiff_linAng a').continuous.comp continuous_snd).add ((continuous_const.sub continuous_fst).mul (cψ.comp continuous_snd))
  have := hD.htp (w := closeUp (W'⁻¹ * W).1) (w' := expMap a' (chB X Y b))
    ⟨fun q => circ (cos (linAng a' q.2 + (1 - q.1) * ψ q.2)) (sin (linAng a' q.2 + (1 - q.1) * ψ q.2)) (chB X Y b q.2),
      continuous_circ cA (hd.umap.1.comp continuous_snd), fun t x i => by
        simp only [hd.umap.2.1 x i, pψ x i, linAng_add_single, add_right_comm _ ((a' i : ℝ) * (2 * π)), cos_add_int_mul_two_pi, sin_add_int_mul_two_pi],
      fun q => norm_circ (uf _).im (uf _).unit (cos_sq_add_sin_sq _), fun x => by simp only [sub_zero, one_mul]; exact (hψ x).symm,
      fun x => by simp only [sub_self, zero_mul, add_zero]; rfl⟩
  rw [this, hd.degree hD]
  exact ⟨a' 2, by simp [Fin.sum_univ_three]; ring⟩

end QOU.TripleLinking
