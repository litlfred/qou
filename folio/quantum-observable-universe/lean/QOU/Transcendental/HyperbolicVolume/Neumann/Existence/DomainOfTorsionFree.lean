import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.FundamentalDomainOfCover
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.KleinianOfTorsionFree
import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousCoordPt
import QOU.Transcendental.HyperbolicVolume.Generators.PoincareExtSmulH
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.FundamentalDomainVolume
import QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure.HypVolumeComplEqZero

/-!
# A discrete torsion-free group has a fundamental domain

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 exists_isFundamentalDomain_of_torsionFree
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology Metric
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume

attribute [local instance] mobiusAction

/-- **A discrete torsion-free group** is countable, acts freely, and has a measurable fundamental domain. -/
theorem exists_isFundamentalDomain_of_torsionFree {Γ : Subgroup SL2C} {ε : ℝ} (hε : 0 < ε)
    (h : ∀ γ ∈ Γ, (∀ i j, ‖γ i j - (1 : SL2C) i j‖ < ε) → γ = 1) (ht : ∀ γ : Γ, IsOfFinOrder γ → γ = 1) :
    Countable Γ ∧ (∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, mobiusSMul γ p = p → γ = 1) ∧ ∃ D ⊆ upperHalfSpace, MeasurableSet D ∧ IsFundamentalDomain Γ D hypVolume := by
  obtain ⟨φ, hφ⟩ := exists_hom_toSL2C Γ
  have hK := kleinian_of_torsionFree hε h ht hφ
  have hact : ∀ (γ : Γ) y, γ • coordPt y = coordPt (smulH (φ γ) y) := fun γ y => by
    have h1 : toSL2C (φ γ) • coordPt y = coordPt (smulH (φ γ) y) := (mobiusSMul_of_mem (coordPt_mem y)).trans (poincareExt_smulH (φ γ) y)
    rw [hφ] at h1; exact h1
  have hinj : ∀ {y y' : H3}, coordPt y = coordPt y' → y = y' := fun e => vecHomeo.injective (Subtype.ext e)
  have hcount : Countable Γ := by
    have h1 : (univ : Set Γ) = ⋃ n : ℕ, {γ : Γ | dist basePt (smulH (φ γ) basePt) ≤ n} := by
      ext γ
      obtain ⟨n, hn⟩ := exists_nat_ge (dist basePt (smulH (φ γ) basePt))
      exact ⟨fun _ => mem_iUnion.2 ⟨n, hn⟩, fun _ => mem_univ _⟩
    exact countable_univ_iff.1 (h1 ▸ countable_iUnion fun n => (hK.fin n).countable)
  refine ⟨hcount, fun γ hγ p hp e => ?_, exists_isFundamentalDomain_of_cover measurableSet_upperHalfSpace hypVolume_compl_eq_zero
    (fun γ p hp => (mobiusSMul_mem_iff (γ : SL2C) p).2 hp) fun p hp => ?_⟩
  · obtain ⟨y, rfl⟩ := exists_coordPt hp
    exact congrArg Subtype.val (hK.free ⟨γ, hγ⟩ y (hinj ((hact ⟨γ, hγ⟩ y).symm.trans e)))
  · obtain ⟨y, rfl⟩ := exists_coordPt hp
    have hS : {γ : Γ | γ ≠ 1 ∧ dist y (smulH (φ γ) y) ≤ 1}.Finite :=
      (hK.finite_dist_le (Bornology.isBounded_singleton (x := y)) 1).subset fun γ hγ => ⟨y, rfl, hγ.2⟩
    have h1 : ∀ c : ℝ, 0 < c → ∀ᶠ r in 𝓝[>] (0 : ℝ), 2 * r < c := fun c hc => by
      filter_upwards [Ioo_mem_nhdsGT (half_pos hc)] with r hr
      linarith [hr.2]
    obtain ⟨r, h2, h3, h4⟩ := ((hS.eventually_all.2 fun γ hγ => h1 _ (dist_pos.2 fun e => hγ.1 (hK.free γ y e.symm))).and
      ((h1 1 one_pos).and self_mem_nhdsWithin)).exists
    refine ⟨coordPt '' ball y r, ?_, ?_⟩
    · have h5 : IsOpen (coordPt '' ball y r) := by
        have h6 : coordPt '' ball y r = Subtype.val '' (vecHomeo '' ball y r) := image_comp Subtype.val vecHomeo (ball y r)
        rw [h6]
        exact (isOpen_lt continuous_const (continuous_apply 2)).isOpenMap_subtype_val _ (vecHomeo.isOpenMap _ isOpen_ball)
      exact h5.mem_nhds (mem_image_of_mem _ (mem_ball_self h4))
    · rintro γ _ ⟨q, hq, rfl⟩ ⟨q', hq', e⟩
      rw [hact] at e
      obtain rfl := hinj e
      by_contra hne
      have h5 : dist y (smulH (φ γ) y) < 2 * r := by
        have := dist_triangle y (smulH (φ γ) q) (smulH (φ γ) y)
        rw [dist_smulH] at this
        rw [mem_ball] at hq hq'
        rw [dist_comm y (smulH (φ γ) q)] at this
        linarith
      exact lt_asymm h5 (h2 γ ⟨hne, by linarith⟩)

end QOU.HyperbolicVolume.Neumann
