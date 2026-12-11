import Mathlib.Tactic

/-!
# `prop:ramified-disc-fusion`: the `S₃` action on the Lagrange resolvents

Over any commutative ring `R` with an element `ζ` satisfying `ζ² + ζ + 1 = 0` (a primitive cube
root of unity), the (unnormalised) Lagrange resolvents of three amplitudes `c : Fin 3 → R` are
`w k = c 0 + ζ^k c 1 + ζ^(2k) c 2`. The normalisation `1/√3` of the narrative is a common scalar
and commutes with everything below.

* The cyclic generator `c_j ↦ c_{j+1}` multiplies `w k` by `ζ^(-k) = ζ^(2k)`.
* The transposition fixing sector `0` (`c_1 ↔ c_2`) fixes `w 0` and exchanges `w 1`, `w 2`.
* The other two transpositions fix `w 0` and exchange `w 1`, `w 2` up to phases (powers of `ζ`).
-/

namespace QOU.BringsSurface.RamifiedDiscFusion

variable {R : Type*} [CommRing R]

/-- The unnormalised Lagrange resolvent `w_k = Σ_j ζ^{kj} c_j`. -/
def w (ζ : R) (c : Fin 3 → R) (k : ℕ) : R := c 0 + ζ ^ k * c 1 + ζ ^ (2 * k) * c 2

/-- The cyclic shift `(c₀, c₁, c₂) ↦ (c₁, c₂, c₀)`. -/
def cyc (c : Fin 3 → R) : Fin 3 → R := ![c 1, c 2, c 0]

/-- The transposition fixing sector `0`. -/
def t0 (c : Fin 3 → R) : Fin 3 → R := ![c 0, c 2, c 1]
/-- The transposition fixing sector `1`. -/
def t1 (c : Fin 3 → R) : Fin 3 → R := ![c 2, c 1, c 0]
/-- The transposition fixing sector `2`. -/
def t2 (c : Fin 3 → R) : Fin 3 → R := ![c 1, c 0, c 2]

/-- **`prop:ramified-disc-fusion`, as stated.** -/
theorem ramified_disc_fusion_statement (ζ : R) (hζ : ζ ^ 2 + ζ + 1 = 0) (c : Fin 3 → R) :
    ζ ^ 3 = 1 ∧
    (w ζ (cyc c) 0 = w ζ c 0 ∧ w ζ (cyc c) 1 = ζ ^ 2 * w ζ c 1 ∧
      w ζ (cyc c) 2 = ζ * w ζ c 2) ∧
    (w ζ (t0 c) 0 = w ζ c 0 ∧ w ζ (t0 c) 1 = w ζ c 2 ∧ w ζ (t0 c) 2 = w ζ c 1) ∧
    (w ζ (t1 c) 0 = w ζ c 0 ∧ w ζ (t1 c) 1 = ζ ^ 2 * w ζ c 2 ∧ w ζ (t1 c) 2 = ζ * w ζ c 1) ∧
    (w ζ (t2 c) 0 = w ζ c 0 ∧ w ζ (t2 c) 1 = ζ * w ζ c 2 ∧ w ζ (t2 c) 2 = ζ ^ 2 * w ζ c 1) := by
  have h3 : ζ ^ 3 = 1 := by linear_combination (ζ - 1) * hζ
  have h4 : ζ ^ 4 = ζ := by linear_combination ζ * h3
  have h5 : ζ ^ 5 = ζ ^ 2 := by linear_combination ζ ^ 2 * h3
  have h6 : ζ ^ 6 = 1 := by linear_combination (ζ ^ 3 + 1) * h3
  refine ⟨h3, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;>
    simp only [w, cyc, t0, t1, t2, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons] <;>
    ring_nf <;> simp only [h3, h4, h5, h6] <;> ring
end QOU.BringsSurface.RamifiedDiscFusion
