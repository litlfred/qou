import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Tactic.FinCases
import QOU.MassTheory.MarkovPivotalNucleonWeights

/-!
# A scalar partial trace of the braiding forces the Gibbs state

Work item `qou-bpn1`. Mathematics behind assumption (i) of `conj:gibbs-vertex-state`.

`MarkovPivotalNucleonWeights.markov_forces_ratio` treats diagonal weights. Here the functional on
`2 × 2` matrices is arbitrary: `ω k l` is its value on the matrix unit `E_{kl}`.

* `partialTrace q ω` is `(id ⊗ ω)(Ř)` for the braiding `Ř` on `V ⊗ V` (`Rcheck`).
* `scalar_iff_gibbs`: for `ω` normalised by `ω(1) = 1`, the partial trace is a scalar matrix exactly
  when `ω` vanishes off the diagonal and `[2]·ω₀₀ = q`, `[2]·ω₁₁ = q⁻¹`. So the Gibbs state of
  `K = diag(q, q⁻¹)` is the only normalised functional with this property.
* `scalar_value`: the scalar is then `q·ω₀₀`.

Commutative ring, `q` a unit; `[2]` need not be a unit. What is not proved: that the state at a weak
vertex has a scalar partial trace, and which leg states the vertex occupies.
-/

set_option autoImplicit false

namespace QOU.Nuclear.BraidingTraceForcesGibbs

open QOU.MassTheory.MarkovPivotalNucleonWeights

variable {R : Type*} [CommRing R]

/-- Index of the basis vector `e_i ⊗ e_k`: `2i + k`. -/
def pairIndex (i k : Fin 2) : Fin 4 := finProdFinEquiv (i, k)

/-- `(id ⊗ ω)(Ř)`, entry `(i, j)`. -/
def partialTrace (q : Rˣ) (ω : Fin 2 → Fin 2 → R) (i j : Fin 2) : R :=
  ∑ k, ∑ l, Rcheck q (pairIndex i k) (pairIndex j l) * ω k l

theorem partialTrace_entries (q : Rˣ) (ω : Fin 2 → Fin 2 → R) :
    partialTrace q ω 0 0 = q * ω 0 0 ∧ partialTrace q ω 0 1 = ω 1 0 ∧
      partialTrace q ω 1 0 = ω 0 1 ∧
      partialTrace q ω 1 1 = ((q : R) - (↑q⁻¹ : R)) * ω 0 0 + q * ω 1 1 := by
  have h00 : pairIndex 0 0 = 0 := by decide
  have h01 : pairIndex 0 1 = 1 := by decide
  have h10 : pairIndex 1 0 = 2 := by decide
  have h11 : pairIndex 1 1 = 3 := by decide
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [partialTrace, Fin.sum_univ_two, h00, h01, h10, h11, Rcheck]

/-- **Scalar partial trace iff Gibbs.** -/
theorem scalar_iff_gibbs (q : Rˣ) (ω : Fin 2 → Fin 2 → R) (h1 : ω 0 0 + ω 1 1 = 1) :
    (∃ c : R, ∀ i j, partialTrace q ω i j = if i = j then c else 0) ↔
      ω 0 1 = 0 ∧ ω 1 0 = 0 ∧ ((q : R) + (↑q⁻¹ : R)) * ω 0 0 = q ∧
        ((q : R) + (↑q⁻¹ : R)) * ω 1 1 = (↑q⁻¹ : R) := by
  obtain ⟨e00, e01, e10, e11⟩ := partialTrace_entries q ω
  constructor
  · rintro ⟨c, hc⟩
    have a := hc 0 0; have b := hc 0 1; have d := hc 1 0; have e := hc 1 1
    rw [e00, ite_eq_left rfl] at a
    rw [e01, ite_eq_right (by decide)] at b
    rw [e10, ite_eq_right (by decide)] at d
    rw [e11, ite_eq_left rfl] at e
    exact ⟨d, b, by linear_combination (q : R) * h1 + a - e,
      by linear_combination (↑q⁻¹ : R) * h1 - a + e⟩
  · rintro ⟨h01, h10, h00, -⟩
    refine ⟨q * ω 0 0, fun i j => ?_⟩
    fin_cases i <;> fin_cases j
    · simpa using e00
    · simpa [h10] using e01
    · simpa [h01] using e10
    · simp only [Fin.mk_one, Fin.isValue, ite_true]
      rw [e11]; linear_combination (q : R) * h1 - h00

/-- The scalar is `q·ω₀₀`. -/
theorem scalar_value (q : Rˣ) (ω : Fin 2 → Fin 2 → R) {c : R}
    (hc : ∀ i j, partialTrace q ω i j = if i = j then c else 0) : c = q * ω 0 0 := by
  have a := hc 0 0
  rw [(partialTrace_entries q ω).1, ite_eq_left rfl] at a
  exact a.symm

end QOU.Nuclear.BraidingTraceForcesGibbs
