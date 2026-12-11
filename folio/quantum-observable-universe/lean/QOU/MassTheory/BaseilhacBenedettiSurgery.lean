import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Algebraic Cusped-Manifold State-Sum Factorization (`Baseilhac–Benedetti`, Theorem 6.4 Core)

-- Ref: [baseilhac-benedetti2007] S. Baseilhac, R. Benedetti, *Quantum hyperbolic geometry*,
--   Algebr. Geom. Topol. 7 (2007), §6.2, Lemma 6.3 and Thm 6.4, pp. 897–899; proof pp. 904–905.

Pure combinatorial `[CommRing R]` layer (`0` `ℝ`/`ℂ` imports, `0 sorry`) of the
cusped-manifold surgery formula:

* `TriangulationComb`, `NState`: finite 3-pseudomanifold triangulation combinatorics and `N`-states.
* `modulusField` & `modulusField_prod_eq_neg_one`: over any `[CommRing K]` (`w`, `1 − w` units), the
  three cross-ratio moduli `(w, 1/(1 - w), 1 - 1/w)` satisfy `w₀ · w₁ · w₂ = -1`.
* `RingQHGStateData`, `ringWeight`, `ringStateSum`, `EqUpToRootRing`, `ringStateSum_dec''_eq`,
  `ring_surgery_formula_of_first`: over any `[CommRing R]`, state-by-state cusp-factor
  multiplicativity `∏_Δ R''(Δ)_s = ∏_Δ R'(Δ)_s · ∏_j Λ^j(s)` implies equality of the flattened
  state sum `H_N(𝒯'')` with the surgery sum, so clause 2 of Theorem 6.4 follows algebraically from
  clause 1 up to any `N`-th root of unity `ζ^N = 1` in `R`.

The complex logarithmic flattening constraint `∑ (log w_i + π i f_i) = 0` lives behind the
transcendental boundary in `QOU/Transcendental/MassTheory/BaseilhacBenedettiSurgeryReal.lean`.
-/

set_option autoImplicit false

namespace QOU.Mass.BaseilhacBenedetti

/-- **Combinatorics of a closed triangulated 3-pseudomanifold**: tetrahedra, 2-faces, and the face
map; every 2-face is the image of exactly two tetrahedron faces. -/
structure TriangulationComb where
  Tet : Type
  [tetFintype : Fintype Tet]
  Face : Type
  [faceFintype : Fintype Face]
  [faceDecEq : DecidableEq Face]
  face : Tet → Fin 4 → Face
  face_two : ∀ F : Face, Fintype.card {p : Tet × Fin 4 // face p.1 p.2 = F} = 2

attribute [instance] TriangulationComb.tetFintype TriangulationComb.faceFintype
  TriangulationComb.faceDecEq

/-- The three cross-ratio moduli `(w, 1/(1 - w), 1 - 1/w)` over any commutative ring `K`
(`1/x` is `Ring.inverse x`). -/
noncomputable def modulusField {K : Type*} [CommRing K] (w : K) : Fin 3 → K :=
  ![w, Ring.inverse (1 - w), 1 - Ring.inverse w]

/-- Algebraic product identity `w · (1/(1 - w)) · (1 - 1/w) = -1` over any commutative ring `K`
(`w`, `1 − w` units; over a field: `w ≠ 0, 1`). -/
theorem modulusField_prod_eq_neg_one {K : Type*} [CommRing K] {w : K}
    (hw0 : IsUnit w) (hw1 : IsUnit (1 - w)) :
    modulusField w 0 * modulusField w 1 * modulusField w 2 = -1 := by
  have e0 : w * Ring.inverse w = 1 := Ring.mul_inverse_cancel _ hw0
  have e1 : (1 - w) * Ring.inverse (1 - w) = 1 := Ring.mul_inverse_cancel _ hw1
  simp only [modulusField, Matrix.cons_val_zero, Matrix.cons_val_one]
  change w * Ring.inverse (1 - w) * (1 - Ring.inverse w) = -1
  linear_combination -Ring.inverse (1 - w) * e0 - e1

/-- An `N`-state: a value in `{0, …, N−1}` on every 2-face. -/
abbrev NState (K : TriangulationComb) (N : ℕ) := K.Face → Fin N

/-- Algebraic state-sum tensor data valued in an arbitrary commutative ring `R`. -/
structure RingQHGStateData (K : TriangulationComb) (N : ℕ) (R : Type*) [CommRing R] where
  flat : K.Tet → Fin 3 → ℤ
  charge : K.Tet → Fin 3 → ℚ
  charge_sum : ∀ Δ, ∑ i, charge Δ i = 1
  entry : K.Tet → (Fin 4 → Fin N) → R

/-- State product weight `∏_Δ R_N(Δ)_s` in `R`. -/
def ringWeight {K : TriangulationComb} {N : ℕ} {R : Type*} [CommRing R]
    (D : RingQHGStateData K N R) (s : NState K N) : R :=
  ∏ Δ, D.entry Δ fun i => s (K.face Δ i)

/-- Partition state sum `H_N(𝒯) = ∑_s ∏_Δ R_N(Δ)_s` in `R`. -/
def ringStateSum {K : TriangulationComb} {N : ℕ} {R : Type*} [CommRing R]
    (D : RingQHGStateData K N R) : R :=
  ∑ s : NState K N, ringWeight D s

/-- `x =_N y` in a commutative ring `R`: equality up to an `N`-th root of unity `ζ^N = 1`. -/
def EqUpToRootRing (N : ℕ) {R : Type*} [CommRing R] (x y : R) : Prop :=
  ∃ ζ : R, ζ ^ N = 1 ∧ x = ζ * y

/-- Algebraic cusped-surgery factorization data over `[CommRing R]`. -/
structure RingCuspedSurgeryQHG (N : ℕ) (R : Type*) [CommRing R] where
  N_odd : Odd N
  one_lt_N : 1 < N
  T : TriangulationComb
  dec' : RingQHGStateData T N R
  dec'' : RingQHGStateData T N R
  same_charge : dec''.charge = dec'.charge
  TW : TriangulationComb
  decW : RingQHGStateData TW N R
  Cusp : Type
  [cuspFintype : Fintype Cusp]
  Lambda : Cusp → NState T N → R
  lambda_factor : ∀ s, ringWeight dec'' s = ringWeight dec' s * ∏ j, Lambda j s

attribute [instance] RingCuspedSurgeryQHG.cuspFintype

/-- `H_N(W, L, ρ)` over `R`. -/
def RingCuspedSurgeryQHG.HW {N : ℕ} {R : Type*} [CommRing R]
    (S : RingCuspedSurgeryQHG N R) : R := ringStateSum S.decW

/-- Surgery state sum `∑_s ∏_Δ R'(Δ)_s ∏_j Λ^j(s)` over `R`. -/
def RingCuspedSurgeryQHG.surgerySum {N : ℕ} {R : Type*} [CommRing R]
    (S : RingCuspedSurgeryQHG N R) : R :=
  ∑ s : NState S.T N, ringWeight S.dec' s * ∏ j, S.Lambda j s

/-- Algebraic surgery proposition over `R`. -/
def RingBaseilhacBenedettiThm64 {N : ℕ} {R : Type*} [CommRing R]
    (S : RingCuspedSurgeryQHG N R) : Prop :=
  EqUpToRootRing N S.HW (ringStateSum S.dec'') ∧ EqUpToRootRing N S.HW S.surgerySum

/-- State-by-state cusp factorization identifies `ringStateSum S.dec''` with `S.surgerySum` over any
`[CommRing R]`. -/
theorem ringStateSum_dec''_eq {N : ℕ} {R : Type*} [CommRing R]
    (S : RingCuspedSurgeryQHG N R) :
    ringStateSum S.dec'' = S.surgerySum :=
  Finset.sum_congr rfl fun s _ => S.lambda_factor s

/-- Over any `[CommRing R]`, the full surgery formula follows from the first claim. -/
theorem ring_surgery_formula_of_first {N : ℕ} {R : Type*} [CommRing R]
    (S : RingCuspedSurgeryQHG N R)
    (h : EqUpToRootRing N S.HW (ringStateSum S.dec'')) :
    RingBaseilhacBenedettiThm64 S :=
  ⟨h, by rw [← ringStateSum_dec''_eq]; exact h⟩

end QOU.Mass.BaseilhacBenedetti
