/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.TLKernelEquality

/-!
# The Hecke radical and the Temperley–Lieb kernel at a root of unity

For generic `q`, `TLKernelEquality.mem_tlKernelPulled_iff` identifies the kernel of the
Temperley–Lieb quotient `π ∘ θ : H → TL` (`σ_i ↦ q − e_i`) with the radical of the
Ocneanu trace form.  This file shows that the identification **fails** at the first root of
unity, on three strands.

Let `q⁴ + q² + 1 = 0`, i.e. `q²` is a primitive cube root of unity, `[3]_q = 0`, `δ² = 1`.
The Ocneanu trace `wtrace` is not available there (its seminormal entries have `q^{2d} − 1`
denominators), but the Jimbo trace `jimboTrace` (the normalised quantum trace on
`V^{⊗3}`, `K = diag(1, q²)`) is defined for every `q ≠ 0` with `q² + 1 ≠ 0`, and agrees with
`wtrace` wherever both are defined (`jimboTrace_eq_wtrace`).

## The witness

Put `a_i = σ_i + q⁻¹`.  The quadratic relation gives `a_i σ_i = σ_i a_i = q a_i`, and the
braid relation is equivalent to `a₀a₁a₀ − a₀ = a₁a₀a₁ − a₁` (`a_braid`).  Call this element
`x` (`symm3`, the unnormalised `q`-symmetriser).  Then

* `x σ_i = q x` for both generators, hence `x y = χ(y) x` for every `y`, where `χ` is the
  character `σ_i ↦ q` (`symm3_mul`);
* `jimboTrace(x) = 0` when `q⁴ + q² + 1 = 0` (`jimboTrace_symm3`): by the Markov property
  `tr(a₀) = z + q⁻¹ = (q⁴ + q² + 1) / (q (q² + 1))` with `z = q³/(q²+1)`;
* so `x` is in the radical of the Jimbo trace form (`symm3_mem_rad`);
* but `ρ(x) ≠ 0`: its entry from `|100⟩` to `|001⟩` is `(q² + 1)/q` (`jimbo_symm3_ne_zero`);
* hence `π(θ x) ≠ 0` in `TL₃(δ)`, because `ρ = tlRep ∘ π ∘ θ` holds for every `q ≠ 0`
  (`jimbo_eq_tlRep_comp`).  Its image is the unnormalised Jones–Wenzl element
  `−e₀ − e₁ + e₀e₁ + e₁e₀` (at `δ = 1`).

The headline is `not_rad_le_tlKernel_rootOfUnity`.

## Scope

This file proves the failure at `[3]_q = 0` only. On three strands there is a second failure,
at `[4]_q = 0` (`q⁴ = −1`). The exact three-strand statement, rad = `θ(ker π)` iff
`(q⁴ + q² + 1)(q⁴ + 1) ≠ 0`, is `TLKernelThresholdThree.rad_eq_tlKernel_iff`. For `n`
generators (`n + 1` strands) the threshold is `[k]_q ≠ 0` for `3 ≤ k ≤ n + 2`, proved as
`TLKernelThreshold.rad_eq_tlKernel_iff` (2026-11-27). The identification of `H/rad` with the
semisimple quotient of `TL` (Jones 1983; Goodman–de la Harpe–Jones; Wenzl 1988) is not
formalised.

(Correction, 2026-11-27: this paragraph first gave the range as `2 ≤ k ≤ n + 1`, which is
one short; the `n = 2` Gram determinant `−(q⁴+1)(q⁴+q²+1)⁴/(q²+1)¹⁰` shows the `[4]` factor.)

-- Ref: [jones1983]; [wenzl1988]
-/

namespace QOU.IwahoriHecke.TLKernelRootOfUnity

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.JimboActionKernel QOU.SchurWeyl.JimboKernelGeneric
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebDimCatalan
open QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix
open QOU.IwahoriHecke.TLCarrierBridge QOU.IwahoriHecke.TLKernelConvention
open QOU.MathlibExt.IwahoriHecke QOU.IwahoriHecke.TLKernelEquality

variable {K : Type*} [CommRing K]

section Algebra

variable (q qi : K) (hqi : q * qi = 1)

local notation "H" => Hecke K q qi 2

/-- `a_i = σ_i + qi`, the `q`-eigen-idempotent of `σ_i` up to scale. -/
noncomputable def a (i : Fin 2) : H := Hecke.σ K q qi 2 i + qi • 1

include hqi in
theorem a_mul_σ (i : Fin 2) : a q qi i * Hecke.σ K q qi 2 i = q • a q qi i := by
  have h := Hecke.σ_quadratic_qou K q qi 2 hqi i
  rw [a, add_mul, h, smul_mul_assoc, one_mul, smul_add, smul_smul, hqi, one_smul]
  module

include hqi in
theorem σ_mul_a (i : Fin 2) : Hecke.σ K q qi 2 i * a q qi i = q • a q qi i := by
  have h := Hecke.σ_quadratic_qou K q qi 2 hqi i
  rw [a, mul_add, h, mul_smul_comm, mul_one, smul_add, smul_smul, hqi, one_smul]
  module

include hqi in
/-- The braid relation, rewritten in the `a_i`: `a₀a₁a₀ − a₀ = a₁a₀a₁ − a₁`. -/
theorem a_braid : a q qi 0 * a q qi 1 * a q qi 0 - a q qi 0 =
    a q qi 1 * a q qi 0 * a q qi 1 - a q qi 1 := by
  have hb := Hecke.σ_braid K q qi 2 0 (by norm_num)
  have h0 := Hecke.σ_quadratic_qou K q qi 2 hqi 0
  have h1 := Hecke.σ_quadratic_qou K q qi 2 hqi 1
  have hb' : Hecke.σ K q qi 2 0 * (Hecke.σ K q qi 2 1 * Hecke.σ K q qi 2 0)
      = Hecke.σ K q qi 2 1 * (Hecke.σ K q qi 2 0 * Hecke.σ K q qi 2 1) := by
    simp only [mul_assoc] at hb
    exact hb
  simp only [a, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul,
    smul_add, mul_assoc]
  rw [hb', h0, h1]
  match_scalars <;> first | ring1 | linear_combination hqi | linear_combination -hqi

/-- `x = a₀a₁a₀ − a₀`, the unnormalised `q`-symmetriser of `H₃`. -/
noncomputable def symm3 : H := a q qi 0 * a q qi 1 * a q qi 0 - a q qi 0

include hqi in
theorem symm3_mul_σ (i : Fin 2) : symm3 q qi * Hecke.σ K q qi 2 i = q • symm3 q qi := by
  fin_cases i
  · show (a q qi 0 * a q qi 1 * a q qi 0 - a q qi 0) * Hecke.σ K q qi 2 0 = _
    rw [sub_mul, mul_assoc (a q qi 0 * a q qi 1), a_mul_σ q qi hqi, mul_smul_comm, symm3, smul_sub]
  · show (a q qi 0 * a q qi 1 * a q qi 0 - a q qi 0) * Hecke.σ K q qi 2 1 = _
    rw [a_braid q qi hqi, sub_mul, mul_assoc (a q qi 1 * a q qi 0), a_mul_σ q qi hqi,
      mul_smul_comm, symm3, a_braid q qi hqi, smul_sub]

/-- The character `σ_i ↦ q` of `H` (the trivial, one-row representation). -/
noncomputable def chi : H →ₐ[K] K :=
  Hecke.lift K q qi 2 (fun _ => q)
    (fun _ => by
      simp only [smul_eq_mul, mul_one]
      ring)
    (fun _ _ => rfl) (fun _ _ _ => mul_comm _ _)

@[simp] theorem chi_σ (i : Fin 2) : chi q qi (Hecke.σ K q qi 2 i) = q :=
  Hecke.lift_σ K q qi 2 _ _ _ _ i

include hqi in
/-- **`x y = χ(y) x` for every `y`**: the symmetriser spans a one-dimensional right ideal. -/
theorem symm3_mul (y : H) : symm3 q qi * y = chi q qi y • symm3 q qi := by
  have hy : y ∈ Algebra.adjoin K (Set.range (Hecke.σ K q qi 2)) := by
    rw [HeckeInclusion.adjoin_range_σ_eq_top]; exact Algebra.mem_top
  induction hy using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    rw [chi_σ, symm3_mul_σ q qi hqi]
  | algebraMap r =>
    rw [AlgHom.commutes, Algebra.algebraMap_self, RingHom.id_apply,
      Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one]
  | add y z _ _ hy hz => rw [mul_add, hy, hz, map_add, add_smul]
  | mul y z _ _ hy hz => rw [← mul_assoc, hy, smul_mul_assoc, hz, smul_smul, map_mul]

end Algebra

section Trace

variable (q qi : K) (hqi : q * qi = 1)

/-- `q⁴ + q² + 1 = 0` forces `q² + 1` to be a unit (with inverse `-q²`). -/
theorem isUnit_sq_add_one (hω : q ^ 4 + q ^ 2 + 1 = 0) : IsUnit (q ^ 2 + 1) :=
  IsUnit.of_mul_eq_one (-q ^ 2) (by linear_combination -hω)

/-- `q⁴ + q² + 1 = 0` forces `q² + 1 ≠ 0` in any nontrivial ring. -/
theorem sq_add_one_ne_zero [Nontrivial K] (hω : q ^ 4 + q ^ 2 + 1 = 0) : q ^ 2 + 1 ≠ 0 :=
  (isUnit_sq_add_one q hω).ne_zero

/-- `a₀` comes from the one-generator algebra. -/
theorem a_zero_eq_incl :
    a q qi 0 = heckeIncl K q qi 1 (Hecke.σ K q qi 1 (Fin.last 0) + qi • 1) := by
  rw [map_add, map_smul, map_one, heckeIncl_σ]
  rfl

theorem a_one_eq : a q qi 1 = Hecke.σ K q qi 2 (Fin.last 1) + qi • 1 := rfl

include hqi in
theorem a_mul_self (i : Fin 2) : a q qi i * a q qi i = (q + qi) • a q qi i := by
  conv_lhs => rw [show a q qi i = Hecke.σ K q qi 2 i + qi • 1 from rfl, mul_add]
  rw [← a, a_mul_σ q qi hqi, mul_smul_comm, mul_one, add_smul]

include hqi in
/-- **The Jimbo trace of the symmetriser vanishes at `q⁴ + q² + 1 = 0`.**  By the Markov
property, `tr(a₀) = z + qi = (q⁴ + q² + 1)/(q(q² + 1))`, and every term of `tr(x)` carries
this factor. -/
theorem jimboTrace_symm3 (hω : q ^ 4 + q ^ 2 + 1 = 0) :
    jimboTraceOf q qi hqi 2 (symm3 q qi) = 0 := by
  have hq21 := isUnit_sq_add_one q hω
  let T := jimboMarkovOf q qi hqi hq21
  have hT : ∀ n x, jimboTraceOf q qi hqi n x = T.tr n x := fun _ _ => rfl
  set b : Hecke K q qi 1 := Hecke.σ K q qi 1 (Fin.last 0) + qi • 1 with hb
  have hinv := Ring.mul_inverse_cancel (q ^ 2 + 1) hq21
  have hb0 : T.tr 1 b = 0 := by
    rw [hb, map_add, map_smul, T.param_eq, T.tr_one, smul_eq_mul, mul_one]
    linear_combination qi * Ring.inverse (q ^ 2 + 1) * hω -
      Ring.inverse (q ^ 2 + 1) * q ^ 3 * hqi - qi * hinv
  have ha0 : T.tr 2 (a q qi 0) = 0 := by rw [a_zero_eq_incl, ← hb, T.tr_incl, hb0]
  have ha01 : T.tr 2 (a q qi 0 * a q qi 1) = 0 := by
    rw [a_zero_eq_incl, ← hb, a_one_eq, mul_add, map_add, T.tr_markov, mul_smul_comm, mul_one,
      map_smul, T.tr_incl, hb0, mul_zero, smul_zero, add_zero]
  rw [hT, symm3, map_sub, T.tr_cyclic, ← mul_assoc, a_mul_self q qi hqi, smul_mul_assoc, map_smul,
    ha01, ha0, smul_zero, sub_zero]

include hqi in
/-- **The symmetriser lies in the radical of the Jimbo trace form at `q⁴ + q² + 1 = 0`.** -/
theorem symm3_mem_rad (hω : q ^ 4 + q ^ 2 + 1 = 0) (y : Hecke K q qi 2) :
    jimboTraceOf q qi hqi 2 (symm3 q qi * y) = 0 := by
  rw [symm3_mul q qi hqi, map_smul, jimboTrace_symm3 q qi hqi hω, smul_zero]

end Trace

section Matrix

variable (q qi : K) (hqi : q * qi = 1)

/-- A sum over the basis states of `V^{⊗3}`, written out site by site. -/
theorem sum_states (f : (Fin 3 → Fin 2) → K) :
    ∑ c, f c = ∑ i : Fin 2, ∑ j : Fin 2, ∑ k : Fin 2, f ![i, j, k] := by
  rw [← (Fin.consEquiv fun _ : Fin 3 => Fin 2).sum_comp, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← (Fin.consEquiv fun _ : Fin 2 => Fin 2).sum_comp, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← (Fin.consEquiv fun _ : Fin 1 => Fin 2).sum_comp, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [Fintype.sum_unique]
  congr 1

theorem jimbo_a (i : Fin 2) :
    jimboOf q qi hqi 2 (a q qi i) = strandBraid q qi i + qi • 1 := by
  rw [a, map_add, map_smul, map_one, jimboOf_σ]

/-- **The entry of `ρ(x)` from `|100⟩` to `|001⟩` is `q + qi`.** -/
theorem jimbo_symm3_apply :
    jimboOf q qi hqi 2 (symm3 q qi) ![0, 0, 1] ![1, 0, 0] = q + qi := by
  rw [symm3, map_sub, map_mul, map_mul, jimbo_a, jimbo_a]
  simp [Matrix.mul_apply, sum_states, strandBraid, braidAt, embedPair_apply, rCheck_apply,
    Fin.sum_univ_two, Matrix.one_apply, Fin.forall_fin_succ]

include hqi in
theorem jimbo_symm3_ne_zero [Nontrivial K] (hω : q ^ 4 + q ^ 2 + 1 = 0) :
    jimboOf q qi hqi 2 (symm3 q qi) ≠ 0 := by
  intro h
  have h1 := jimbo_symm3_apply q qi hqi
  rw [h, Matrix.zero_apply] at h1
  have h2 : q ^ 2 + 1 = 0 := by
    linear_combination -q * h1 - hqi
  exact sq_add_one_ne_zero q hω h2

end Matrix

section TL

variable (q qi : K) (hqi : q * qi = 1)

/-- **The Jimbo action factors through `π ∘ θ` for every unit `q`**, roots of unity
included: `ρ = tlRep ∘ π ∘ θ`.  (`JimboKernelGeneric.jimbo_eq_comp` is the same statement
through `H/rad ≃ TL`, which needs `q` generic.) -/
theorem jimbo_eq_tlRep_comp (m : ℕ) :
    jimboOf q qi hqi m
      = (tlRep (R := K) q qi m hqi).comp
          ((skeinToTLOf hqi m).comp (TLKernelEquality.thetaOf hqi m)) := by
  apply Hecke.hom_ext
  intro i
  rw [AlgHom.comp_apply, AlgHom.comp_apply, skeinToTLOf_theta_σ hqi, map_sub, AlgHom.commutes,
    ← jimboOf_tlE hqi m i, tlEOf, map_sub, AlgHom.commutes, sub_sub_cancel]

/-- **At the first root of unity the Hecke radical is strictly larger than the
Temperley–Lieb kernel.**  Let `q⁴ + q² + 1 = 0` (`q²` a primitive cube root of unity).  The
symmetriser `x = a₀a₁a₀ − a₀ ∈ H₃` lies in the radical of the Jimbo trace form, yet
`π(θ x) ≠ 0` in `TL₃(q + qi)`, i.e. `θ x ∉ tlKernelPulledOf`.  For generic `q` these two
conditions are equivalent (`TLKernelEquality.theta_mem_tlKernelPulled_iff`). -/
theorem not_rad_le_tlKernel_rootOfUnity [Nontrivial K] (hω : q ^ 4 + q ^ 2 + 1 = 0) :
    ∃ x : Hecke K q qi 2, (∀ y, jimboTraceOf q qi hqi 2 (x * y) = 0) ∧
      jimboOf q qi hqi 2 x ≠ 0 ∧ TLKernelEquality.thetaOf hqi 2 x ∉ tlKernelPulledOf hqi 2 := by
  refine ⟨symm3 q qi, symm3_mem_rad q qi hqi hω, jimbo_symm3_ne_zero q qi hqi hω, fun hx => ?_⟩
  apply jimbo_symm3_ne_zero q qi hqi hω
  rw [tlKernelPulledOf, TwoSidedIdeal.mem_ker] at hx
  rw [jimbo_eq_tlRep_comp q qi hqi 2, AlgHom.comp_apply, AlgHom.comp_apply]
  exact (congrArg _ hx).trans (map_zero _)

end TL

end QOU.IwahoriHecke.TLKernelRootOfUnity
