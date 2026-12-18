import Mathlib.Algebra.Ring.Parity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# `QOU.Nuclear.PauliKineticSymmetryShape` — what Pauli filling gives for the symmetry shape

Bean `qou-8d6i`.  Owner card 2026-12-11 (verbatim): *"Record a_kin link + derive D(D+4) shape from
Pauli (Recommended)"*; *"derive.  not fit"*.

## The `a_kin` link (recorded)

Production's isovector prefactor `a_kin^FCC = 11.6732 MeV` is the derived Fermi-gas kinetic symmetry
coefficient `a_kin = ε_F/3` at `r₀ = r₀^FCC` (`docs/audits/2026-12-10-second-cumulant-double-row.md`,
#13387).  Production writes the symmetry term as `a_kin^FCC/(1 + κ A^{−1/3}) · [D² + D(D+4)]/A`,
`D = |N − Z|`.  The `D²` half is the Fermi-gas kinetic term.  The `D(D+4) = 4T(T+2)` half uses the
same prefactor by the virial reading, and its shape is what this file tests against Pauli filling.

## Pauli filling (proved)

Fill equally spaced single-particle levels, spacing `d`, each holding two identical nucleons (spin up and
down), separately for neutrons and protons.  The `j`-th nucleon of a species (from `0`) sits on level
`⌊j/2⌋`.  So `occ (2a) = d · a(a − 1)` and `occ (2a + 1) = d · a²` (`occ_even`, `occ_odd`).  For every
`N, Z` (`pauli_kinetic_shape`):

    8 (occ N + occ Z) = d ((N + Z)² + (N − Z)² − 4 (N + Z) + 2 [N odd] + 2 [Z odd]).

At fixed `A` and parity class the isospin dependence is **exactly `d · D²/8`**: Pauli filling gives the
quadratic term and **no term linear in `|D|`** (`pauli_no_linear_term`).  With `d = 8ε_F/(3A)` (the
Fermi-gas level spacing per spin-degenerate level of one species) this is `(ε_F/3) D²/A = a_kin D²/A`,
the kinetic half.

So **the `D(D+4)` shape is not derived from Pauli filling.**  Its linear part `4|D|` needs something
other than the kinetic filling of two-fold levels.  The contact interaction of
`WignerCoefficientFromChannelSplit` gives `T(T+1) = D(D+2)/4`, whose linear part is `2|D|`, and its
coefficient is the derived `κ_W`.

No division, no order, no measured value.
-/

namespace QOU.Nuclear.PauliKineticSymmetryShape

variable {R : Type*} [CommRing R]

/-- Kinetic energy of `M` nucleons of one species on equally spaced two-fold levels of spacing `d`:
the `j`-th nucleon sits on level `j / 2` (natural division, the floor). -/
def occ (d : R) : ℕ → R
  | 0 => 0
  | M + 1 => occ d M + d * ((M / 2 : ℕ) : R)

theorem occ_even_odd (d : R) : ∀ a : ℕ,
    occ d (2 * a) = d * ((a : R) * ((a : R) - 1)) ∧ occ d (2 * a + 1) = d * ((a : R) * (a : R))
  | 0 => by simp [occ]
  | a + 1 => by
      obtain ⟨_, h1⟩ := occ_even_odd d a
      have e2 : occ d (2 * (a + 1)) = occ d (2 * a + 1) + d * (((2 * a + 1) / 2 : ℕ) : R) := by
        rw [show 2 * (a + 1) = (2 * a + 1) + 1 by ring]; rfl
      have q1 : (2 * a + 1) / 2 = a := by omega
      have he : occ d (2 * (a + 1)) = d * (((a + 1 : ℕ) : R) * (((a + 1 : ℕ) : R) - 1)) := by
        rw [e2, h1, q1]; push_cast; ring
      refine ⟨he, ?_⟩
      have e3 : occ d (2 * (a + 1) + 1) = occ d (2 * (a + 1)) + d * (((2 * (a + 1)) / 2 : ℕ) : R) := rfl
      have q2 : (2 * (a + 1)) / 2 = a + 1 := by omega
      rw [e3, he, q2]; push_cast; ring

theorem occ_even (d : R) (a : ℕ) : occ d (2 * a) = d * ((a : R) * ((a : R) - 1)) :=
  (occ_even_odd d a).1

theorem occ_odd (d : R) (a : ℕ) : occ d (2 * a + 1) = d * ((a : R) * (a : R)) :=
  (occ_even_odd d a).2

/-- `8 · occ M = d (2M² − 4M + 2[M odd])`, in one formula with the parity indicator `p ∈ {0, 1}`. -/
theorem occ_eight (d : R) (M : ℕ) :
    8 * occ d M = d * (2 * (M : R) ^ 2 - 4 * (M : R) + 2 * ((M % 2 : ℕ) : R)) := by
  obtain ⟨a, rfl | rfl⟩ := Nat.even_or_odd' M
  · rw [occ_even]
    have : (2 * a) % 2 = 0 := by omega
    rw [this]; push_cast; ring
  · rw [occ_odd]
    have : (2 * a + 1) % 2 = 1 := by omega
    rw [this]; push_cast; ring

/-- **Pauli filling of neutrons and protons.**
`8 (occ N + occ Z) = d ((N+Z)² + (N−Z)² − 4(N+Z) + 2[N odd] + 2[Z odd])`. -/
theorem pauli_kinetic_shape (d : R) (N Z : ℕ) :
    8 * (occ d N + occ d Z)
      = d * (((N : R) + Z) ^ 2 + ((N : R) - Z) ^ 2 - 4 * ((N : R) + Z)
          + 2 * ((N % 2 : ℕ) : R) + 2 * ((Z % 2 : ℕ) : R)) := by
  rw [mul_add, occ_eight, occ_eight]; ring

/-- **No term linear in `D`.**  Two nuclides with the same `A` and the same parities of `N` and `Z`
differ in `8 ×` kinetic energy by exactly `d (D₁² − D₂²)`: the shape is `D²`, not `D(D+4)`. -/
theorem pauli_no_linear_term (d : R) (N₁ Z₁ N₂ Z₂ : ℕ) (hA : N₁ + Z₁ = N₂ + Z₂)
    (hN : N₁ % 2 = N₂ % 2) (hZ : Z₁ % 2 = Z₂ % 2) :
    8 * (occ d N₁ + occ d Z₁) - 8 * (occ d N₂ + occ d Z₂)
      = d * (((N₁ : R) - Z₁) ^ 2 - ((N₂ : R) - Z₂) ^ 2) := by
  rw [pauli_kinetic_shape, pauli_kinetic_shape, hN, hZ]
  have hA' : (N₁ : R) + Z₁ = N₂ + Z₂ := by rw [← Nat.cast_add, ← Nat.cast_add, hA]
  rw [hA']; ring

end QOU.Nuclear.PauliKineticSymmetryShape
