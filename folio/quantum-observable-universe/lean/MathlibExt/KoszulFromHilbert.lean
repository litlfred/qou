/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic
import Mathlib.LinearAlgebra.FiniteDimensional.Defs

/-!
# Koszulity of a one-relation quadratic algebra from its Hilbert function

Let `A` be an algebra over a field `K` with graded pieces `D d` (finite-dimensional), generators
`x₁, …, xₙ ∈ D 1`, and one quadratic relation written as `Σ_j ℓ_j x_j = 0` with `ℓ_j ∈ D 1`. The
Koszul complex, degree by degree, is

  `0 → D (d − 1) --ψ--> D d ^ n --φ--> D (d + 1)`,  `ψ h = (h ℓ_j)_j`,  `φ f = Σ_j f_j x_j`.

**Theorem** (`exact_succ`, `exact_zero`). Suppose `A` is generated in degree one (`φ` onto),
`ψ` is injective, and the ranks `h_d = dim D d` satisfy `h₁ = n h₀` and
`h_{d+2} = n h_{d+1} − h_d` (the Hilbert series `1/(1 − n t + t²)` when `h₀ = 1`). Then the complex
is exact at `D d ^ n` in every degree: `Σ_j f_j x_j = 0` with `f_j ∈ D (d + 1)` forces
`f_j = h ℓ_j` for some `h ∈ D d`, and forces `f = 0` in degree `0`.

Proof: `im ψ ≤ ker φ`, and rank–nullity gives `dim ker φ = n h_{d+1} − h_{d+2} = h_d = dim im ψ`.
This is the numerical criterion for Koszulity of a quadratic algebra of global dimension two
(Polishchuk–Positselski, *Quadratic algebras*, AMS ULS 37 (2005), Ch. 2, Cor. 2.4). Mathlib-generic:
no `QOU` import. No measured value enters.
-/

namespace KoszulFromHilbert

open Module

variable (K : Type*) [Field K] (A : Type*) [Ring A] [Algebra K A] (n : ℕ)

/-- The data of a graded one-relation quadratic algebra, with the hypotheses of the criterion. -/
structure Data where
  /-- The graded pieces. -/
  D : ℕ → Submodule K A
  /-- The generators. -/
  x : Fin n → A
  /-- The relation, written `Σ_j ℓ_j x_j`. -/
  ℓ : Fin n → A
  fin : ∀ d, FiniteDimensional K (D d)
  mul_x : ∀ d f, f ∈ D d → ∀ j, f * x j ∈ D (d + 1)
  mul_ℓ : ∀ d h, h ∈ D d → ∀ j, h * ℓ j ∈ D (d + 1)
  gen : ∀ d y, y ∈ D (d + 1) → ∃ f : Fin n → A, (∀ j, f j ∈ D d) ∧ y = ∑ j, f j * x j
  rel : ∑ j, ℓ j * x j = 0
  inj : ∀ d h, h ∈ D d → (∀ j, h * ℓ j = 0) → h = 0
  rank_one : finrank K (D 1) = n * finrank K (D 0)
  rank_rec : ∀ d, finrank K (D (d + 2)) + finrank K (D d) = n * finrank K (D (d + 1))

variable {K A n} (P : Data K A n)

instance (d : ℕ) : FiniteDimensional K (P.D d) := P.fin d

/-- `φ f = Σ_j f_j x_j`, from `D d ^ n` to `D (d + 1)`. -/
noncomputable def Data.phi (d : ℕ) : (Fin n → P.D d) →ₗ[K] P.D (d + 1) where
  toFun f := ⟨∑ j, (f j : A) * P.x j,
    Submodule.sum_mem _ fun j _ => P.mul_x d _ (f j).2 j⟩
  map_add' f g := by ext; simp [add_mul, Finset.sum_add_distrib]
  map_smul' r f := by ext; simp [Finset.smul_sum]

/-- `ψ h = (h ℓ_j)_j`, from `D d` to `D (d + 1) ^ n`. -/
noncomputable def Data.psi (d : ℕ) : P.D d →ₗ[K] (Fin n → P.D (d + 1)) where
  toFun h j := ⟨(h : A) * P.ℓ j, P.mul_ℓ d _ h.2 j⟩
  map_add' h g := by funext j; ext; simp [add_mul]
  map_smul' r h := by funext j; ext; simp

theorem Data.phi_surjective (d : ℕ) : Function.Surjective (P.phi d) := by
  rintro ⟨y, hy⟩
  obtain ⟨f, hf, rfl⟩ := P.gen d y hy
  exact ⟨fun j => ⟨f j, hf j⟩, rfl⟩

theorem Data.psi_injective (d : ℕ) : Function.Injective (P.psi d) := by
  rw [← LinearMap.ker_eq_bot, eq_bot_iff]
  rintro ⟨h, hh⟩ hk
  have hk' : ∀ j, h * P.ℓ j = 0 := fun j => by
    have := congrFun (LinearMap.mem_ker.mp hk) j
    simpa [Data.psi] using congrArg Subtype.val this
  simpa using P.inj d h hh hk'

theorem Data.range_psi_le (d : ℕ) : LinearMap.range (P.psi d) ≤ LinearMap.ker (P.phi (d + 1)) := by
  rintro _ ⟨h, rfl⟩
  rw [LinearMap.mem_ker]
  ext
  simp only [Data.phi, Data.psi, LinearMap.coe_mk, AddHom.coe_mk, Submodule.coe_zero]
  rw [show ∑ j, (h : A) * P.ℓ j * P.x j = (h : A) * ∑ j, P.ℓ j * P.x j by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => mul_assoc _ _ _, P.rel, mul_zero]

theorem Data.finrank_dom (d : ℕ) : finrank K (Fin n → P.D d) = n * finrank K (P.D d) := by
  rw [Module.finrank_pi_fintype]; simp

theorem Data.finrank_ker_phi (d : ℕ) :
    finrank K (LinearMap.ker (P.phi d)) + finrank K (P.D (d + 1)) = n * finrank K (P.D d) := by
  have h := LinearMap.finrank_range_add_finrank_ker (P.phi d)
  rw [LinearMap.range_eq_top.mpr (P.phi_surjective d), finrank_top, finrank_dom] at h
  omega

/-- `ker φ = im ψ` in degree `d + 1`. -/
theorem Data.ker_phi_eq (d : ℕ) : LinearMap.ker (P.phi (d + 1)) = LinearMap.range (P.psi d) := by
  refine (Submodule.eq_of_le_of_finrank_eq (P.range_psi_le d) ?_).symm
  rw [LinearMap.finrank_range_of_inj (P.psi_injective d)]
  have h1 := P.finrank_ker_phi (d + 1)
  have h2 := P.rank_rec d
  have e : finrank K (P.D (d + 1 + 1)) = finrank K (P.D (d + 2)) := rfl
  omega

/-- **Exactness at `D (d + 1) ^ n`.** -/
theorem Data.exact_succ (d : ℕ) (f : Fin n → A) (hf : ∀ j, f j ∈ P.D (d + 1))
    (h0 : ∑ j, f j * P.x j = 0) : ∃ h ∈ P.D d, ∀ j, f j = h * P.ℓ j := by
  have hk : (fun j => (⟨f j, hf j⟩ : P.D (d + 1))) ∈ LinearMap.ker (P.phi (d + 1)) := by
    rw [LinearMap.mem_ker]; ext; simpa [Data.phi] using h0
  rw [P.ker_phi_eq d] at hk
  obtain ⟨⟨h, hh⟩, hψ⟩ := hk
  refine ⟨h, hh, fun j => ?_⟩
  have := congrArg Subtype.val (congrFun hψ j)
  simpa [Data.psi] using this.symm

/-- **Exactness at `D 0 ^ n`:** `φ` is injective in degree `0`. -/
theorem Data.exact_zero (f : Fin n → A) (hf : ∀ j, f j ∈ P.D 0) (h0 : ∑ j, f j * P.x j = 0) :
    f = 0 := by
  have hk0 : finrank K (LinearMap.ker (P.phi 0)) = 0 := by
    have h1 := P.finrank_ker_phi 0
    have h2 := P.rank_one
    have e : finrank K (P.D (0 + 1)) = finrank K (P.D 1) := rfl
    omega
  have hk : (fun j => (⟨f j, hf j⟩ : P.D 0)) ∈ LinearMap.ker (P.phi 0) := by
    rw [LinearMap.mem_ker]; ext; simpa [Data.phi] using h0
  rw [Submodule.finrank_eq_zero] at hk0
  rw [hk0, Submodule.mem_bot] at hk
  funext j
  simpa using congrArg Subtype.val (congrFun hk j)

end KoszulFromHilbert
