/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The range of the `N ≈ Z` Wigner term is the width of the active orbitals

Protons and neutrons fill the same ordered list of orbitals, two of each kind per orbital. Orbital
`i` contributes `4 * v i`, one `v i` for each of its four neutron-proton pairs, when it is full of
both kinds. With `2 z` protons and `2 n` neutrons the pair energy is
`pairEnergy v z n = ∑ i < min z n, 4 * v i`.

* One double-beta step towards `N = Z` changes it by `4 * v z`: the strength at the proton Fermi
  level and nothing else (`pairEnergy_step`).
* At `N + Z = 4 m`, the energy is constant for `|N - Z| ≥ 4 r` exactly when `v i = 0` for all
  `i < m - r` (`localized_iff_deep_strength_zero`). So a term of range `4 r` means that only the last
  `r` orbitals below the `N = Z` Fermi level are active. The range is not a further number.
* A strength that does not depend on the mass, and whose term is localised with range `4 r` at every
  mass, is zero (`fixed_strength_not_localized`).
* If `v` does not increase with the orbital, the step is largest far from `N = Z`
  (`antitone_step`), which is the opposite of localisation.

What is not proved: which orbitals are active. That is a separate physical input.

-- Ref: Satuła, Dean, Gary, Mizutori, Nazarewicz, Phys. Lett. B 407 (1997) 103, arXiv:nucl-th/9702054
-/

namespace QOU.Nuclear.WignerRangeFromPairStrength

open Finset

variable {R : Type*} [CommRing R]

/-- Same-orbital neutron-proton pair energy for `2 z` protons and `2 n` neutrons: four pairs of
strength `v i` in each orbital that is full of both kinds. -/
def pairEnergy (v : ℕ → R) (z n : ℕ) : R := ∑ i ∈ range (min z n), 4 * v i

/-- The pair energy does not change when protons and neutrons are exchanged. -/
theorem pairEnergy_comm (v : ℕ → R) (z n : ℕ) : pairEnergy v z n = pairEnergy v n z := by
  rw [pairEnergy, pairEnergy, min_comm]

/-- **One isobaric step.** For `z < n`, turning two neutrons into two protons adds `4 * v z`. -/
theorem pairEnergy_step (v : ℕ → R) {z n : ℕ} (h : z < n) :
    pairEnergy v (z + 1) n = pairEnergy v z (n + 1) + 4 * v z := by
  have h1 : min (z + 1) n = z + 1 := min_eq_left h
  have h2 : min z (n + 1) = z := min_eq_left (by omega)
  rw [pairEnergy, pairEnergy, h1, h2, sum_range_succ]

/-- **Uniform strength.** If every orbital has the same strength `w`, every step has the same size
`4 * w`: the term is linear in `|N - Z|` all the way, with no range. -/
theorem pairEnergy_const (w : R) {z n : ℕ} (h : z ≤ n) :
    pairEnergy (fun _ => w) z n = 4 * (z : R) * w := by
  rw [pairEnergy, min_eq_left h, sum_const, card_range, nsmul_eq_mul]
  ring

/-- **The range is the width of the active orbitals.** At `2 z + 2 n = 4 m`, with `4 * x = 0` only
for `x = 0`, the pair energy is the same for all `z ≤ m - r` (that is, for all `|N - Z| ≥ 4 r`)
exactly when the orbitals below `m - r` have zero strength. -/
theorem localized_iff_deep_strength_zero (h4 : ∀ x : R, 4 * x = 0 → x = 0)
    (v : ℕ → R) (m r : ℕ) :
    (∀ z, z ≤ m - r → pairEnergy v z (2 * m - z) = pairEnergy v 0 (2 * m)) ↔
      ∀ i, i < m - r → v i = 0 := by
  have h0 : pairEnergy v 0 (2 * m) = 0 := by simp [pairEnergy]
  constructor
  · intro h i hi
    have hs := pairEnergy_step v (z := i) (n := 2 * m - (i + 1)) (by omega)
    have hn : 2 * m - (i + 1) + 1 = 2 * m - i := by omega
    rw [hn, h (i + 1) (by omega), h i (by omega)] at hs
    exact h4 _ (left_eq_add.mp hs)
  · intro h z hz
    rw [h0, pairEnergy]
    refine sum_eq_zero fun i hi => ?_
    have hiz : i < z := lt_of_lt_of_le (mem_range.mp hi) (min_le_left _ _)
    rw [h i (by omega), mul_zero]

/-- **No mass-independent strength is localised.** If one strength `v` gives a term of range `4 r`
at every mass, then `v = 0`. -/
theorem fixed_strength_not_localized (h4 : ∀ x : R, 4 * x = 0 → x = 0) (v : ℕ → R) (r : ℕ)
    (h : ∀ m z, z ≤ m - r → pairEnergy v z (2 * m - z) = pairEnergy v 0 (2 * m)) :
    ∀ i, v i = 0 := fun i =>
  (localized_iff_deep_strength_zero h4 v (i + r + 1) r).1 (h (i + r + 1)) i (by omega)

/-- **A decreasing strength does the opposite of localising.** If `v` does not increase with the
orbital, then the step taken at larger neutron excess (smaller `z`) is at least as large. -/
theorem antitone_step {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    {v : ℕ → S} (hv : Antitone v) {z z' n n' : ℕ} (hz : z ≤ z') (hn : z < n) (hn' : z' < n') :
    pairEnergy v (z' + 1) n' - pairEnergy v z' (n' + 1) ≤
      pairEnergy v (z + 1) n - pairEnergy v z (n + 1) := by
  rw [pairEnergy_step v hn, pairEnergy_step v hn']
  linarith [hv hz]

end QOU.Nuclear.WignerRangeFromPairStrength
