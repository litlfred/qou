/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Tactic

/-!
# Charge lies outside the braid image but commutes with it (two strands)

This is a check of one structural claim in the charge discussion, on `V ⊗ V` with
`V` two-dimensional and basis order `11, 12, 21, 22`, over any `[CommRing K]` with unit `q : Kˣ`.

* `Rh`: the balanced `U_q(sl₂)` braid endomorphism on `Fin 4 → K`.
* `Rh_hecke`: `Rh² = (q - q⁻¹) Rh + 1`, the Hecke relation of the paper.
* `KK`: the total Cartan `K ⊗ K = diag(q², 1, 1, q⁻²)`.
* `KK_comm`: `K ⊗ K` commutes with the braid operator, so total charge is conserved by
  every crossing.
* `K1_not_comm`: the one-strand Cartan `K ⊗ 1` does not commute with the braid operator
  when `q² ≠ 1`. So the charge of a single strand is not a braid invariant. Composites
  built from strand Cartans lie outside the braid image.
* `deltaNu_bar`: the defect `(k - k⁻¹)/2` changes sign under `k ↦ k⁻¹`, and the pair
  product of two defects is unchanged.

This is the two-strand case only. The general Jimbo statement (the braid image is the
`U_q(sl₂)` commutant) is cited, not proved here.

No `sorry`.

## References
- [leitner2026] §1 Categorical foundations.
-/

namespace QOU.QuantumObservableUniverse.ChargeCartan

variable {K : Type*} [CommRing K]

/-- The balanced braid endomorphism on `Fin 4 → K`, eigenvalues `q` and `-q⁻¹`. -/
def Rh (q : Kˣ) : Module.End K (Fin 4 → K) where
  toFun v i :=
    match i with
    | 0 => (q : K) * v 0
    | 1 => v 2
    | 2 => v 1 + ((q : K) - (↑q⁻¹ : K)) * v 2
    | 3 => (q : K) * v 3
  map_add' v w := by
    ext i
    fin_cases i <;> simp <;> ring
  map_smul' c v := by
    ext i
    fin_cases i <;> simp <;> ring

/-- Total Cartan `K ⊗ K`. -/
def KK (q : Kˣ) : Module.End K (Fin 4 → K) where
  toFun v i :=
    match i with
    | 0 => (q : K) ^ 2 * v 0
    | 1 => v 1
    | 2 => v 2
    | 3 => (↑q⁻¹ : K) ^ 2 * v 3
  map_add' v w := by
    ext i
    fin_cases i <;> simp <;> ring
  map_smul' c v := by
    ext i
    fin_cases i <;> simp <;> ring

/-- One-strand Cartan `K ⊗ 1`. -/
def K1 (q : Kˣ) : Module.End K (Fin 4 → K) where
  toFun v i :=
    match i with
    | 0 => (q : K) * v 0
    | 1 => (q : K) * v 1
    | 2 => (↑q⁻¹ : K) * v 2
    | 3 => (↑q⁻¹ : K) * v 3
  map_add' v w := by
    ext i
    fin_cases i <;> simp <;> ring
  map_smul' c v := by
    ext i
    fin_cases i <;> simp <;> ring

theorem Rh_hecke (q : Kˣ) :
    Rh q * Rh q = ((q : K) - (↑q⁻¹ : K)) • Rh q + 1 := by
  apply LinearMap.ext
  intro v
  ext i
  fin_cases i <;>
    simp [Rh, Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply]
  · linear_combination (v 0) * q.mul_inv
  · ring
  · ring
  · linear_combination (v 3) * q.mul_inv

theorem KK_comm (q : Kˣ) : KK q * Rh q = Rh q * KK q := by
  ext v i
  fin_cases i <;>
    simp [KK, Rh, Module.End.mul_apply] <;>
    ring

theorem K1_not_comm (q : Kˣ) (h2 : (q : K) ^ 2 ≠ 1) :
    K1 q * Rh q ≠ Rh q * K1 q := by
  intro h
  have hv := congrFun (LinearMap.congr_fun h (fun i => if i = 2 then (1 : K) else 0)) 1
  simp [K1, Rh, Module.End.mul_apply] at hv
  apply h2
  calc (q : K) ^ 2 = (q : K) * (q : K) := sq (q : K)
    _ = (q : K) * (↑q⁻¹ : K) := by rw [hv]
    _ = 1 := q.mul_inv

/-- The defect `(k - k⁻¹)/2` is odd under `k ↦ k⁻¹`; a product of two is even. -/
theorem deltaNu_bar [Invertible (2 : K)] (k l : Kˣ) :
    ((↑k⁻¹ : K) - (↑(k⁻¹⁻¹) : K)) * ⅟(2 : K) = -(((k : K) - (↑k⁻¹ : K)) * ⅟(2 : K)) ∧
      (((↑k⁻¹ : K) - (↑(k⁻¹⁻¹) : K)) * ⅟(2 : K)) *
        (((↑l⁻¹ : K) - (↑(l⁻¹⁻¹) : K)) * ⅟(2 : K)) =
        (((k : K) - (↑k⁻¹ : K)) * ⅟(2 : K)) * (((l : K) - (↑l⁻¹ : K)) * ⅟(2 : K)) := by
  simp only [inv_inv]
  constructor <;> ring

end QOU.QuantumObservableUniverse.ChargeCartan
