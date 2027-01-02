import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Tactic

/-!
# The four-nucleon spin-isospin singlet

The spin-isospin states of one nucleon are the four pairs `|s, t⟩`, `s, t ∈ {0, 1}`
(`SpinIsospinState := Fin 2 × Fin 2`). The standard basis of `Λ^k` of their span is indexed by the
`k`-element subsets (`AntisymSlaterState k`).

* `wigner_spin_isospin_singlet`: there are four states, one four-element subset, and no `k`-element
  subset for `k > 4`.
* `alpha_cluster_quadruplet_decomposition`: division of a mass number by four.

How the spin and isospin groups sit in `SU(4)` is `MathlibExt.KroneckerSLTwo.su2_su2_in_su4`.

-- Ref: [leitner2026] prop:wigner-spin-isospin-singlet
-/

namespace QOU.BraidsAndKnots

/-! ## §1 Single-nucleon spin-isospin basis and `A = 4` Slater singlet (bean `qou-n2un`) -/

/-- The single-nucleon spin-isospin basis `Fin 2 × Fin 2` (`|↑/↓⟩ ⊗ |p/n⟩`),
    whose 4 states span the fundamental representation of `SU(4) ⊃ SU(2)_S × SU(2)_I`. -/
abbrev SpinIsospinState : Type := Fin 2 × Fin 2

/-- The single-nucleon spin-isospin state space has exact dimension `2 × 2 = 4`. -/
theorem spinIsospinState_card : Fintype.card SpinIsospinState = 4 := by
  decide

/-- The `k`-nucleon totally-antisymmetric (Slater-determinant / exterior-power
    `Λ^k(ℂ⁴)`) basis states, represented as `k`-element subsets of the 4
    single-nucleon spin-isospin states. -/
abbrev AntisymSlaterState (k : ℕ) : Type :=
  {s : Finset SpinIsospinState // s.card = k}

/-- **Wigner's `A = 4` totally-antisymmetric singlet (`dim Λ⁴(ℂ⁴) = 1`):**
    by construction of the 4-element subtype `AntisymSlaterState 4`, there is a
    unique 4-nucleon totally-antisymmetric spin-isospin state (the α-cluster
    `⁴He` closed shell `s = Finset.univ`), so the exterior power `Λ⁴` is
    1-dimensional. -/
theorem wigner_a_four_antisymmetric_singlet :
    Fintype.card (AntisymSlaterState 4) = 1 := by
  decide

/-- **Pauli exclusion above `A = 4` (`Λ^k(ℂ⁴) = 0` for `k > 4`):**
    no totally-antisymmetric spin-isospin state exists on a single spatial
    orbital for `k > 4` nucleons. -/
theorem wigner_pauli_exclusion_gt_four (k : ℕ) (hk : 4 < k) :
    IsEmpty (AntisymSlaterState k) := by
  refine ⟨fun ⟨s, hs⟩ => ?_⟩
  have hle : s.card ≤ Fintype.card SpinIsospinState := s.card_le_univ
  rw [spinIsospinState_card, hs] at hle
  omega

/-- **The proved part of the Wigner block, bundled** (`prop:wigner-spin-isospin-singlet`): the
    single-nucleon spin-isospin space has 4 basis states, the four-nucleon totally antisymmetric
    space is one-dimensional, and it is zero above four nucleons. -/
theorem wigner_spin_isospin_singlet :
    Fintype.card SpinIsospinState = 4 ∧ Fintype.card (AntisymSlaterState 4) = 1 ∧
      ∀ k, 4 < k → IsEmpty (AntisymSlaterState k) :=
  ⟨spinIsospinState_card, wigner_a_four_antisymmetric_singlet, wigner_pauli_exclusion_gt_four⟩

/-- **α-cluster quadruplet decomposition:** every mass number `A` decomposes
    uniquely into `A / 4` closed `SU(4)` singlet quadruplets (`4 * (A / 4)`)
    plus a valence remainder `A % 4 < 4`, with exact quadruplet closure
    (`A % 4 = 0 ↔ 4 ∣ A`). -/
theorem alpha_cluster_quadruplet_decomposition (A : ℕ) :
    A = 4 * (A / 4) + A % 4 ∧ A % 4 < 4 ∧ (A % 4 = 0 ↔ 4 ∣ A) :=
  ⟨by omega, by omega, ⟨Nat.dvd_of_mod_eq_zero, Nat.mod_eq_zero_of_dvd⟩⟩

end QOU.BraidsAndKnots
