import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleChart

/-!
# The integral of the divergence of a field with small support on `ℍ³/Γ`

`c j` are the lifts of disjoint simple closed curves in `ℍ³/Γ`, with `c j (x + 1) = γ • c j x`, and `Λ` is the set of all translates.

Archimedean step: T3 setIntegral_div_bump
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology Function
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- The integral over the line of a function that is supported in one period. -/
theorem integral_indicator_eq_period {g : ℝ → ℂ} (hg : Periodic g 1) {T : Set ℝ} {x₀ : ℝ} (hT : ∀ x ∈ T, |x - x₀| < 1 / 2)
    (h : ∀ x, |x - x₀| ≤ 1 / 2 → g x ≠ 0 → x ∈ T) : ∫ x, T.indicator g x = ∫ x in (0 : ℝ)..1, g x := by
  have h1 : T.indicator g = (Ioc (x₀ - 1 / 2) (x₀ - 1 / 2 + 1)).indicator g := by
    funext x
    by_cases hx : x ∈ T
    · have := abs_lt.1 (hT x hx)
      rw [indicator_of_mem hx, indicator_of_mem (show x ∈ Ioc _ _ from ⟨by linarith, by linarith⟩)]
    · rw [indicator_of_notMem hx]
      by_cases hx' : x ∈ Ioc (x₀ - 1 / 2) (x₀ - 1 / 2 + 1)
      · rw [indicator_of_mem hx']
        by_contra h2
        exact hx (h x (abs_le.2 ⟨by linarith [hx'.1], by linarith [hx'.2]⟩) (Ne.symm h2))
      · rw [indicator_of_notMem hx']
  rw [h1, integral_indicator measurableSet_Ioc, ← intervalIntegral.integral_of_le (by linarith), hg.intervalIntegral_add_eq _ 0, zero_add]

theorem axisSq_eq_zero {y : Fin 3 → ℝ} (h : axisSq y = 0) : y = ![y 0, 0, 0] := by
  have h1 : y 1 = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 (le_antisymm (by rw [axisSq] at h; nlinarith [sq_nonneg (y 2)]) (sq_nonneg _))
  have h2 : y 2 = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 (le_antisymm (by rw [axisSq] at h; nlinarith [sq_nonneg (y 1)]) (sq_nonneg _))
  funext i; fin_cases i <;> simp [h1, h2]

/-- **One term of the partition of unity.** -/
theorem setIntegral_div_bump {Γ : Subgroup SL2C} {ι : Type*} [Fintype ι] {c : ι → ℝ → Fin 3 → ℝ}
    (hper : ∀ j, ∃ γ : Γ, ∀ x, c j (x + 1) = γ • c j x) (hemb : ∀ j k x y, ∀ γ : Γ, γ • c j x = c k y → j = k ∧ ∃ m : ℤ, y = x + m)
    {Λ : Set (Fin 3 → ℝ)} (hΛ : ∀ p, p ∈ Λ ↔ ∃ j x, ∃ γ : Γ, p = γ • c j x) (hΛ0 : volume Λ = 0)
    {W : (Fin 3 → ℝ) → Fin 3 → ℂ} (hW : ∀ i, ContDiffOn ℝ 1 (fun q => W q i) (upperHalfSpace \ Λ))
    {ρ : ι → ℝ → ℂ} (hρ : ∀ j, Periodic (ρ j) 1) {A N : Set (Fin 3 → ℝ)} (hA : IsCompact A) (hAN : A ⊆ N) (hN : IsOpen N)
    (hNU : N ⊆ upperHalfSpace) (hdis : ∀ γ : Γ, ∀ p ∈ N, γ • p ∈ N → γ = 1) {F : (Fin 3 → ℝ) → ℝ} (hF : ContDiffOn ℝ 1 F upperHalfSpace)
    (hFΓ : ∀ γ : Γ, ∀ p, F (γ • p) = F p) (hFA : ∀ p, F p ≠ 0 → ∃ γ : Γ, γ • p ∈ A)
    (hcase : N ∩ Λ = ∅ ∨ ∃ j x₀, ∃ P : PoleChart W Λ (c j) (ρ j) x₀, N ⊆ P.Ψ.target ∧ ∀ x, ![x, 0, 0] ∈ P.Ψ.source ∩ P.Ψ ⁻¹' N → |x - x₀| < 1 / 4) :
    IntegrableOn (Λᶜ.indicator (div fun q i => (F q : ℂ) * W q i)) N ∧ ∫ p in N, Λᶜ.indicator (div fun q i => (F q : ℂ) * W q i) p =
      -∑ j, ∫ x in (0 : ℝ)..1, (F (c j x) : ℂ) * ρ j x := by
  have hFN : ∀ p ∈ N, F p ≠ 0 → p ∈ A := fun p hp h0 => by
    obtain ⟨γ, hγ⟩ := hFA p h0
    have := hdis γ p hp (hAN hγ)
    rwa [this, one_smul] at hγ
  have hae : Λᶜ.indicator (div fun q i => (F q : ℂ) * W q i) =ᵐ[volume.restrict N] div fun q i => (F q : ℂ) * W q i := by
    refine ae_restrict_of_ae ?_
    filter_upwards [measure_eq_zero_iff_ae_notMem.1 hΛ0] with p hp using indicator_of_mem hp _
  rw [IntegrableOn, integrable_congr hae, integral_congr_ae hae]
  rcases hcase with h0 | ⟨j, x₀, P, hPt, hPx⟩
  · -- no pole
    have hNΛ : ∀ p ∈ N, p ∉ Λ := fun p hp h1 => (h0 ▸ (⟨hp, h1⟩ : p ∈ N ∩ Λ) : p ∈ (∅ : Set _)).elim
    let U : (Fin 3 → ℝ) → Fin 3 → ℂ := fun p => N.indicator (fun p i => (F p : ℂ) * W p i) p
    have hU0 : ∀ p ∉ A, U p = 0 := fun p hp => by
      by_cases h1 : p ∈ N
      · rw [show U p = _ from indicator_of_mem h1 _]
        rw [show F p = 0 from by_contra fun h2 => hp (hFN p h1 h2)]
        funext i; simp
      · exact indicator_of_notMem h1 _
    have hUe : ∀ p ∈ N, U =ᶠ[𝓝 p] fun p i => (F p : ℂ) * W p i := fun p hp => by
      filter_upwards [hN.mem_nhds hp] with q hq using indicator_of_mem hq _
    have hUc : ∀ i, ContDiff ℝ 1 fun q => U q i := fun i => contDiff_iff_contDiffAt.2 fun p => by
      by_cases hp : p ∈ N
      · have h1 : N ⊆ upperHalfSpace \ Λ := fun q hq => ⟨hNU hq, hNΛ q hq⟩
        refine ContDiffAt.congr_of_eventuallyEq ?_ ((hUe p hp).mono fun q hq => congrFun hq i)
        exact (Complex.ofRealCLM.contDiff.contDiffAt.comp p (hF.contDiffAt (isOpen_upperHalfSpace.mem_nhds (hNU hp)))).mul
          (((hW i).mono h1).contDiffAt (hN.mem_nhds hp))
      · refine (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq ?_
        filter_upwards [hA.isClosed.isOpen_compl.mem_nhds fun h => hp (hAN h)] with q hq using congrFun (hU0 q hq) i
    obtain ⟨h1, h2⟩ := integral_div_eq_zero hUc fun i => HasCompactSupport.intro hA fun p hp => congrFun (hU0 p hp) i
    have h3 : ∀ p ∈ N, div U p = div (fun q i => (F q : ℂ) * W q i) p := fun p hp => Finset.sum_congr rfl fun i _ => by
      have h4 : (fun q => U q i) =ᶠ[𝓝 p] fun q => (F q : ℂ) * W q i := (hUe p hp).mono fun q hq => congrFun hq i
      rw [h4.fderiv_eq]
    have h4 : ∀ p ∉ N, div U p = 0 := fun p hp => Finset.sum_eq_zero fun i _ => by
      have h5 : (fun q => U q i) =ᶠ[𝓝 p] fun _ => 0 := by
        filter_upwards [hA.isClosed.isOpen_compl.mem_nhds fun h => hp (hAN h)] with q hq using congrFun (hU0 q hq) i
      rw [h5.fderiv_eq]; simp
    refine ⟨(integrableOn_congr_fun h3 hN.measurableSet).1 h1.integrableOn, ?_⟩
    rw [← setIntegral_congr_fun hN.measurableSet h3, setIntegral_eq_integral_of_forall_compl_eq_zero h4, h2]
    rw [Finset.sum_eq_zero, neg_zero]
    intro j _
    refine (intervalIntegral.integral_congr fun x _ => ?_).trans intervalIntegral.integral_zero
    have h5 : F (c j x) = 0 := by
      by_contra h5
      obtain ⟨γ, hγ⟩ := hFA _ h5
      exact hNΛ _ (hAN hγ) ((hΛ _).2 ⟨j, x, γ, rfl⟩)
    show (F (c j x) : ℂ) * ρ j x = 0
    rw [h5]; simp
  · obtain ⟨h1, h2⟩ := P.setIntegral_div hA hAN hN hPt hF hFN
    refine ⟨h1, h2.trans (congrArg _ ?_)⟩
    -- the points of the curve in `N`
    have key : ∀ k x, F (c k x) ≠ 0 → k = j ∧ ∃ m : ℤ, ![x + m, 0, 0] ∈ P.Ψ.source ∩ P.Ψ ⁻¹' N := fun k x h3 => by
      obtain ⟨γ, hγ⟩ := hFA _ h3
      have h4 := hPt (hAN hγ)
      have h5 := P.Ψ.map_target h4
      have h6 := P.Ψ.right_inv h4
      have h7 : axisSq (P.Ψ.symm (γ • c k x)) = 0 := (P.axis _ h5).1 (by rw [h6]; exact (hΛ _).2 ⟨k, x, γ, rfl⟩)
      have h8 := axisSq_eq_zero h7
      set y := P.Ψ.symm (γ • c k x) with hy
      obtain ⟨h9, m, hm⟩ := hemb k j x (y 0) γ (by rw [← P.curve (y 0) (by rw [← h8]; exact h5), ← h8, h6])
      refine ⟨h9, m, ?_⟩
      rw [← hm, ← h8]
      exact ⟨h5, show P.Ψ y ∈ N by rw [h6]; exact hAN hγ⟩
    rw [Finset.sum_eq_single j]
    · refine integral_indicator_eq_period (fun x => ?_) (fun x hx => (hPx x hx).trans (by norm_num)) fun x hx h3 => ?_
      · obtain ⟨γ, hγ⟩ := hper j
        show (F (c j (x + 1)) : ℂ) * ρ j (x + 1) = _
        rw [hγ, hFΓ, hρ j x]
      · obtain ⟨-, m, hm⟩ := key j x fun h4 => h3 (by show (F (c j x) : ℂ) * ρ j x = 0; rw [h4]; simp)
        have h4 := abs_lt.1 (hPx _ hm)
        have h5 := abs_le.1 hx
        have h6 : (m : ℝ) < 1 := by linarith
        have h7 : (-1 : ℝ) < m := by linarith
        have h8 : m = 0 := le_antisymm (by exact_mod_cast Int.lt_add_one_iff.1 (by exact_mod_cast h6)) (by
          have : (-1 : ℤ) < m := by exact_mod_cast h7
          omega)
        rw [h8, Int.cast_zero, add_zero] at hm
        exact hm
    · intro k _ hk
      refine (intervalIntegral.integral_congr fun x _ => ?_).trans intervalIntegral.integral_zero
      have h5 : F (c k x) = 0 := by_contra fun h5 => hk (key k x h5).1
      show (F (c k x) : ℂ) * ρ k x = 0
      rw [h5]; simp
    · exact fun h => (h (Finset.mem_univ _)).elim

end QOU.HyperbolicVolume.Neumann
