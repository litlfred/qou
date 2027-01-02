/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.TLKernelRootOfUnity

/-!
# The weight of the isospin-3/2 block under the Jimbo trace

On `H₃` the q-symmetriser `x = a₀a₁a₀ − a₀` (`a_i = σ_i + q⁻¹`,
`TLKernelRootOfUnity.symm3`) spans the trivial (one-row, `(3)`) block: `x y = y x = χ(y) x`
for the character `χ : σ_i ↦ q`. When `[3]_q ≠ 0`, `p₃ = x / χ(x)` is the central
idempotent of that block, and the Jimbo (convention-D Ocneanu) trace gives

  `τ(p₃) = (q⁴ + 1)/(q² + 1)²`   (`jimboTrace_p3`).

This is the convention-D value of `y₃`, the weight that the Q_β reduction
(`QBetaChiralityReduction`, audit 2026-11-20 §10) reads off a functional's isospin-3/2
block. The audit measured it with a Python probe over `ℚ(q)`; this file proves it over any
field. It equals `1/2` at `q = 1`.

No measured value enters this file. The comparison with the y₃ the CODATA Q_β would
need lives in the audit and bean, not here.

-- Ref: [jimbo1986]; [wenzl1988]
-/

namespace QOU.IwahoriHecke.HeckeTrivialBlockWeight

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.JimboActionKernel
open QOU.IwahoriHecke.TLKernelRootOfUnity

variable {K : Type*} [CommRing K] (q qi : K) (hqi : q * qi = 1)

local notation "H" => Hecke K q qi 2

include hqi in
theorem σ_mul_symm3 (i : Fin 2) : Hecke.σ K q qi 2 i * symm3 q qi = q • symm3 q qi := by
  fin_cases i
  · show Hecke.σ K q qi 2 0 * (a q qi 0 * a q qi 1 * a q qi 0 - a q qi 0) = _
    rw [mul_sub, ← mul_assoc, ← mul_assoc, σ_mul_a q qi hqi, smul_mul_assoc, smul_mul_assoc,
      symm3, smul_sub]
  · show Hecke.σ K q qi 2 1 * (a q qi 0 * a q qi 1 * a q qi 0 - a q qi 0) = _
    rw [a_braid q qi hqi, mul_sub, ← mul_assoc, ← mul_assoc, σ_mul_a q qi hqi, smul_mul_assoc,
      smul_mul_assoc, symm3, a_braid q qi hqi, smul_sub]

include hqi in
/-- **`y x = χ(y) x`**: together with `symm3_mul`, `x` spans a two-sided ideal on which `H`
acts by the character `χ`. -/
theorem mul_symm3 (y : H) : y * symm3 q qi = chi q qi y • symm3 q qi := by
  have hy : y ∈ Algebra.adjoin K (Set.range (Hecke.σ K q qi 2)) := by
    rw [HeckeInclusion.adjoin_range_σ_eq_top]; exact Algebra.mem_top
  induction hy using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    rw [chi_σ, σ_mul_symm3 q qi hqi]
  | algebraMap r =>
    rw [AlgHom.commutes, Algebra.algebraMap_self, RingHom.id_apply,
      Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
  | add y z _ _ hy hz => rw [add_mul, hy, hz, map_add, add_smul]
  | mul y z _ _ hy hz => rw [mul_assoc, hz, mul_smul_comm, hy, smul_smul, map_mul, mul_comm]

theorem chi_a (i : Fin 2) : chi q qi (a q qi i) = q + qi := by
  rw [a, map_add, chi_σ, map_smul, map_one, smul_eq_mul, mul_one]

/-- `χ(x) = δ³ − δ = [2][3]`, `δ = q + qi`. -/
theorem chi_symm3 : chi q qi (symm3 q qi) = (q + qi) ^ 3 - (q + qi) := by
  rw [symm3, map_sub, map_mul, map_mul, chi_a, chi_a]; ring

include hqi in
/-- `χ(x)` in closed form: `χ(x) = (q² + 1)(q⁴ + q² + 1) · qi³`. -/
theorem chi_symm3_eq : chi q qi (symm3 q qi) = (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * qi ^ 3 := by
  rw [chi_symm3]
  linear_combination (-q ^ 5 * qi ^ 2 - q ^ 4 * qi - 2 * q ^ 3 * qi ^ 2 - q ^ 3 - 2 * q ^ 2 * qi
      - 2 * q * qi ^ 2 + q + qi) * hqi

include hqi in
/-- **`τ(x) = (q⁴ + q² + 1)(q⁴ + 1) · qi³ · (q² + 1)⁻¹`** for every `q · qi = 1` with `q² + 1`
a unit. -/
theorem jimboTrace_symm3_eq (hq21 : IsUnit (q ^ 2 + 1)) :
    jimboTraceOf q qi hqi 2 (symm3 q qi) =
      (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1) * qi ^ 3 * Ring.inverse (q ^ 2 + 1) := by
  set r21 := Ring.inverse (q ^ 2 + 1) with hr21
  have h21 : (q ^ 2 + 1) * r21 = 1 := Ring.mul_inverse_cancel (q ^ 2 + 1) hq21
  let T := jimboMarkovOf q qi hqi hq21
  have hT : ∀ n x, jimboTraceOf q qi hqi n x = T.tr n x := fun _ _ => rfl
  set b : Hecke K q qi 1 := Hecke.σ K q qi 1 (Fin.last 0) + qi • 1 with hb
  set u : K := q ^ 3 * r21 + qi with hu
  have hb0 : T.tr 1 b = u := by
    rw [hb, map_add, map_smul, T.param_eq, T.tr_one, smul_eq_mul, mul_one, ← hr21]
  have ha0 : T.tr 2 (a q qi 0) = u := by rw [a_zero_eq_incl, ← hb, T.tr_incl, hb0]
  have ha01 : T.tr 2 (a q qi 0 * a q qi 1) = u * u := by
    rw [a_zero_eq_incl, ← hb, a_one_eq, mul_add, map_add, T.tr_markov, mul_smul_comm, mul_one,
      map_smul, T.tr_incl, hb0, smul_eq_mul, hu]
    ring
  rw [hT, symm3, map_sub, T.tr_cyclic, ← mul_assoc, a_mul_self q qi hqi, smul_mul_assoc, map_smul,
    ha01, ha0, smul_eq_mul, hu]
  linear_combination (-q ^ 12 * qi ^ 5 * r21 ^ 2 - q ^ 11 * qi ^ 4 * r21 ^ 2
      - 2 * q ^ 10 * qi ^ 5 * r21 ^ 2 + q ^ 10 * qi ^ 5 * r21 - q ^ 10 * qi ^ 3 * r21 ^ 2
      - 2 * q ^ 9 * qi ^ 4 * r21 ^ 2 + q ^ 9 * qi ^ 4 * r21 - q ^ 9 * qi ^ 2 * r21 ^ 2
      - 3 * q ^ 8 * qi ^ 5 * r21 ^ 2 + q ^ 8 * qi ^ 5 * r21 + q ^ 8 * qi ^ 3 * r21
      - q ^ 8 * qi * r21 ^ 2 + q ^ 7 * qi ^ 4 * r21 - q ^ 7 * qi ^ 2 * r21 ^ 2
      - q ^ 7 * r21 ^ 2 - 2 * q ^ 6 * qi ^ 5 * r21 ^ 2 + 2 * q ^ 6 * qi ^ 5 * r21
      + q ^ 6 * qi ^ 3 * r21 ^ 2 - q ^ 6 * qi ^ 3 * r21 - q ^ 6 * qi * r21 ^ 2
      + 2 * q ^ 5 * qi ^ 4 * r21 ^ 2 - q ^ 5 * qi ^ 2 * r21 + q ^ 4 * qi ^ 5 * r21
      - q ^ 4 * qi * r21 + q ^ 3 * qi ^ 4 * r21 ^ 2 + q ^ 3 * qi ^ 4 * r21
      - q ^ 3 * qi ^ 4 - 2 * q ^ 3 * qi ^ 2 * r21 + q ^ 3 * r21 + q ^ 2 * qi ^ 5 * r21
      - q ^ 2 * qi ^ 5 + q ^ 2 * qi ^ 3 * r21 + q * qi ^ 4 * r21 - q * qi ^ 4
      + qi ^ 3 * r21 - qi ^ 3 + qi) * hqi
    + (q ^ 3 * qi ^ 3 * (q ^ 8 * qi ^ 3 * r21 + q ^ 6 * qi ^ 3 * r21 + 2 * q ^ 4 * qi ^ 3 * r21
      - 2 * q ^ 4 * qi * r21 - 3 * q ^ 3 * qi ^ 2 * r21 + q ^ 3 * r21 + q ^ 2 * qi * r21
      - q * qi ^ 2 * r21 - q * qi ^ 2 - qi ^ 3 + qi * r21 + qi)) * h21

/-- The central idempotent of the `(3)` block, `p₃ = χ(x)⁻¹ • x`. -/
noncomputable def p3 : H := Ring.inverse (chi q qi (symm3 q qi)) • symm3 q qi

include hqi in
theorem chi_symm3_isUnit (hq21 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    IsUnit (chi q qi (symm3 q qi)) := by
  rw [chi_symm3_eq q qi hqi]
  have hqiU : IsUnit qi := IsUnit.of_mul_eq_one q (mul_comm q qi ▸ hqi)
  exact (hq21.mul h3).mul (hqiU.pow 3)

include hqi in
theorem chi_symm3_ne_zero [Nontrivial K] (hq21 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) : chi q qi (symm3 q qi) ≠ 0 :=
  (chi_symm3_isUnit q qi hqi hq21 h3).ne_zero

include hqi in
theorem p3_mul_p3 (hq21 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    p3 q qi * p3 q qi = p3 q qi := by
  have hc := chi_symm3_isUnit q qi hqi hq21 h3
  rw [p3, smul_mul_smul_comm, symm3_mul q qi hqi, smul_smul]
  congr 1
  rw [mul_assoc, Ring.inverse_mul_cancel _ hc, mul_one]

include hqi in
/-- `p₃` is central: `p₃ y = y p₃ = χ(y) p₃`. -/
theorem p3_mul (y : H) : p3 q qi * y = chi q qi y • p3 q qi := by
  rw [p3, smul_mul_assoc, symm3_mul q qi hqi, smul_comm]

include hqi in
theorem mul_p3 (y : H) : y * p3 q qi = chi q qi y • p3 q qi := by
  rw [p3, mul_smul_comm, mul_symm3 q qi hqi, smul_comm]

include hqi in
/-- **The convention-D weight of the isospin-3/2 block: `τ(p₃) = (q⁴ + 1) · ((q² + 1)²)⁻¹`.** -/
theorem jimboTrace_p3 (hq21 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    jimboTraceOf q qi hqi 2 (p3 q qi) = (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  have hc := chi_symm3_isUnit q qi hqi hq21 h3
  have h21sq : IsUnit ((q ^ 2 + 1) ^ 2) := hq21.pow 2
  rw [p3, map_smul, jimboTrace_symm3_eq q qi hqi hq21, smul_eq_mul]
  apply (hc.mul h21sq).mul_right_cancel
  have hL : (Ring.inverse (chi q qi (symm3 q qi)) *
      ((q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1) * qi ^ 3 * Ring.inverse (q ^ 2 + 1))) *
      (chi q qi (symm3 q qi) * (q ^ 2 + 1) ^ 2) =
      (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1) * qi ^ 3 * (q ^ 2 + 1) := by
    have e1 := Ring.inverse_mul_cancel _ hc
    have e2 := Ring.inverse_mul_cancel _ hq21
    linear_combination
      ((q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1) * qi ^ 3 * Ring.inverse (q ^ 2 + 1) * (q ^ 2 + 1) ^ 2) * e1 +
      ((q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1) * qi ^ 3 * (q ^ 2 + 1)) * e2
  have hR : ((q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)) *
      (chi q qi (symm3 q qi) * (q ^ 2 + 1) ^ 2) =
      (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1) * qi ^ 3 * (q ^ 2 + 1) := by
    rw [chi_symm3_eq q qi hqi]
    have e3 := Ring.inverse_mul_cancel _ h21sq
    linear_combination
      ((q ^ 4 + 1) * ((q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) * qi ^ 3)) * e3
  rw [hL, hR]

end QOU.IwahoriHecke.HeckeTrivialBlockWeight
