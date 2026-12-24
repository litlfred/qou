import QOU.Nuclear.StrandPairBondRange
import QOU.MassTheory.FramingSpinOrbitDiracScale

/-!
# QOU.Nuclear.FoldedYukawaShellTerm — the conditional shell term of the production binding

Conjecture carrier for `conj:folded-yukawa-shell-term` (owner card 2026-12-04, "Switch, as a
Conditional row", on "Switch production to radial placement plus the derived shell term?").
Bean `qou-jn4w`; probes D12–D14 (`computations/probes/shell_coulomb_attribution/`), producer
`computations/nuclear_shell_term.py`.

Production binding becomes `B = B_place + δB`, where `B_place` is the radial FCC placement minus
the corpus Coulomb energy (no shell structure of its own) and `δB` is the shell energy of one
single-particle well shared by both species, `δB = −(δE(n = Z) + δE(n = N))`. The well's
geometry rests on two owner-ruled premises, both already Lean classes:

* its surface range is the strand-pair bond range `lam / 2`
  (`CrossingStrandBondRangeHypothesis`, `StrandPairBondRange.pair_range`);
* its spin–orbit coupling is `C = −(q − 1)` (`RadialSpinOrbitReductionHypothesis`).

The class `ShellTerm` (no instance) adds what production assumes and nothing else. The shell
energy `δE` itself (Strutinsky smoothing of the folded-Yukawa levels, Kruppa continuum
subtraction) is an opaque function here: its numerical evaluation is a Reading in the producer,
not part of this file, which is generic over an ordered commutative ring and uses no measured value.

Proved here, under the class:

* `range_pair`: a two-strand bond at the shell range has the one-strand amplitude at `lam`;
* `spinOrbit_eq`: the shell term's spin–orbit coupling is `−(q − 1)`;
* `deltaB_swap`: at a fixed well, the shell term is symmetric under `Z ↔ N`;
* `binding_sub_place`: the binding exceeds the placement binding by exactly `δB`, so the shell
  enters once.
-/

namespace QOU.Nuclear.FoldedYukawaShellTerm

open QOU.Nuclear.CrossingStrandBondRange QOU.Nuclear.StrandPairBondRange
open QOU.MassTheory.FramingSpinOrbitDiracScale

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- **Conjecture (no instance).** The production binding of `(Z, N)` is the radial placement
binding plus the shell term of one folded-Yukawa well (depth `V`, mass number `A = Z + N`)
shared by both species, with the well's range the strand-pair bond range and its spin–orbit
coupling the corpus `C`. The range, the coupling, the shell energy, the depth and both bindings
are parameters, so an instance is a claim about them, not a choice of them (2026-12-07,
issue #12798). -/
class ShellTerm (F : Type*) [CommRing F] [LinearOrder F] [IsStrictOrderedRing F] (lam q : F)
    [CrossingStrandBondRangeHypothesis F lam] [RadialSpinOrbitReductionHypothesis F q]
    (range spinOrbit : F) (shellEnergy : F → ℕ → ℕ → F) (depth : ℕ → ℕ → F)
    (placeBinding binding : ℕ → ℕ → F) : Prop where
  range_eq : range = lam * Ring.inverse 2
  spinOrbit_eq_class : spinOrbit = (RadialSpinOrbitReductionHypothesis.spinOrbitCoupling (q := q))
  binding_eq : ∀ Z N : ℕ, binding Z N = placeBinding Z N
    - (shellEnergy (depth Z N) (Z + N) Z + shellEnergy (depth Z N) (Z + N) N)

/-- Shell binding of `n₁ + n₂` nucleons in the well of depth `V`. -/
def deltaB (E : F → ℕ → ℕ → F) (V : F) (n₁ n₂ : ℕ) : F :=
  -(E V (n₁ + n₂) n₁ + E V (n₁ + n₂) n₂)

omit [LinearOrder F] [IsStrictOrderedRing F] in
/-- At a fixed well the shell term is symmetric under `Z ↔ N`: both species sit in one well. -/
theorem deltaB_swap (E : F → ℕ → ℕ → F) (V : F) (Z N : ℕ) :
    deltaB E V Z N = deltaB E V N Z := by
  unfold deltaB
  rw [Nat.add_comm N Z]
  ring

variable {lam q : F} [CrossingStrandBondRangeHypothesis F lam]
  [RadialSpinOrbitReductionHypothesis F q] {range spinOrbit : F} {shellEnergy : F → ℕ → ℕ → F}
  {depth : ℕ → ℕ → F} {placeBinding binding : ℕ → ℕ → F}

/-- A two-strand bond at the shell range has the amplitude a one-strand bond has at `lam`
(`2` a unit, automatic over an ordered field). -/
theorem range_pair (hu : IsUnit (2 : F))
    [h : ShellTerm F lam q range spinOrbit shellEnergy depth placeBinding binding] :
    bondAmp (lam := lam) 2 range =
      CrossingStrandBondRangeHypothesis.amp (F := F) (lam := lam) lam := by
  rw [h.range_eq]
  exact pair_range hu

/-- The shell term's spin–orbit coupling is the corpus `C = −(q − 1)`. -/
theorem spinOrbit_eq
    [h : ShellTerm F lam q range spinOrbit shellEnergy depth placeBinding binding] :
    spinOrbit = -(q - 1) := by
  rw [h.spinOrbit_eq_class]
  exact RadialSpinOrbitReductionHypothesis.h_so_dirac

/-- The binding exceeds the placement binding by exactly the shell term: it enters once. -/
theorem binding_sub_place
    [h : ShellTerm F lam q range spinOrbit shellEnergy depth placeBinding binding] (Z N : ℕ) :
    binding Z N - placeBinding Z N = deltaB shellEnergy (depth Z N) Z N := by
  rw [h.binding_eq]
  unfold deltaB
  ring

end QOU.Nuclear.FoldedYukawaShellTerm
