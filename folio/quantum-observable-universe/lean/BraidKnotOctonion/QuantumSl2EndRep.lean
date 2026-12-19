import BraidKnotOctonion.QuantumSl2RepAlgebra
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.TensorPower.Basic
import Mathlib.LinearAlgebra.Prod

/-!
# `U_q(sl₂)` representations on a module, as endomorphisms

Stage 1–2 of restating the `U_q(sl₂)` representation API of `QuantumSl2Fundamental` over
`Module.End` (owner card 2026-12-13, "Port to Module.End first"). A representation on an
`R`-module `M` is `Alg.RepIn q qi (Module.End R M)` (`QuantumSl2RepAlgebra`): four endomorphisms
`E, F, K, K⁻¹` with `KK⁻¹ = K⁻¹K = 1`, `KEK⁻¹ = q²E`, `KFK⁻¹ = qi²F`, `(q − qi)[E,F] = K − K⁻¹`.
Nothing here chooses a basis.

## Main results

* `EndRep.tensor`: the coproduct on `M ⊗[R] N`, the algebra-level coproduct `Alg.RepIn.tensor`
  pushed along `Module.endTensorEndAlgHom` (`f ⊗ g ↦ TensorProduct.map f g`).
* `EndRep.isEndo_tensor_one`, `EndRep.isEndo_one_tensor`: an operator commuting with one
  factor's action gives `T ⊗ 1` (resp. `1 ⊗ T`) commuting with the tensor product's action.
* `EndRep.transport`: a representation moves along a linear equivalence.
* `EndRep.fund`: the fundamental on `R × R`, with no division.
* `EndRep.powRep`: the `n`-fold tensor power of the fundamental on `⨂[R]^n (R × R)`.

Ring-first: any commutative ring, `q` a unit with named inverse `qi`.
-/

namespace QOU.Mass.QuantumSl2

open TensorProduct

variable {R : Type*} [CommRing R]

/-- **A representation of `U_q(sl₂)` on an `R`-module `M`**: representation data in
`Module.End R M`. -/
abbrev EndRep (q qi : R) (M : Type*) [AddCommGroup M] [Module R M] :=
  Alg.RepIn q qi (Module.End R M)

namespace EndRep

variable {q qi : R} {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]

/-- **The coproduct on `M ⊗[R] N`**: `Δ(E) = E ⊗ K + 1 ⊗ E`, `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`,
`Δ(K^{±1}) = K^{±1} ⊗ K^{±1}`, with `f ⊗ g` acting as `TensorProduct.map f g`. -/
noncomputable def tensor (hqi : q * qi = 1) (ρ : EndRep q qi M) (σ : EndRep q qi N) :
    EndRep q qi (M ⊗[R] N) :=
  (Alg.RepIn.tensor hqi ρ σ).map (Module.endTensorEndAlgHom (R := R) (S := R) (A := R))

theorem isEndo_map {A A' : Type*} [Ring A] [Algebra R A] [Ring A'] [Algebra R A']
    (f : A →ₐ[R] A') (ρ : Alg.RepIn q qi A) {T : A} (hT : ρ.IsEndo T) :
    (ρ.map f).IsEndo (f T) := by
  obtain ⟨hE, hF, hP, hM⟩ := hT
  exact ⟨hE.map f, hF.map f, hP.map f, hM.map f⟩

/-- Operators commuting with the left factor's action extend: `T ⊗ 1`. -/
theorem isEndo_tensor_one (hqi : q * qi = 1) (ρ : EndRep q qi M) (σ : EndRep q qi N)
    {T : Module.End R M} (hT : ρ.IsEndo T) :
    (tensor hqi ρ σ).IsEndo (map T 1) := by
  have h : (Alg.RepIn.tensor hqi ρ σ).IsEndo (T ⊗ₜ[R] (1 : Module.End R N)) := by
    obtain ⟨hE, hF, hP, hM⟩ := hT
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
      simp only [Commute, SemiconjBy, Alg.RepIn.tensor, mul_add, add_mul,
        Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul] <;>
      simp only [hE.eq, hF.eq, hP.eq, hM.eq]
  exact isEndo_map _ _ h

/-- Operators commuting with the right factor's action extend: `1 ⊗ T`. -/
theorem isEndo_one_tensor (hqi : q * qi = 1) (ρ : EndRep q qi M) (σ : EndRep q qi N)
    {T : Module.End R N} (hT : σ.IsEndo T) :
    (tensor hqi ρ σ).IsEndo (map 1 T) := by
  have h : (Alg.RepIn.tensor hqi ρ σ).IsEndo ((1 : Module.End R M) ⊗ₜ[R] T) := by
    obtain ⟨hE, hF, hP, hM⟩ := hT
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
      simp only [Commute, SemiconjBy, Alg.RepIn.tensor, mul_add, add_mul,
        Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul] <;>
      simp only [hE.eq, hF.eq, hP.eq, hM.eq]
  exact isEndo_map _ _ h

/-- **The trivial representation on the ring itself**: `E = F = 0`, `K^{±1} = 1`. -/
def trivial (q qi : R) : EndRep q qi R where
  E := 0
  F := 0
  Kp := 1
  Km := 1
  Kp_Km := mul_one 1
  Km_Kp := mul_one 1
  KE := by simp
  KF := by simp
  EF := by simp

/-- Conjugation by a linear equivalence, as an algebra equivalence of endomorphism algebras. -/
def conjAlgEquiv (e : M ≃ₗ[R] N) : Module.End R M ≃ₐ[R] Module.End R N :=
  AlgEquiv.ofLinearEquiv e.conj (by rw [Module.End.one_eq_id, LinearEquiv.conj_id]; rfl)
    (fun f g => by
      simp only [Module.End.mul_eq_comp]; exact LinearEquiv.conj_comp e g f)

/-- **Transport along a linear equivalence** `e : M ≃ₗ N`: conjugate each generator. -/
def transport (ρ : EndRep q qi M) (e : M ≃ₗ[R] N) : EndRep q qi N :=
  ρ.map (conjAlgEquiv e).toAlgHom

/-- **The fundamental on `R × R`, highest weight on the second coordinate** (the convention of
`QuantumSl2Fundamental.fund`): `K(a, b) = (qi a, q b)`, `E(a, b) = (0, a)`, `F(a, b) = (b, 0)`.
No division is needed: `(q − qi)[E, F] = K − K⁻¹` holds on the nose. -/
def fund (hqi : q * qi = 1) : EndRep q qi (R × R) where
  E := LinearMap.inr R R R ∘ₗ LinearMap.fst R R R
  F := LinearMap.inl R R R ∘ₗ LinearMap.snd R R R
  Kp := LinearMap.prodMap (qi • LinearMap.id) (q • LinearMap.id)
  Km := LinearMap.prodMap (q • LinearMap.id) (qi • LinearMap.id)
  Kp_Km := by
    ext <;> simp [mul_comm qi q, hqi]
  Km_Kp := by
    ext <;> simp [mul_comm qi q, hqi]
  KE := by
    ext <;> simp; ring
  KF := by
    ext <;> simp; ring
  EF := by
    ext <;> simp

/-- **The `n`-fold tensor power of the fundamental**, on `⨂[R]^n (R × R)`, built by
`V^{⊗(n+1)} = V^{⊗n} ⊗ V` through `TensorPower.mulEquiv`. -/
noncomputable def powRep (hqi : q * qi = 1) : (n : ℕ) → EndRep q qi (⨂[R]^n (R × R))
  | 0 => transport (trivial q qi) (PiTensorProduct.isEmptyEquiv (Fin 0)).symm
  | n + 1 => transport (tensor hqi (powRep hqi n) (fund hqi))
      ((TensorProduct.congr (LinearEquiv.refl R _)
        (PiTensorProduct.subsingletonEquiv (R := R) (M := R × R) (0 : Fin 1)).symm).trans
        TensorPower.mulEquiv)

end EndRep

end QOU.Mass.QuantumSl2
