/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# One thermal mode from the photon's two polarisation lines

Premise B of the two-loop audit of 2026-12-23 asks for one Bose mode. The paper's photon has two
polarisation lines: the eigenlines of its action on the two-dimensional block
(`QOU.StandardModel.PhotonPolarization.eigenlines`). This file counts the thermal modes that a Gibbs
density built from the photon gives on that block. Work in the basis of the two lines, so that an
operator `x` on the block has four entries `x₁₁, x₁₂, x₂₁, x₂₂` in a domain `R` (no matrix type is
used: each product is written out entrywise). With `D = diag(a, b)`, the products are
`(D x)ᵢⱼ = dᵢ xᵢⱼ` and `(x D)ᵢⱼ = xᵢⱼ dⱼ`, so `D x = λ x D` is the four equations `dᵢ xᵢⱼ = λ xᵢⱼ dⱼ`.

1. `commute_diagonal_iff`: if the two lines have different eigenvalues `l₁ ≠ l₂`, an operator commutes
   with the photon exactly when it is diagonal in this basis. So a Gibbs density that is a function of
   the photon is `D = diag(a, b)`.
2. `modular_eigen_iff`: if `b = λ a` with `a ≠ 0`, `λ ≠ 0` and `λ² ≠ 1`, an operator `x` satisfies the
   modular relation `D x = λ x D` exactly when `x = c E₂₁`. The eigenspace has rank one: one mode, the
   winding from the first line to the second (`QOU.Core.ModularSlotWeight` has `λ = q⁻²` from the
   Markov condition).
3. `modular_eigen_inv_iff`: the eigenvalue `λ⁻¹`, written as `λ D x = x D`, gives `x = c E₁₂`, the
   adjoint of that winding: the same oscillator, not a second one.
4. `modular_eigen_one_iff`: the eigenvalue `1` gives the diagonal operators, the density's own
   occupation numbers, which carry no winding.

So two lines give one oscillator. The count is that of positive roots of `sl₂`; no plane, no time
direction and no gauge condition enters.

5. `scalar_density_no_winding`: the Markov trace of `H₃(q)` is a multiple of the matrix trace on each
   block (Jones 1987), so its density on the photon's block is a scalar, and then no operator on the
   block has modular eigenvalue `λ ≠ 1`. The `q⁻²` weight of `QOU.Core.ModularSlotWeight` lives on the
   weight lines of the fundamental `U_q(sl₂)` module, the Schur–Weyl partner of the block, on which the
   photon element does not act.

What stays a premise, and is a definition rather than something provable from the Markov trace:
that the two-loop line *is* the modular winding between the photon's two
polarisation lines, with a Gibbs density that is a function of the photon. This file does not give
the momentum dependence `E = |p|` over a plane (premise C). No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Core.PhotonPolarisationModularMode

variable {R : Type*} [CommRing R] [IsDomain R]

/-- **Commuting with the photon means diagonal.** With distinct eigenvalues `l₁ ≠ l₂` on the two
lines, `x` commutes with `diag(l₁, l₂)` (the four equations `lᵢ xᵢⱼ = xᵢⱼ lⱼ`) exactly when its
off-diagonal entries vanish. -/
theorem commute_diagonal_iff {l₁ l₂ : R} (hl : l₁ ≠ l₂) (x₁₂ x₂₁ : R) :
    (l₁ * x₁₂ = x₁₂ * l₂ ∧ l₂ * x₂₁ = x₂₁ * l₁) ↔ x₁₂ = 0 ∧ x₂₁ = 0 := by
  have hs : l₁ - l₂ ≠ 0 := sub_ne_zero.mpr hl
  constructor
  · rintro ⟨h2, h3⟩
    refine ⟨?_, ?_⟩
    · have : (l₁ - l₂) * x₁₂ = 0 := by linear_combination h2
      exact (mul_eq_zero.mp this).resolve_left hs
    · have : (l₁ - l₂) * x₂₁ = 0 := by linear_combination -h3
      exact (mul_eq_zero.mp this).resolve_left hs
  · rintro ⟨rfl, rfl⟩
    exact ⟨by ring, by ring⟩

/-- The modular relation `D x = λ x D` for `D = diag(a, λ a)`, entry by entry. -/
def ModularEigen (a l x₁₁ x₁₂ x₂₁ x₂₂ : R) : Prop :=
  a * x₁₁ = l * (x₁₁ * a) ∧ a * x₁₂ = l * (x₁₂ * (l * a)) ∧
    (l * a) * x₂₁ = l * (x₂₁ * a) ∧ (l * a) * x₂₂ = l * (x₂₂ * (l * a))

/-- The relation for the inverse eigenvalue, `λ D x = x D`, entry by entry. -/
def ModularEigenInv (a l x₁₁ x₁₂ x₂₁ x₂₂ : R) : Prop :=
  l * (a * x₁₁) = x₁₁ * a ∧ l * (a * x₁₂) = x₁₂ * (l * a) ∧
    l * ((l * a) * x₂₁) = x₂₁ * a ∧ l * ((l * a) * x₂₂) = x₂₂ * (l * a)

omit [IsDomain R] in
private theorem one_sub_ne {l : R} (hl2 : l ^ 2 ≠ 1) : (1 : R) - l ≠ 0 := by
  intro h; apply hl2; have : l = 1 := by linear_combination -h
  rw [this]; ring

/-- **One mode.** With `b = λ a`, `a ≠ 0`, `λ ≠ 0` and `λ² ≠ 1`, the solutions of `D x = λ x D` are
exactly the multiples of the winding `E₂₁`: only `x₂₁` is free. -/
theorem modular_eigen_iff {a l : R} (ha : a ≠ 0) (hl : l ≠ 0) (hl2 : l ^ 2 ≠ 1)
    (x₁₁ x₁₂ x₂₁ x₂₂ : R) :
    ModularEigen a l x₁₁ x₁₂ x₂₁ x₂₂ ↔ x₁₁ = 0 ∧ x₁₂ = 0 ∧ x₂₂ = 0 := by
  have h1 := one_sub_ne hl2
  have h2 : (1 : R) - l ^ 2 ≠ 0 := sub_ne_zero.mpr (Ne.symm hl2)
  constructor
  · rintro ⟨e1, e2, -, e4⟩
    refine ⟨?_, ?_, ?_⟩
    · have : ((1 - l) * a) * x₁₁ = 0 := by linear_combination e1
      exact (mul_eq_zero.mp this).resolve_left (mul_ne_zero h1 ha)
    · have : ((1 - l ^ 2) * a) * x₁₂ = 0 := by linear_combination e2
      exact (mul_eq_zero.mp this).resolve_left (mul_ne_zero h2 ha)
    · have : ((1 - l) * l * a) * x₂₂ = 0 := by linear_combination e4
      exact (mul_eq_zero.mp this).resolve_left (mul_ne_zero (mul_ne_zero h1 hl) ha)
  · rintro ⟨rfl, rfl, rfl⟩
    exact ⟨by ring, by ring, by ring, by ring⟩

/-- **The adjoint winding.** The solutions of `λ D x = x D` are exactly the multiples of `E₁₂`:
only `x₁₂` is free. -/
theorem modular_eigen_inv_iff {a l : R} (ha : a ≠ 0) (hl : l ≠ 0) (hl2 : l ^ 2 ≠ 1)
    (x₁₁ x₁₂ x₂₁ x₂₂ : R) :
    ModularEigenInv a l x₁₁ x₁₂ x₂₁ x₂₂ ↔ x₁₁ = 0 ∧ x₂₁ = 0 ∧ x₂₂ = 0 := by
  have h1 := one_sub_ne hl2
  have h2 : (1 : R) - l ^ 2 ≠ 0 := sub_ne_zero.mpr (Ne.symm hl2)
  constructor
  · rintro ⟨e1, -, e3, e4⟩
    refine ⟨?_, ?_, ?_⟩
    · have : ((1 - l) * a) * x₁₁ = 0 := by linear_combination -e1
      exact (mul_eq_zero.mp this).resolve_left (mul_ne_zero h1 ha)
    · have : ((1 - l ^ 2) * a) * x₂₁ = 0 := by linear_combination -e3
      exact (mul_eq_zero.mp this).resolve_left (mul_ne_zero h2 ha)
    · have : ((1 - l) * l * a) * x₂₂ = 0 := by linear_combination -e4
      exact (mul_eq_zero.mp this).resolve_left (mul_ne_zero (mul_ne_zero h1 hl) ha)
  · rintro ⟨rfl, rfl, rfl⟩
    exact ⟨by ring, by ring, by ring, by ring⟩

/-- **No winding at eigenvalue one.** The operators that commute with the density are the diagonal
ones: the occupation numbers of the two lines. -/
theorem modular_eigen_one_iff {a l : R} (ha : a ≠ 0) (hl : l ^ 2 ≠ 1) (x₁₂ x₂₁ : R) :
    (a * x₁₂ = x₁₂ * (l * a) ∧ (l * a) * x₂₁ = x₂₁ * a) ↔ x₁₂ = 0 ∧ x₂₁ = 0 := by
  apply commute_diagonal_iff
  intro h
  have : (1 - l) * a = 0 := by linear_combination h
  exact one_sub_ne hl ((mul_eq_zero.mp this).resolve_right ha)

/-- **A scalar density has no winding.** If the density is `c · 1` on the block (as the Markov trace
of `H₃(q)` is on each of its blocks, Jones 1987), the relation `c x = λ x c` with `c ≠ 0` and
`λ ≠ 1` holds only for `x = 0`, entry by entry. So under the Markov trace the winding between the
photon's two lines has modular eigenvalue `1`, not `λ`. -/
theorem scalar_density_no_winding {c l : R} (hc : c ≠ 0) (hl : l ≠ 1) {x : R}
    (h : c * x = l * (x * c)) : x = 0 := by
  have hs : (1 - l) * c ≠ 0 := mul_ne_zero (sub_ne_zero.mpr (Ne.symm hl)) hc
  have : ((1 - l) * c) * x = 0 := by linear_combination h
  exact (mul_eq_zero.mp this).resolve_left hs

end QOU.Core.PhotonPolarisationModularMode
