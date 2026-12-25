import BraidKnotOctonion.RowsBaseChange

/-!
# Modules of `𝔰𝔩_{m+1}` and change of rings

Let `φ : A → B` be a homomorphism of commutative rings. `oneMap` is the module of `𝔰𝔩_{m+1}` over `B` that comes from a module over `A`, and `coordE_rE` says that the
operators `x_{ab}` on the polynomials in a matrix have the same integer coefficients over both rings.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open GenericSolution QuantumWeight QuantumWeight.QWt

variable {A B : Type*} [CommRing A] [CommRing B] {m n : ℕ}

/-- A module of `𝔰𝔩_{m+1}` over a ring, as a module over another ring. -/
def oneMap {𝓔 𝓔' : Type*} [Ring 𝓔] [Algebra A 𝓔] [Ring 𝓔'] [Algebra B 𝓔'] (φ : A →+* B) (f : 𝓔 →+* 𝓔')
    (hf : ∀ (c : A) x, f (c • x) = φ c • f x) (ρ : QWt (1 : Aˣ) (cartanA m) (fun _ => 1) 𝓔) : QWt (1 : Bˣ) (cartanA m) (fun _ => 1) 𝓔' :=
  map_one (Units.map φ.toMonoidHom) ▸ ρ.map φ f hf

theorem cast_fields {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔] {q q' : Aˣ} (h : q = q') (ρ : QWt q (cartanA m) (fun _ => 1) 𝓔) :
    (h ▸ ρ : QWt q' (cartanA m) (fun _ => 1) 𝓔).E = ρ.E ∧ (h ▸ ρ : QWt q' (cartanA m) (fun _ => 1) 𝓔).F = ρ.F ∧
      (h ▸ ρ : QWt q' (cartanA m) (fun _ => 1) 𝓔).P = ρ.P := by subst h; exact ⟨rfl, rfl, rfl⟩

theorem coordE_rE (φ : A →+* B) (ν : Fin (n + 1) → ℕ) (a b : Fin (m + 1)) : coordE B m ν (rE B m ν a b) = mapEnd φ (coordE A m ν (rE A m ν a b)) := by
  rw [← coordE_rowsMap]; exact congrArg _ (rowsMap_restrict (compat_mE φ a b) _ _).symm

/-- The simple raising and lowering operators, as one family. -/
def simples {A : Type*} (x : Fin (m + 1) → Fin (m + 1) → A) : Fin m ⊕ Fin m → A := Sum.elim (fun i => x i.castSucc i.succ) fun i => x i.succ i.castSucc

end QOU.SchurWeyl.MatrixFock
