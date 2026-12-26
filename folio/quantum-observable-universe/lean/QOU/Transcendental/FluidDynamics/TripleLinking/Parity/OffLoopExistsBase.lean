import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.EvTwTrans

/-!
# The comparison of two links is even: `exists_base`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

Archimedean step: T2 `exists_base`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

/-- **The base point of a loop can be moved.** -/
lemma OffLoop.exists_base {X Y : ℝ → S3} (h : KnotPair X Y) {r : ℤ} {c : ℝ → S3} {p q : ℤ} (hc : OffLoop X Y r c p q) (b : Off X Y) :
    ∃ e, BaseLoop X Y b e ∧ LoopDegs X Y r e p q ∧ IHtp (charQ X Y e) (charQ X Y c) := by
  haveI := pathConnected_off h
  let a : Off X Y := ⟨c 0, hc.off 0⟩
  let δ : Path b a := PathConnectedSpace.somePath b a
  let g : ℝ → S3 := fun x => if x ≤ 0 then (δ.extend (1 + x) : S3) else if x ≤ 1 then c x else (δ.extend (2 - x) : S3)
  have cδ : Continuous fun x => (δ.extend x : S3) := continuous_subtype_val.comp δ.continuous_extend
  have c1 : c 1 = c 0 := by simpa using hc.per.per 0
  have cg : Continuous g := by
    refine Continuous.if_le (cδ.comp (by fun_prop)) (Continuous.if_le hc.per.cont (cδ.comp (by fun_prop)) continuous_id continuous_const fun x hx => ?_)
      continuous_id continuous_const fun x hx => ?_
    · rw [hx, c1, show (2 : ℝ) - 1 = 1 by norm_num, δ.extend_one]
    · rw [hx, if_pos zero_le_one, add_zero, δ.extend_one]
  have og : ∀ x, g x ∈ Off X Y := fun x => by
    simp only [g]; split_ifs
    exacts [(δ.extend _).2, hc.off _, (δ.extend _).2]
  let C : ℝ × ℝ → S3 := fun z => g ((1 + 2 * cla (1 - z.1)) * Int.fract z.2 - cla (1 - z.1))
  have ce : ∀ σ ∈ Icc (0 : ℝ) 1, g (-σ) = g (1 + σ) := fun σ hσ => by
    have e1 : g (-σ) = (δ.extend (1 - σ) : S3) := by simp only [g]; rw [if_pos (by linarith [hσ.1]), sub_eq_add_neg]
    rw [e1]
    rcases hσ.1.eq_or_lt with h0 | h0
    · subst h0; simp only [g]; rw [add_zero, if_neg (by norm_num), if_pos le_rfl, c1, sub_zero, δ.extend_one]
    · simp only [g]; rw [if_neg (by linarith), if_neg (by linarith)]; congr 2; ring
  have ccl : Continuous (cla : ℝ → ℝ) := continuous_const.max (continuous_id.min continuous_const)
  have cC : Continuous C := by
    have c1 : Continuous (Function.uncurry fun (z : ℝ × ℝ) (t : ℝ) => g ((1 + 2 * cla (1 - z.1)) * t - cla (1 - z.1))) := by
      have := ccl.comp (continuous_const.sub (continuous_fst.comp continuous_fst) : Continuous fun q : (ℝ × ℝ) × ℝ => 1 - q.1.1)
      exact cg.comp (((continuous_const.add (continuous_const.mul this)).mul continuous_snd).sub this)
    refine ContinuousOn.comp_fract (β := ℝ × ℝ) (s := fun q => q.2) (f := fun z t => g ((1 + 2 * cla (1 - z.1)) * t - cla (1 - z.1))) c1.continuousOn
      continuous_snd fun z => ?_
    have := ce _ (cla_mem (1 - z.1))
    show g ((1 + 2 * cla (1 - z.1)) * 0 - cla (1 - z.1)) = g ((1 + 2 * cla (1 - z.1)) * 1 - cla (1 - z.1))
    rw [mul_zero, zero_sub, this]; congr 1; ring
  have C0 : ∀ s, C (0, s) = g (3 * Int.fract s - 1) := fun s => by
    simp only [C, sub_zero, show cla (1 : ℝ) = 1 by simp [cla]]; congr 1; ring
  have C1 : ∀ s, C (1, s) = c s := fun s => by
    simp only [C, sub_self, show cla (0 : ℝ) = 0 by simp [cla]]
    rw [mul_zero, add_zero, one_mul, sub_zero, eq_fract hc.per.per s]
    have hs := fract_mem s
    simp only [g]; split_ifs with h1 h2
    · rw [le_antisymm h1 hs.1, add_zero, δ.extend_one]
    · rfl
    · exact absurd hs.2 h2
  have pC : ∀ τ s, C (τ, s + 1) = C (τ, s) := fun τ s => by simp only [C, Int.fract_add_one]
  have ht := iHtp_charQ h.curves cC pC fun _ => og _
  simp only [C1] at ht
  obtain ⟨G, hG, hG'⟩ := hc.degs
  refine ⟨fun s => C (0, s), ⟨⟨cC.comp (continuous_const.prodMk continuous_id), pC 0⟩, fun _ => og _, ?_⟩, ⟨G, hG, ht.trans hG'⟩, ht⟩
  rw [C0, Int.fract_zero]; simp [g]

end QOU.TripleLinking
