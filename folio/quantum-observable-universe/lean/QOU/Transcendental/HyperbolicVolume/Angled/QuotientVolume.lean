import QOU.Transcendental.BraidKnotOctonion.LobMonotonicity.LobSumNonneg
import QOU.Transcendental.HyperbolicVolume.Angled.Statement
import QOU.Transcendental.MassTheory.IdealGluingQuotient.HypVolumeRegion
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedFundamentalDomain

/-!
# The volume of a glued manifold is the volume of its angles

Archimedean step: T3 quotientVolume_eq_volume

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definition 2.4.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicVolume
open QOU.Core.TetTileGroup QOU.Core.QuaternionPoincare
open _root_.BlochWignerLobachevsky

/-- **The volume of `ℍ³/Γ`**, where `Γ` is the group of a gluing that satisfies the hypotheses of
Poincaré's theorem, is the volume `∑ L(p)` of the dihedral angles `p`. -/
theorem quotientVolume_eq_volume {n : ℕ} [NeZero n] (D : PlacedIdealGluing n)
    (hC : D.Conditions) :
    quotientVolume D.pairGroup = ENNReal.ofReal (volume D.angleOf) := by
  obtain ⟨hdisj, hdom⟩ := placed_fundamental_domain D hC
  haveI : Countable D.pairGroup := by
    have hr : (D.pairGroup : Set SL2C) ⊆
        Prod.snd '' {x : Fin n × SL2C | D.Reach 0 x.1 x.2} := fun h hh =>
      ⟨(0, h), (reach_iff_mem_closure hC.wellFormed hC.pair_partner hC.consistent hC.connected
        0 h).2 hh, rfl⟩
    exact (((countable_reach 0).image Prod.snd).mono hr).to_subtype
  have hL : ∀ i, 0 ≤ Lob (D.α i) + Lob (D.β i) + Lob (D.γ i) := fun i =>
    QOU.Archimedean.LobMonotonicity.lob_sum_nonneg (hC.α_pos i) (hC.β_pos i) (hC.γ_pos i)
      (hC.angle_sum i)
  have hv : volume D.angleOf = ∑ i, (Lob (D.α i) + Lob (D.β i) + Lob (D.γ i)) := by
    rw [volume, Fintype.sum_prod_type]
    exact Finset.sum_congr rfl fun i _ => Fin.sum_univ_three _
  rw [quotientVolume_eq_sum _ _ (fun i =>
    (measurableSet_placedIdealTet _ _ _ _ _).nullMeasurableSet) hdisj hdom, hv,
    ENNReal.ofReal_sum_of_nonneg fun i _ => hL i]
  exact Finset.sum_congr rfl fun i _ => hypVolume_region D hC i

end QOU.HyperbolicVolume.Angled
