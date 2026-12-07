import QOU.Observations.ConnectorVol41Chain
import Mathlib.Tactic

/-!
# Photon closure in `H₃(q)` (statement only)

Owner ruling #10757 (relayed by the M_tower lead). No polarisation reading is made here.

In any algebra over a commutative ring `K` with generators `s₀, s₁` satisfying the Hecke relation
`sᵢ² = h sᵢ + 1`, the inverse is `sᵢ⁻¹ = sᵢ − h` (`hecke_inv`), and the product of two one-generator factors closes
on the four-term photon span `{1, σ₀, σ₁, σ₀σ₁⁻¹}`:

`(1 + a σ₀)(1 + b σ₁) = 1 + (a + h a b) σ₀ + b σ₁ + a b σ₀σ₁⁻¹` (`photon_closure`).

In the corpus `SL(2, ℤ)` image (`ConnectorVol41Chain.ρ`), `ρ(σ₀σ₁⁻¹) = [[2,1],[1,1]]`, the cat map, of trace `3`
(`ρ_V`, `trace_ρ_V`).
-/

namespace QOU.BraidsAndKnots.PhotonHeckeClosure

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- `s − h` is a two-sided inverse of `s` when `s² = h s + 1`. -/
theorem hecke_inv {s : A} {h : K} (hs : s * s = h • s + 1) :
    s * (s - algebraMap K A h) = 1 ∧ (s - algebraMap K A h) * s = 1 := by
  constructor
  · rw [mul_sub, hs, Algebra.smul_def, ← Algebra.commutes]; abel
  · rw [sub_mul, hs, Algebra.smul_def]; abel

/-- **Photon closure**: with `σ₁⁻¹ = σ₁ − h`, the product `(1 + aσ₀)(1 + bσ₁)` lies in the span of
`1, σ₀, σ₁, σ₀σ₁⁻¹`. (An identity in any `K`-algebra; the Hecke relation only identifies `σ₁ − h` as `σ₁⁻¹`.) -/
theorem photon_closure (s₀ s₁ : A) (h a b : K) :
    (1 + a • s₀) * (1 + b • s₁) =
      1 + (a + h * a * b) • s₀ + b • s₁ + (a * b) • (s₀ * (s₁ - algebraMap K A h)) := by
  rw [mul_sub, ← Algebra.commutes, ← Algebra.smul_def]
  simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_smul_comm]
  module

open QOU.Observations.ConnectorVol41Chain Matrix

/-- `ρ(σ₀σ₁⁻¹) = [[2,1],[1,1]]`, the cat map. -/
theorem ρ_V : (ρ V : Matrix (Fin 2) (Fin 2) ℤ) = !![2, 1; 1, 1] := by
  have : ρ V = R * Li⁻¹ := by simp [V]
  rw [this]; sl2_compute

theorem trace_ρ_V : trace (ρ V : Matrix (Fin 2) (Fin 2) ℤ) = 3 := by
  rw [ρ_V]; simp [trace_fin_two_of]

end QOU.BraidsAndKnots.PhotonHeckeClosure
