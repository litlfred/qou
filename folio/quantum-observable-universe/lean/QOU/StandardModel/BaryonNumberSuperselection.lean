import Mathlib.Tactic

/-!
# QOU.StandardModel.BaryonNumberSuperselection — the hypothesis behind `Γ_p = 0`

Conjecture carrier for `conj:baryon-number-superselection` (owner, 2026-12-04: "condtional needs
conjecture in a paper and llinked in things like accuracy dashboard... conditonallity should be
clear").

`QOU.StandardModel.proton_groundState_exact_stability` proves that the ground state of an ordered
spectrum has no strictly energy-lowering channel. Reading it as `Γ_p = 0` needs two things the
corpus does not derive: every channel the proton can decay into has baryon number `1`
(superselection), and the proton is the lowest state of baryon number `1`. The class
`BaryonNumberSuperselection` states both; it has no instance. Generic over a linear order.
-/

namespace QOU.StandardModel.BaryonSector

variable {ι R : Type*} [LinearOrder R]

/-- **Conjecture (no instance).** On a set of channels `ι` with energies `E` and baryon numbers
`B`, the proton `p` has `B = 1`, every channel `allowed` from the proton keeps baryon number
(superselection), and the proton is the lowest state of baryon number `1`. -/
class BaryonNumberSuperselection (B : ι → ℤ) (E : ι → R) (p : ι) (allowed : ι → Prop) : Prop where
  proton_baryon : B p = 1
  superselection : ∀ i, allowed i → B i = B p
  ground : ∀ i, B i = 1 → E p ≤ E i

/-- Under the conjecture no allowed channel lies strictly below the proton. -/
theorem no_open_channel {B : ι → ℤ} {E : ι → R} {p : ι} {allowed : ι → Prop}
    [h : BaryonNumberSuperselection B E p allowed] (i : ι) (hi : allowed i) : ¬ E i < E p := by
  have hB : B i = 1 := (h.superselection i hi).trans h.proton_baryon
  exact not_lt_of_ge (h.ground i hB)

/-- Under the conjecture the proton's open-channel width `∑_{allowed, E i < E p} γ i` is `0`. -/
theorem proton_width_zero [Fintype ι] {B : ι → ℤ} {E : ι → R} {p : ι} {allowed : ι → Prop}
    [DecidablePred allowed] [DecidableRel ((· < ·) : R → R → Prop)] {M : Type*} [AddCommMonoid M]
    [h : BaryonNumberSuperselection B E p allowed] (γ : ι → M) :
    ∑ i ∈ Finset.univ.filter (fun i => allowed i ∧ E i < E p), γ i = 0 := by
  apply Finset.sum_eq_zero
  intro i hi
  rw [Finset.mem_filter] at hi
  exact absurd hi.2.2 (no_open_channel (h := h) i hi.2.1)

end QOU.StandardModel.BaryonSector
