import QOU.BraidsAndKnots.LinkCarrier
import QOU.Observations.ConnectorVol41Chain
import QOU.StandardModel.PathIntegrals

/-!
# Bridge: the corpus `B₃` presentations and `LinkCarrier.Braid 2`

Register: `computations/probes/mtower/briefs/f14f_b3_bridge_hecke_register.md` (item 2).

* `b3Equiv : ConnectorVol41Chain.B3 ≃* Braid 2` (`σ0 ↦ σ 0`, `σ1 ↦ σ 1`): the two-generator presentation used by
  the `4₁` connector chain is the same group as the carrier's three-strand braid group.
* `PathIntegrals.BraidGroupB3` is a bare record with no group axioms, so no hom out of it exists in general;
  `braid2Model` realises the record by `Braid 2`, with generators `σ 0`, `σ 1`.
-/

namespace QOU.LinkCarrier

open QOU.Observations.ConnectorVol41Chain in
/-- `B3 →* Braid 2`. -/
def b3ToBraid : B3 →* Braid 2 :=
  PresentedGroup.toGroup (f := fun g => match g with | Gen.s0 => σ 0 | Gen.s1 => σ 1) (by
    intro r hr
    simp only [braidRel, Set.mem_singleton_iff] at hr
    subst hr
    simp only [_root_.map_mul, _root_.map_inv, FreeGroup.lift_apply_of]
    rw [σ_braid (0 : Fin 2) 1 rfl, mul_inv_cancel])

open QOU.Observations.ConnectorVol41Chain in
/-- `Braid 2 →* B3`. -/
def braidToB3 : Braid 2 →* B3 :=
  lift (fun i => if i = 0 then σ0 else σ1)
    (fun i j h => by
      have hi : i = 0 := by omega
      have hj : j = 1 := by omega
      subst hi; subst hj
      simpa using braid_relation)
    (fun i j h => by omega)

open QOU.Observations.ConnectorVol41Chain in
@[simp] theorem b3ToBraid_σ0 : b3ToBraid σ0 = σ 0 := PresentedGroup.toGroup.of _
open QOU.Observations.ConnectorVol41Chain in
@[simp] theorem b3ToBraid_σ1 : b3ToBraid σ1 = σ 1 := PresentedGroup.toGroup.of _

open QOU.Observations.ConnectorVol41Chain in
/-- The two presentations of the three-strand braid group agree. -/
def b3Equiv : B3 ≃* Braid 2 :=
  MonoidHom.toMulEquiv b3ToBraid braidToB3
    (PresentedGroup.ext fun g => by
      cases g
      · show braidToB3 (b3ToBraid σ0) = σ0
        rw [b3ToBraid_σ0, braidToB3, lift_σ]; rfl
      · show braidToB3 (b3ToBraid σ1) = σ1
        rw [b3ToBraid_σ1, braidToB3, lift_σ]; rfl)
    (hom_ext fun i => by
      fin_cases i
      · show b3ToBraid (braidToB3 (σ 0)) = σ 0
        rw [braidToB3, lift_σ]; simp
      · show b3ToBraid (braidToB3 (σ 1)) = σ 1
        rw [braidToB3, lift_σ]; simp)

open QOU.Observations.ConnectorVol41Chain in
theorem b3Equiv_σ0 : b3Equiv σ0 = σ 0 := b3ToBraid_σ0
open QOU.Observations.ConnectorVol41Chain in
theorem b3Equiv_σ1 : b3Equiv σ1 = σ 1 := b3ToBraid_σ1

/-- The `PathIntegrals.BraidGroupB3` record realised by `Braid 2`. -/
def braid2Model : QOU.PathIntegrals.BraidGroupB3 where
  carrier := Braid 2
  mul := (· * ·)
  one := 1
  inv := (·⁻¹)
  sigma1 := σ 0
  sigma2 := σ 1
  braid_relation := σ_braid (0 : Fin 2) 1 rfl

theorem braid2Model_sigma : braid2Model.sigma1 = (σ 0 : Braid 2) ∧ braid2Model.sigma2 = (σ 1 : Braid 2) :=
  ⟨rfl, rfl⟩

end QOU.LinkCarrier
