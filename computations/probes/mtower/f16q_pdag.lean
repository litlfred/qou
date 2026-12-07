/-
F16q: the finite-dimensional core of P-dag (pre-registration `f16q_pdag_preregistration.md`).
Owner, verbatim (relayed): *"Three premises remain cited --> start lean proof"*.

Coordinates as in `F12nBDV` (#10681): V = ℂⁿ, orthonormal basis; cup ↦ X ∈ V⊗V (coefficients X_ab);
cap ↦ bilinear form E (cap(e_c ⊗ e_d) = E_cd); zigzags E·X = 1, X·E = 1. The adjoint of the cup
is the functional ⟨X, ·⟩, whose matrix is cbar X (entrywise conjugate).

Bichon–De Rijdt–Vaes (library `arxiv-math-0502018v2`, Thm 5.3 and its proof): in Rep A_o(F) the
duality morphism is the isometry t ∈ Mor(ε, U²), with cap t*; (t* ⊗ 1)(1 ⊗ t) = β·1, and a unitary
fibre functor is a ∗-homomorphism π, so cap ↦ π(t)*.

Proved here (sorry-free, standard axioms):
* `zig_apply`        the zigzag (cap ⊗ 1)(1 ⊗ cup) acts on ξ ∈ V as (E·X)ᵀ ξ, in coordinates.
* `adjoint_zigzag`   with cap = the adjoint of the cup (E = cbar X) the zigzag operator is
                     (cbar X · X)ᵀ; so the BDV normalisation (t*⊗1)(1⊗t) = β·1 is cbar X · X = β·1.
* `pdag_of_adjoint`  if cbar X · X = β·1 with β ≠ 0, then E := β⁻¹·cbar X solves both zigzags:
                     the cap is λ·conj(cup) with λ = β⁻¹.  (P-dag, given R-dag.)
* `pdag_of_one_dim`  L1: any cap E with E·X = 1 lying in a subspace S of finrank ≤ 1 that also
                     contains cbar X equals λ·cbar X with λ ≠ 0.  (P-dag, given R-dag + R-schur.)
* `lam_real`         L2: X·E = 1 and E = λ·cbar X ⇒ λ is real (so E·Ē = λ·1, λ ∈ ℝ: the BDV
                     F F̄ = c·1 with c ∈ ℝ; its sign is the real/pseudoreal type).
* `unique_up_to_scalar` L3: two solutions with E' = μ·E (μ ≠ 0) have X' = μ⁻¹·X.

Residuals, named (not proved here):
* R-dag   F is a dagger functor on the duality morphisms: F(cup†) = F(cup)†.
* R-schur dim Hom(V₁ ⊗ V₁, 1) = 1 for the simple self-dual V₁, and F is linear and faithful on
          hom-spaces, so S := F(Hom(V₁⊗V₁, 1)) has finrank ≤ 1 and contains E and cbar X.
-/
import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic

namespace F16qPdag

open Matrix ComplexConjugate

variable {n : ℕ}

/-- Entrywise complex conjugate (the same definition as `F12nBDV.cbar`). -/
noncomputable def cbar (M : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  (starRingEnd ℂ).mapMatrix M

theorem cbar_mul (A B : Matrix (Fin n) (Fin n) ℂ) : cbar (A * B) = cbar A * cbar B := by
  simp [cbar, map_mul]

theorem cbar_one : cbar (1 : Matrix (Fin n) (Fin n) ℂ) = 1 := by simp [cbar, map_one]

theorem cbar_smul (l : ℂ) (A : Matrix (Fin n) (Fin n) ℂ) : cbar (l • A) = conj l • cbar A := by
  ext i j; simp [cbar]

theorem cbar_cbar (A : Matrix (Fin n) (Fin n) ℂ) : cbar (cbar A) = A := by
  ext i j; simp [cbar]

/-- The zigzag (cap ⊗ 1)(1 ⊗ cup) on V: ξ ↦ Σ_b (Σ_{c,a} E_ca ξ_c X_ab) e_b. -/
noncomputable def zig (E X : Matrix (Fin n) (Fin n) ℂ) (ξ : Fin n → ℂ) : Fin n → ℂ :=
  fun b => ∑ c, ∑ a, E c a * ξ c * X a b

theorem zig_apply (E X : Matrix (Fin n) (Fin n) ℂ) (ξ : Fin n → ℂ) :
    zig E X ξ = (E * X)ᵀ *ᵥ ξ := by
  funext b
  simp only [zig, Matrix.mulVec, dotProduct, Matrix.transpose_apply, Matrix.mul_apply,
    Finset.sum_mul]
  refine Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun a _ => by ring

/-- With the cap equal to the adjoint of the cup, the zigzag operator is (cbar X · X)ᵀ. -/
theorem adjoint_zigzag (X : Matrix (Fin n) (Fin n) ℂ) (ξ : Fin n → ℂ) :
    zig (cbar X) X ξ = (cbar X * X)ᵀ *ᵥ ξ := zig_apply _ _ _

/-- P-dag from the BDV normalisation: if cbar X · X = β·1 (β ≠ 0) then E = β⁻¹·cbar X solves both
zigzags, i.e. the cap is λ·conj(cup) with λ = β⁻¹. -/
theorem pdag_of_adjoint (X : Matrix (Fin n) (Fin n) ℂ) (β : ℂ) (hβ : β ≠ 0)
    (h : cbar X * X = β • 1) :
    (β⁻¹ • cbar X) * X = 1 ∧ X * (β⁻¹ • cbar X) = 1 := by
  have h1 : (β⁻¹ • cbar X) * X = 1 := by
    rw [Matrix.smul_mul, h, smul_smul, inv_mul_cancel₀ hβ, one_smul]
  exact ⟨h1, Matrix.mul_eq_one_comm.mp h1⟩

/-- L1: a cap in a ≤ 1-dimensional space S that also contains cbar X is λ·cbar X, λ ≠ 0
(for n ≥ 1; for n = 0 every statement about 0×0 matrices is trivial). -/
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

/-- L2: E·X = 1, X·E = 1, E = λ·cbar X ⇒ λ is real, and E·Ē = λ·1. -/
theorem lam_real (E X : Matrix (Fin n) (Fin n) ℂ) (hn : 0 < n)
    (hXE : X * E = 1) (l : ℂ) (h : E = l • cbar X) : conj l = l ∧ E * cbar E = l • 1 := by
  -- E·Ē = λ·1
  have hEE : E * cbar E = l • 1 := by
    calc E * cbar E = (l • cbar X) * cbar E := by rw [← h]
      _ = l • (cbar X * cbar E) := by rw [Matrix.smul_mul]
      _ = l • 1 := by rw [← cbar_mul, hXE, cbar_one]
  -- conjugating: Ē·E = conj λ · 1; and Ē = λ·E⁻¹ gives Ē·E = λ·1
  have hEbarE : cbar E * E = conj l • 1 := by
    have := congrArg cbar hEE
    rwa [cbar_mul, cbar_cbar, cbar_smul, cbar_one] at this
  have hEbarE' : cbar E * E = l • 1 := by
    have hcomm : cbar E * E = l • 1 := by
      -- from E·Ē = λ·1 and E invertible (X is a two-sided inverse): Ē = λ·X, so Ē·E = λ·X·E = λ
      have hbar : cbar E = l • X := by
        calc cbar E = (X * E) * cbar E := by rw [hXE, Matrix.one_mul]
          _ = X * (E * cbar E) := by rw [Matrix.mul_assoc]
          _ = l • X := by rw [hEE, Matrix.mul_smul, Matrix.mul_one]
      rw [hbar, Matrix.smul_mul, hXE]
    exact hcomm
  have one_ne : (1 : Matrix (Fin n) (Fin n) ℂ) ≠ 0 := by
    intro h0
    have := congrFun (congrFun h0 ⟨0, hn⟩) ⟨0, hn⟩
    simp at this
  refine ⟨?_, hEE⟩
  have := hEbarE.symm.trans hEbarE'
  have h00 := congrFun (congrFun this ⟨0, hn⟩) ⟨0, hn⟩
  simpa using h00

/-- L3: two solutions with E' = μ·E (μ ≠ 0) have X' = μ⁻¹·X (cups are forced by caps). -/
theorem unique_up_to_scalar (E X E' X' : Matrix (Fin n) (Fin n) ℂ) (hXE : X * E = 1)
    (hE'X' : E' * X' = 1) (μ : ℂ) (hμ : μ ≠ 0) (h : E' = μ • E) : X' = μ⁻¹ • X := by
  have hEX : E * X = 1 := Matrix.mul_eq_one_comm.mp hXE
  have key : E' * (μ⁻¹ • X) = 1 := by
    rw [h, Matrix.smul_mul, Matrix.mul_smul, hEX, smul_smul, mul_inv_cancel₀ hμ, one_smul]
  have hX'E' : X' * E' = 1 := Matrix.mul_eq_one_comm.mp hE'X'
  calc X' = X' * (E' * (μ⁻¹ • X)) := by rw [key, Matrix.mul_one]
    _ = (X' * E') * (μ⁻¹ • X) := by rw [Matrix.mul_assoc]
    _ = μ⁻¹ • X := by rw [hX'E', Matrix.one_mul]

end F16qPdag
