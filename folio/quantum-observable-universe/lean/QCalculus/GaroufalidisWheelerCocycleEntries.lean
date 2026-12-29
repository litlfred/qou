/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.EndEntries
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QCalculus.GaroufalidisWheelerSlash

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The cocycle of Garoufalidis and Wheeler in terms of entries

`cocycle_entry`: when the values of the solution are the entries of invertible endomorphisms, the
cocycle at `γ` has the entries of `U(γ·) ∘ diag(j(γ, τ)^(-κ)) ∘ U⁻¹`. Also the products and inverses of
elements of `SL(2, ℤ)` in terms of entries.

-- Ref: [garoufalidis-wheeler-modular] §3, Theorem 1.4.
-/

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

open Module.End
open QOU.QCalculus.GaroufalidisWheelerSlash (jfac actT cocycle slash)
open scoped MatrixGroups

theorem mul_entries (γ σ : SL(2, ℤ)) (i j : Fin 2) : (γ * σ) i j = γ i 0 * σ 0 j + γ i 1 * σ 1 j :=
  Fin.sum_univ_two fun k => γ i k * σ k j

theorem inv_entry (γ : SL(2, ℤ)) : γ⁻¹ 1 0 = -γ 1 0 := by
  have h1 := mul_entries γ⁻¹ γ 1 0
  have h2 := mul_entries γ⁻¹ γ 1 1
  have h3 := QOU.QCalculus.GaroufalidisWheelerSlash.entries_det γ
  rw [inv_mul_cancel] at h1 h2
  simp at h1 h2
  linear_combination -(γ 1 1) * h1 + γ 1 0 * h2 - γ⁻¹ 1 0 * h3

variable {P : Type*} [AddCommGroup P] [Module ℂ P] {r : ℕ}

theorem toMatrix_entry (SeriesParam : Module.End ℂ (Fin r → ℂ)) (i j : Fin r) : LinearMap.toMatrix' SeriesParam i j = entry SeriesParam i j := by
  rw [LinearMap.toMatrix'_apply, entry, show (Pi.single j 1 : Fin r → ℂ) = fun k => if k = j then 1 else 0 from funext fun k => Pi.single_apply j 1 k]

/-- **The cocycle of a family of invertible endomorphisms**, in terms of their entries. -/
theorem cocycle_entry (κ : Fin r → ℤ) {U : ℂ → P → ℂ → Fin r → Fin r → ℂ} {γ : SL(2, ℤ)} {z : ℂ} {u : P} {τ : ℂ} {SeriesParam W' : Module.End ℂ (Fin r → ℂ)}
    (h : ∀ i j, U z u τ i j = entry SeriesParam i j) (h' : ∀ i j, U (z / jfac γ τ) ((jfac γ τ)⁻¹ • u) (actT γ τ) i j = entry W' i j) (hW : IsUnit SeriesParam) (i j : Fin r) :
    cocycle κ U γ z u τ i j = entry (W' * scale (fun i => jfac γ τ ^ (-κ i)) * Ring.inverse SeriesParam) i j := by
  have e0 : U z u τ = LinearMap.toMatrix' SeriesParam := funext fun i => funext fun j => (h i j).trans (toMatrix_entry SeriesParam i j).symm
  letI : Invertible (LinearMap.toMatrix' SeriesParam) := ⟨LinearMap.toMatrix' (Ring.inverse SeriesParam), by
    rw [← LinearMap.toMatrix'_mul, Ring.inverse_mul_cancel _ hW, LinearMap.toMatrix'_one], by
    rw [← LinearMap.toMatrix'_mul, Ring.mul_inverse_cancel _ hW, LinearMap.toMatrix'_one]⟩
  have e1 : (LinearMap.toMatrix' SeriesParam)⁻¹ = LinearMap.toMatrix' (Ring.inverse SeriesParam) := by
    have : ⅟(LinearMap.toMatrix' SeriesParam) = (LinearMap.toMatrix' SeriesParam)⁻¹ := by simp
    exact this.symm
  have e2 : cocycle κ U γ z u τ = slash κ γ U z u τ * LinearMap.toMatrix' (Ring.inverse SeriesParam) := by rw [← e1, ← e0]; rfl
  rw [e2, entry_mul]
  refine (show _ = ∑ k, slash κ γ U z u τ i k * LinearMap.toMatrix' (Ring.inverse SeriesParam) k j from rfl).trans (Finset.sum_congr rfl fun k _ => ?_)
  rw [entry_mul_scale, ← h', ← toMatrix_entry (Ring.inverse SeriesParam)]
  congr 1
  simp [slash]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
