import QOU.BraidsAndKnots.NeumannFrames.SmulOrigin
import QOU.BraidsAndKnots.NeumannFrames.Tilt
import QOU.BraidsAndKnots.NeumannFrames.UnitaryOrigin
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.SmulUpper

/-!
# Points near the origin in the directions of the horizontal frame

The second vector of the frame `flat` is the direction `y`, and the third is the vertical.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries QOU.Core.PoincareOrigin
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

theorem flat_mul_smul_origin₂ {g : SL2C} {c s : ℝ} (h : c ^ 2 - s ^ 2 = 1) (h0 : g 0 0 = c) (h1 : g 0 1 = s) (h2 : g 1 0 = s) (h3 : g 1 1 = c) :
    (flat * g) • origin = ![0, 2 * s * c / (c ^ 2 + s ^ 2), 1 / (c ^ 2 + s ^ 2)] := by
  obtain ⟨f0, f1, f2, f3⟩ := flat_entries
  have hN : rowNorm (flat * g) = c ^ 2 + s ^ 2 := by
    simp only [rowNorm, mul_entry, f2, f3, h0, h1, h2, h3]; simp; ring
  rw [smul_origin, hN]
  have h4 : c ^ 2 + s ^ 2 ≠ 0 := by nlinarith [sq_nonneg s]
  funext i
  fin_cases i <;> simp only [Pi.smul_apply, originNum, mul_entry, f0, f1, f2, f3, h0, h1, h2, h3, smul_eq_mul] <;> simp
  · right; ring
  · field_simp; ring

theorem flat_mul_smul_origin₃ {g : SL2C} {c s : ℝ} (h0 : g 0 0 = c) (h1 : g 0 1 = Complex.I * s)
    (h2 : g 1 0 = -(Complex.I * s)) (h3 : g 1 1 = c) : (flat * g) • origin = ![0, 0, 1 / (c - s) ^ 2] := by
  obtain ⟨f0, f1, f2, f3⟩ := flat_entries
  have hN : rowNorm (flat * g) = (c - s) ^ 2 := by
    simp only [rowNorm, mul_entry, f2, f3, h0, h1, h2, h3]; simp; ring
  rw [smul_origin, hN]
  funext i
  fin_cases i <;> simp only [Pi.smul_apply, originNum, mul_entry, f0, f1, f2, f3, h0, h1, h2, h3, smul_eq_mul] <;> simp
  · right; ring
  · right; ring

/-- The entries of the linear frame, with a square root `r` of the height. -/
theorem exists_linearFrame_entries (x y : ℝ) {t : ℝ} (ht : 0 < t) : ∃ r : ℝ, 0 < r ∧ r * r = t ∧ linearFrame x y t ht 0 0 = r ∧
    linearFrame x y t ht 0 1 = (x + y * Complex.I) / r ∧ linearFrame x y t ht 1 0 = 0 ∧ linearFrame x y t ht 1 1 = 1 / r :=
  ⟨_, Real.sqrt_pos.2 ht, Real.mul_self_sqrt ht.le, slMk_entries _ _ _ _ _⟩

/-- The linear frame multiplies by the height and translates. -/
theorem linearFrame_smul (x y : ℝ) {t : ℝ} (ht : 0 < t) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    linearFrame x y t ht • p = ![x + t * p 0, y + t * p 1, t * p 2] := by
  obtain ⟨r, hr, hr2, l0, l1, l2, -⟩ := exists_linearFrame_entries x y ht
  obtain ⟨h1, h2⟩ := smul_of_upper (g := linearFrame x y t ht) l2 hp
  have h3 : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  have h4 : (r : ℂ) * r = t := by exact_mod_cast hr2
  rw [l0, l1, mul_add, mul_div_cancel₀ _ h3, ← mul_assoc, h4] at h1
  rw [l0, Complex.normSq_ofReal, hr2] at h2
  have h5 := congrArg Complex.re h1
  have h6 := congrArg Complex.im h1
  funext i
  fin_cases i
  · refine Eq.trans h5 ?_; simp; ring
  · refine Eq.trans h6 ?_; simp; ring
  · exact h2

/-- The linear frame at a point moves the origin to the point. -/
theorem linearFrame_origin (x y : ℝ) {t : ℝ} (ht : 0 < t) : linearFrame x y t ht • origin = ![x, y, t] := by
  rw [linearFrame_smul x y ht (by show (0 : ℝ) < 1; exact one_pos)]
  funext i; fin_cases i <;> simp [origin]

theorem isUnitary_flat : IsUnitary flat := by
  obtain ⟨f0, f1, f2, f3⟩ := flat_entries
  refine ⟨?_, ?_⟩
  · rw [f1, f2]; simp; ring
  · rw [f0, f3]; simp; ring

theorem flat_origin : flat • origin = origin := isUnitary_flat.smul_origin

end QOU.HyperbolicVolume.Neumann
