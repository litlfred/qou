import QOU.MassTheory.LeptonBundleNahmTauSelector
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The complete structure of the τ word `R⁶L`, in exact form (bean qou-sdx4, milestone qou-sdx0)

`LeptonBundleNahmTauR6L` gives the Nahm (saddle) solution of the ruled τ word
`σ₀⁶σ₁⁻¹ ↦ R⁶L` in the quartic field `3s⁴ − 13s³ + 25s² − 22s + 8 = 0`, with shapes
`(t_A, t_B, t_C, t_B, t_A, s, s)`. `QOU.MassTheory.LeptonBundleNahmTauSelector` proves, by
algebra alone, which root is the complete structure once the real root `a` of the resolvent
sextic in its cut and `Im s = √(b(a) − a²/4)` are given. Here they are given:

* `a` is the root of `27a⁶ − 351a⁵ + 1971a⁴ − 6097a³ + 10895a² − 10595a + 4346` in the
  rational cut `[16245948/10⁷, 16245949/10⁷]`;
* the shape is `s = a/2 + i·√(b(a) − a²/4)`, with `b` the explicit quintic `tauQb`;
* it is the only root of the quartic with `Im s, Im t_A, Im t_B, Im t_C > 0`.

Archimedean step: T3 `tau_complete_structure` (the real root of the sextic in its rational
cut, by the intermediate value theorem, and the real square root that names `Im s`).
-/

namespace QOU.Transcendental.LeptonBundleNahmTauSelector

open QOU.Archimedean.LeptonBundleNahm

/-- **The complete structure of `R⁶L`, exactly.** There is a real root `a` of the resolvent
sextic in the cut `[16245948/10⁷, 16245949/10⁷]`, and a root `s` of the quartic has every shape
in the upper half-plane iff `s = a/2 + i·√(b(a) − a²/4)`. In particular exactly one root does. -/
theorem tau_complete_structure :
    ∃ a : ℝ, (16245948 / 10 ^ 7 : ℝ) ≤ a ∧ a ≤ 16245949 / 10 ^ 7 ∧ tauSextic a = 0 ∧
      ∀ s : ℂ, (tauQuartic s = 0 ∧ 0 < s.im ∧
        0 < (tauA (Units.mk0 (2 : ℂ) two_ne_zero) s).im ∧
        0 < (tauB (Units.mk0 (2 : ℂ) two_ne_zero) s).im ∧
        0 < (tauC (Units.mk0 (2 : ℂ) two_ne_zero) s).im) ↔ s = ⟨a / 2, Real.sqrt (tauQ1Disc a)⟩ := by
  have hle : (16245948 / 10 ^ 7 : ℝ) ≤ 16245949 / 10 ^ 7 := by norm_num
  have hc : ContinuousOn (fun a : ℝ => tauSextic a)
      (Set.Icc (16245948 / 10 ^ 7 : ℝ) (16245949 / 10 ^ 7)) := by
    unfold tauSextic; fun_prop
  have hlo : 0 < tauSextic (16245948 / 10 ^ 7 : ℝ) := by unfold tauSextic; norm_num
  have hhi : tauSextic (16245949 / 10 ^ 7 : ℝ) < 0 := by unfold tauSextic; norm_num
  obtain ⟨a, ⟨ha0, ha1⟩, hR⟩ := intermediate_value_Icc' hle hc ⟨hhi.le, hlo.le⟩
  have hD := tauQ1Disc_pos ha0 ha1
  exact ⟨a, ha0, ha1, hR, tau_selector ha0 ha1 hR (Real.sqrt_pos.mpr hD) (Real.sq_sqrt hD.le)⟩

end QOU.Transcendental.LeptonBundleNahmTauSelector
