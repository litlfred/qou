import QOU.Transcendental.InformationTheory.BraidDensity.CommutantObstruction.JonesIrreducible

/-!
# tl sq

One step of `CommutantObstruction.lean`.

Archimedean step: T3 `tl_sq`
-/

namespace QOU.PathTower

open QOU.InformationTheory QOU.MathlibExt.Braid

section Tensor

open QOU.HeckeTemperleyLieb.TLSpinChainMarkov QOU.MathlibExt.TemperleyLiebSpinChainTwo

/-- The space `(ℂ²)^{⊗(n+1)}` with the spin configurations as an orthonormal basis. -/
abbrev Qubits (n : ℕ) := EuclideanSpace ℂ (Spin n)

variable {q : ℂ} (hq : q ≠ 0) {n : ℕ}

/-- The Temperley–Lieb generator on the tensor power, as a bounded operator. -/
noncomputable def tl (q : ℂ) (i : Fin n) : Qubits n →L[ℂ] Qubits n :=
  LinearMap.toContinuousLinearMap (E := Qubits n) ((WithLp.linearEquiv 2 ℂ (Spin n → ℂ)).symm.conj (Eq q q⁻¹ i))

/-- The operator `K` of the quantum group on the tensor power. -/
noncomputable def cartan (q : ℂ) (n : ℕ) : Qubits n →L[ℂ] Qubits n :=
  LinearMap.toContinuousLinearMap (E := Qubits n) ((WithLp.linearEquiv 2 ℂ (Spin n → ℂ)).symm.conj (Wop q q⁻¹))

include hq

theorem tl_sq (i : Fin n) : tl q i * tl q i = (q + q⁻¹) • tl q i :=
  ContinuousLinearMap.ext fun v => WithLp.ofLp_injective 2 (LinearMap.congr_fun (Eq_sq i) v.ofLp)

end Tensor

end QOU.PathTower
