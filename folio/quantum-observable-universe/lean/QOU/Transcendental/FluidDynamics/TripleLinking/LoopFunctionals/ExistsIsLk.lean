import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.BaseLoopPLoop
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.IsConcatPLoop
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.LoopDegsConcat
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.LoopDegsFree
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.LoopDegsUnique
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.LoopHtpPLoop
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals.PLoopEq

/-!
# The linking numbers of a loop as additive functions: `exists_isLk`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopFunctionals`.

Archimedean step: T2 `exists_isLk`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

section Paths

variable {X Y : ℝ → S3}

/-- **The linking numbers are additive functions of paths.** -/
theorem exists_isLk [PathConnectedSpace (Off X Y)] (h : CurvePair X Y) {r : ℤ} (hr : IsLink X Y r) : ∃ P Q, IsLk X Y r P Q := by
  have dg : ∀ {a : Off X Y} (γ : Path a a), ∃ d : ℤ × ℤ, LoopDegs X Y r (pLoop γ) d.1 d.2 := fun γ => by
    obtain ⟨p, q, hp, -⟩ := exists_hasDegs_charQ h hr (baseLoop_pLoop γ).per (baseLoop_pLoop γ).off; exact ⟨(p, q), hp⟩
  choose d hd using @dg
  obtain ⟨b⟩ : Nonempty (Off X Y) := inferInstance
  have hm : ∀ c c' : Path b b, d (c.trans c') = d c + d c' := fun c c' => by
    obtain ⟨e1, e2⟩ := (hd (c.trans c')).unique (LoopDegs.concat h hr (baseLoop_pLoop c) (baseLoop_pLoop c') (baseLoop_pLoop _) (hd c) (hd c') (isConcat_pLoop c c'))
    exact Prod.ext e1 e2
  have fr : ∀ {a a' : Off X Y} {γ : Path a a} {γ' : Path a' a'} (C : ℝ × ℝ → S3), Continuous C → (∀ q, C q ∈ Off X Y) → (∀ τ, C (τ, 1) = C (τ, 0)) →
      (∀ t ∈ Icc (0 : ℝ) 1, C (0, t) = pLoop γ t) → (∀ t ∈ Icc (0 : ℝ) 1, C (1, t) = pLoop γ' t) → d γ = d γ' := fun {a a' γ γ'} C cC oC C1 h0 h1 => by
    have e : ∀ {c : ℝ → S3} {a : Off X Y} {γ : Path a a}, (∀ t ∈ Icc (0 : ℝ) 1, c t = pLoop γ t) → perL c = pLoop γ := fun {c a γ} h => funext fun s => by
      rw [perL, h _ ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩, pLoop, perL, perL, Int.fract_fract]
    obtain ⟨e1, e2⟩ := LoopDegs.free h (r := r) cC oC C1 (by rw [e h0]; exact hd γ) (by rw [e h1]; exact hd γ')
    exact Prod.ext e1 e2
  have hh : ∀ {c c' : Path b b}, c.Homotopic c' → d c = d c' := fun {c c'} H => by
    obtain ⟨C, cC, oC, C0, C1, h0, h1⟩ := loopHtp_pLoop H
    exact fr C cC oC (fun τ => by rw [C0, C1]) h0 h1
  obtain ⟨F, hF⟩ := exists_pathHom hm hh
  have key : ∀ {a : Off X Y} (γ : Path a a), F.val γ = d γ := fun {a} γ => by
    let β : Path b a := PathConnectedSpace.somePath b a
    let Γ : Path b b := (β.trans γ).trans β.symm
    have e1 : F.val Γ = F.val γ := by rw [F.trans, F.trans, F.symm]; abel
    rw [← e1, hF]
    have c : Continuous fun s => (Γ.extend s : S3) := continuous_subtype_val.comp Γ.continuous_extend
    have cc : Continuous (cla : ℝ → ℝ) := continuous_const.max (continuous_id.min continuous_const)
    have cm : ∀ t ∈ Icc (0 : ℝ) 1, cla t = t := fun t ht => by simp [cla, ht.1, ht.2]
    refine fr (fun q => Γ.extend (cla q.1 / 4 + q.2 * (1 - 3 / 4 * cla q.1))) (c.comp ?_) (fun _ => (Γ.extend _).2) (fun τ => ?_) (fun t ht => ?_) fun t ht => ?_
    · have := cc.comp (continuous_fst : Continuous fun q : ℝ × ℝ => q.1)
      simp only [Function.comp_def] at this
      fun_prop
    · obtain ⟨h1, h2⟩ := cla_mem τ
      set u := cla τ
      have a1 : Γ.extend (u / 4 + 0 * (1 - 3 / 4 * u)) = β.extend u := by
        rw [zero_mul, add_zero, Path.extend_trans_of_le_half _ _ (by linarith), Path.extend_trans_of_le_half _ _ (by linarith)]; congr 1; ring
      have a2 : Γ.extend (u / 4 + 1 * (1 - 3 / 4 * u)) = β.extend u := by
        rw [Path.extend_trans_of_half_le _ _ (by linarith), Path.extend_symm_apply]; congr 1; ring
      exact congrArg Subtype.val (a2.trans a1.symm)
    · rw [pLoop_eq _ ht]
      have : cla (0 : ℝ) = 0 := by simp [cla]
      simp [this]
    · rw [pLoop_eq _ ht]
      have : cla (1 : ℝ) = 1 := by simp [cla]
      show (Γ.extend (cla 1 / 4 + t * (1 - 3 / 4 * cla 1)) : S3) = _
      rw [this, Path.extend_trans_of_le_half _ _ (by linarith [ht.2]), Path.extend_trans_of_half_le _ _ (by linarith [ht.1])]
      congr 2; ring
  refine ⟨⟨fun γ => (F.val γ).1, fun γ γ' => congrArg Prod.fst (F.trans γ γ'), fun h => congrArg Prod.fst (F.htp h)⟩, ⟨fun γ => (F.val γ).2, fun γ γ' => congrArg Prod.snd (F.trans γ γ'),
    fun h => congrArg Prod.snd (F.htp h)⟩, ⟨fun γ => ?_⟩⟩
  show LoopDegs X Y r (pLoop γ) (F.val γ).1 (F.val γ).2
  rw [key]; exact hd γ

end Paths

end QOU.TripleLinking
