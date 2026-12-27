import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.SmulUpper
import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField

/-!
# The elements of the group that fix an ideal point

Archimedean step: T1 ideal_normal_form
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.SlTwoEntries

attribute [local instance] mobiusAction

/-- **Parabolic or loxodromic.** An element `γ ≠ 1` of a group that acts freely, fixing the ideal point `H⁻¹ ∞`, is a translation in the coordinates
`H`, or, after a translation of the coordinates, it or its inverse is a dilation. -/
theorem ideal_normal_form {Γ : Subgroup SL2C} (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {H γ : SL2C} (hγ : γ ∈ Γ) (h1 : γ ≠ 1)
    (h10 : (H * γ * H⁻¹) 1 0 = 0) :
    (∃ b : ℂ, b ≠ 0 ∧ SameFrame γ (H⁻¹ * slMk 1 b 0 1 (by simp) * H)) ∨
      ∃ n : SL2C, n 1 0 = 0 ∧ n 0 0 = 1 ∧ ∃ γ' ∈ Γ, (n * H * γ' * (n * H)⁻¹) 1 0 = 0 ∧ (n * H * γ' * (n * H)⁻¹) 0 1 = 0 ∧
        1 < Complex.normSq ((n * H * γ' * (n * H)⁻¹) 0 0) := by
  have hsu : ∀ g : SL2C, ∀ p ∈ upperHalfSpace, g • p ∈ upperHalfSpace := fun g p hp => (mobiusSMul_mem_iff g p).2 hp
  have ho : origin ∈ upperHalfSpace := show (0 : ℝ) < 1 from one_pos
  -- a fixed point
  have hfix : ∀ G : SL2C, (G * γ * G⁻¹) 1 0 = 0 → (G * γ * G⁻¹) 0 1 = 0 → Complex.normSq ((G * γ * G⁻¹) 0 0) = 1 → False := fun G a b c => by
    obtain ⟨e1, e2⟩ := smul_of_upper a ho
    rw [c, one_mul] at e2
    rw [b, add_zero, show (⟨origin 0, origin 1⟩ : ℂ) = 0 from rfl, mul_zero, mul_zero] at e1
    have e3 : (G * γ * G⁻¹) • origin = origin := by
      funext k
      fin_cases k
      exacts [congrArg Complex.re e1, congrArg Complex.im e1, e2]
    refine h1 (congrArg Subtype.val (hfree ⟨γ, hγ⟩ (G⁻¹ • origin) (hsu _ _ ho) ?_))
    show γ • G⁻¹ • origin = G⁻¹ • origin
    rw [← mul_smul, eq_inv_smul_iff, ← mul_smul, ← mul_assoc]; exact e3
  set g := H * γ * H⁻¹ with hg
  have hdet : g 0 0 * g 1 1 = 1 := by have := sl_det g; rwa [h10, mul_zero, sub_zero] at this
  have ha0 : g 0 0 ≠ 0 := left_ne_zero_of_mul_eq_one hdet
  have hγg : γ = H⁻¹ * g * H := by rw [hg]; group
  by_cases ha : g 0 0 ^ 2 = 1
  · left
    have hd : g 1 1 = g 0 0 := by
      refine mul_left_cancel₀ ha0 ?_
      linear_combination hdet - ha
    have hb : g 0 1 ≠ 0 := fun hb => hfix H h10 hb (by
      have := congrArg Complex.normSq ha
      rw [map_pow, map_one] at this
      exact (pow_eq_one_iff_of_nonneg (Complex.normSq_nonneg _) two_ne_zero).1 this)
    have hent : ∀ b : ℂ, slMk 1 b 0 1 (by simp) 0 0 = 1 ∧ slMk 1 b 0 1 (by simp) 0 1 = b ∧ slMk 1 b 0 1 (by simp) 1 0 = 0 ∧ slMk 1 b 0 1 (by simp) 1 1 = (1 : ℂ) :=
      fun b => slMk_entries _ _ _ _ _
    rcases mul_self_eq_one_iff.1 ((sq (g 0 0)).symm.trans ha) with e | e
    · refine ⟨g 0 1, hb, .inl ?_⟩
      conv_lhs => rw [hγg]
      congr 2
      refine sl_ext fun i j => ?_
      obtain ⟨a1, a2, a3, a4⟩ := hent (g 0 1)
      fin_cases i <;> fin_cases j
      exacts [e.trans a1.symm, a2.symm, h10.trans a3.symm, (hd.trans e).trans a4.symm]
    · refine ⟨-g 0 1, neg_ne_zero.2 hb, .inr ?_⟩
      conv_lhs => rw [hγg]
      rw [← neg_mul, ← mul_neg]
      congr 2
      refine sl_ext fun i j => ?_
      obtain ⟨a1, a2, a3, a4⟩ := hent (-g 0 1)
      have hn : ∀ i j, (-slMk 1 (-g 0 1) 0 1 (by simp) : SL2C) i j = -(slMk 1 (-g 0 1) 0 1 (by simp) : SL2C) i j := fun i j => rfl
      rw [hn]
      fin_cases i <;> fin_cases j
      · exact e.trans (congrArg Neg.neg a1.symm)
      · exact (neg_neg _).symm.trans (congrArg Neg.neg a2.symm)
      · exact (h10.trans neg_zero.symm).trans (congrArg Neg.neg a3.symm)
      · exact (hd.trans e).trans (congrArg Neg.neg a4.symm)
  · right
    have hs : 1 - g 0 0 ^ 2 ≠ 0 := sub_ne_zero.2 (Ne.symm ha)
    set z := g 0 0 * g 0 1 / (1 - g 0 0 ^ 2) with hz
    have hz' : z * (1 - g 0 0 ^ 2) = g 0 0 * g 0 1 := div_mul_cancel₀ _ hs
    let n : SL2C := slMk 1 (-z) 0 1 (by simp)
    obtain ⟨n0, n1, n2, n3⟩ : n 0 0 = 1 ∧ n 0 1 = -z ∧ n 1 0 = 0 ∧ n 1 1 = 1 := slMk_entries _ _ _ _ _
    obtain ⟨i0, i1, i2, i3⟩ := inv_entries n
    have hc : n * H * γ * (n * H)⁻¹ = n * g * n⁻¹ := by rw [hg]; group
    have m : ∀ j, (n * g) 0 j = g 0 j - z * g 1 j ∧ (n * g) 1 j = g 1 j := fun j => by
      rw [mul_entry n g 0, mul_entry n g 1, n0, n1, n2, n3]; constructor <;> ring
    have k : ∀ i, (n * g * n⁻¹) i 0 = (n * g) i 0 ∧ (n * g * n⁻¹) i 1 = (n * g) i 0 * z + (n * g) i 1 := fun i => by
      rw [mul_entry (n * g) n⁻¹ i 0, mul_entry (n * g) n⁻¹ i 1, i0, i1, i2, i3, n0, n1, n2, n3]; constructor <;> ring
    have c10 : (n * H * γ * (n * H)⁻¹) 1 0 = 0 := by rw [hc, (k 1).1, (m 0).2, h10]
    have c00 : (n * H * γ * (n * H)⁻¹) 0 0 = g 0 0 := by rw [hc, (k 0).1, (m 0).1, h10]; ring
    have c11 : (n * H * γ * (n * H)⁻¹) 1 1 = g 1 1 := by rw [hc, (k 1).2, (m 0).2, (m 1).2, h10]; ring
    have c01 : (n * H * γ * (n * H)⁻¹) 0 1 = 0 := by
      rw [hc, (k 0).2, (m 0).1, (m 1).1, h10]
      refine mul_left_cancel₀ ha0 ?_
      linear_combination (-1 : ℂ) * hz' - z * hdet
    refine ⟨n, n2, n0, ?_⟩
    rcases lt_trichotomy (Complex.normSq (g 0 0)) 1 with hl | hl | hl
    · obtain ⟨j0, j1, j2, -⟩ := inv_entries (n * H * γ * (n * H)⁻¹)
      have e : n * H * γ⁻¹ * (n * H)⁻¹ = (n * H * γ * (n * H)⁻¹)⁻¹ := by group
      refine ⟨γ⁻¹, Γ.inv_mem hγ, by rw [e, j2, c10, neg_zero], by rw [e, j1, c01, neg_zero], ?_⟩
      rw [e, j0, c11]
      have h2 := congrArg Complex.normSq hdet
      rw [map_mul, map_one] at h2
      by_contra hn
      push_neg at hn
      nlinarith [Complex.normSq_nonneg (g 0 0), Complex.normSq_nonneg (g 1 1)]
    · exact (hfix (n * H) c10 c01 (by rw [c00]; exact hl)).elim
    · exact ⟨γ, hγ, c10, c01, by rw [c00]; exact hl⟩

end QOU.HyperbolicVolume.Neumann
