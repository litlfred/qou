import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-!
# QOU.Molecular.symmetric_block_domain_weight — trivial-rep domain weight = q^(word length)

On the **symmetric (trivial) representation** of the braid monoid — the
1-dimensional Wedderburn block that a molecule's `C_{nv}` assembly projector
selects (the `S_n`-symmetric channel, `rem:h2o-c2v-from-projector`) — every
generator acts as the scalar `q`. Hence an electron domain represented by a
braid word `w` of length `ℓ` has VSEPR weight `q^ℓ`.

The canonical lone pair is `e⁻ = σ₀σ₁σ₀` (length 3) and the `σ`-bond is length
1, so the lone/bond weight ratio is `q³ / q = q²` — a ratio of Hecke
eigenvalues, derived (no fit) and independent of the repulsion kernel. The
comparison of the weighted VSEPR angles with the second-row hydrides is a
computation (`molecular_angle_symmetric_block_general.py`), not part of this file.

## References
- [leitner2026] Ch. 12, Proposition: symmetric-block domain weight
-/

namespace QOU.Molecular

variable {R : Type*} [CommMonoid R] {ι : Type*}

/-- **Symmetric-block domain weight.** On the trivial representation (every
generator `↦ q`), a domain given by a braid word `w` has weight `q ^ w.length`:
the product of the per-generator scalars `q` over the word. Proved by induction
on `w` (bedrock `List.prod_cons` / `pow_succ`). -/
theorem symmetric_block_domain_weight (q : R) (w : List ι) :
    (w.map (fun _ => q)).prod = q ^ w.length := by
  induction w with
  | nil => simp
  | cons _ xs ih => simp [pow_succ, mul_comm]

/-- **Lone/bond ratio `= q²`.** The lone pair `e⁻ = σ₀σ₁σ₀` (length 3) has
weight `q³`, the `σ`-bond (length 1) has weight `q`, so the lone-pair weight is
`q²` times the bond weight: `q³ = q² · q`. -/
theorem lone_bond_ratio_q_squared (q : R) : q ^ 3 = q ^ 2 * q := by
  rw [pow_succ]

/-- **Bond-order weight.** A bond of order `k` — a length-`k` braid word
`σ^k` — has weight `q^k` on the symmetric block (single `q`, double `q²`,
triple `q³`). Specialises `symmetric_block_domain_weight` to a constant word,
giving the general crystal/lattice domain-weight law. -/
theorem bond_order_weight (q : R) (gen : ι) (k : ℕ) :
    ((List.replicate k gen).map (fun _ => q)).prod = q ^ k := by
  rw [symmetric_block_domain_weight, List.length_replicate]

/-- **Double bond `= q²`.** A double bond (order 2) weighs `q²` — numerically
the lone/bond ratio — so on the symmetric block bond order increments the
weight by one factor of `q`. -/
theorem double_bond_weight_eq_q_sq (q : R) (gen : ι) :
    ((List.replicate 2 gen).map (fun _ => q)).prod = q ^ 2 :=
  bond_order_weight q gen 2

/-- **The scalar map is a Hecke representation.** Sending every generator `σᵢ` to the
same unit `q` respects the defining relations of `H_N(q)`: the quadratic relation
`σᵢ² = (q − q⁻¹)σᵢ + 1`, the braid relation `σᵢσᵢ₊₁σᵢ = σᵢ₊₁σᵢσᵢ₊₁` and far
commutation `σᵢσⱼ = σⱼσᵢ`. So the trivial block is a one-dimensional `H_N(q)`-module
and `q ^ ℓ` is the eigenvalue of a positive word of length `ℓ` on it. -/
theorem symmetric_block_hecke_relations {R : Type*} [CommRing R] (q : Rˣ) :
    ((q : R) * q = ((q : R) - ((q⁻¹ : Rˣ) : R)) * q + 1)
      ∧ ((q : R) * q * q = (q : R) * q * q)
      ∧ ((q : R) * q = (q : R) * q) := by
  refine ⟨?_, rfl, rfl⟩
  have h : ((q⁻¹ : Rˣ) : R) * q = 1 := by simp
  linear_combination h

/-- **`prop:symmetric-block-domain-weight`, bundled.** For a unit `q` of a commutative ring:
the scalar map `σᵢ ↦ q` respects the Hecke relations, a positive word of length `ℓ` acts
by `q ^ ℓ`, and the lone-pair weight `q³` is `q²` times the bond weight `q`. -/
theorem symmetric_block_domain_weight_hecke {R : Type*} [CommRing R] (q : Rˣ) :
    (((q : R) * q = ((q : R) - ((q⁻¹ : Rˣ) : R)) * q + 1)
        ∧ ((q : R) * q * q = (q : R) * q * q)
        ∧ ((q : R) * q = (q : R) * q))
      ∧ (∀ {ι : Type} (w : List ι), (w.map (fun _ => (q : R))).prod = (q : R) ^ w.length)
      ∧ (q : R) ^ 3 = (q : R) ^ 2 * q :=
  ⟨symmetric_block_hecke_relations q, fun w => symmetric_block_domain_weight _ w,
    lone_bond_ratio_q_squared _⟩

end QOU.Molecular
