import Mathlib.Tactic
import QOU.Nuclear.PauliLadderSymmetry

/-!
# QOU.Nuclear.PauliLadderFermiSpacing — the conditional Pauli-ladder binding term

Carrier for the definition `def:pauli-ladder-fermi-spacing` (owner, 2026-12-04: "wire up
CONDOITIONAL too if improves (or w/in same scale)"; "condtional needs conjecture in a paper and
llinked in things like accuracy dashboard"). Beans `qou-o16c`, `qou-r6r0`.

`QOU.Nuclear.PauliLadderSymmetry` proves the ladder identities for any spacing `d`. This file adds
what the conditional scorecard rows assume and nothing else:

* the spacing at mass number `A` is `d_A` with `3·A·d_A = 8·ε` for one Fermi energy `ε`
  (the class `FermiSpacing`, no instance);
* the conditional binding subtracts the two-species ladder energy measured from the symmetric
  even-even reference `2·E_even(A/4)` (`ladderShift`).

The value of `ε` (a Fermi gas at the corpus radius-law density) is a Reading stated in the
paper block; it is not part of this file, which is generic over a commutative ring (`A/4` is
`A * Ring.inverse 4`, with `2` a unit where a statement divides) and uses no measured value.

Proved here, unconditionally:

* `ladderShift_even_even`: on `N = 2a`, `Z = 2b` the shift is `d·(N − Z)²/8`;
* `ladderShift_isobar_diff`: the reference cancels in every isobaric difference, so a `Q_β`
  sees only `E(N) + E(Z)`.

Under the class: `asymmetry_coefficient`: on even-even nuclei the shift is
`ε·(N − Z)²/(3A)`, i.e. the asymmetry coefficient is `ε/3`.
-/

namespace QOU.Nuclear.PauliLadderFermiSpacing

open QOU.Nuclear.PauliLadderSymmetry

variable {R : Type*} [CommRing R]

/-- Occupation energy of `n` nucleons of one species on the ladder of spacing `d`. -/
def ladderEnergy (d : R) (n : ℕ) : R :=
  if n % 2 = 0 then ladderEven d ((n / 2 : ℕ) : R) else ladderOdd d ((n / 2 : ℕ) : R)

/-- Two-species ladder energy measured from the symmetric even-even reference `N = Z = A/2`:
`E(N) + E(Z) − 2·E_even(A/4)`. -/
noncomputable def ladderShift (d : R) (N Z : ℕ) : R :=
  ladderEnergy d N + ladderEnergy d Z - 2 * ladderEven d (((N + Z : ℕ) : R) * Ring.inverse 4)

lemma ladderEnergy_two_mul (d : R) (a : ℕ) : ladderEnergy d (2 * a) = ladderEven d (a : R) := by
  unfold ladderEnergy
  have h1 : (2 * a) % 2 = 0 := by omega
  have h2 : (2 * a) / 2 = a := by omega
  rw [if_pos h1, h2]

/-- On even-even nuclei the shift is the asymmetry cost `d·(N − Z)²/8` (from `sym_energy_even`). -/
theorem ladderShift_even_even (h4 : IsUnit (4 : R)) (d : R) (a b : ℕ) :
    8 * ladderShift d (2 * a) (2 * b) = d * ((2 * a : ℕ) - (2 * b : ℕ) : R) ^ 2 := by
  unfold ladderShift
  rw [ladderEnergy_two_mul, ladderEnergy_two_mul]
  have hc : (a : R) + (b : R) = 2 * ((((2 * a + 2 * b : ℕ) : R)) * Ring.inverse 4) := by
    have e4 := Ring.mul_inverse_cancel (4 : R) h4
    push_cast; linear_combination (-((a : R) + b)) * e4
  have := sym_energy_even d (a : R) (b : R) _ hc
  push_cast at this ⊢
  linear_combination this

/-- The reference is a function of `A` alone, so it cancels in an isobaric difference:
`shift(N, Z) − shift(N − 1, Z + 1)` is `E(N) + E(Z) − E(N − 1) − E(Z + 1)`. -/
theorem ladderShift_isobar_diff (d : R) (N Z : ℕ) :
    ladderShift d (N + 1) Z - ladderShift d N (Z + 1) =
      ladderEnergy d (N + 1) + ladderEnergy d Z - ladderEnergy d N - ladderEnergy d (Z + 1) := by
  unfold ladderShift
  have h : N + 1 + Z = N + (Z + 1) := by omega
  rw [h]
  ring

/-- **Conjecture (no instance).** The single-species Pauli ladder of a nucleus with mass number
`A` has spacing `spacing A` with `3·A·d_A = 8·ε`, for one Fermi energy `epsF` common to all nuclei,
and the binding `correction N Z` missing from the bond network is the two-species ladder energy
`ladderShift d_A N Z`. The paper reads `ε` as the Fermi energy of a gas at the corpus radius-law
density (`def:pauli-ladder-fermi-spacing`); that density is a Reading. The spacing law itself is
the three-dimensional Weyl count (`QOU.Nuclear.FermiSpacingFromWeylCount.spacing_of_weyl`).
`epsF`, `spacing` and `correction` are parameters, so an instance is a claim about them, not a
choice of them (2026-12-07, issue #12798). -/
class FermiSpacing (R : Type*) [CommRing R] (epsF : R) (spacing : ℕ → R)
    (correction : ℕ → ℕ → R) : Prop where
  /-- Fermi-gas spacing: `3·A·d_A = 8·ε` for every nucleus. Without `0 < A` the case `A = 0` would
  read `0 = 8·ε` (`PauliLadderSpacingFreedom.eight_mul_eq_zero_of_all`). -/
  spacing_eq : ∀ A : ℕ, 0 < A → spacing A * (3 * (A : R)) = 8 * epsF
  /-- the missing binding is the two-species ladder energy at that spacing -/
  correction_eq : ∀ N Z : ℕ, correction N Z = ladderShift (spacing (N + Z)) N Z

/-- Under the conjecture, on even-even nuclei the correction is `ε·(N − Z)²/(3A)`: the asymmetry
coefficient is `ε/3`. -/
theorem asymmetry_coefficient {epsF : R} {spacing : ℕ → R} {correction : ℕ → ℕ → R}
    (h2 : IsUnit (2 : R)) [h : FermiSpacing R epsF spacing correction] (a b : ℕ)
    (hA : 0 < a + b) :
    correction (2 * a) (2 * b) * (3 * ((2 * a + 2 * b : ℕ) : R)) =
      epsF * ((2 * a : ℕ) - (2 * b : ℕ) : R) ^ 2 := by
  rw [h.correction_eq]
  have hs := h.spacing_eq (2 * a + 2 * b) (by omega)
  have h4 : IsUnit (4 : R) := by
    have : (4 : R) = 2 ^ 2 := by norm_num
    rw [this]; exact h2.pow 2
  have h8 : IsUnit (8 : R) := by
    have : (8 : R) = 2 ^ 3 := by norm_num
    rw [this]; exact h2.pow 3
  have he := ladderShift_even_even h4 (spacing (2 * a + 2 * b)) a b
  apply h8.mul_left_cancel
  calc 8 * (ladderShift (spacing (2 * a + 2 * b)) (2 * a) (2 * b) * (3 * ((2 * a + 2 * b : ℕ) : R)))
        = (8 * ladderShift (spacing (2 * a + 2 * b)) (2 * a) (2 * b)) *
            (3 * ((2 * a + 2 * b : ℕ) : R)) := by ring
    _ = spacing (2 * a + 2 * b) * ((2 * a : ℕ) - (2 * b : ℕ) : R) ^ 2 *
            (3 * ((2 * a + 2 * b : ℕ) : R)) := by rw [he]
    _ = (spacing (2 * a + 2 * b) * (3 * ((2 * a + 2 * b : ℕ) : R))) *
            ((2 * a : ℕ) - (2 * b : ℕ) : R) ^ 2 := by ring
    _ = 8 * (epsF * ((2 * a : ℕ) - (2 * b : ℕ) : R) ^ 2) := by rw [hs]; ring

end QOU.Nuclear.PauliLadderFermiSpacing
