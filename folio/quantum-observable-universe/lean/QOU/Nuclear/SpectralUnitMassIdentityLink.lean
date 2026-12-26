/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.SpectralMeasureUnit
import QOU.MassTheory.MTower.ChebyshevStates
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith

/-!
# QOU.Nuclear.SpectralUnitMassIdentityLink — the mass identity and the mode-2 unit

Preregistration `computations/probes/spectral_unit_i0/PREREGISTRATION-mass-identity-link.md`
(tests M1–M4); audit `docs/audits/2026-12-22-spectral-unit-mass-identity-link.md`.

* **M1.** The regular trace of left multiplication by `a` on the block `End(R^k)` is
  `k·tr(a)` (`regTrace_eq`), so the unit of the block has regular trace `k²`
  (`regTrace_unitBlock`), so the truncated pole `S₂(x, N) = Σ k² x^{k−1}` is the generating
  function of the regular-trace masses of the Peter–Weyl blocks `End(V(k−1))`
  (`casimirGeneratingTrunc_eq_blockMasses`). With a Chebyshev state `δ` the block mass is
  `[k]_δ²` (`stateSpectralSum`); the classical state `δ = 2` gives back `S₂`
  (`stateSpectralSum_classical`).
* **M3.** The Dirac weight of `X²Y` equals the identity-channel weight `q⁻³` of the mirror
  electron word only at `q = 2` (`modeTwo_eq_mirror_electron_iff`), and never equals the
  electron's `q³` for `q > 1` in an ordered ring (`modeTwo_ne_electron`).
* **M4.** The unit `c = q³·c_q`, `c_q(q − 1) = 1`, satisfies the premise `c(q − 1) = q³`
  and is the only one when `q − 1` is a unit (`unit_eq_q_cube_mul_speed`).

Ring-first: `q⁻¹` is a hypothesis `q·ρ = 1`. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.SpectralUnitMassIdentityLink

open QOU.MassTheory.MTower.SpectralLoopCurrent QOU.Nuclear.LinearSpectralMeasureReduction
open QOU.MTower.SuqStates

section M1

variable {R : Type*} [CommRing R] {k : ℕ}

/-- The product of two `k × k` blocks, written out over `R`. -/
def blockMul (a b : Fin k → Fin k → R) (i j : Fin k) : R := ∑ l, a i l * b l j

/-- The elementary block `e_{ij}`. -/
def elemBlock (i j : Fin k) : Fin k → Fin k → R := fun r s => if r = i ∧ s = j then 1 else 0

/-- The unit of the block. -/
def unitBlock : Fin k → Fin k → R := fun i j => if i = j then 1 else 0

/-- The regular trace of left multiplication by `a` on the block, in the basis `e_{ij}`. -/
def regTrace (a : Fin k → Fin k → R) : R := ∑ i, ∑ j, blockMul a (elemBlock i j) i j

/-- **Regular trace of a block.** `tr_reg(L_a) = k·tr(a)` on `End(R^k)`. -/
theorem regTrace_eq (a : Fin k → Fin k → R) : regTrace a = (k : R) * ∑ i, a i i := by
  have h : ∀ i j : Fin k, blockMul a (elemBlock i j) i j = a i i := by
    intro i j
    simp [blockMul, elemBlock]
  simp only [regTrace, h, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
    Finset.mul_sum]

/-- **Block mass.** The regular trace of the unit of `End(R^k)` is `k²`. -/
theorem regTrace_unitBlock : regTrace (unitBlock (R := R) (k := k)) = (k : R) ^ 2 := by
  rw [regTrace_eq]
  simp [unitBlock, sq]

/-- **The pole counts block masses.** `S₂(x, N) = Σ_{k=1}^N x^{k−1}·tr_reg(1_{End(R^k)})`. -/
theorem casimirGeneratingTrunc_eq_blockMasses (x : R) (N : ℕ) :
    casimirGeneratingTrunc x N =
      ∑ k ∈ Finset.Icc 1 N, regTrace (unitBlock (R := R) (k := k)) * x ^ (k - 1) := by
  unfold casimirGeneratingTrunc
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [regTrace_unitBlock]

end M1

section States

variable {R : Type*} [CommRing R]

/-- The spectral sum weighted by the block masses `[k]_δ²` of a Chebyshev state `δ`. -/
def stateSpectralSum (δ x : R) (N : ℕ) : R :=
  ∑ k ∈ Finset.Icc 1 N, (qi δ k) ^ 2 * x ^ (k - 1)

/-- **Classical state.** At `δ = 2` (the fibre-functor dimension) the state-weighted sum is the
pole `S₂`. -/
theorem stateSpectralSum_classical (x : R) (N : ℕ) :
    stateSpectralSum (2 : R) x N = casimirGeneratingTrunc x N := by
  unfold stateSpectralSum casimirGeneratingTrunc
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [classical_dim]

end States

section M3

variable {R : Type*} [CommRing R]

/-- **Length coincidence, mirror electron.** With `q·ρ = 1`, the Dirac weight of `X²Y` equals
the mirror electron's identity-channel weight `ρ³` iff `q = 2`. -/
theorem modeTwo_eq_mirror_electron_iff {q ρ : R} (hqρ : q * ρ = 1) :
    diracModeWeight ρ 2 = ρ ^ 3 ↔ q = 2 := by
  unfold diracModeWeight
  constructor
  · intro h
    linear_combination q ^ 3 * h + (-q * (q * ρ + 1) + 2 * (q ^ 2 * ρ ^ 2 + q * ρ + 1)) * hqρ
  · intro h
    subst h
    linear_combination (-(ρ ^ 2)) * hqρ

end M3

section M3Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Length coincidence, electron.** In an ordered commutative ring, for `q > 1` and `q·ρ = 1`, the Dirac
weight of `X²Y` is never the electron's identity-channel weight `q³`: equality would force
`q − 1 = q⁶`. -/
theorem modeTwo_ne_electron {q ρ : K} (hq : 1 < q) (hqρ : q * ρ = 1) :
    diracModeWeight ρ 2 ≠ q ^ 3 := by
  unfold diracModeWeight
  intro h
  have key : q - 1 = q ^ 6 := by
    linear_combination q ^ 3 * h + (-q * (q * ρ + 1) + (q ^ 2 * ρ ^ 2 + q * ρ + 1)) * hqρ
  have : q ≤ q ^ 6 := le_self_pow₀ hq.le (by norm_num)
  linarith

end M3Ordered

section M4

variable {R : Type*} [CommRing R]

/-- **The unit through the causal speed.** If `c_q(q − 1) = 1` then `c = q³·c_q` satisfies the
mode-2 premise `c(q − 1) = q³`; it is the only such `c`. -/
theorem unit_eq_q_cube_mul_speed {q cq c : R} (hcq : cq * (q - 1) = 1) :
    c * (q - 1) = q ^ 3 ↔ c = q ^ 3 * cq := by
  constructor
  · intro h
    linear_combination cq * h - c * hcq
  · intro h
    subst h
    linear_combination q ^ 3 * hcq

end M4

end QOU.Nuclear.SpectralUnitMassIdentityLink
