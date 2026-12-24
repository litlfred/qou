import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.InChartOpens
import QOU.Core.MilnorK.FunctionRealisation

/-!
# `LiWangRegulatorPeriods`, Proposition 3.2 on the surface: `complOf`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 complOf
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Set

/-- the complement of a finite set, as an open set -/
def complOf {M : Type*} [TopologicalSpace M] [T1Space M] (T : Finset M) : TopologicalSpace.Opens M :=
  ⟨(↑T : Set M)ᶜ, T.finite_toSet.isClosed.isOpen_compl⟩

/-- evaluation of polynomials in `l, m` on an open set -/
noncomputable def evOn {M : Type*} [TopologicalSpace M] (lT mT : M → ℂ) (U : TopologicalSpace.Opens M) :
    MvPolynomial (Fin 2) ℂ →+* (U → ℂ) :=
  Pi.ringHom fun y => MvPolynomial.eval ![lT y, mT y]

/-- a nowhere zero function on an open set that is differentiable in the charts of `M`, as a unit -/
noncomputable def holoUnit {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M] {U : TopologicalSpace.Opens M}
    (F : M → ℂ) (hF : ∀ y : U, F y ≠ 0)
    (hd : ∀ y : U, DifferentiableAt ℂ (inChart (y : M) F) (chartPoint (y : M))) : HoloUnits U :=
  ⟨fun y => Units.mk0 (F y) (hF y), fun y => inChart_opens F y (hd y)⟩

end QOU.MassTheory.LiWangRegulatorPeriods
