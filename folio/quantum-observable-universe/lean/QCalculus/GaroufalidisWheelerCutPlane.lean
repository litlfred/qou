import QCalculus.GaroufalidisWheelerCutInduction
import Mathlib.Analysis.Complex.Basic

/-!
# The action of `SL(2, ℤ)` and the cut planes

-- Ref: [garoufalidis-wheeler-modular] §1.3 and §2.4, steps 1–2.

For `c ≠ 0` the cut plane `C_γ` is `{τ | cτ + d ∉ (−∞, 0]}`. These are the facts about it that
`regular_extension` needs, and the invariance of the upper half plane and of the lattice
`ℤ + τℤ`. All are identities and sign checks on real and imaginary parts.
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerSlash

open Complex
open scoped MatrixGroups

theorem jfac_im (γ : SL(2, ℤ)) (τ : ℂ) : (jfac γ τ).im = (γ 1 0 : ℤ) * τ.im := by
  simp [jfac]

theorem jfac_re (γ : SL(2, ℤ)) (τ : ℂ) :
    (jfac γ τ).re = (γ 1 0 : ℤ) * τ.re + (γ 1 1 : ℤ) := by
  simp [jfac]

theorem actT_im (γ : SL(2, ℤ)) (τ : ℂ) :
    (actT γ τ).im = τ.im / normSq (jfac γ τ) := by
  have h' : ((γ 0 0 : ℤ) : ℝ) * (γ 1 1 : ℤ) - (γ 0 1 : ℤ) * (γ 1 0 : ℤ) = 1 := by
    exact_mod_cast entries_det γ
  rw [actT, Complex.div_im, ← sub_div]
  congr 1
  simp only [nfac, jfac, add_re, add_im, mul_re, mul_im, intCast_re, intCast_im]
  linear_combination τ.im * h'

theorem jfac_ne_zero (γ : SL(2, ℤ)) {τ : ℂ} (hτ : τ.im ≠ 0) : jfac γ τ ≠ 0 := by
  intro h
  have h' : ((γ 0 0 : ℤ) : ℝ) * (γ 1 1 : ℤ) - (γ 0 1 : ℤ) * (γ 1 0 : ℤ) = 1 := by
    exact_mod_cast entries_det γ
  have hi := jfac_im γ τ
  have hr := jfac_re γ τ
  rw [h, zero_im] at hi
  rw [h, zero_re] at hr
  have hc := (mul_eq_zero.1 hi.symm).resolve_right hτ
  rw [hc, zero_mul, zero_add] at hr
  rw [hc, ← hr] at h'; simp at h'

theorem actT_im_ne_zero (γ : SL(2, ℤ)) {τ : ℂ} (hτ : τ.im ≠ 0) : (actT γ τ).im ≠ 0 := by
  rw [actT_im]; exact div_ne_zero hτ (normSq_pos.2 (jfac_ne_zero γ hτ)).ne'

theorem actT_im_pos (γ : SL(2, ℤ)) {τ : ℂ} (hτ : 0 < τ.im) : 0 < (actT γ τ).im := by
  rw [actT_im]; exact div_pos hτ (normSq_pos.2 (jfac_ne_zero γ hτ.ne'))

/-- `z` is not a point of the lattice `ℤ + τℤ`. -/
def OffLattice (z τ : ℂ) : Prop := ∀ m n : ℤ, z ≠ m + n * τ

/-- The lattice condition is invariant under `SL(2, ℤ)`. -/
theorem OffLattice.act (γ : SL(2, ℤ)) {z τ : ℂ} (hj : jfac γ τ ≠ 0) (h : OffLattice z τ) :
    OffLattice (z / jfac γ τ) (actT γ τ) := by
  intro m n hz
  rw [actT, div_eq_iff hj, add_mul, mul_assoc, div_mul_cancel₀ _ hj] at hz
  refine h (m * γ 1 1 + n * γ 0 1) (m * γ 1 0 + n * γ 0 0) ?_
  rw [hz]; simp only [jfac, nfac]; push_cast; ring

theorem OffLattice.add_tau {z τ : ℂ} (h : OffLattice z τ) : OffLattice (z + τ) τ :=
  fun m n hz => h m (n - 1) (by push_cast; linear_combination hz)

theorem OffLattice.sub_one {z τ : ℂ} (h : OffLattice z τ) : OffLattice (z - 1) τ :=
  fun m n hz => h (m + 1) n (by push_cast; linear_combination hz)

theorem offLattice_of_im {z τ : ℂ} (h0 : 0 < z.im) (h1 : z.im < τ.im) : OffLattice z τ := by
  intro m n h
  have h2 := congrArg Complex.im h
  simp only [add_im, mul_im, intCast_im, intCast_re, zero_mul, add_zero, zero_add] at h2
  have h3 : (0 : ℝ) < n := pos_of_mul_pos_left (h2 ▸ h0) (h0.trans h1).le
  have h4 : (1 : ℝ) ≤ n := by exact_mod_cast (by exact_mod_cast h3 : 0 < n)
  nlinarith

/-- A point off the real axis has `cτ + d ∉ (−∞, 0]`, unless the lower row is `(0, d)`, `d < 0`. -/
theorem jfac_mem_slitPlane (γ : SL(2, ℤ)) {τ : ℂ} (hτ : τ.im ≠ 0) (h : γ 1 0 = 0 → γ 1 1 = 1) :
    jfac γ τ ∈ slitPlane := by
  rw [mem_slitPlane_iff, jfac_im, jfac_re]
  by_cases hc : γ 1 0 = 0
  · left; simp [hc, h hc]
  · right; exact mul_ne_zero (Int.cast_ne_zero.2 hc) hτ

/-- **The regions cascade.** In one step of `cut_induction`, if `j_{S^ε γ}` is off `(−∞, 0]`, so are
`j_γ` and `j_{S^ε}(γτ)`. At a real point `γ₀₀ j_γ = (ε γ₁₀) j_{S^ε γ} + 1 > 0` with `γ₀₀ > 0`. -/
theorem slitPlane_step {ε : ℤ} {α γ : SL(2, ℤ)} (hα : IsSignedS ε α) (p1 : 0 ≤ ε * γ 1 0)
    (p2 : 0 < ε * (α * γ) 1 0) (p3 : γ 1 0 = 0 → γ 1 1 = 1) {τ : ℂ}
    (h : jfac (α * γ) τ ∈ slitPlane) :
    jfac γ τ ∈ slitPlane ∧ jfac α (actT γ τ) ∈ slitPlane := by
  have hα0 : α 1 0 = 0 → α 1 1 = 1 := by
    rcases hα with ⟨rfl, -⟩ | ⟨rfl, -⟩
    · intro h; rw [S_entries.2.2.1] at h; exact absurd h one_ne_zero
    · intro h; rw [S_inv_entries.2.2.1] at h; exact absurd h (by norm_num)
  by_cases hτ : τ.im = 0
  · have him : ∀ β : SL(2, ℤ), (jfac β τ).im = 0 := fun β => by rw [jfac_im, hτ, mul_zero]
    have hp : 0 < (jfac (α * γ) τ).re :=
      (mem_slitPlane_iff.1 h).resolve_right (not_not.2 (him _))
    have ha : (0 : ℝ) < ((γ 0 0 : ℤ) : ℝ) := by
      have hεε : ε * ε = 1 := by rcases hα with ⟨-, rfl⟩ | ⟨-, rfl⟩ <;> rfl
      rw [hα.lower, ← mul_assoc, hεε, one_mul] at p2
      exact_mod_cast p2
    have hs := congrArg Complex.re (jfac_step hα γ τ)
    simp only [add_re, mul_re, intCast_re, intCast_im, zero_mul, sub_zero, one_re] at hs
    have p1' : (0 : ℝ) ≤ ((ε * γ 1 0 : ℤ) : ℝ) := by exact_mod_cast p1
    have hp' : 0 < (jfac γ τ).re :=
      pos_of_mul_pos_right (hs ▸ add_pos_of_nonneg_of_pos (mul_nonneg p1' hp.le) one_pos) ha.le
    have hne : jfac γ τ ≠ 0 := fun h0 => by rw [h0, zero_re] at hp'; exact lt_irrefl _ hp'
    refine ⟨mem_slitPlane_iff.2 (Or.inl hp'), mem_slitPlane_iff.2 (Or.inl ?_)⟩
    rw [(eq_div_iff hne).2 (jfac_mul α γ hne).symm, Complex.div_re, him, him, mul_zero, zero_div,
      add_zero]
    exact div_pos (mul_pos hp hp') (normSq_pos.2 hne)
  · exact ⟨jfac_mem_slitPlane γ hτ p3, jfac_mem_slitPlane α (actT_im_ne_zero γ hτ) hα0⟩

/-- `j_{T^n γ} = j_γ`. -/
theorem jfac_T_zpow_mul (n : ℤ) (γ : SL(2, ℤ)) (τ : ℂ) :
    jfac (ModularGroup.T ^ n * γ) τ = jfac γ τ := by
  obtain ⟨-, -, t3, t4⟩ := T_zpow_entries n
  simp only [jfac, mul_entry, t3, t4]; push_cast; ring

theorem jfac_S (τ : ℂ) : jfac ModularGroup.S τ = τ := by
  simp only [jfac, S_entries.2.2.1, S_entries.2.2.2]; push_cast; ring

theorem actT_S (τ : ℂ) : actT ModularGroup.S τ = -1 / τ := by
  rw [actT, jfac_S]; simp only [nfac, S_entries.1, S_entries.2.1]; push_cast; ring

/-- `S⁻¹` maps its own cut plane into that of `S`. -/
theorem slitPlane_S_inv {τ : ℂ} (h : jfac ModularGroup.S⁻¹ τ ∈ slitPlane) :
    jfac ModularGroup.S (actT ModularGroup.S⁻¹ τ) ∈ slitPlane := by
  have hj : jfac ModularGroup.S⁻¹ τ = -τ := by
    simp only [jfac, S_inv_entries.2.2.1, S_inv_entries.2.2.2]; push_cast; ring
  have hn := normSq_pos.2 (slitPlane_ne_zero h)
  have ha : actT ModularGroup.S⁻¹ τ = (jfac ModularGroup.S⁻¹ τ)⁻¹ := by
    rw [actT]; simp only [nfac, S_inv_entries.1, S_inv_entries.2.1]; push_cast; ring
  rw [jfac_S, ha, mem_slitPlane_iff, Complex.inv_re, Complex.inv_im]
  rcases mem_slitPlane_iff.1 h with h | h
  · exact Or.inl (div_pos h hn)
  · exact Or.inr (div_ne_zero (neg_ne_zero.2 h) hn.ne')

end QOU.QCalculus.GaroufalidisWheelerSlash
