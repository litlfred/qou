import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Topology.Covering.Basic
import Mathlib.Topology.Instances.Int

/-!
# `Circle.exp : ℝ → S¹` is a covering map

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3b (bean `qou-xp08`, open item 4,
Mathlib gap 1). Mathlib (pin `f897ebc`) proves only that `Circle.exp` is a local homeomorphism
and leaves "upgrade this to `IsCoveringMap Circle.exp`" as a `todo` in
`Mathlib/Analysis/SpecialFunctions/Complex/Circle.lean`. This file does the upgrade.

Proof. Take `z` on the circle and a real `b` with `e^{ib} ≠ z`. The open set
`U = S¹ \ {e^{ib}}` contains `z`, and its preimage is `ℝ` minus `b + 2πℤ`. The map
`y ↦ (e^{iy}, ⌊(y − b)/2π⌋)` (Mathlib's `toIcoDiv`) is a homeomorphism from that preimage onto
`U × ℤ`: its inverse sends `(u, k)` to the representative of `u` in `[b, b + 2π)` plus `2πk`
(`AddCircle.equivIco`, continuous away from `e^{ib}`). The integer part is locally constant
off `b + 2πℤ` because `y − toIcoMod y = 2π · toIcoDiv y` and `toIcoMod` is continuous there.

With Mathlib's path and homotopy lifting (`Mathlib/Topology/Homotopy/Lifting.lean`) this gives
winding numbers: `CircleDegree`.

Archimedean step: T3 isCoveringMap_circleExp (the exponential map of the circle is a covering
map; the period `2π` is the one transcendental number).
-/

namespace QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

open Real Set

/-- **`Circle.exp` is a covering map**, with fibre `ℤ`. -/
theorem isCoveringMap_circleExp : IsCoveringMap Circle.exp := by
  have hp : (0 : ℝ) < 2 * π := by positivity
  haveI : Fact (0 < 2 * π) := ⟨hp⟩
  intro z
  -- a point of the circle other than `z`, and a real lift `b` of it
  obtain ⟨b, hb⟩ : ∃ b : ℝ, Circle.exp b ≠ z := by
    by_cases h : Circle.exp 0 = z
    · refine ⟨π, fun h' => ?_⟩
      rw [← h, Circle.exp_eq_exp] at h'
      obtain ⟨m, hm⟩ := h'
      have : (1 : ℝ) = 2 * m := by nlinarith [pi_pos]
      have h2 : (1 : ℤ) = 2 * m := by exact_mod_cast this
      omega
    · exact ⟨0, h⟩
  let h := AddCircle.homeomorphCircle'
  have hexp : ∀ y : ℝ, h (y : AddCircle (2 * π)) = Circle.exp y := fun _ => rfl
  let U : Set Circle := {Circle.exp b}ᶜ
  have hdiv : ∀ y : ℝ, Circle.exp y ∈ U →
      ContinuousAt (fun y : ℝ => ((toIcoDiv hp b y : ℤ) : ℝ)) y := by
    intro y hy
    have hmod : ContinuousAt (toIcoMod hp b) y :=
      continuousAt_toIcoMod hp b (fun e => hy (by show Circle.exp y = Circle.exp b; rw [← hexp, ← hexp, (AddCommGroup.modEq_iff_eq_mod_zmultiples).1 e]))
    have : (fun y : ℝ => ((toIcoDiv hp b y : ℤ) : ℝ)) = fun y => (y - toIcoMod hp b y) / (2 * π) := by
      funext y
      rw [← self_sub_toIcoDiv_zsmul hp b y, zsmul_eq_mul]
      field_simp
      ring
    rw [this]
    exact (continuousAt_id.sub hmod).div_const _
  have hsymm : ∀ w : Circle, w ∈ U → h.symm w ≠ ((b : ℝ) : AddCircle (2 * π)) := by
    intro w hw e
    apply hw
    rw [← h.apply_symm_apply w, e]; rfl
  let e : Circle → ℝ := fun w => (AddCircle.equivIco (2 * π) b (h.symm w) : ℝ)
  have he : ∀ w, Circle.exp (e w) = w := by
    intro w
    rw [← hexp]
    have : ((e w : ℝ) : AddCircle (2 * π)) = h.symm w :=
      (AddCircle.equivIco (2 * π) b).symm_apply_apply (h.symm w)
    rw [this, h.apply_symm_apply]
  have heIco : ∀ w, e w ∈ Ico b (b + 2 * π) := fun w => (AddCircle.equivIco (2 * π) b (h.symm w)).2
  have hecont : ∀ w ∈ U, ContinuousAt e w := fun w hw =>
    continuousAt_subtype_val.comp ((AddCircle.continuousAt_equivIco (2 * π) b (hsymm w hw)).comp
      h.symm.continuous.continuousAt)
  have hInd := Int.isClosedEmbedding_coe_real.isInducing
  refine IsEvenlyCovered.to_isEvenlyCovered_preimage (I := ℤ) ⟨inferInstance, U, hb.symm,
    isOpen_compl_singleton, isOpen_compl_singleton.preimage Circle.exp.continuous, ?_, ?_⟩
  · refine
      { toFun := fun y => (⟨Circle.exp y, y.2⟩, toIcoDiv hp b y)
        invFun := fun p => ⟨e p.1 + (p.2 : ℝ) * (2 * π), by
          show Circle.exp _ ∈ U
          rw [← zsmul_eq_mul, Circle.periodic_exp.zsmul, he]; exact p.1.2⟩
        left_inv := ?_
        right_inv := ?_
        continuous_toFun := ?_
        continuous_invFun := ?_ }
    · rintro ⟨y, hy⟩
      apply Subtype.ext
      show e (Circle.exp y) + _ = y
      have : e (Circle.exp y) = toIcoMod hp b y := by
        show (AddCircle.equivIco (2 * π) b (h.symm (h (y : AddCircle (2 * π)))) : ℝ) = _
        rw [h.symm_apply_apply]; rfl
      rw [this, ← zsmul_eq_mul, toIcoMod_add_toIcoDiv_zsmul]
    · rintro ⟨⟨w, hw⟩, k⟩
      refine Prod.ext (Subtype.ext ?_) ?_
      · show Circle.exp (e w + (k : ℝ) * (2 * π)) = w
        rw [← zsmul_eq_mul, Circle.periodic_exp.zsmul, he]
      · show toIcoDiv hp b (e w + (k : ℝ) * (2 * π)) = k
        rw [← zsmul_eq_mul, toIcoDiv_add_zsmul, toIcoDiv_eq_of_sub_zsmul_mem_Ico hp (n := 0)
          (by simpa using heIco w), zero_add]
    · refine Continuous.prodMk (Continuous.subtype_mk (Circle.exp.continuous.comp
        continuous_subtype_val) _) ?_
      rw [hInd.continuous_iff, continuous_iff_continuousAt]
      rintro ⟨y, hy⟩
      exact ContinuousAt.comp (x := (⟨y, hy⟩ : Circle.exp ⁻¹' U))
        (g := fun y : ℝ => ((toIcoDiv hp b y : ℤ) : ℝ)) (hdiv y hy) continuousAt_subtype_val
    · refine Continuous.subtype_mk ?_ _
      rw [continuous_iff_continuousAt]
      rintro ⟨⟨w, hw⟩, k⟩
      exact (ContinuousAt.comp (x := ((⟨w, hw⟩, k) : U × ℤ)) (g := e) (hecont w hw)
        (continuousAt_subtype_val.comp continuousAt_fst)).add
        (((continuous_of_discreteTopology (f := fun k : ℤ => (k : ℝ))).comp
          continuous_snd).continuousAt.mul continuousAt_const)
  · intro y; rfl

end QOU.Transcendental.BraidsAndKnots.ConfigurationSpace
