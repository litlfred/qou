import QOU.LiftingDescent.FormalGroupLaw

/-!
# Erratum E4.2: the inverse condition of Definition 4.1.1

4.1.1.5 of the thesis asks for `inv` with `ev ∘ F(x, inv(x)) = 0`, evaluation at `0`. That is the
constant coefficient of `F(x, inv(x))`, which vanishes for **every** tuple `inv` without
constant term (`printedInverseCondition_vacuous`). The intended condition is
`F(x, inv(x)) = 0` as power series (`IsInverse`); with it there is exactly one inverse
(`FormalGroups.existsUnique_inverse`).

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Def. 4.1.1.5.
-/

namespace Leitner2005.Thesis

open MvPowerSeries FormalGroups

variable {R : Type*} [CommRing R] {ι : Type*} [Finite ι]

/-- The corrected 4.1.1.5: `inv` is an inverse for `G` if `G(x, inv(x)) = 0` as power series. -/
def IsInverse (G : FormalGroupLaw R ι) (inv : ι → MvPowerSeries (Fin 1 × ι) R) : Prop :=
  NoConst inv ∧ ∀ j, subst2 (coords 0) inv (G.F j) = 0

/-- **Erratum E4.2.** The printed condition `ev ∘ F(x, inv(x)) = 0` holds for every `inv`
without constant term, so it does not single out the inverse. -/
theorem printedInverseCondition_vacuous (G : FormalGroupLaw R ι)
    (inv : ι → MvPowerSeries (Fin 1 × ι) R) (hinv : NoConst inv) (j : ι) :
    constantCoeff (subst2 (coords 0) inv (G.F j)) = 0 :=
  constantCoeff_subst2 (noConst_coords 0) hinv (G.noConst j)

end Leitner2005.Thesis
