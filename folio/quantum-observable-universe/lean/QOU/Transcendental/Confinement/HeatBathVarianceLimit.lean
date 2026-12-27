import QOU.Transcendental.Confinement.HeatBathVariance

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The variance bound for observables that are not continuous

`HeatBathVariance.heatBath_variance` is about continuous observables. An integer-valued charge is not
continuous. Here `F` is a pointwise limit of continuous observables `Fs m` that are bounded by one
constant and each change by at most `D` when one link changes. Then the same bound holds for `F`,
with `⟨F⟩ = (∫ W F) / (∫ W)` for Haar measure on the links.

Archimedean step: T3 `heatBath_variance_limit`
-/

namespace QOU.Transcendental.Confinement.HeatBath

open MeasureTheory Filter Finset LocalWeightRatio
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {E P G : Type*} [Fintype E] [DecidableEq E] [Fintype P] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [CompactSpace G] [FirstCountableTopology G]

/-- The mean of `F` with weight `W` against Haar measure on the links. -/
noncomputable def expect (W F : (E → G) → ℝ) : ℝ :=
  letI := borel (E → G)
  (∫ U, W U * F U ∂(linkHaar E G)) / ∫ U, W U ∂(linkHaar E G)

/-- **The volume-uniform variance bound for a bounded pointwise limit.** -/
theorem heatBath_variance_limit {N : E → P → ℕ} {hol : P → (E → G) → G}
    (hN : Uses N hol) {m s : ℕ} (hm : ∀ k, ∑ p, N k p = m) (hs : ∀ p, ∑ k, N k p = s) {f : G → ℝ}
    {r : ℝ} (hf : ∀ a, 0 < f a) (hr0 : 0 < r) (hr1 : r ≤ 1) (hr : ∀ a b, r * f a ≤ f b)
    (hα : (1 - r) / (1 + r) * (m * (s - 1)) < 1) (W : C(E → G, ℝ))
    (hW : ∀ U, W U = ∏ p, f (hol p U)) (F : (E → G) → ℝ) (Fs : ℕ → C(E → G, ℝ)) {C D : ℝ}
    (hlim : ∀ U, Tendsto (fun n => Fs n U) atTop (nhds (F U))) (hC : ∀ n U, |Fs n U| ≤ C)
    (hD : 0 ≤ D) (hF : ∀ n k U U', (∀ j, j ≠ k → U j = U' j) → |Fs n U - Fs n U'| ≤ D) :
    expect W (fun U => F U ^ 2) - expect W F ^ 2 ≤
      Fintype.card E * D ^ 2 / (1 - (1 - r) / (1 + r) * (m * (s - 1))) := by
  letI := borel (E → G); haveI : BorelSpace (E → G) := ⟨rfl⟩
  haveI : IsFiniteMeasure (linkHaar E G) := inferInstanceAs (IsFiniteMeasure (Measure.haarMeasure ⊤))
  have hC0 : 0 ≤ C := (abs_nonneg _).trans (hC 0 1)
  have lim : ∀ (Ks : ℕ → C(E → G, ℝ)) (K : (E → G) → ℝ) (c : ℝ),
      (∀ U, Tendsto (fun n => Ks n U) atTop (nhds (K U))) → (∀ n U, |Ks n U| ≤ c) →
      Tendsto (fun n => (linkAverage E G).I.mean (W * Ks n) / (linkAverage E G).I.mean W) atTop
        (nhds (expect W K)) := fun Ks K c hK hc => by
    refine Tendsto.div_const ?_ _
    refine tendsto_integral_of_dominated_convergence (fun U => |W U| * c)
      (fun n => (W * Ks n).continuous.aestronglyMeasurable)
      ((W.continuous.abs.mul continuous_const).integrable_of_hasCompactSupport
        (HasCompactSupport.of_compactSpace _))
      (fun n => Eventually.of_forall fun U => ?_)
      (Eventually.of_forall fun U => (hK U).const_mul (W U))
    change |W U * Ks n U| ≤ _
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_left (hc n U) (abs_nonneg _)
  have h1 := lim Fs F C hlim hC
  have h2 := lim (fun n => Fs n * Fs n) (fun U => F U ^ 2) (C * C)
    (fun U => by simpa only [sq] using (hlim U).mul (hlim U)) (fun n U => by
      change |Fs n U * Fs n U| ≤ _
      rw [abs_mul]; exact mul_le_mul (hC n U) (hC n U) (abs_nonneg _) hC0)
  exact le_of_tendsto' (h2.sub (h1.pow 2)) fun n =>
    heatBath_variance (linkAverage E G) hN hm hs hf hr0 hr1 hr hα W hW (Fs n) hD (hF n)

end QOU.Transcendental.Confinement.HeatBath
