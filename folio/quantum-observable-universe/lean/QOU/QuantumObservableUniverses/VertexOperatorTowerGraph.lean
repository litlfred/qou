import QOU.QuantumObservableUniverses.VertexOperatorModes
import MathlibExt.Electrical.MarkovKronLadder

/-!
# The vertex operator on the tower graph: path action (A) and Kron tower (B)

Owner card 2026-12-10: *"Join A and B by a conjecture"*, *"B: Kron tower with defect"*,
*"A: Bratteli path action"*. The modes `a_m x = E (a · s^m · ι x)` of
`QOU.QuantumObservableUniverses.VertexOperatorModes` are read on two tower graphs.

## Results

* **(A) Path action.** `mode_eq_left_mul`: every mode is left multiplication by the element
  `a_m(1) = E (a s^m)` of the level-`n` algebra. So a mode acts on every module of the level-`n`
  algebra, in particular on each path (cell) module of the Bratteli graph at level `n`, and it
  keeps the level: it is homogeneous of degree `0` for `L₀`.
* `bratteli_edge_weights`: at the Jones–Ocneanu value `z (q² + 1) = q³`, the two spectral weights
  of the new strand are the Markov-weight ratios of the two Bratteli edges out of the level-one
  vertex: `(q − z)(q + q⁻¹) = 1` (weight `δ⁻² = y_(1,1)/y_(1)` on the eigenvalue `−q⁻¹`) and
  `(z + q⁻¹)(q + q⁻¹) = (q + q⁻¹)² − 1` (weight `[3]/[2]² = y_(2)/y_(1)` on `q`).
* **(B) Kron tower.** `mode_zero_elim`: if the eliminated vertex couples through the old strands,
  the zero mode of the Kron-reduced entry is the Kron reduction of the traced network, with pivot
  `E p`, acting by left multiplication. For a pivot on the new strand the corresponding statement
  fails by the defect of `MathlibExt.Electrical.peeled_pivot_defect`, which at the Jones–Ocneanu
  value is `(q⁴ + q² + 1)/(q² + 1)²` times `b²/Δ` (`MathlibExt.Electrical.markov_defect_factor`).

Over a commutative ring; the only inverses are the hypotheses `q q⁻¹ = 1`.

## What is NOT claimed

* The general-`n` identification of the traced inverse with a Kron reduction on the Bratteli edges
  (the joining statement `conj:vertex-operator-tower-graph`).
* The existence of the conditional expectation `E` for the Hecke tower at general rank.
-/

namespace QOU.QuantumObservableUniverses.VertexOperatorTowerGraph

open QOU.QuantumObservableUniverses.VertexOperatorModes

variable {k A B V : Type*} [CommRing k] [Ring A] [Ring B] [Algebra k A] [Algebra k B]
variable (ι : B →ₐ[k] A) (E : A →+ B) (s a : A)

/-- **(A) Each mode is left multiplication by `a_m(1) = E (a s^m)`.** -/
theorem mode_eq_left_mul (hbim : ∀ (x y : B) (c : A), E (ι x * c * ι y) = x * E c * y)
    (m : ℕ) (x : B) : mode ι E s a m x = mode ι E s a m 1 * x := by
  simpa using mode_mul_right ι E s a hbim m 1 x

/-- **(A) Level-one Bratteli edge weights are the spectral weights of the new strand.** -/
theorem bratteli_edge_weights (q qi z : k) (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    (q - z) * (q + qi) = 1 ∧ (z + qi) * (q + qi) = (q + qi) ^ 2 - 1 := by
  constructor
  · linear_combination (-qi) * hz + (1 - q ^ 2 + z * q) * hq
  · linear_combination qi * hz - (1 - q ^ 2 + z * q) * hq

/-- **(B) The zero mode commutes with Kron elimination through the old strands.** With
`E (ι x) = x`, couplings `L c u = ι x₀`, `L u d = ι y₀`, the zero mode of the reduced entry is
left multiplication by the reduced entry of the traced network, with pivot `E p`. -/
theorem mode_zero_elim (hret : ∀ x, E (ι x) = x)
    (hbim : ∀ (x y : B) (c : A), E (ι x * c * ι y) = x * E c * y)
    (L : V → V → A) (u : V) (p : A) (c d : V) (x₀ y₀ : B) (hx : L c u = ι x₀)
    (hy : L u d = ι y₀) (x : B) :
    mode ι E s (MathlibExt.Electrical.elim L u p c d) 0 x
      = MathlibExt.Electrical.elim (fun c' d' => E (L c' d')) u (E p) c d * x := by
  have h1 : E (L c d * ι x) = E (L c d) * x := by simpa using hbim 1 x (L c d)
  have h2 : E (ι x₀ * p * ι y₀ * ι x) = x₀ * E p * (y₀ * x) := by
    rw [mul_assoc (ι x₀ * p), ← map_mul]; exact hbim x₀ (y₀ * x) p
  simp only [mode_apply, pow_zero, mul_one, MathlibExt.Electrical.elim, hx, hy, sub_mul,
    map_sub, h1, h2, hret]
  noncomm_ring

end QOU.QuantumObservableUniverses.VertexOperatorTowerGraph
