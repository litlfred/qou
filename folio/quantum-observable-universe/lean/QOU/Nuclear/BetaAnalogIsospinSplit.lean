/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Tactic.Ring

/-!
# β⁻ Q-value as analog step plus isospin step

Issue 12862 (route B, owner card 2026-12-07 13:49Z, "Do all of these"). Generalises the
fifteen-strand tritium reduction (`NineStrandConditionalDischarge.tritium_qbeta_of_charge_symmetry`,
mirror doublet K₃) from A = 3 to any spectator cluster. Ring-first: every statement is over a
commutative ring; no measured value and no real number enters.

## Proved

* `analog_same_strong_energy`: if the strong operator `H` commutes with the isospin lowering
  operator `Tm` (charge independence) and `v` is an `H`-eigenvector with energy `E`, then the
  analog vector `Tm v` has the same energy `E`. This is the K₃ charge-symmetry step for any A.
* `qbeta_analog_split`: with parent interaction energy `S + Cp`, daughter analog energy
  `S + Cd` (same strong part, by the first point) and daughter ground state lying `Ex` below
  its analog, the decay energy `Qn + (parent) − (daughter ground)` equals
  `Qn − (Cd − Cp) + Ex`. The first two terms are the direct analog step (no binding
  difference); `Ex` is the isospin step T → T − 1.
* `qbeta_mirror`: when the daughter ground state is the analog (`Ex = 0`, mirror transitions,
  e.g. ³H → ³He), `Q = Qn − ΔE_C`, the fifteen-strand tritium form.

## Classes (no instance)

`StrongIsospinInvariant H Tm` names the charge-independence reading `H ∘ Tm = Tm ∘ H`. It is
a hypothesis about the nuclear strong operator, not derived here; for A = 3 its two-label
shadow is `StrongChargeSymmetryK3`.
-/

namespace QOU.Nuclear.BetaAnalogIsospinSplit

/-- **Charge-independence reading (Conditional, no instance):** the strong operator commutes
with the isospin lowering operator. -/
class StrongIsospinInvariant {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (H Tm : Module.End R M) : Prop where
  comm : H * Tm = Tm * H

/-- **The analog state carries the parent's strong energy.** -/
theorem analog_same_strong_energy {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (H Tm : Module.End R M) [hc : StrongIsospinInvariant H Tm] (v : M) (E : R)
    (hv : H v = E • v) : H (Tm v) = E • Tm v := by
  have h := congrArg (fun f : Module.End R M => f v) hc.comm
  simp only [Module.End.mul_apply] at h
  rw [h, hv, map_smul]

/-- **Kinematic split of the β⁻ Q-value.** Interaction energies (negative bindings): parent
`S + Cp`; daughter analog `S + Cd`; daughter ground `S + Cd − Ex`. -/
theorem qbeta_analog_split {K : Type*} [CommRing K] (Qn S Cp Cd Ex : K) :
    Qn + (S + Cp) - (S + Cd - Ex) = Qn - (Cd - Cp) + Ex := by ring

/-- **Mirror transitions:** daughter ground = analog, so `Q = Qn − ΔE_C`. -/
theorem qbeta_mirror {K : Type*} [CommRing K] (Qn S Cp Cd : K) :
    Qn + (S + Cp) - (S + Cd - 0) = Qn - (Cd - Cp) := by ring

/-- **The analog step needs no binding difference:** under `StrongIsospinInvariant`, the
strong energy of the daughter analog is the parent's own eigenvalue, so the split's strong
terms cancel identically and only `Qn`, the Coulomb shift and the isospin step remain. -/
theorem qbeta_of_strong_isospin_invariant {R M : Type*} [CommRing R] [AddCommGroup M]
    [Module R M] (H Tm : Module.End R M) [StrongIsospinInvariant H Tm] (v : M) (S Qn Cp Cd Ex : R)
    (hv : H v = S • v) :
    H (Tm v) = S • Tm v ∧ Qn + (S + Cp) - (S + Cd - Ex) = Qn - (Cd - Cp) + Ex :=
  ⟨analog_same_strong_energy H Tm v S hv, qbeta_analog_split Qn S Cp Cd Ex⟩

end QOU.Nuclear.BetaAnalogIsospinSplit
