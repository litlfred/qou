import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring

/-!
# Backing for `prop:alpha-basis-knot-delta-q`

For the two-strand torus knot `T_{2,k}` the top-channel decoration is
`δ^top_q(T_{2,k}) = q^w − q^{−w}` with writhe `w = (m − 1)·p = k` (braid `σ₁^k ∈ B₂`),
and `δ^top_q(T_{2,k}) = h·[k]_q` with `h = q − q⁻¹` and the quantum integer given as
the **sum** `[k]_q = Σ_{j<k} q^{k−1−2j}` — not as a quotient, so the identity is the
telescoping fact of the narrative proof and not a definitional unfolding.

Ground ring: any `CommRing R` with `q` a unit (`ℤ[q^{±1}]` is the intended instance).
No division and no field appear. Parity of `k` plays no role.
-/

-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/alpha-basis-knot-delta-q.md

namespace QOU.MassTheory.Backing.AlphaBasisKnotDeltaQ

open Finset

variable {R : Type*} [CommRing R]

/-- Writhe of the torus braid `(σ₁ ⋯ σ_{m−1})^p ∈ B_m`: `(m − 1)·p` positive crossings. -/
def writhe (m p : ℕ) : ℕ := (m - 1) * p

/-- Top-channel decoration `δ^top_q(T_{m,p}) = q^w − q^{−w}`, `w = (m − 1)p`. -/
def deltaTop (q : Rˣ) (m p : ℕ) : R :=
  (q : R) ^ writhe m p - ((q⁻¹ : Rˣ) : R) ^ writhe m p

/-- Balanced quantum integer as a sum of Laurent monomials,
`[k]_q = Σ_{j<k} q^{k−1−2j}`, each monomial a `ℤ`-power of the unit `q`. -/
def qInt (q : Rˣ) (k : ℕ) : R :=
  ∑ j ∈ range k, ((q ^ ((k : ℤ) - 1 - 2 * j) : Rˣ) : R)

/-- Each monomial `q^{k−1−2j}` equals `q^{k−1−j}·(q⁻¹)^j` for `j < k`. -/
theorem monomial_eq (q : Rˣ) (k j : ℕ) (hj : j < k) :
    ((q ^ ((k : ℤ) - 1 - 2 * j) : Rˣ) : R)
      = (q : R) ^ (k - 1 - j) * ((q⁻¹ : Rˣ) : R) ^ j := by
  have e : ((k : ℤ) - 1 - 2 * j) = ((k - 1 - j : ℕ) : ℤ) + (-(j : ℤ)) := by
    push_cast [Nat.sub_sub, show j + 1 ≤ k from hj, show 1 + j ≤ k by omega]; ring
  rw [e, zpow_add, zpow_neg, zpow_natCast, zpow_natCast, Units.val_mul,
    Units.val_pow_eq_pow_val, ← inv_pow, Units.val_pow_eq_pow_val]

/-- **Telescoping identity** `h·[k]_q = q^k − q^{−k}` with `h = q − q⁻¹`, for every `k`. -/
theorem h_mul_qInt (q : Rˣ) (k : ℕ) :
    ((q : R) - ((q⁻¹ : Rˣ) : R)) * qInt q k = (q : R) ^ k - ((q⁻¹ : Rˣ) : R) ^ k := by
  have hs : qInt q k
      = ∑ j ∈ range k, ((q⁻¹ : Rˣ) : R) ^ j * (q : R) ^ (k - 1 - j) := by
    unfold qInt
    refine Finset.sum_congr rfl fun j hj => ?_
    rw [monomial_eq q k j (Finset.mem_range.mp hj), mul_comm]
  rw [hs, geom_sum₂_comm, mul_comm]
  exact geom_sum₂_mul _ _ k

/-- **`prop:alpha-basis-knot-delta-q`.** For the two-strand torus knot `T_{2,k}`:
`δ^top_q(T_{2,k}) = q^k − q^{−k} = h·[k]_q`, with `h = q − q⁻¹` and `[k]_q` the
monomial sum; if moreover `h` is a unit, `[k]_q` equals the quotient form
`(q^k − q^{−k})·h⁻¹`. -/
theorem alpha_basis_knot_delta_q (q : Rˣ) (k : ℕ) :
    deltaTop q 2 k = (q : R) ^ k - ((q⁻¹ : Rˣ) : R) ^ k ∧
    deltaTop q 2 k = ((q : R) - ((q⁻¹ : Rˣ) : R)) * qInt q k ∧
    ∀ h : Rˣ, (h : R) = (q : R) - ((q⁻¹ : Rˣ) : R) →
      qInt q k = ((q : R) ^ k - ((q⁻¹ : Rˣ) : R) ^ k) * ((h⁻¹ : Rˣ) : R) := by
  have hw : deltaTop q 2 k = (q : R) ^ k - ((q⁻¹ : Rˣ) : R) ^ k := by
    simp [deltaTop, writhe]
  refine ⟨hw, hw.trans (h_mul_qInt q k).symm, fun h hh => ?_⟩
  rw [← h_mul_qInt q k, ← hh, mul_comm (h : R), mul_assoc, Units.mul_inv, mul_one]

end QOU.MassTheory.Backing.AlphaBasisKnotDeltaQ
