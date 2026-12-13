import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.Algebra.Module.LinearMap.End

/-!
# `U_q(sl₂)` representations on a module, as endomorphisms

Stage 1 of restating the `U_q(sl₂)` representation API of `QuantumSl2Fundamental` over
`Module.End` (owner card 2026-12-13, "Port to Module.End first"). A representation on an
`R`-module `M` is four endomorphisms `E, F, K, K⁻¹` with
`KK⁻¹ = K⁻¹K = 1`, `KEK⁻¹ = q²E`, `KFK⁻¹ = qi²F` and `(q − qi)[E,F] = K − K⁻¹`.
Nothing here chooses a basis: the coproduct is `TensorProduct.map`, so the statements hold
for any module over any commutative ring.

## Main results

* `EndRep.tensor`: the coproduct `Δ(E) = E ⊗ K + 1 ⊗ E`, `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`,
  `Δ(K^{±1}) = K^{±1} ⊗ K^{±1}` gives a representation on `M ⊗ N` whenever `q · qi = 1`.
* `EndRep.isEndo_tensor_one`, `EndRep.isEndo_one_tensor`: an operator commuting with one
  factor's action commutes with the tensor product's action after tensoring with `1`.
-/

namespace QOU.Mass.QuantumSl2

open TensorProduct

variable {R : Type*} [CommRing R]

/-- **Representation data of `U_q(sl₂)` on an `R`-module `M`**, with `qi` playing `q⁻¹`. -/
structure EndRep (q qi : R) (M : Type*) [AddCommGroup M] [Module R M] where
  E : Module.End R M
  F : Module.End R M
  Kp : Module.End R M
  Km : Module.End R M
  Kp_Km : Kp * Km = 1
  Km_Kp : Km * Kp = 1
  KE : Kp * E * Km = q ^ 2 • E
  KF : Kp * F * Km = qi ^ 2 • F
  EF : (q - qi) • (E * F - F * E) = Kp - Km

namespace EndRep

variable {q qi : R} {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]

/-- `E K⁻¹ = q² K⁻¹ E`. -/
theorem E_Km (ρ : EndRep q qi M) : ρ.E * ρ.Km = q ^ 2 • (ρ.Km * ρ.E) := by
  have h : ρ.Km * (ρ.Kp * ρ.E * ρ.Km) = ρ.Km * (q ^ 2 • ρ.E) := by rw [ρ.KE]
  rw [mul_smul_comm] at h
  rw [← h, ← mul_assoc, ← mul_assoc, ρ.Km_Kp, one_mul]

/-- `K F = qi² F K`. -/
theorem Kp_F (ρ : EndRep q qi M) : ρ.Kp * ρ.F = qi ^ 2 • (ρ.F * ρ.Kp) := by
  have h : (ρ.Kp * ρ.F * ρ.Km) * ρ.Kp = (qi ^ 2 • ρ.F) * ρ.Kp := by rw [ρ.KF]
  rw [smul_mul_assoc] at h
  rw [← h, mul_assoc, ρ.Km_Kp, mul_one]

/-- `T` commutes with all four generators. -/
def IsEndo (ρ : EndRep q qi M) (T : Module.End R M) : Prop :=
  Commute T ρ.E ∧ Commute T ρ.F ∧ Commute T ρ.Kp ∧ Commute T ρ.Km

theorem map_sub_left (f₁ f₂ : Module.End R M) (g : Module.End R N) :
    map (f₁ - f₂) g = map f₁ g - map f₂ g := by
  rw [eq_sub_iff_add_eq, ← map_add_left, sub_add_cancel]

theorem map_sub_right (f : Module.End R M) (g₁ g₂ : Module.End R N) :
    map f (g₁ - g₂) = map f g₁ - map f g₂ := by
  rw [eq_sub_iff_add_eq, ← map_add_right, sub_add_cancel]

/-- **The coproduct**, `Δ(E) = E ⊗ K + 1 ⊗ E`, `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`,
`Δ(K^{±1}) = K^{±1} ⊗ K^{±1}`, on `M ⊗[R] N`. -/
def tensor (hqi : q * qi = 1) (ρ : EndRep q qi M) (σ : EndRep q qi N) :
    EndRep q qi (M ⊗[R] N) where
  E := map ρ.E σ.Kp + map 1 σ.E
  F := map ρ.F 1 + map ρ.Km σ.F
  Kp := map ρ.Kp σ.Kp
  Km := map ρ.Km σ.Km
  Kp_Km := by rw [← TensorProduct.map_mul, ρ.Kp_Km, σ.Kp_Km, TensorProduct.map_one]
  Km_Kp := by rw [← TensorProduct.map_mul, ρ.Km_Kp, σ.Km_Kp, TensorProduct.map_one]
  KE := by
    simp only [mul_add, add_mul, ← TensorProduct.map_mul, mul_one]
    rw [ρ.KE, σ.KE, mul_assoc σ.Kp σ.Kp σ.Km, σ.Kp_Km, mul_one, ρ.Kp_Km,
      map_smul_left, map_smul_right, smul_add]
  KF := by
    simp only [mul_add, add_mul, ← TensorProduct.map_mul, mul_one]
    rw [ρ.KF, σ.KF, σ.Kp_Km, mul_assoc ρ.Kp ρ.Km ρ.Km, ← mul_assoc ρ.Kp ρ.Km,
      ρ.Kp_Km, one_mul, map_smul_left, map_smul_right, smul_add]
  EF := by
    simp only [mul_add, add_mul, ← TensorProduct.map_mul, mul_one, one_mul]
    have hc : map (ρ.E * ρ.Km) (σ.Kp * σ.F) = map (ρ.Km * ρ.E) (σ.F * σ.Kp) := by
      rw [ρ.E_Km, σ.Kp_F, map_smul_left, map_smul_right, smul_smul, ← mul_pow,
        hqi, one_pow, one_smul]
    have h1 : (q - qi) • (map (ρ.E * ρ.F) σ.Kp - map (ρ.F * ρ.E) σ.Kp)
        = map (ρ.Kp - ρ.Km) σ.Kp := by
      rw [← map_sub_left, ← map_smul_left, ρ.EF]
    have h2 : (q - qi) • (map ρ.Km (σ.E * σ.F) - map ρ.Km (σ.F * σ.E))
        = map ρ.Km (σ.Kp - σ.Km) := by
      rw [← map_sub_right, ← map_smul_right, σ.EF]
    have h3 : map (ρ.Kp - ρ.Km) σ.Kp + map ρ.Km (σ.Kp - σ.Km)
        = map ρ.Kp σ.Kp - map ρ.Km σ.Km := by
      rw [map_sub_left, map_sub_right]; abel
    rw [← h3, ← h1, ← h2, ← smul_add, hc]
    congr 1
    abel

/-- Operators commuting with the left factor's action extend: `T ⊗ 1`. -/
theorem isEndo_tensor_one (hqi : q * qi = 1) (ρ : EndRep q qi M) (σ : EndRep q qi N)
    {T : Module.End R M} (hT : ρ.IsEndo T) :
    (ρ.tensor hqi σ).IsEndo (map T 1) := by
  obtain ⟨hE, hF, hP, hM⟩ := hT
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp only [Commute, SemiconjBy, tensor, mul_add, add_mul, ← TensorProduct.map_mul,
      mul_one, one_mul] <;>
    simp only [hE.eq, hF.eq, hP.eq, hM.eq]

/-- Operators commuting with the right factor's action extend: `1 ⊗ T`. -/
theorem isEndo_one_tensor (hqi : q * qi = 1) (ρ : EndRep q qi M) (σ : EndRep q qi N)
    {T : Module.End R N} (hT : σ.IsEndo T) :
    (ρ.tensor hqi σ).IsEndo (map 1 T) := by
  obtain ⟨hE, hF, hP, hM⟩ := hT
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp only [Commute, SemiconjBy, tensor, mul_add, add_mul, ← TensorProduct.map_mul,
      mul_one, one_mul] <;>
    simp only [hE.eq, hF.eq, hP.eq, hM.eq]

end EndRep

end QOU.Mass.QuantumSl2
