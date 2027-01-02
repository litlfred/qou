/-
F16r: the two P-dag premises (pre-registration `f16r_pdag_premises_preregistration.md`).

* **R-schur, PROVEN.** `finrank_hom_tensor_unit_le_one`: in a ℂ-linear rigid-enough monoidal
  category (an exact pairing (X, Y), linear whiskering, kernels), if X is simple with
  finite-dimensional End(X) and self-dual (Y ≅ X), then finrank (X ⊗ X ⟶ 𝟙) ≤ 1.
  The proof: rigidity (`tensorRightHomEquiv`) gives an injective ℂ-linear map
  (X ⊗ X ⟶ 𝟙) → (X ⟶ X); Schur (`finrank_endomorphism_simple_eq_one`) gives finrank End(X) = 1.
  `finrank_range_le_one`: so does the image under ANY ℂ-linear Φ (faithfulness not needed).
* **R-dag, a DEFINITION.** A unitary fibre functor is a dagger functor. On the one morphism used
  this reads Φ(cup†) = cbar X, where cbar X is the matrix of the functional ⟨X, ·⟩ on V ⊗ V. It
  is a field of `UnitaryOnDuality` below, not a theorem.
* **P-dag, end to end.** `pdag`: under these data the image E = Φ(cap) of the cap equals
  λ·cbar X with λ ≠ 0 and λ real, and E·Ē = λ·1.

Coordinates as in `F12nBDV`/`F16qPdag`. `cbar`, `pdag_of_one_dim` and `lam_real` are restated
from `f16q_pdag.lean` (#10703), because probe files are standalone.
-/
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.CategoryTheory.Preadditive.Schur
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic

namespace F16rPdag

open CategoryTheory CategoryTheory.Limits MonoidalCategory Matrix ComplexConjugate

/-! ## R-schur from rigidity + Schur -/

section Schur

variable {C : Type*} [Category C] [Preadditive C] [Linear ℂ C] [MonoidalCategory C]
  [MonoidalPreadditive C] [MonoidalLinear ℂ C] [HasKernels C]

/-- f ↦ (pull the right string down) ≫ λ ≫ (Y ≅ X): a ℂ-linear map (X ⊗ X ⟶ 𝟙) → End X. -/
noncomputable def toEnd (X Y : C) [ExactPairing X Y] (i : Y ≅ X) :
    (X ⊗ X ⟶ 𝟙_ C) →ₗ[ℂ] (X ⟶ X) where
  toFun f := tensorRightHomEquiv X X Y (𝟙_ C) f ≫ (λ_ Y).hom ≫ i.hom
  map_add' f g := by
    simp [tensorRightHomEquiv, MonoidalPreadditive.add_whiskerRight, Preadditive.comp_add,
      Preadditive.add_comp]
  map_smul' r f := by
    simp [tensorRightHomEquiv, MonoidalLinear.smul_whiskerRight, Linear.comp_smul,
      Linear.smul_comp]

omit [HasKernels C] in
theorem toEnd_injective (X Y : C) [ExactPairing X Y] (i : Y ≅ X) :
    Function.Injective (toEnd X Y i) := by
  intro f g h
  have h' : tensorRightHomEquiv X X Y (𝟙_ C) f = tensorRightHomEquiv X X Y (𝟙_ C) g := by
    have := congrArg (· ≫ i.inv ≫ (λ_ Y).inv) h
    simpa [toEnd] using this
  exact (tensorRightHomEquiv X X Y (𝟙_ C)).injective h'

/-- **R-schur.** finrank (X ⊗ X ⟶ 𝟙) ≤ 1 for a simple self-dual X. -/
theorem finrank_hom_tensor_unit_le_one (X Y : C) [ExactPairing X Y] (i : Y ≅ X) [Simple X]
    [FiniteDimensional ℂ (X ⟶ X)] : Module.finrank ℂ (X ⊗ X ⟶ 𝟙_ C) ≤ 1 := by
  have h1 := finrank_endomorphism_simple_eq_one ℂ X
  have := LinearMap.finrank_le_finrank_of_injective (toEnd_injective X Y i)
  omega

/-- The image of (X ⊗ X ⟶ 𝟙) under any ℂ-linear map has finrank ≤ 1. -/
theorem finrank_range_le_one (X Y : C) [ExactPairing X Y] (i : Y ≅ X) [Simple X]
    [FiniteDimensional ℂ (X ⟶ X)] {W : Type*} [AddCommGroup W] [Module ℂ W]
    (Φ : (X ⊗ X ⟶ 𝟙_ C) →ₗ[ℂ] W) : Module.finrank ℂ (LinearMap.range Φ) ≤ 1 := by
  have hfd : FiniteDimensional ℂ (X ⊗ X ⟶ 𝟙_ C) :=
    Module.Finite.of_injective (toEnd X Y i) (toEnd_injective X Y i)
  exact (LinearMap.finrank_range_le Φ).trans (finrank_hom_tensor_unit_le_one X Y i)

end Schur

/-! ## Coordinates (restated from F16qPdag) -/

variable {n : ℕ}

noncomputable def cbar (M : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  (starRingEnd ℂ).mapMatrix M

theorem cbar_mul (A B : Matrix (Fin n) (Fin n) ℂ) : cbar (A * B) = cbar A * cbar B := by
  simp [cbar, map_mul]

theorem cbar_one : cbar (1 : Matrix (Fin n) (Fin n) ℂ) = 1 := by simp [cbar, map_one]

theorem cbar_smul (l : ℂ) (A : Matrix (Fin n) (Fin n) ℂ) : cbar (l • A) = conj l • cbar A := by
  ext i j; simp [cbar]

theorem cbar_cbar (A : Matrix (Fin n) (Fin n) ℂ) : cbar (cbar A) = A := by
  ext i j; simp [cbar]

theorem pdag_of_one_dim (hn : 0 < n) (E X : Matrix (Fin n) (Fin n) ℂ) (hEX : E * X = 1)
    (S : Submodule ℂ (Matrix (Fin n) (Fin n) ℂ)) (hS : Module.finrank ℂ S ≤ 1)
    (hE : E ∈ S) (hX : cbar X ∈ S) : ∃ l : ℂ, l ≠ 0 ∧ E = l • cbar X := by
  have one_ne : (1 : Matrix (Fin n) (Fin n) ℂ) ≠ 0 := by
    intro h
    have := congrFun (congrFun h ⟨0, hn⟩) ⟨0, hn⟩
    simp at this
  have hX0 : X ≠ 0 := by rintro rfl; exact one_ne (by rw [← hEX, Matrix.mul_zero])
  have hE0 : E ≠ 0 := by rintro rfl; exact one_ne (by rw [← hEX, Matrix.zero_mul])
  have hcX0 : cbar X ≠ 0 := by
    intro h; apply hX0; rw [← cbar_cbar X, h]; ext i j; simp [cbar]
  obtain ⟨v, hv⟩ := finrank_le_one_iff.mp hS
  obtain ⟨c1, h1⟩ := hv ⟨cbar X, hX⟩
  obtain ⟨c2, h2⟩ := hv ⟨E, hE⟩
  have h1' : c1 • (v : Matrix (Fin n) (Fin n) ℂ) = cbar X := by
    simpa using congrArg Subtype.val h1
  have h2' : c2 • (v : Matrix (Fin n) (Fin n) ℂ) = E := by
    simpa using congrArg Subtype.val h2
  have hc1 : c1 ≠ 0 := by rintro rfl; apply hcX0; rw [← h1', zero_smul]
  have hc2 : c2 ≠ 0 := by rintro rfl; apply hE0; rw [← h2', zero_smul]
  refine ⟨c2 / c1, div_ne_zero hc2 hc1, ?_⟩
  rw [← h1', ← h2', smul_smul, div_mul_cancel₀ c2 hc1]

theorem lam_real (E X : Matrix (Fin n) (Fin n) ℂ) (hn : 0 < n)
    (hXE : X * E = 1) (l : ℂ) (h : E = l • cbar X) : conj l = l ∧ E * cbar E = l • 1 := by
  have hEE : E * cbar E = l • 1 := by
    calc E * cbar E = (l • cbar X) * cbar E := by rw [← h]
      _ = l • (cbar X * cbar E) := by rw [Matrix.smul_mul]
      _ = l • 1 := by rw [← cbar_mul, hXE, cbar_one]
  have hEbarE : cbar E * E = conj l • 1 := by
    have := congrArg cbar hEE
    rwa [cbar_mul, cbar_cbar, cbar_smul, cbar_one] at this
  have hbar : cbar E = l • X := by
    calc cbar E = (X * E) * cbar E := by rw [hXE, Matrix.one_mul]
      _ = X * (E * cbar E) := by rw [Matrix.mul_assoc]
      _ = l • X := by rw [hEE, Matrix.mul_smul, Matrix.mul_one]
  have hEbarE' : cbar E * E = l • 1 := by rw [hbar, Matrix.smul_mul, hXE]
  refine ⟨?_, hEE⟩
  have h00 := congrFun (congrFun (hEbarE.symm.trans hEbarE') ⟨0, hn⟩) ⟨0, hn⟩
  simpa using h00

/-! ## R-dag as the unitary axiom, and P-dag end to end -/

section Assembly

variable {C : Type*} [Category C] [Preadditive C] [Linear ℂ C] [MonoidalCategory C]
  [MonoidalPreadditive C] [MonoidalLinear ℂ C] [HasKernels C]

/-- A unitary fibre functor's data on the self-dual object X, in coordinates (V = ℂⁿ):
`Φ` is the functor on the hom-space (X ⊗ X ⟶ 𝟙), read as bilinear forms (n×n matrices);
`cap` is the categorical cap, `cupDag` the categorical adjoint of the cup, `Xc` the cup's image.
The field `dagger` is R-dag: Φ(cup†) is the matrix of the adjoint functional ⟨Xc, ·⟩. -/
structure UnitaryOnDuality (X : C) (n : ℕ) where
  Φ : (X ⊗ X ⟶ 𝟙_ C) →ₗ[ℂ] Matrix (Fin n) (Fin n) ℂ
  cap : X ⊗ X ⟶ 𝟙_ C
  cupDag : X ⊗ X ⟶ 𝟙_ C
  Xc : Matrix (Fin n) (Fin n) ℂ
  zigzag_left : Φ cap * Xc = 1
  zigzag_right : Xc * Φ cap = 1
  dagger : Φ cupDag = cbar Xc

/-- **P-dag.** For a simple self-dual X and a unitary fibre functor on it, the cap's image is
λ·conj(cup's image) with λ ≠ 0, λ ∈ ℝ, and E·Ē = λ·1. No premise is cited. -/
theorem pdag (X Y : C) [ExactPairing X Y] (i : Y ≅ X) [Simple X]
    [FiniteDimensional ℂ (X ⟶ X)] (hn : 0 < n) (U : UnitaryOnDuality X n) :
    ∃ l : ℂ, l ≠ 0 ∧ conj l = l ∧ U.Φ U.cap = l • cbar U.Xc ∧
      U.Φ U.cap * cbar (U.Φ U.cap) = l • 1 := by
  obtain ⟨l, hl, hE⟩ := pdag_of_one_dim hn (U.Φ U.cap) U.Xc U.zigzag_left
    (LinearMap.range U.Φ) (finrank_range_le_one X Y i U.Φ) ⟨U.cap, rfl⟩
    ⟨U.cupDag, U.dagger⟩
  obtain ⟨hr, hEE⟩ := lam_real (U.Φ U.cap) U.Xc hn U.zigzag_right l hE
  exact ⟨l, hl, hr, hE, hEE⟩

end Assembly

end F16rPdag
