import MathlibExt.GaugeSphere
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.UnitInterval

/-!
# A sphere without a point is contractible

Let `F` be a real topological vector space, and let `n` be a continuous gauge on `F`
(`MathlibExt.GaugeSphere`).

`Gauge.contractible_compl`: the sphere without the point opposite to `a` is contractible. The
segment from `x` to `a` does not contain `0`, and its projection to the sphere is a path to `a`.

Archimedean step: T3 `Gauge.contractible_compl`
-/

open unitInterval

namespace Gauge

variable {F : Type*} [AddCommGroup F] [Module ℝ F] [TopologicalSpace F] {n : F → ℝ}
  (h : Gauge n)

/-- **The sphere without a point is contractible.** -/
theorem contractible_compl [ContinuousAdd F] [ContinuousSMul ℝ F] (hc : Continuous n)
    (a : {x : F // n x = 1}) :
    ContractibleSpace ({x | x ≠ h.opp a} : Set {x : F // n x = 1}) := by
  have nz (t : I) (x : ({x | x ≠ h.opp a} : Set {x : F // n x = 1})) :
      (1 - (t : ℝ)) • x.1.1 + (t : ℝ) • a.1 ≠ 0 := by
    have h1 := h.segment_ne x.2 t.2.1 t.2.2 le_rfl
    rwa [zero_smul, neg_zero] at h1
  let H (q : I × ({x | x ≠ h.opp a} : Set {x : F // n x = 1})) :
      ({x | x ≠ h.opp a} : Set {x : F // n x = 1}) := ⟨h.proj _ (nz q.1 q.2), fun e => by
    have h0 := h.pos _ (nz q.1 q.2)
    have h1 : (n _)⁻¹ • ((1 - (q.1 : ℝ)) • q.2.1.1 + (q.1 : ℝ) • a.1) = (h.opp a).1 :=
      congrArg Subtype.val e
    have h2 := h.pos _ (neg_ne_zero.mpr (h.ne_zero a))
    refine h.segment_ne q.2.2 q.1.2.1 q.1.2.2 (mul_nonneg h0.le (inv_pos.mpr h2).le) ?_
    rw [← smul_neg, mul_smul]
    change _ = _ • (h.opp a).1
    rw [← h1, smul_smul, mul_inv_cancel₀ h0.ne', one_smul]⟩
  have hH : Continuous H := by
    have h1 : Continuous fun q : I × ({x | x ≠ h.opp a} : Set {x : F // n x = 1}) =>
        (1 - (q.1 : ℝ)) • q.2.1.1 + (q.1 : ℝ) • a.1 := by fun_prop
    exact (((hc.comp h1).inv₀ fun q => (h.pos _ (nz q.1 q.2)).ne').smul h1).subtype_mk _
      |>.subtype_mk _
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨⟨a, h.ne_opp a⟩,
    ⟨⟨⟨H, hH⟩, fun x => Subtype.ext ?_, fun x => Subtype.ext ?_⟩⟩⟩
  · refine (Subtype.ext ?_ : _ = x.1)
    change (n _)⁻¹ • ((1 - ((0 : I) : ℝ)) • x.1.1 + ((0 : I) : ℝ) • a.1) = x.1.1
    simp [x.1.2]
  · refine (Subtype.ext ?_ : _ = a)
    change (n _)⁻¹ • ((1 - ((1 : I) : ℝ)) • x.1.1 + ((1 : I) : ℝ) • a.1) = a.1
    simp [a.2]

end Gauge
