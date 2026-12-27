import QOU.Transcendental.MathlibExt.QAlien.Meromorphic.ExistsIsSummation

/-!
# The summation at a fixed point is meromorphic in the direction: `eventually_nonResonant`

A step of `Meromorphic`.

Archimedean step: T1 eventually_nonResonant
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes Filter Topology MathlibExt.QDiffSummation

namespace QModule

variable (A : QModule)

/-- Directions near `c₀`, other than `c₀`, are not resonant. -/
theorem eventually_nonResonant {q : ℂ} {Θ : ℂ → ℂ} (h : IsTheta q Θ) (A B : QModule)
    {c₀ : ℂ} (hc₀ : c₀ ≠ 0) :
    ∀ᶠ c in 𝓝[≠] c₀, NonResonant q c A B := by
  have hne : ∀ (A : QModule) (l : ℂ) (μ : ℤ), IsWeight A.σ A.G l μ → l ≠ 0 := by
    rintro A l μ ⟨x, hx, -, hGx⟩ rfl
    refine hx ?_
    have h1 : (A.G⁻¹ : (A.E →L[ℂ] A.E)ˣ).1 (A.G.1 x) = x := DFunLike.congr_fun A.G.inv_mul x
    rw [← h1, hGx, zero_smul, map_zero]
  have hs : ∀ (A : QModule) (l : ℂ) (μ : ℤ), IsWeight A.σ A.G l μ → μ ∈ A.σ.s := by
    rintro A l μ ⟨x, hx, hP, -⟩
    by_contra h
    rw [A.σ.P_eq_zero h] at hP
    exact hx hP.symm
  have hfin : ∀ A : QModule, {l : ℂ | ∃ μ, IsWeight A.σ A.G l μ}.Finite := fun A => by
    refine (Module.End.finite_hasEigenvalue (A.G.1 : A.E →ₗ[ℂ] A.E)).subset ?_
    rintro l ⟨μ, x, hx, -, hGx⟩
    exact Module.End.hasEigenvalue_of_hasEigenvector
      ⟨Module.End.mem_eigenspace_iff.2 hGx, hx⟩
  have key : ∀ μ ν : ℤ, μ < ν → ∀ l l' : ℂ, l ≠ 0 → l' ≠ 0 →
      ∀ᶠ c in 𝓝[≠] c₀, ∀ n : ℤ, q ^ n * (c ^ ν * l) ≠ c ^ μ * l' := fun μ ν hμν l l' hl hl' => by
    have hd : HasDerivAt (fun c : ℂ => -(c ^ (ν - μ) * (l / l')))
        (-(((ν - μ : ℤ) : ℂ) * c₀ ^ (ν - μ - 1) * (l / l'))) c₀ :=
      ((hasDerivAt_zpow (ν - μ) c₀ (Or.inl hc₀)).mul_const _).neg
    have h1 := (hd.tendsto_nhdsNE (neg_ne_zero.2 (mul_ne_zero (mul_ne_zero
      (Int.cast_ne_zero.2 (sub_ne_zero.2 hμν.ne')) (zpow_ne_zero _ hc₀))
        (div_ne_zero hl hl')))).eventually (h.eventually_ne (neg_ne_zero.2
          (mul_ne_zero (zpow_ne_zero _ hc₀) (div_ne_zero hl hl'))))
    have h2 : ∀ᶠ c in 𝓝[≠] c₀, c ≠ 0 :=
      (continuousAt_id.eventually_ne hc₀).filter_mono nhdsWithin_le_nhds
    filter_upwards [h1, h2] with c h3 hc n hn
    refine h3 ?_
    have h4 : c ^ (ν - μ) * (l / l') = q ^ (-n) := by
      rw [zpow_neg, ← mul_div_assoc, div_eq_iff hl', eq_inv_mul_iff_mul_eq₀ (zpow_ne_zero n h.q_ne)]
      refine mul_left_cancel₀ (zpow_ne_zero μ hc) ?_
      rw [← hn, zpow_sub₀ hc]
      field_simp
    rw [h4]
    exact (h.zero (-n)).1
  have hall : ∀ᶠ c in 𝓝[≠] c₀, ∀ μ ∈ B.σ.s, ∀ ν ∈ A.σ.s, ∀ l ∈ (hfin A).toFinset,
      ∀ l' ∈ (hfin B).toFinset, μ < ν → ∀ n : ℤ, q ^ n * (c ^ ν * l) ≠ c ^ μ * l' := by
    refine (Finset.eventually_all _).2 fun μ _ => (Finset.eventually_all _).2 fun ν _ =>
      (Finset.eventually_all _).2 fun l hl => (Finset.eventually_all _).2 fun l' hl' => ?_
    obtain ⟨_, h1⟩ := (hfin A).mem_toFinset.1 hl
    obtain ⟨_, h2⟩ := (hfin B).mem_toFinset.1 hl'
    by_cases hμν : μ < ν
    · exact (key μ ν hμν l l' (hne A l _ h1) (hne B l' _ h2)).mono fun c hc _ => hc
    · exact .of_forall fun c h => (hμν h).elim
  exact hall.mono fun c hc μ ν l l' hμν h1 h2 => hc μ (hs B l' μ h2) ν (hs A l ν h1) l
    ((hfin A).mem_toFinset.2 ⟨ν, h1⟩) l' ((hfin B).mem_toFinset.2 ⟨μ, h2⟩) hμν

end QModule

end MathlibExt.QAlien
