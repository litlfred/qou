import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Defs

/-!
# The end of a lift determines the degrees of the loop: `degree_comm_end`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `degree_comm_end`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion commutatorElement

namespace QOU.TripleLinking

/-- The path `V` in a commutator may be replaced by its end. -/
lemma degree_comm_end {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {f : E3 → ℍ[ℝ]} (hf : ∀ x, IsUI (f x)) {W V V' : pathGroup f} (hW : ∀ x, W.1 (0, x) = 1)
    (h : ∀ u x, V'.1 (u, x) = V.1 (1, x)) : D (closeUp ⁅W, V⁆.1) = D (closeUp ⁅W, V'⁆.1) := by
  have cc : Continuous (cla : ℝ → ℝ) := continuous_const.max (continuous_id.min continuous_const)
  let K : ℝ × (ℝ × E3) → UQ := fun q => ⁅W.1 q.2, V.1 (max (cla q.2.1) (cla q.1), q.2.2)⁆
  have cV : Continuous fun q : ℝ × (ℝ × E3) => V.1 (max (cla q.2.1) (cla q.1), q.2.2) :=
    V.1.continuous.comp ((((cc.comp (continuous_fst.comp continuous_snd))).max (cc.comp continuous_fst)).prodMk (continuous_snd.comp continuous_snd))
  have cW : Continuous fun q : ℝ × (ℝ × E3) => W.1 q.2 := W.1.continuous.comp continuous_snd
  have cK : Continuous K := ((cW.mul cV).mul cW.inv).mul cV.inv
  have c1 : cla (1 : ℝ) = 1 := by simp [cla]
  have := hD.htp (uHtp_closeUp cK (fun τ t x i => by simp only [K, W.2.1, V.2.1]) fun τ x => by
    have c : W.1 (1, x) * V.1 (1, x) = V.1 (1, x) * W.1 (1, x) := Subtype.ext ((hf x).comm (W.2.2.2 x) (V.2.2.2 x))
    simp only [K, hW, commutatorElement_one_left, c1, max_eq_left (cla_mem τ).2]
    rw [commutatorElement_def, c]; group)
  have fr : ∀ x : E3, cla (Int.fract (x 2)) = Int.fract (x 2) := fun x => by
    simp [cla, Int.fract_nonneg, (Int.fract_lt_one (x 2)).le]
  have e0 : closeUp (fun q => K (0, q)) = closeUp ⁅W, V⁆.1 := funext fun x => by
    have : max (cla (Int.fract (x 2))) (cla 0) = Int.fract (x 2) := by
      rw [fr, show cla (0 : ℝ) = 0 by simp [cla]]; exact max_eq_left (Int.fract_nonneg _)
    simp only [closeUp, K, this]; rfl
  have e1 : closeUp (fun q => K (1, q)) = closeUp ⁅W, V'⁆.1 := funext fun x => by
    simp only [closeUp, K, c1, max_eq_right (cla_mem _).2, ← h (Int.fract (x 2)) x]; rfl
  rw [← e0, ← e1]; exact this

end QOU.TripleLinking
