/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Synergy of alpha emission and beta decay

For an energy `E Z N` the synergy is `Q(alpha and beta) - Q(alpha) - Q(beta)`, the part of the joint release that neither single move
has. It is computed for each kind of term: zero for a function of `Z + N` or of `N - Z` alone (`syn_mass`, `syn_excess`), explicit for
pairs of protons and for filled levels (`syn_charge`, `syn_levels`). The last part gives signs, over any linearly ordered commutative
ring. That crossings alone give no gain is `QOU.StrandDeletion.joint_path`. No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.JointMove

/-! ## Synergy -/

section Synergy
variable {R : Type*} [CommRing R]

/-- Energy released by alpha emission. -/
def Qa (E : ℤ → ℤ → R) (Z N : ℤ) : R := E Z N - E (Z - 2) (N - 2) - E 2 2
/-- Energy released by beta-minus decay with lepton cost `L`. -/
def Qb (E : ℤ → ℤ → R) (L : R) (Z N : ℤ) : R := E Z N - E (Z + 1) (N - 1) - L
/-- Energy released by both together. -/
def Qab (E : ℤ → ℤ → R) (L : R) (Z N : ℤ) : R := E Z N - E (Z - 1) (N - 3) - E 2 2 - L
/-- The part of the joint release that neither single move has. -/
def syn (E : ℤ → ℤ → R) (L : R) (Z N : ℤ) : R := Qab E L Z N - Qa E Z N - Qb E L Z N

/-- The synergy is the change of the beta release when the alpha has left. -/
theorem syn_eq (E : ℤ → ℤ → R) (L : R) (Z N : ℤ) :
    syn E L Z N = Qb E L (Z - 2) (N - 2) - Qb E L Z N := by
  simp only [syn, Qab, Qa, Qb, show Z - 2 + 1 = Z - 1 by ring, show N - 2 - 1 = N - 3 by ring]
  ring

theorem syn_add (E F : ℤ → ℤ → R) (L M : R) (Z N : ℤ) :
    syn (fun z n => E z n + F z n) (L + M) Z N = syn E L Z N + syn F M Z N := by
  simp only [syn, Qab, Qa, Qb]; ring

/-- A term in `A = Z + N` alone, such as crossings or a count of bonds, has no synergy. -/
theorem syn_mass (f : ℤ → R) (L : R) (Z N : ℤ) : syn (fun z n => f (z + n)) L Z N = 0 := by
  simp only [syn, Qab, Qa, Qb, show Z + 1 + (N - 1) = Z + N by ring,
    show Z - 1 + (N - 3) = Z + N - 4 by ring, show Z - 2 + (N - 2) = Z + N - 4 by ring]
  ring

/-- A term in `N - Z` alone has no synergy. -/
theorem syn_excess (g : ℤ → R) (L : R) (Z N : ℤ) : syn (fun z n => g (n - z)) L Z N = 0 := by
  simp only [syn, Qab, Qa, Qb, show N - 1 - (Z + 1) = N - Z - 2 by ring,
    show N - 3 - (Z - 1) = N - Z - 2 by ring, show N - 2 - (Z - 2) = N - Z by ring]
  ring

/-- Proton pairs with a mean pair energy `v A`. -/
theorem syn_charge (v : ℤ → R) (L : R) (Z N : ℤ) :
    syn (fun z n => (z * (z - 1) : ℤ) * v (z + n)) L Z N
      = 2 * ((Z : R) * v (Z + N) - ((Z : R) - 2) * v (Z + N - 4)) := by
  simp only [syn, Qab, Qa, Qb, show Z + 1 + (N - 1) = Z + N by ring,
    show Z - 1 + (N - 3) = Z + N - 4 by ring, show Z - 2 + (N - 2) = Z + N - 4 by ring]
  push_cast; ring

/-- Filled levels: `F` is the energy of the lowest `n` like nucleons, `e n = F n - F (n - 1)`. -/
theorem syn_levels (F : ℤ → R) (L : R) (Z N : ℤ) :
    syn (fun z n => F z + F n) L Z N
      = ((F (Z + 1) - F Z) - (F (Z - 1) - F (Z - 2)))
        - ((F N - F (N - 1)) - (F (N - 2) - F (N - 3))) := by
  simp only [syn, Qab, Qa, Qb]; ring

end Synergy

/-! ## Signs -/

section Sign
variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Both single moves closed and the joint one open needs positive synergy. -/
theorem syn_pos_of_exclusive (E : ℤ → ℤ → R) (L : R) (Z N : ℤ) (ha : Qa E Z N < 0)
    (hb : Qb E L Z N < 0) (hab : 0 < Qab E L Z N) : 0 < syn E L Z N := by
  unfold syn; linarith

/-- Repulsion of proton pairs has positive synergy for beta-minus when `N ≥ Z`, provided the pair
energy `v` is positive and `A v(A)` does not fall when the nucleus grows by four. -/
theorem charge_syn_nonneg {Z N v v' : R} (hZ : 0 < Z) (hNZ : Z ≤ N) (hA : 4 < Z + N)
    (hv' : 0 ≤ v') (hgrow : (Z + N - 4) * v' ≤ (Z + N) * v) : (Z - 2) * v' ≤ Z * v := by
  have h1 : (Z - 2) * (Z + N) ≤ Z * (Z + N - 4) := by nlinarith
  have h2 : (Z + N) * ((Z - 2) * v') ≤ (Z + N) * (Z * v) := by
    nlinarith [mul_le_mul_of_nonneg_right h1 hv', mul_le_mul_of_nonneg_left hgrow hZ.le]
  exact le_of_mul_le_mul_left h2 (by linarith)

/-- The filled shares are written as solutions of `share * places = number`. After an alpha has left a nucleus with `N ≥ Z + 2`, the
neutrons fill a larger share of the places and the next proton a smaller one. -/
theorem shares_move_apart {Z N n n' p p' : R} (hNZ : Z + 2 ≤ N) (hA : 4 < Z + N) (hn : n * (Z + N) = N)
    (hn' : n' * (Z + N - 4) = N - 2) (hp : p * (Z + N) = Z + 1) (hp' : p' * (Z + N - 4) = Z - 1) : n ≤ n' ∧ p' ≤ p := by
  have h1 : 0 < Z + N := by linarith
  have h2 : 0 < Z + N - 4 := by linarith
  have h := mul_pos h1 h2
  constructor
  · refine le_of_mul_le_mul_right ?_ h
    calc n * ((Z + N) * (Z + N - 4)) = N * (Z + N - 4) := by rw [← mul_assoc, hn]
      _ ≤ (N - 2) * (Z + N) := by linarith [show (N - 2) * (Z + N) - N * (Z + N - 4) = 2 * (N - Z) by ring]
      _ = n' * ((Z + N) * (Z + N - 4)) := by rw [← hn']; ring
  · refine le_of_mul_le_mul_right ?_ h
    calc p' * ((Z + N) * (Z + N - 4)) = (Z - 1) * (Z + N) := by rw [← hp']; ring
      _ ≤ (Z + 1) * (Z + N - 4) := by
        linarith [show (Z + 1) * (Z + N - 4) - (Z - 1) * (Z + N) = 2 * (N - Z - 2) by ring]
      _ = p * ((Z + N) * (Z + N - 4)) := by rw [← hp]; ring

/-- So levels that depend on the filled share only, through any increasing `φ`, have non-negative synergy for beta-minus. -/
theorem level_syn_nonneg {φ : R → R} (hφ : Monotone φ) {Z N n n' p p' : R} (hNZ : Z + 2 ≤ N) (hA : 4 < Z + N)
    (hn : n * (Z + N) = N) (hn' : n' * (Z + N - 4) = N - 2) (hp : p * (Z + N) = Z + 1)
    (hp' : p' * (Z + N - 4) = Z - 1) : 0 ≤ (φ n' - φ p') - (φ n - φ p) := by
  have h := shares_move_apart hNZ hA hn hn' hp hp'
  linarith [hφ h.1, hφ h.2]

end Sign

end QOU.JointMove
