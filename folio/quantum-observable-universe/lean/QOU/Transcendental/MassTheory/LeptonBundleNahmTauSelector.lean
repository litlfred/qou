import QOU.MassTheory.LeptonBundleNahmTauSelector
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Complex.Basic

/-!
# The complete structure of the τ word `R⁶L`, in exact form (bean qou-sdx4, milestone qou-sdx0)

`LeptonBundleNahmTauR6L` gives the Nahm (saddle) solution of the ruled τ word
`σ₀⁶σ₁⁻¹ ↦ R⁶L` in the quartic field `3s⁴ − 13s³ + 25s² − 22s + 8 = 0`, with shapes
`(t_A, t_B, t_C, t_B, t_A, s, s)`. Which complex root is the complete hyperbolic structure
(every shape in the upper half-plane, the geometric solution of Thurston's gluing
equations) was the probe's numerical identification. Here it is proved:

* `a` is the root of the resolvent sextic
  `27a⁶ − 351a⁵ + 1971a⁴ − 6097a³ + 10895a² − 10595a + 4346` in the rational cut
  `[16245948/10⁷, 16245949/10⁷]`;
* the shape `s` is `a/2 + i·√(b(a) − a²/4)`, with `b` the explicit quintic `tauQb`;
* it is the **only** root of the quartic with `Im s > 0` and `Im t_A, Im t_B, Im t_C > 0`
  (`tau_complete_structure`). The other root with `Im s > 0` has `Im t_A < 0`.

All algebra (the factorisation over the sextic field, the reduction of each shape to
`u(a) + v(a)·s`, the signs of `v` on the cut) is in
`QOU.MassTheory.LeptonBundleNahmTauSelector`, over an ordered field.

Archimedean step: the real root of the sextic in its rational cut (`exists_tauSextic_root`,
intermediate value theorem); `Real.sqrt` then only names `Im s`.
-/

namespace QOU.Transcendental.LeptonBundleNahmTauSelector

open QOU.Archimedean.LeptonBundleNahm

/-- **The archimedean step**: the resolvent sextic has a real root in the rational cut. -/
theorem exists_tauSextic_root :
    ∃ a : ℝ, (16245948 / 10 ^ 7 : ℝ) ≤ a ∧ a ≤ 16245949 / 10 ^ 7 ∧ tauSextic a = 0 := by
  have hle : (16245948 / 10 ^ 7 : ℝ) ≤ 16245949 / 10 ^ 7 := by norm_num
  have hc : ContinuousOn (fun a : ℝ => tauSextic a)
      (Set.Icc (16245948 / 10 ^ 7 : ℝ) (16245949 / 10 ^ 7)) := by
    unfold tauSextic; fun_prop
  have hlo : 0 < tauSextic (16245948 / 10 ^ 7 : ℝ) := by
    have := tauSextic_lo_pos (F := ℝ); push_cast at this; exact this
  have hhi : tauSextic (16245949 / 10 ^ 7 : ℝ) < 0 := by
    have := tauSextic_hi_neg (F := ℝ); push_cast at this; exact this
  obtain ⟨a, ha, h⟩ := intermediate_value_Icc' hle hc ⟨hhi.le, hlo.le⟩
  exact ⟨a, ha.1, ha.2, h⟩

/-- The selected shape `a/2 + i·√(b(a) − a²/4)`. -/
noncomputable def tauRoot (a : ℝ) : ℂ := ⟨a / 2, Real.sqrt (tauQ1Disc a)⟩

private theorem im_lin (u v : ℝ) (s : ℂ) : ((u : ℂ) + (v : ℂ) * s).im = v * s.im := by
  simp

private theorem cast_sextic (a : ℝ) : tauSextic (a : ℂ) = ((tauSextic a : ℝ) : ℂ) := by
  unfold tauSextic; push_cast; ring

private theorem cast_Qb (a : ℝ) : tauQb (a : ℂ) = ((tauQb a : ℝ) : ℂ) := by
  unfold tauQb; push_cast; ring

theorem tauQuad1_tauRoot {a : ℝ} (hD : 0 ≤ tauQ1Disc a) : tauQuad1 (a : ℂ) (tauRoot a) = 0 := by
  unfold tauQuad1
  rw [cast_Qb]
  apply Complex.ext
  · simp [tauRoot, pow_two, Real.mul_self_sqrt hD]
    unfold tauQ1Disc
    ring
  · simp [tauRoot, pow_two]
    ring

/-- **The complete structure of `R⁶L`, exactly.** For the root `a` of the resolvent sextic in
its cut, a root `s` of the quartic has all shapes in the upper half-plane iff
`s = a/2 + i·√(b(a) − a²/4)`. -/
theorem tau_complete_structure :
    ∃ a : ℝ, (16245948 / 10 ^ 7 : ℝ) ≤ a ∧ a ≤ 16245949 / 10 ^ 7 ∧ tauSextic a = 0 ∧
      ∀ s : ℂ, (tauQuartic s = 0 ∧ 0 < s.im ∧ 0 < (tauA s).im ∧ 0 < (tauB s).im ∧
        0 < (tauC s).im) ↔ s = tauRoot a := by
  obtain ⟨a, hlo, hhi, hR⟩ := exists_tauSextic_root
  refine ⟨a, hlo, hhi, hR, ?_⟩
  have hRc : tauSextic (a : ℂ) = 0 := by rw [cast_sextic, hR]; simp
  have hD : 0 < tauQ1Disc a := tauQuad1_disc_pos hlo hhi
  have hq1 : tauQuad1 (a : ℂ) (tauRoot a) = 0 := tauQuad1_tauRoot hD.le
  have him : 0 < (tauRoot a).im := Real.sqrt_pos.mpr hD
  have imA1 : ∀ s : ℂ, tauQuad1 (a : ℂ) s = 0 → (tauA s).im = tauAV1 a * s.im := by
    intro s hs
    rw [tauA_eq_of_quad1 hRc hs]
    have e1 : tauAU1 (a : ℂ) = ((tauAU1 a : ℝ) : ℂ) := by unfold tauAU1; push_cast; ring
    have e2 : tauAV1 (a : ℂ) = ((tauAV1 a : ℝ) : ℂ) := by unfold tauAV1; push_cast; ring
    rw [e1, e2, im_lin]
  have imB1 : ∀ s : ℂ, tauQuad1 (a : ℂ) s = 0 → (tauB s).im = tauBV1 a * s.im := by
    intro s hs
    rw [tauB_eq_of_quad1 hRc hs]
    have e1 : tauBU1 (a : ℂ) = ((tauBU1 a : ℝ) : ℂ) := by unfold tauBU1; push_cast; ring
    have e2 : tauBV1 (a : ℂ) = ((tauBV1 a : ℝ) : ℂ) := by unfold tauBV1; push_cast; ring
    rw [e1, e2, im_lin]
  have imC1 : ∀ s : ℂ, tauQuad1 (a : ℂ) s = 0 → (tauC s).im = tauCV1 a * s.im := by
    intro s hs
    rw [tauC_eq_of_quad1 hRc hs]
    have e1 : tauCU1 (a : ℂ) = ((tauCU1 a : ℝ) : ℂ) := by unfold tauCU1; push_cast; ring
    have e2 : tauCV1 (a : ℂ) = ((tauCV1 a : ℝ) : ℂ) := by unfold tauCV1; push_cast; ring
    rw [e1, e2, im_lin]
  have imA2 : ∀ s : ℂ, tauQuad2 (a : ℂ) s = 0 → (tauA s).im = tauAV2 a * s.im := by
    intro s hs
    rw [tauA_eq_of_quad2 hRc hs]
    have e1 : tauAU2 (a : ℂ) = ((tauAU2 a : ℝ) : ℂ) := by unfold tauAU2; push_cast; ring
    have e2 : tauAV2 (a : ℂ) = ((tauAV2 a : ℝ) : ℂ) := by unfold tauAV2; push_cast; ring
    rw [e1, e2, im_lin]
  intro s
  constructor
  · rintro ⟨hP, hs, hA, -, -⟩
    rw [tauQuartic_factor hRc] at hP
    rcases mul_eq_zero.mp hP with h | h
    · rcases mul_eq_zero.mp h with h | h
      · norm_num at h
      · rcases tauQuad1_root_cases hq1 h with h' | h'
        · exact h'
        · exfalso
          have : s.im = -(tauRoot a).im := by rw [h']; simp
          linarith
    · exfalso
      rw [imA2 s h] at hA
      have := mul_neg_of_neg_of_pos (tauAV2_neg hlo hhi) hs
      linarith
  · rintro rfl
    refine ⟨?_, him, ?_, ?_, ?_⟩
    · rw [tauQuartic_factor hRc, hq1]; ring
    · rw [imA1 _ hq1]; exact mul_pos (tauAV1_pos hlo hhi) him
    · rw [imB1 _ hq1]; exact mul_pos (tauBV1_pos hlo hhi) him
    · rw [imC1 _ hq1]; exact mul_pos (tauCV1_pos hlo hhi) him

/-- **Uniqueness, as a root selector**: exactly one root of the `R⁶L` quartic puts every shape
in the upper half-plane. -/
theorem tau_complete_structure_unique :
    ∃! s : ℂ, tauQuartic s = 0 ∧ 0 < s.im ∧ 0 < (tauA s).im ∧ 0 < (tauB s).im ∧
      0 < (tauC s).im := by
  obtain ⟨a, -, -, -, h⟩ := tau_complete_structure
  exact ⟨tauRoot a, (h _).mpr rfl, fun s hs => (h s).mp hs⟩

end QOU.Transcendental.LeptonBundleNahmTauSelector
