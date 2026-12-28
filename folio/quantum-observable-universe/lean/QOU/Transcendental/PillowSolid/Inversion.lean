import QOU.Transcendental.PillowSolid.Solid
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Analysis.Normed.Field.Lemmas

/-!
# The inversion in the boundary of a flat pillow

* `invPoint_props`: the map `Y ↦ (L / N(Y)²) Y`, `0 ↦ ∞`, where `N` is the norm `solidNorm` with the flat pillow as its unit ball, is a continuous
  injective map from space to space with a point at infinity. It takes the pillow `N ≤ 1` onto the outside `N ≥ L`, and it is `Y ↦ L Y` on the boundary.

Archimedean step: T3 `invPoint_props`
-/

set_option autoImplicit false

open Set Topology Filter

namespace QOU.Core.SimplexGluing

open Classical in
/-- **The inversion.** -/
noncomputable def invPoint (L : ℝ) (Y : Fin 3 → ℝ) : OnePoint (Fin 3 → ℝ) :=
  if solidNorm Y = 0 then OnePoint.infty else ((L / solidNorm Y ^ 2) • Y : Fin 3 → ℝ)

/-- **The inversion takes the inside to the outside.** -/
theorem invPoint_props {L : ℝ} (hL : 0 < L) : Continuous (invPoint L) ∧ Function.Injective (invPoint L) ∧
    (∀ Y, solidNorm Y = 1 → invPoint L Y = ((L • Y : Fin 3 → ℝ) : OnePoint (Fin 3 → ℝ))) ∧
    (∀ Y (X : Fin 3 → ℝ), solidNorm Y ≤ 1 → invPoint L Y = (X : OnePoint (Fin 3 → ℝ)) →
      L ≤ solidNorm X ∧ (solidNorm X = L → solidNorm Y = 1)) ∧
    (∀ X : Fin 3 → ℝ, L ≤ solidNorm X → ∃ Y, solidNorm Y ≤ 1 ∧ invPoint L Y = (X : OnePoint (Fin 3 → ℝ))) ∧
    invPoint L 0 = OnePoint.infty ∧ Continuous solidNorm ∧ (∀ X, 0 ≤ solidNorm X) ∧ (∀ c X, solidNorm (c • X) = |c| * solidNorm X) := by
  have cN : Continuous solidNorm := by unfold solidNorm; fun_prop
  have N0 : ∀ X, 0 ≤ solidNorm X := fun X => (by positivity : 0 ≤ |X 0| + |X 2|).trans (le_max_left _ _)
  have Nz : ∀ X, solidNorm X = 0 → X = 0 := fun X h => by
    have h1 : |X 0| + |X 2| ≤ 0 := h ▸ le_max_left _ _
    have h2 : |X 1| + |X 2| ≤ 0 := h ▸ le_max_right _ _
    have a0 := abs_nonneg (X 0)
    have a1 := abs_nonneg (X 1)
    have a2 := abs_nonneg (X 2)
    have x0 : X 0 = 0 := abs_eq_zero.1 (by linarith)
    have x1 : X 1 = 0 := abs_eq_zero.1 (by linarith)
    have x2 : X 2 = 0 := abs_eq_zero.1 (by linarith)
    funext i
    fin_cases i
    exacts [x0, x1, x2]
  have Ns : ∀ c X, solidNorm (c • X) = |c| * solidNorm X := fun c X => by
    change max (|c * _| + |c * _|) (|c * _| + |c * _|) = |c| * max _ _
    rw [abs_mul, abs_mul, abs_mul, ← mul_add, ← mul_add, mul_max_of_nonneg _ _ (abs_nonneg c)]
  have z0 : solidNorm 0 = 0 := by simp [solidNorm]
  have val : ∀ Y, solidNorm Y ≠ 0 → invPoint L Y = (((L / solidNorm Y ^ 2) • Y : Fin 3 → ℝ) : OnePoint (Fin 3 → ℝ)) := fun Y h => if_neg h
  have v0 : invPoint L 0 = OnePoint.infty := if_pos z0
  have NI : ∀ Y, solidNorm Y ≠ 0 → solidNorm ((L / solidNorm Y ^ 2) • Y) = L / solidNorm Y := fun Y h => by
    have := (N0 Y).lt_of_ne' h
    rw [Ns, abs_of_pos (div_pos hL (pow_pos this 2))]
    field_simp
  refine ⟨continuous_iff_continuousAt.2 fun Y => ?_, fun Y Y' e => ?_, fun Y h => ?_, fun Y X hY e => ?_, fun X hX => ?_, v0, cN, N0, Ns⟩
  · by_cases h : solidNorm Y = 0
    · obtain rfl := Nz Y h
      rw [ContinuousAt, v0]
      refine tendsto_nhds.2 fun s hs hm => ?_
      obtain ⟨hK, cK⟩ := (OnePoint.isOpen_iff_of_mem hm).1 hs
      obtain ⟨B, hB⟩ := (cK.image cN).bddAbove
      have : ∀ᶠ Y in 𝓝 (0 : Fin 3 → ℝ), solidNorm Y < L / (|B| + 1) :=
        (cN.tendsto 0).eventually (gt_mem_nhds (by rw [z0]; positivity))
      filter_upwards [this] with Y hY
      by_cases h : solidNorm Y = 0
      · change invPoint L Y ∈ s
        rw [Nz Y h, v0]; exact hm
      · change invPoint L Y ∈ s
        rw [val Y h]
        by_contra hn
        have h1 : solidNorm ((L / solidNorm Y ^ 2) • Y) ≤ B := hB ⟨_, hn, rfl⟩
        have h2 := (N0 Y).lt_of_ne' h
        rw [NI Y h, div_le_iff₀ h2] at h1
        rw [lt_div_iff₀ (by positivity)] at hY
        nlinarith [le_abs_self B]
    · have : invPoint L =ᶠ[𝓝 Y] fun Y => (((L / solidNorm Y ^ 2) • Y : Fin 3 → ℝ) : OnePoint (Fin 3 → ℝ)) := by
        filter_upwards [(cN.tendsto Y).eventually_ne h] with Y hY using val Y hY
      refine ContinuousAt.congr ?_ this.symm
      exact OnePoint.continuous_coe.continuousAt.comp
        ((continuousAt_const.div (cN.continuousAt.pow 2) (pow_ne_zero 2 h)).smul continuousAt_id)
  · by_cases h : solidNorm Y = 0 <;> by_cases h' : solidNorm Y' = 0
    · rw [Nz Y h, Nz Y' h']
    · rw [Nz Y h, v0, val Y' h'] at e
      exact absurd e (OnePoint.infty_ne_coe _)
    · rw [Nz Y' h', v0, val Y h] at e
      exact absurd e (OnePoint.coe_ne_infty _)
    · rw [val Y h, val Y' h'] at e
      have e := OnePoint.coe_injective e
      have n := congrArg solidNorm e
      rw [NI Y h, NI Y' h'] at n
      have n : solidNorm Y = solidNorm Y' := by
        have := div_eq_div_iff h h' |>.1 n
        exact (mul_left_cancel₀ hL.ne' this).symm
      rw [n] at e
      exact smul_right_injective _ (div_pos hL (pow_pos ((N0 Y').lt_of_ne' h') 2)).ne' e
  · rw [val Y (by rw [h]; exact one_ne_zero), h, one_pow, div_one]
  · by_cases h : solidNorm Y = 0
    · rw [Nz Y h, v0] at e; exact absurd e (OnePoint.infty_ne_coe _)
    · rw [val Y h] at e
      rw [← OnePoint.coe_injective e, NI Y h]
      have h2 := (N0 Y).lt_of_ne' h
      refine ⟨(le_div_iff₀ h2).2 (mul_le_of_le_one_right hL.le hY), fun e' => ?_⟩
      rw [div_eq_iff h] at e'
      exact (mul_left_cancel₀ hL.ne' ((mul_one L).trans e')).symm
  · have hp : 0 < solidNorm X := hL.trans_le hX
    have hN : solidNorm ((L / solidNorm X ^ 2) • X) = L / solidNorm X := NI X hp.ne'
    refine ⟨_, hN.trans_le ((div_le_one hp).2 hX), ?_⟩
    rw [val _ (by rw [hN]; exact (div_pos hL hp).ne'), hN, smul_smul]
    congr 1
    rw [show L / (L / solidNorm X) ^ 2 * (L / solidNorm X ^ 2) = 1 by field_simp, one_smul]

end QOU.Core.SimplexGluing
