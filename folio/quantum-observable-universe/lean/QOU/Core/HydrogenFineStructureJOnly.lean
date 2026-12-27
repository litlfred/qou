/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Hydrogen fine structure depends on `j` only, and the `n = 2` splitting is `α² R / 16` (`qou-zf1b`, O1)

Route: `docs/audits/2026-12-25-fine-structure-route-zf1b.md` (fixed before this file). In units of
`Eₙ²/(2mc²) = R α²/(4n⁴)`, the order-`α⁴` shift of a hydrogen level is the sum of three Pauli terms
(the relativistic and spin–orbit brackets are derived in `QOU.Core.HydrogenRadialMoments` from Kramers and
Hellmann–Feynman; the Darwin bracket and the Pauli reduction itself are inputs, Bethe–Salpeter §§16–17):

* relativistic kinetic `3 - 4n/(l + 1/2)`;
* spin–orbit `2n/((l + 1/2)(l + 1))` for `j = l + 1/2`, and `-2n/(l (l + 1/2))` for `j = l - 1/2`;
* Darwin `4n`, for `l = 0` only.

This file proves, over any commutative ring and with every denominator cleared (`h = 2l + 1` stands for `2(l + 1/2)`):

1. `fs_j_plus`, `fs_j_minus`, `fs_s_wave`: in each case the sum equals `3 - 4n/(j + 1/2)`, a function of `j` alone
   (the Dirac accidental degeneracy, e.g. `2S₁/₂ = 2P₁/₂` at this order);
2. `fs_bracket_n2`: at `n = 2` the brackets are `-1` (`j = 3/2`) and `-5` (`j = 1/2`);
3. `fs_splitting_n2`: hence `64 Δ = 4 R α²` for `Δ = E(2P₃/₂) - E(2P₁/₂)`, i.e. `Δ/R = α²/16` where `4` cancels.

No measured value enters. Spin `1/2` (`j = l ± 1/2`) is an input.

Relation to main: `QOU.StandardModel.HydrogenFineStructureLambShiftAnd21cmHyperfineBridge` takes the `n = 2`
fine-structure value (`hFS` in `dirac_2p_fine_structure_rydberg_bridge`) and the equal `2S₁/₂`, `2P₁/₂` brackets
(`hS`, `hP` in `dirac_exact_2s_2p_half_degeneracy`) as hypotheses. This file derives both from the three Pauli terms.
-/

namespace QOU.Core.HydrogenFineStructureJOnly

variable {R : Type*} [CommRing R]

/-- `j = l + 1/2`: `(3 - 8n/h + 4n/(h(l+1)))` cleared by `h (l+1)` equals `h (3(l+1) - 4n)`, i.e. `3 - 4n/(j+1/2)`. -/
theorem fs_j_plus {n l h : R} (hh : h = 2 * l + 1) :
    3 * h * (l + 1) - 8 * n * (l + 1) + 4 * n = h * (3 * (l + 1) - 4 * n) := by
  subst hh; ring

/-- `j = l - 1/2`: `(3 - 8n/h - 4n/(h l))` cleared by `h l` equals `h (3 l - 4n)`, i.e. `3 - 4n/(j+1/2)`. -/
theorem fs_j_minus {n l h : R} (hh : h = 2 * l + 1) :
    3 * h * l - 8 * n * l - 4 * n = h * (3 * l - 4 * n) := by
  subst hh; ring

/-- `l = 0`, `j = 1/2`: relativistic `3 - 8n` plus Darwin `4n` is `3 - 4n = 3 - 4n/(j + 1/2)`. -/
theorem fs_s_wave (n : R) : (3 - 8 * n) + 4 * n = 3 - 4 * n * 1 := by ring

/-- The `j`-only bracket `B(n, j) = 3 - 4n/(j+1/2)`, cleared: `(j + 1/2) B = 3 (j + 1/2) - 4n`. At `n = 2`:
`j = 3/2` (so `j + 1/2 = 2`) gives `B = -1`, and `j = 1/2` (`j + 1/2 = 1`) gives `B = -5`. -/
theorem fs_bracket_n2 {B₃ B₁ : R} (h₃ : 2 * B₃ = 3 * 2 - 4 * 2) (h₁ : 1 * B₁ = 3 * 1 - 4 * 2)
    (h2 : IsUnit (2 : R)) : B₃ = -1 ∧ B₁ = -5 := by
  refine ⟨?_, by linear_combination h₁⟩
  obtain ⟨u, hu⟩ := h2
  have : (u : R) * (B₃ + 1) = 0 := by rw [hu]; linear_combination h₃
  have hz := congrArg (fun x => ((u⁻¹ : Rˣ) : R) * x) this
  simp only [mul_zero, ← mul_assoc, ← Units.val_mul, inv_mul_cancel, Units.val_one, one_mul] at hz
  linear_combination hz

/-- The `n = 2` splitting: with `4n⁴ E = R α² B` at `n = 2` (so `64 E = R α² B`), `B₃ = -1`, `B₁ = -5`, the splitting
`Δ = E₃ - E₁` satisfies `64 Δ = 4 R α²`, i.e. `Δ / R = α²/16` where `4` cancels. -/
theorem fs_splitting_n2 {Rinf α E₃ E₁ : R}
    (h₃ : 64 * E₃ = Rinf * α ^ 2 * (-1)) (h₁ : 64 * E₁ = Rinf * α ^ 2 * (-5)) :
    64 * (E₃ - E₁) = 4 * (Rinf * α ^ 2) := by
  linear_combination h₃ - h₁

end QOU.Core.HydrogenFineStructureJOnly
