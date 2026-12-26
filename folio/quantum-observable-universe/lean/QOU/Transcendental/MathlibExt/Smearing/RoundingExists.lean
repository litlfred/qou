/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.Smearing.MeasureMean
import QOU.Transcendental.MathlibExt.Smearing.FiniteDisplacement
import QOU.Transcendental.MathlibExt.Smearing.EquivariantRounding

/-!
# Roundings exist

Archimedean step: T3 exists_rounding

Let `G` be a group of isometries of a proper metric space `Y`, with a bi-invariant measure for which the sets
`{g | dist (g y) z ≤ r}` have finite measure, and let `Γ` act freely through elements of `G` with compact quotient.
Then there is a rounding of `Y` to `Γ` in the sense of `MathlibExt.Smearing.Rounding`. The elements moving `y` into the
fundamental domain `κ = 1` have positive measure, as countably many translates of that set cover `G`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.Smearing

open MeasureTheory Metric Set

variable {G Γ Y M : Type*} [Group G] [MeasurableSpace G] [MeasurableMul G] (μ : Measure G)
  [μ.IsMulLeftInvariant] [μ.IsMulRightInvariant] [Group Γ] [MetricSpace Y] [ProperSpace Y]
  [MeasurableSpace Y] [BorelSpace Y] [MulAction G Y] [IsIsometricSMul G Y] [MulAction Γ Y]
  [TopologicalSpace M] [CompactSpace M] {p : Y → M}

/-- **Roundings of a cocompact cover exist.** -/
theorem exists_rounding [NeZero μ] [Nonempty Y] (hpo : IsOpenMap p)
    (hsurj : Function.Surjective p) (hinj : ∀ y, ∃ r > 0, InjOn p (ball y r))
    (hp : ∀ y y', p y = p y' ↔ ∃ h : Γ, h • y = y')
    (hfree : ∀ (h : Γ) (y : Y), h • y = y → h = 1)
    (hlift : ∀ h : Γ, ∃ g : G, ∀ y : Y, g • y = h • y)
    (hmeas : ∀ y : Y, Measurable fun g : G => g • y)
    (hfin : ∀ (y z : Y) r, μ {g : G | dist (g • y) z ≤ r} ≠ ⊤) :
    ∃ R : Rounding Y Γ (measureMean μ), (∀ x₀ : Y, ∃ C, ∀ y, dist y (R.κ y • x₀) ≤ C) ∧
      ∀ y, 0 < (measureMean μ).m {g : G | R.κ (g • y) = 1} := by
  haveI : IsIsometricSMul Γ Y := ⟨fun h => by
    obtain ⟨g, hg⟩ := hlift h
    exact (funext hg : (g • · : Y → Y) = (h • ·)) ▸ isometry_smul Y g⟩
  obtain ⟨κ, h1, h2, h3⟩ := exists_equivariant_map hpo hsurj hinj hp hfree
  obtain ⟨x₀⟩ := ‹Nonempty Y›
  obtain ⟨C, hC⟩ := h3 x₀
  have hF := finite_dist_le hinj (fun h y => ((hp y (h • y)).2 ⟨h, rfl⟩).symm) hfree x₀
  have hcell : ∀ y γ, MeasurableSet {g : G | κ (g • y) = γ} ∧ μ {g : G | κ (g • y) = γ} ≠ ⊤ :=
    fun y γ => ⟨hmeas y (h2 γ), measure_ne_top_of_subset (fun g (hg : κ (g • y) = γ) => by
      have := hC (g • y); rwa [hg] at this) (hfin y (γ • x₀) C)⟩
  let R : Rounding Y Γ (measureMean μ) :=
    { κ := κ, equi := h1, cell := hcell, lift := hlift
      coarse := fun y y' => by
        refine (hF (C + dist y y' + C)).subset ?_
        rintro _ ⟨g, rfl⟩
        show dist x₀ _ ≤ _
        rw [← dist_smul (κ (g • y)), mul_smul, smul_inv_smul]
        calc _ ≤ dist (κ (g • y) • x₀) (g • y) + dist (g • y) (g • y') +
              dist (g • y') (κ (g • y') • x₀) := dist_triangle4 _ _ _ _
          _ ≤ _ := by
            rw [dist_smul, dist_comm (κ (g • y) • x₀)]
            gcongr
            exacts [hC _, hC _] }
  refine ⟨R, h3, fun y => ?_⟩
  haveI : Countable Γ := by
    have : (univ : Set Γ) = ⋃ n : ℕ, {h : Γ | dist x₀ (h • x₀) ≤ n} := by
      refine (eq_univ_of_forall fun h => mem_iUnion.2 ?_).symm
      exact exists_nat_ge (dist x₀ (h • x₀))
    exact countable_univ_iff.1 (this ▸ countable_iUnion fun n => (hF n).countable)
  refine lt_of_le_of_ne measureReal_nonneg fun h0 => NeZero.ne μ ?_
  have h0' : ∀ γ, μ {g : G | κ (g • y) = γ} = 0 := fun γ => by
    obtain ⟨g₀, hg₀⟩ := hlift γ⁻¹
    have e : {g : G | κ (g • y) = γ} = (g₀ * ·) ⁻¹' {g : G | κ (g • y) = 1} := by
      ext g
      simp only [mem_setOf_eq, mem_preimage, mul_smul, hg₀, h1, inv_mul_eq_one, eq_comm]
    rw [e, measure_preimage_mul]
    exact (measureReal_eq_zero_iff (hcell y 1).2).1 h0.symm
  rw [← Measure.measure_univ_eq_zero]
  have : (univ : Set G) = ⋃ γ, {g : G | κ (g • y) = γ} := by ext g; simp
  rw [this]
  exact measure_iUnion_null h0'

end MathlibExt.Smearing
