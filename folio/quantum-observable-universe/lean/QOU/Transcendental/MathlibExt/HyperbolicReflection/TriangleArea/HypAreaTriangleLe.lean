import QOU.Transcendental.MathlibExt.HyperbolicReflection.Area.HypAreaSmul
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Region.LintegralRegionLe
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TriangleArea.HypAreaLeNormal

/-!
# The area of a hyperbolic triangle

Archimedean step: T3 `hypArea_triangle_le`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane MeasureTheory

/-- **Area of a triangle.** The region cut out by three geodesics that meet at the angles `a`, `b`,
`c` has area at most `π - a - b - c`. The point `P` is the vertex opposite to the first side. -/
theorem hypArea_triangle_le {n₀ n₁ n₂ : Form} {a b c : ℝ} (ha : 0 < a) (ha' : a ≤ Real.pi / 2)
    (hb : 0 < b) (hb' : b ≤ Real.pi / 2) (hc : 0 < c) (hc' : c ≤ Real.pi / 2)
    (h0 : n₀.pair n₀ = 1) (h1 : n₁.pair n₁ = 1) (h2 : n₂.pair n₂ = 1)
    (h01 : n₀.pair n₁ = -Real.cos a) (h02 : n₀.pair n₂ = -Real.cos b)
    (h12 : n₁.pair n₂ = -Real.cos c) {P : ℍ} (hP : 0 < wall n₀ P)
    (hP1 : wall n₁ P = 0) (hP2 : wall n₂ P = 0) :
    hypArea {z | 0 ≤ wall n₀ z ∧ 0 ≤ wall n₁ z ∧ 0 ≤ wall n₂ z} ≤
      ENNReal.ofReal (Real.pi - a - b - c) := by
  obtain ⟨g, hg, hn⟩ := exists_comp_eq n₀ h0
  have hw : ∀ z : ℍ, wall n₀ (g • z) = 2 * z.re / z.im := by
    intro z; rw [wall_smul _ _ hg, hn, wall]; congr 1; ring
  have hw0 : ∀ z : ℍ, 0 ≤ wall n₀ (g • z) ↔ 0 ≤ z.re := by
    intro z; rw [hw, le_div_iff₀ z.im_pos, zero_mul]
    constructor <;> intro h <;> linarith
  have himg : {z | 0 ≤ wall n₀ z ∧ 0 ≤ wall n₁ z ∧ 0 ≤ wall n₂ z} =
      (g • ·) '' {z | 0 ≤ z.re ∧ 0 ≤ wall (n₁.comp g) z ∧ 0 ≤ wall (n₂.comp g) z} := by
    ext z
    constructor
    · intro h
      refine ⟨g⁻¹ • z, ?_, smul_inv_smul g z⟩
      change _ ∧ _ ∧ _
      rw [← hw0, ← wall_smul _ _ hg, ← wall_smul _ _ hg, smul_inv_smul]
      exact h
    · rintro ⟨z, h, rfl⟩
      change _ ∧ _ ∧ _
      rw [hw0, wall_smul _ _ hg, wall_smul _ _ hg]
      exact h
  have hmeas : MeasurableSet (((↑) : ℍ → ℂ) ''
      {z | 0 ≤ z.re ∧ 0 ≤ wall (n₁.comp g) z ∧ 0 ≤ wall (n₂.comp g) z}) := by
    have : ((↑) : ℍ → ℂ) '' {z | 0 ≤ z.re ∧ 0 ≤ wall (n₁.comp g) z ∧ 0 ≤ wall (n₂.comp g) z} =
        {z : ℂ | 0 < z.im} ∩ ({z : ℂ | 0 ≤ z.re} ∩
          ({z : ℂ | 0 ≤ (n₁.comp g).u * (z.re ^ 2 + z.im ^ 2) - 2 * (n₁.comp g).v * z.re +
              (n₁.comp g).w} ∩
           {z : ℂ | 0 ≤ (n₂.comp g).u * (z.re ^ 2 + z.im ^ 2) - 2 * (n₂.comp g).v * z.re +
              (n₂.comp g).w})) := by
      ext z
      constructor
      · rintro ⟨z, ⟨k1, k2, k3⟩, rfl⟩
        exact ⟨z.im_pos, k1, mem_wall_iff.1 k2, mem_wall_iff.1 k3⟩
      · rintro ⟨k0, k1, k2, k3⟩
        exact ⟨⟨z, k0⟩, ⟨k1, mem_wall_iff.2 k2, mem_wall_iff.2 k3⟩, rfl⟩
    rw [this]
    have hre := Complex.continuous_re
    have him := Complex.continuous_im
    exact (isOpen_lt continuous_const him).measurableSet.inter
      ((isClosed_le continuous_const hre).measurableSet.inter
        ((isClosed_le continuous_const (by fun_prop)).measurableSet.inter
          (isClosed_le continuous_const (by fun_prop)).measurableSet))
  rw [himg, hypArea_smul g hg hmeas]
  have hv : ∀ m : Form, (n₀.comp g).pair m = -m.v := by
    intro m; rw [hn]; simp only [Form.pair]; ring
  have hP' : wall n₀ (g • g⁻¹ • P) = wall n₀ P := by rw [smul_inv_smul]
  refine hypArea_le_normal (P := g⁻¹ • P) ha ha' hb hb' hc hc' ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · rw [pair_comp _ _ _ hg, h1]
  · rw [pair_comp _ _ _ hg, h2]
  · have := hv (n₁.comp g); rw [pair_comp _ _ _ hg, h01] at this; linarith
  · have := hv (n₂.comp g); rw [pair_comp _ _ _ hg, h02] at this; linarith
  · rw [pair_comp _ _ _ hg, h12]
  · rw [← hP', hw, div_pos_iff_of_pos_right (UpperHalfPlane.im_pos _)] at hP; linarith
  · rw [← wall_smul _ _ hg, smul_inv_smul, hP1]
  · rw [← wall_smul _ _ hg, smul_inv_smul, hP2]

end MathlibExt.UpperHalfPlaneWall
