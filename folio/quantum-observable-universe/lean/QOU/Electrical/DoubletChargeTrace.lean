import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Which doublet carries Landauer's factor two (owner review, 2026-12-13, gap B)

Landauer's two-terminal conductance counts each transverse channel with the charge-weighted
multiplicity `tr(Q²)` of its internal label space. For a two-dimensional label space with an
`sl₂` action (raising `E`, lowering `F`), this file shows:

* `charge_scalar_of_commute`: if the charge operator `Q = (q₀₀ q₀₁; q₁₀ q₁₁)` commutes with
  `E` and `F`, it is a scalar `c`, and `tr(Q²) = 2 c²` — the factor two of a spin doublet,
  whose components carry equal charge.
* `weak_charge_trace`: for the weak-isospin doublet `Q = T₃ + Y`, written doubled so no fraction
  appears (`2Q = diag(1 + y, -1 + y)` with `y = 2Y`), `4 tr(Q²) = 2 + 2 y²`. At the lepton
  value `y = -1` this is `4`, i.e. `tr(Q²) = 1`, not `2`.
* `weak_not_commute`: that `Q` fails to commute with `E` (the `(0,1)` entry of `[2Q, E]` is `2`).

Entries are written out (no matrix type). No physical constant enters; which doublet a
conduction electron's label space is, and the charge on a strand, are inputs.
-/

namespace MathlibExt.Electrical.DoubletCharge

variable {R : Type*} [CommRing R]

/-- `Q` commutes with `E = (0 1; 0 0)` and `F = (0 0; 1 0)` iff the two products agree entrywise.
Written out: `QE = (0 q₀₀; 0 q₁₀)`, `EQ = (q₁₀ q₁₁; 0 0)`, `QF = (q₀₁ 0; q₁₁ 0)`,
`FQ = (0 0; q₀₀ q₀₁)`. -/
def CommutesSl2 (q₀₀ q₀₁ q₁₀ q₁₁ : R) : Prop :=
  (0 = q₁₀ ∧ q₀₀ = q₁₁ ∧ q₁₀ = 0) ∧ (q₀₁ = 0 ∧ q₁₁ = q₀₀ ∧ 0 = q₀₁)

/-- A charge operator commuting with the `sl₂` action is a scalar, and its charge-weighted
multiplicity `tr(Q²) = q₀₀² + 2 q₀₁ q₁₀ + q₁₁²` is `2 c²`. -/
theorem charge_scalar_of_commute {q₀₀ q₀₁ q₁₀ q₁₁ : R} (h : CommutesSl2 q₀₀ q₀₁ q₁₀ q₁₁) :
    q₀₁ = 0 ∧ q₁₀ = 0 ∧ q₁₁ = q₀₀ ∧
      q₀₀ * q₀₀ + 2 * (q₀₁ * q₁₀) + q₁₁ * q₁₁ = 2 * (q₀₀ * q₀₀) := by
  obtain ⟨⟨_, h2, h3⟩, ⟨h4, _, _⟩⟩ := h
  refine ⟨h4, h3, h2.symm, ?_⟩
  rw [h4, h3, ← h2]; ring

/-- Conversely every scalar commutes with `E` and `F`. -/
theorem commute_of_scalar (c : R) : CommutesSl2 c 0 0 c :=
  ⟨⟨rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl⟩⟩

/-- Weak-isospin doublet, doubled: `2Q = diag(1 + y, -1 + y)`. Then `4 tr(Q²) = 2 + 2 y²`. -/
theorem weak_charge_trace (y : R) :
    (1 + y) * (1 + y) + (-1 + y) * (-1 + y) = 2 + 2 * (y * y) := by ring

/-- At the lepton hypercharge `y = 2Y = -1`, `4 tr(Q²) = 4`, so `tr(Q²) = 1`: half the spin
doublet's value `2` at unit charge. -/
theorem weak_charge_trace_lepton :
    (1 + (-1 : R)) * (1 + (-1)) + (-1 + (-1 : R)) * (-1 + (-1)) = 4 * 1 := by ring

/-- The doubled weak charge `2Q = diag(1 + y, -1 + y)` commutes with `E` only if `2 = 0`. -/
theorem weak_not_commute (y : R) (h : CommutesSl2 (1 + y) 0 0 (-1 + y)) : (2 : R) = 0 := by
  obtain ⟨⟨_, h2, _⟩, _⟩ := h
  linear_combination h2

end MathlibExt.Electrical.DoubletCharge
