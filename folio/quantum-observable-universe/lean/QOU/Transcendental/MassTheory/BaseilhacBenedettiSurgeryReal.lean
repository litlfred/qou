import QOU.MassTheory.BaseilhacBenedettiSurgery
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# QOU.Transcendental.MassTheory.BaseilhacBenedettiSurgeryReal — Complex Flattening Layer

-- Ref: [baseilhac-benedetti2007] S. Baseilhac, R. Benedetti, *Quantum hyperbolic geometry*,
--   Algebr. Geom. Topol. 7 (2007), §6.2, Lemma 6.3 and Thm 6.4, pp. 897–899.

Complex logarithmic flattening layer (`Complex.log` + `Real.pi * I`) behind `QOU/Transcendental/`;
the `[CommRing R]` state-sum factorization core and `[Field K]` cross-ratio product live in
`QOU/MassTheory/BaseilhacBenedettiSurgery.lean`.
-/

namespace QOU.Mass.BaseilhacBenedetti

open Complex

/-- The three cross-ratio moduli of a tetrahedron with shape `w ∈ ℂ`. -/
noncomputable def modulus (w : ℂ) : Fin 3 → ℂ := modulusField w

/-- A flat/charged QHG decoration at level `N` with complex logarithmic flattening relation. -/
structure QHGDecoration (K : TriangulationComb) (N : ℕ) where
  shape : K.Tet → ℂ
  shape_ne_zero : ∀ Δ, shape Δ ≠ 0
  shape_ne_one : ∀ Δ, shape Δ ≠ 1
  flat : K.Tet → Fin 3 → ℤ
  flat_rel : ∀ Δ, ∑ i, (Complex.log (modulus (shape Δ) i) + Real.pi * I * flat Δ i) = 0
  charge : K.Tet → Fin 3 → ℚ
  charge_sum : ∀ Δ, ∑ i, charge Δ i = 1
  entry : K.Tet → (Fin 4 → Fin N) → ℂ

/-- Forget the complex shape/log relation to obtain `RingQHGStateData K N ℂ`. -/
def QHGDecoration.toRingData {K : TriangulationComb} {N : ℕ}
    (D : QHGDecoration K N) : RingQHGStateData K N ℂ :=
  ⟨D.flat, D.charge, D.charge_sum, D.entry⟩

/-- `∏_Δ R_N(Δ)_s` over `ℂ`. -/
noncomputable def weight {K : TriangulationComb} {N : ℕ} (D : QHGDecoration K N)
    (s : NState K N) : ℂ :=
  ringWeight D.toRingData s

/-- The QHG state sum `H_N(𝒯) = Σ_s ∏_Δ R_N(Δ)_s` over `ℂ`. -/
noncomputable def stateSum {K : TriangulationComb} {N : ℕ} (D : QHGDecoration K N) : ℂ :=
  ringStateSum D.toRingData

/-- `x =_N y` over `ℂ`. -/
def EqUpToRoot (N : ℕ) (x y : ℂ) : Prop := EqUpToRootRing N x y

/-- Complex setting of Baseilhac–Benedetti Theorem 6.4. -/
structure CuspedSurgeryQHG (N : ℕ) where
  N_odd : Odd N
  one_lt_N : 1 < N
  T : TriangulationComb
  dec' : QHGDecoration T N
  dec'' : QHGDecoration T N
  same_shape : dec''.shape = dec'.shape
  same_charge : dec''.charge = dec'.charge
  TW : TriangulationComb
  decW : QHGDecoration TW N
  Cusp : Type
  [cuspFintype : Fintype Cusp]
  Lambda : Cusp → NState T N → ℂ
  lambda_factor : ∀ s, weight dec'' s = weight dec' s * ∏ j, Lambda j s

attribute [instance] CuspedSurgeryQHG.cuspFintype

variable {N : ℕ}

/-- Forget complex shapes to `RingCuspedSurgeryQHG N ℂ`. -/
def CuspedSurgeryQHG.toRing (S : CuspedSurgeryQHG N) : RingCuspedSurgeryQHG N ℂ where
  N_odd := S.N_odd
  one_lt_N := S.one_lt_N
  T := S.T
  dec' := S.dec'.toRingData
  dec'' := S.dec''.toRingData
  same_charge := S.same_charge
  TW := S.TW
  decW := S.decW.toRingData
  Cusp := S.Cusp
  Lambda := S.Lambda
  lambda_factor := S.lambda_factor

/-- `H_N(W, L, ρ)`. -/
noncomputable def CuspedSurgeryQHG.HW (S : CuspedSurgeryQHG N) : ℂ := stateSum S.decW

/-- Surgery sum `Σ_s ∏_Δ R'(Δ)_s ∏_j Λ^j(s)`. -/
noncomputable def CuspedSurgeryQHG.surgerySum (S : CuspedSurgeryQHG N) : ℂ :=
  ∑ s : NState S.T N, weight S.dec' s * ∏ j, S.Lambda j s

/-- **Baseilhac–Benedetti, Thm 6.4 (cusped manifold surgery formula)**. -/
def BaseilhacBenedettiThm64 (S : CuspedSurgeryQHG N) : Prop :=
  EqUpToRoot N S.HW (stateSum S.dec'') ∧ EqUpToRoot N S.HW S.surgerySum

theorem stateSum_dec''_eq (S : CuspedSurgeryQHG N) : stateSum S.dec'' = S.surgerySum :=
  ringStateSum_dec''_eq S.toRing

theorem surgery_formula_of_first (S : CuspedSurgeryQHG N)
    (h : EqUpToRoot N S.HW (stateSum S.dec'')) : BaseilhacBenedettiThm64 S :=
  ring_surgery_formula_of_first S.toRing h

end QOU.Mass.BaseilhacBenedetti
