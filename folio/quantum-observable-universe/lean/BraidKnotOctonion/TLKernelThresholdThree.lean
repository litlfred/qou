/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.TLKernelRootOfUnity

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The exact threshold on three strands

On `H₃` (two generators), with `q ≠ 0` and `q² + 1 ≠ 0`, the radical of the Jimbo trace form
equals `θ(ker π)` **exactly when `(q⁴ + q² + 1)(q⁴ + 1) ≠ 0`**, i.e. when `[3]_q ≠ 0` and
`[4]_q ≠ 0` (`rad_eq_tlKernel_iff`).

## Method

* `TL₃(δ)` is spanned by `1, e₀, e₁, e₀e₁, e₁e₀` (`tl_mem_span`), for any `δ`.
* The Jimbo trace `τ` factors through `tlRep ∘ π ∘ θ`, and on those five words it takes the
  values `1, ε, ε, ε², ε²`, `ε = q/(q² + 1) = δ⁻¹` (the Jones trace of `e_i`).
* The Gram matrix of `τ` on the five words has entries in `{1, ε, ε²}` and determinant
  `(ε² − 1)⁴(2ε² − 1)`; both factors are nonzero iff `q⁴ + q² + 1 ≠ 0` and `q⁴ + 1 ≠ 0`.
  So under that hypothesis `x ∈ rad` forces `π(θ x) = 0` (`rad_le_tlKernel`).
* Conversely the element `w = [3] − δ(E₀ + E₁) + E₀E₁ + E₁E₀`, `E_i = q − σ_i`
  (`[3]` times the Jones–Wenzl projector), satisfies `ρ(w)ρ(y) = χ(y)ρ(w)`, has
  `τ(w) = (q⁴ + q² + 1)(q⁴ + 1)/(q²(q² + 1)²)`, and `ρ(w) ≠ 0` for every `q`
  (its `|001⟩,|100⟩` entry is `1`).  So when the product vanishes, `w` is in the radical
  and `θ w ∉ tlKernelPulled` (`exists_rad_not_tlKernel`).

Both failures are literature (Jones 1983; Goodman–de la Harpe–Jones): the Markov trace on
`TL` with `m` strands is nondegenerate iff `[k]_q ≠ 0` for `3 ≤ k ≤ m + 1`.  This file proves
`m = 3` by an explicit Gram determinant; every `m` is `TLKernelThreshold.rad_eq_tlKernel_iff`,
which re-derives this statement as `TLKernelThreshold.rad_eq_tlKernel_iff_two`.

-- Ref: [jones1983]; [wenzl1988]
-/

namespace QOU.IwahoriHecke.TLKernelThresholdThree

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.JimboActionKernel QOU.SchurWeyl.JimboKernelGeneric
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebDimCatalan
open QOU.IwahoriHecke.TLCarrierBridge QOU.IwahoriHecke.TLKernelConvention
open QOU.IwahoriHecke.TLKernelEquality QOU.IwahoriHecke.TLKernelRootOfUnity
open QOU.MathlibExt.IwahoriHecke QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix

variable {K : Type*} [CommRing K]

/-! ## `TL₃` is spanned by five words -/

section Span

variable (δ : K)

local notation "TL" => TLFin K δ 2
local notation "ee" => e K δ (adjFin (n := 2))

/-- The five words `1, e₀, e₁, e₀e₁, e₁e₀`. -/
noncomputable def tlw : Fin 5 → TL := ![1, ee 0, ee 1, ee 0 * ee 1, ee 1 * ee 0]

theorem e_sq' (i : Fin 2) : ee i * ee i = δ • ee i := by
  rw [e_sq_fin, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]

theorem e010 : ee 0 * ee 1 * ee 0 = ee 0 := e_adjacent_fin (Or.inl rfl)
theorem e101 : ee 1 * ee 0 * ee 1 = ee 1 := e_adjacent_fin (Or.inr rfl)

theorem e010' : ee 0 * (ee 1 * ee 0) = ee 0 := by rw [← mul_assoc, e010]
theorem e101' : ee 1 * (ee 0 * ee 1) = ee 1 := by rw [← mul_assoc, e101]

theorem tlw_mem (i : Fin 5) : tlw δ i ∈ Submodule.span K (Set.range (tlw δ)) :=
  Submodule.subset_span ⟨i, rfl⟩

theorem tlw_mul_e_mem (i : Fin 5) (j : Fin 2) :
    tlw δ i * ee j ∈ Submodule.span K (Set.range (tlw δ)) := by
  have m1 : ee 0 ∈ Submodule.span K (Set.range (tlw δ)) := tlw_mem δ 1
  have m2 : ee 1 ∈ Submodule.span K (Set.range (tlw δ)) := tlw_mem δ 2
  have m3 : ee 0 * ee 1 ∈ Submodule.span K (Set.range (tlw δ)) := tlw_mem δ 3
  have m4 : ee 1 * ee 0 ∈ Submodule.span K (Set.range (tlw δ)) := tlw_mem δ 4
  fin_cases i <;> fin_cases j
  · show (1 : TL) * ee 0 ∈ _; rw [one_mul]; exact m1
  · show (1 : TL) * ee 1 ∈ _; rw [one_mul]; exact m2
  · show ee 0 * ee 0 ∈ _; rw [e_sq']; exact Submodule.smul_mem _ _ m1
  · show ee 0 * ee 1 ∈ _; exact m3
  · show ee 1 * ee 0 ∈ _; exact m4
  · show ee 1 * ee 1 ∈ _; rw [e_sq']; exact Submodule.smul_mem _ _ m2
  · show ee 0 * ee 1 * ee 0 ∈ _; rw [e010]; exact m1
  · show ee 0 * ee 1 * ee 1 ∈ _; rw [mul_assoc, e_sq', mul_smul_comm]
    exact Submodule.smul_mem _ _ m3
  · show ee 1 * ee 0 * ee 0 ∈ _; rw [mul_assoc, e_sq', mul_smul_comm]
    exact Submodule.smul_mem _ _ m4
  · show ee 1 * ee 0 * ee 1 ∈ _; rw [e101]; exact m2

theorem tl_adjoin_eq_top : Algebra.adjoin K (Set.range ee) = ⊤ := by
  have h := congrArg (Subalgebra.map (RingQuot.mkAlgHom K (Rel K δ (adjFin (n := 2)))))
    (FreeAlgebra.adjoin_range_ι K (Fin 2))
  rw [AlgHom.map_adjoin, ← Set.range_comp, Algebra.map_top] at h
  rw [show ee = (RingQuot.mkAlgHom K (Rel K δ (adjFin (n := 2)))) ∘ FreeAlgebra.ι K from rfl, h,
    AlgHom.range_eq_top]
  exact RingQuot.mkAlgHom_surjective K _

/-- **Every element of `TL₃(δ)` is a combination of the five words.** -/
theorem tl_mem_span (t : TL) : t ∈ Submodule.span K (Set.range (tlw δ)) := by
  have key : ∀ M ∈ Submodule.span K (Set.range (tlw δ)),
      M * t ∈ Submodule.span K (Set.range (tlw δ)) := by
    have ht : t ∈ Algebra.adjoin K (Set.range ee) := by
      rw [tl_adjoin_eq_top]; exact Algebra.mem_top
    induction ht using Algebra.adjoin_induction with
    | mem y hy =>
      obtain ⟨j, rfl⟩ := hy
      intro M hM
      induction hM using Submodule.span_induction with
      | mem z hz => obtain ⟨i, rfl⟩ := hz; exact tlw_mul_e_mem δ i j
      | zero => simp
      | add a b _ _ ha hb => rw [add_mul]; exact Submodule.add_mem _ ha hb
      | smul r a _ ha => rw [smul_mul_assoc]; exact Submodule.smul_mem _ _ ha
    | algebraMap r =>
      intro M hM
      rw [Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one]
      exact Submodule.smul_mem _ _ hM
    | add y z _ _ hy hz => intro M hM; rw [mul_add]; exact Submodule.add_mem _ (hy M hM) (hz M hM)
    | mul y z _ _ hy hz => intro M hM; rw [← mul_assoc]; exact hz _ (hy M hM)
  simpa using key 1 (tlw_mem δ 0)

end Span

/-! ## The Jimbo trace on `TL₃` -/

section Trace

variable (q qi : K) (hqi : q * qi = 1)

local notation "TL" => TLFin K (q + qi) 2
local notation "ee" => e K (q + qi) (adjFin (n := 2))
local notation "Mat" => Matrix (Fin (2 + 1) → Fin 2) (Fin (2 + 1) → Fin 2) K

/-- `ε = q · (q² + 1)⁻¹ = δ⁻¹`, the Jones trace of `e_i` (over a field, `q / (q² + 1)`). -/
noncomputable def eps : K := q * Ring.inverse (q ^ 2 + 1)

include hqi in
theorem delta_mul_eps (hq21 : IsUnit (q ^ 2 + 1)) : (q + qi) * eps q = 1 := by
  rw [eps]
  linear_combination Ring.inverse (q ^ 2 + 1) * hqi + Ring.mul_inverse_cancel (q ^ 2 + 1) hq21

include hqi in
theorem eps_isUnit (hq21 : IsUnit (q ^ 2 + 1)) : IsUnit (eps q) :=
  (IsUnit.of_mul_eq_one qi hqi).mul hq21.ringInverse

/-- The normalised weighted trace on matrices: `jimboTraceOf = Tm ∘ jimboOf`. -/
noncomputable def Tm : Mat →ₗ[K] K := Ring.inverse ((1 + q ^ 2) ^ (2 + 1)) • qtrLin q (2 + 1)

theorem jimboTrace_eq_Tm (y : Hecke K q qi 2) : jimboTraceOf q qi hqi 2 y = Tm q (jimboOf q qi hqi 2 y) :=
  rfl

/-- `tlRep` at `n = 2`. -/
noncomputable def rep : TL →ₐ[K] Mat := tlRep (R := K) q qi 2 hqi

/-- `π ∘ θ`, the Temperley–Lieb quotient map `σ_i ↦ q − e_i`. -/
noncomputable def P : Hecke K q qi 2 →ₐ[K] TL :=
  (skeinToTLOf hqi 2).comp (thetaOf hqi 2)

theorem jimbo_eq_rep_P (y : Hecke K q qi 2) : jimboOf q qi hqi 2 y = rep q qi hqi (P q qi hqi y) := by
  rw [jimbo_eq_tlRep_comp q qi hqi 2]; rfl

theorem P_tlE (i : Fin 2) : P q qi hqi (tlEOf q qi 2 i) = ee i := by
  simp only [P, AlgHom.comp_apply, tlEOf, map_sub, AlgHom.commutes]
  rw [skeinToTLOf_theta_σ hqi 2 i, sub_sub_cancel]

/-- The trace functional on `TL₃`: `tv = Tm ∘ tlRep`. -/
noncomputable def tv : TL →ₗ[K] K := (Tm q).comp (rep q qi hqi).toLinearMap

theorem tv_P (y : Hecke K q qi 2) : tv q qi hqi (P q qi hqi y) = jimboTraceOf q qi hqi 2 y := by
  rw [jimboTrace_eq_Tm, jimbo_eq_rep_P]; rfl

/-! Values of the Jimbo trace, by the Markov property. -/

theorem tlE_zero_eq_incl :
    tlEOf q qi 2 0 = heckeIncl K q qi 1 (tlEOf q qi 1 (Fin.last 0)) := by
  rw [tlEOf, tlEOf, map_sub, AlgHom.commutes, heckeIncl_σ]; rfl

theorem tlE_one_eq : tlEOf q qi 2 1 = algebraMap K _ q - Hecke.σ K q qi 2 (Fin.last 1) := rfl

include hqi in
theorem jimboTrace_tlE (hq21 : IsUnit (q ^ 2 + 1)) :
    jimboTraceOf q qi hqi 2 (tlEOf q qi 2 0) = eps q ∧ jimboTraceOf q qi hqi 2 (tlEOf q qi 2 1) = eps q ∧
      jimboTraceOf q qi hqi 2 (tlEOf q qi 2 0 * tlEOf q qi 2 1) = eps q * eps q ∧
      jimboTraceOf q qi hqi 2 (tlEOf q qi 2 1 * tlEOf q qi 2 0) = eps q * eps q := by
  let T := jimboMarkovOf q qi hqi hq21
  have hT : ∀ n x, jimboTraceOf q qi hqi n x = T.tr n x := fun _ _ => rfl
  have hz : q - q ^ 3 * Ring.inverse (q ^ 2 + 1) = eps q := by
    rw [eps]; linear_combination -q * Ring.mul_inverse_cancel (q ^ 2 + 1) hq21
  have hσ1 : T.tr 2 (Hecke.σ K q qi 2 (Fin.last 1)) = q ^ 3 * Ring.inverse (q ^ 2 + 1) := by
    have h := T.tr_markov 1 1
    rwa [map_one, one_mul, T.tr_one, mul_one] at h
  have halg : ∀ n, T.tr n (algebraMap K _ q) = q := fun n => by
    rw [Algebra.algebraMap_eq_smul_one, map_smul, T.tr_one, smul_eq_mul, mul_one]
  have hE1' : T.tr 1 (tlEOf q qi 1 (Fin.last 0)) = eps q := by
    rw [tlEOf, map_sub, halg, T.param_eq, hz]
  have hE0 : T.tr 2 (tlEOf q qi 2 0) = eps q := by rw [tlE_zero_eq_incl, T.tr_incl, hE1']
  have hE1 : T.tr 2 (tlEOf q qi 2 1) = eps q := by rw [tlE_one_eq, map_sub, halg, hσ1, hz]
  have hE01 : T.tr 2 (tlEOf q qi 2 0 * tlEOf q qi 2 1) = eps q * eps q := by
    rw [tlE_zero_eq_incl, tlE_one_eq, mul_sub, map_sub, T.tr_markov, Algebra.algebraMap_eq_smul_one,
      mul_smul_comm, mul_one, map_smul, T.tr_incl, hE1', smul_eq_mul, ← hz]
    ring
  refine ⟨hE0, hE1, hE01, ?_⟩
  rw [hT, T.tr_cyclic, ← hT]; exact hE01

/-! The rescaled words `f_i = ε e_i`, idempotent with polynomial-in-`ε` structure constants. -/

/-- `f_i = ε e_i`. -/
noncomputable def ff (i : Fin 2) : TL := eps q • ee i

include hqi in
theorem ff_sq (hq21 : IsUnit (q ^ 2 + 1)) (i : Fin 2) : ff q qi i * ff q qi i = ff q qi i := by
  rw [ff, smul_mul_smul_comm, e_sq', smul_smul]
  congr 1
  linear_combination eps q * delta_mul_eps q qi hqi hq21

theorem ff_010 : ff q qi 0 * ff q qi 1 * ff q qi 0 = (eps q * eps q) • ff q qi 0 := by
  rw [ff, ff, smul_mul_smul_comm, smul_mul_smul_comm, e010, smul_smul]

theorem ff_101 : ff q qi 1 * ff q qi 0 * ff q qi 1 = (eps q * eps q) • ff q qi 1 := by
  rw [ff, ff, smul_mul_smul_comm, smul_mul_smul_comm, e101, smul_smul]

include hqi in
theorem ff_sq_mul (hq21 : IsUnit (q ^ 2 + 1)) (i : Fin 2) (X : TL) :
    ff q qi i * (ff q qi i * X) = ff q qi i * X := by rw [← mul_assoc, ff_sq q qi hqi hq21]

theorem ff_010' : ff q qi 0 * (ff q qi 1 * ff q qi 0) = (eps q * eps q) • ff q qi 0 := by
  rw [← mul_assoc, ff_010]

theorem ff_101' : ff q qi 1 * (ff q qi 0 * ff q qi 1) = (eps q * eps q) • ff q qi 1 := by
  rw [← mul_assoc, ff_101]

theorem P_eps_tlE (i : Fin 2) : P q qi hqi (eps q • tlEOf q qi 2 i) = ff q qi i := by
  rw [map_smul, P_tlE, ff]

include hqi in
theorem tv_ff (hq21 : IsUnit (q ^ 2 + 1)) :
    tv q qi hqi 1 = 1 ∧ tv q qi hqi (ff q qi 0) = eps q ^ 2 ∧ tv q qi hqi (ff q qi 1) = eps q ^ 2 ∧
      tv q qi hqi (ff q qi 0 * ff q qi 1) = eps q ^ 4 ∧ tv q qi hqi (ff q qi 1 * ff q qi 0) = eps q ^ 4 := by
  obtain ⟨h0, h1, h01, h10⟩ := jimboTrace_tlE q qi hqi hq21
  have one : tv q qi hqi 1 = 1 := by
    rw [← map_one (P q qi hqi), tv_P]; exact (jimboMarkovOf q qi hqi hq21).tr_one 2
  refine ⟨one, ?_, ?_, ?_, ?_⟩
  · rw [← P_eps_tlE q qi hqi, tv_P, map_smul, h0, smul_eq_mul]; ring
  · rw [← P_eps_tlE q qi hqi, tv_P, map_smul, h1, smul_eq_mul]; ring
  · rw [← P_eps_tlE q qi hqi, ← P_eps_tlE q qi hqi, ← map_mul, tv_P, smul_mul_smul_comm, map_smul, h01,
      smul_eq_mul]; ring
  · rw [← P_eps_tlE q qi hqi, ← P_eps_tlE q qi hqi, ← map_mul, tv_P, smul_mul_smul_comm, map_smul, h10,
      smul_eq_mul]; ring

/-- The rescaled five words. -/
noncomputable def flw : Fin 5 → TL :=
  ![1, ff q qi 0, ff q qi 1, ff q qi 0 * ff q qi 1, ff q qi 1 * ff q qi 0]

include hqi in
theorem tl_mem_span_flw (hq21 : IsUnit (q ^ 2 + 1)) (t : TL) :
    t ∈ Submodule.span K (Set.range (flw q qi)) := by
  have hε := eps_isUnit q qi hqi hq21
  have m : ∀ i, flw q qi i ∈ Submodule.span K (Set.range (flw q qi)) :=
    fun i => Submodule.subset_span ⟨i, rfl⟩
  have he : ∀ i : Fin 2, ee i = Ring.inverse (eps q) • ff q qi i := fun i => by
    rw [ff, smul_smul, Ring.inverse_mul_cancel _ hε, one_smul]
  have key : Submodule.span K (Set.range (tlw (q + qi))) ≤
      Submodule.span K (Set.range (flw q qi)) := by
    rw [Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    fin_cases i
    · exact m 0
    · show ee 0 ∈ _; rw [he]; exact Submodule.smul_mem _ _ (m 1)
    · show ee 1 ∈ _; rw [he]; exact Submodule.smul_mem _ _ (m 2)
    · show ee 0 * ee 1 ∈ _; rw [he, he, smul_mul_smul_comm]; exact Submodule.smul_mem _ _ (m 3)
    · show ee 1 * ee 0 ∈ _; rw [he, he, smul_mul_smul_comm]; exact Submodule.smul_mem _ _ (m 4)
  exact key (tl_mem_span _ t)

include hqi in
/-- **The Gram matrix of the Jimbo trace on `TL₃` is nonsingular when
`q⁴ + q² + 1` and `q⁴ + 1` are units.** -/
theorem eq_zero_of_tv (hq21 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1))
    (h4 : IsUnit (q ^ 4 + 1)) (t : TL) (ht : ∀ s, tv q qi hqi (t * s) = 0) : t = 0 := by
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun K).mp (tl_mem_span_flw q qi hqi hq21 t)
  rw [Fin.sum_univ_five] at hc
  have ht' : t = c 0 • 1 + c 1 • ff q qi 0 + c 2 • ff q qi 1 + c 3 • (ff q qi 0 * ff q qi 1)
      + c 4 • (ff q qi 1 * ff q qi 0) := hc.symm
  obtain ⟨v1, v2, v3, v4, v5⟩ := tv_ff q qi hqi hq21
  have e0 := ht 1
  have e1 := ht (ff q qi 0)
  have e2 := ht (ff q qi 1)
  have e3 := ht (ff q qi 0 * ff q qi 1)
  have e4 := ht (ff q qi 1 * ff q qi 0)
  rw [ht'] at e0 e1 e2 e3 e4
  simp only [add_mul, smul_mul_assoc, mul_smul_comm, smul_smul, one_mul, mul_one, mul_assoc,
    ff_sq q qi hqi hq21, ff_sq_mul q qi hqi hq21, ff_010', ff_101', map_add, map_smul,
    smul_eq_mul, v1, v2, v3, v4, v5] at e0 e1 e2 e3 e4
  set ε := eps q with hε
  have hε0 : IsUnit ε := eps_isUnit q qi hqi hq21
  have hA : IsUnit (ε ^ 2 - 1) := by
    have : ε ^ 2 - 1 = -(q ^ 4 + q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) ^ 2 := by
      rw [hε, eps]
      linear_combination ((q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) + 1) *
        Ring.mul_inverse_cancel (q ^ 2 + 1) hq21
    rw [this]; exact h3.neg.mul (hq21.ringInverse.pow 2)
  have hB : IsUnit (2 * ε ^ 2 - 1) := by
    have : 2 * ε ^ 2 - 1 = -(q ^ 4 + 1) * Ring.inverse (q ^ 2 + 1) ^ 2 := by
      rw [hε, eps]
      linear_combination ((q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) + 1) *
        Ring.mul_inverse_cancel (q ^ 2 + 1) hq21
    rw [this]; exact h4.neg.mul (hq21.ringInverse.pow 2)
  have hD : IsUnit (ε ^ 4 * (ε ^ 2 - 1) * (2 * ε ^ 2 - 1)) :=
    ((hε0.pow 4).mul hA).mul hB
  have c0 : c 0 = 0 := hD.mul_left_eq_zero.mp <| by
    linear_combination (-ε ^ 4 * (ε ^ 2 - 1)) * e0 - ε ^ 4 * e1 - ε ^ 4 * e2 + ε ^ 4 * e3
      + ε ^ 4 * e4
  have c1 : c 1 = 0 := hD.mul_left_eq_zero.mp <| by
    linear_combination (-ε ^ 4) * e0 + ε ^ 2 * e1 + 2 * ε ^ 4 * e2 - ε ^ 2 * e3 - ε ^ 2 * e4
  have c2 : c 2 = 0 := hD.mul_left_eq_zero.mp <| by
    linear_combination (-ε ^ 4) * e0 + 2 * ε ^ 4 * e1 + ε ^ 2 * e2 - ε ^ 2 * e3 - ε ^ 2 * e4
  have c3 : c 3 = 0 := hD.mul_left_eq_zero.mp <| by
    linear_combination ε ^ 4 * e0 - ε ^ 2 * e1 - ε ^ 2 * e2 + ε ^ 2 * e3 - (ε ^ 2 - 1) * e4
  have c4 : c 4 = 0 := hD.mul_left_eq_zero.mp <| by
    linear_combination ε ^ 4 * e0 - ε ^ 2 * e1 - ε ^ 2 * e2 - (ε ^ 2 - 1) * e3 + ε ^ 2 * e4
  rw [ht', c0, c1, c2, c3, c4]
  simp

end Trace

/-! ## Both inclusions and the witness -/

section Threshold

variable (q qi : K) (hqi : q * qi = 1)

local notation "TL" => TLFin K (q + qi) 2
local notation "ee" => e K (q + qi) (adjFin (n := 2))

theorem mem_tlKernelPulled_iff_P (x : Hecke K q qi 2) :
    thetaOf hqi 2 x ∈ tlKernelPulledOf hqi 2 ↔ P q qi hqi x = 0 := by
  rw [tlKernelPulledOf, TwoSidedIdeal.mem_ker]; rfl

/-- **`θ(ker π) ⊆ rad`, for every unit `q`.** -/
theorem rad_of_tlKernel (x : Hecke K q qi 2) (hx : P q qi hqi x = 0) (y : Hecke K q qi 2) :
    jimboTraceOf q qi hqi 2 (x * y) = 0 := by
  rw [← tv_P, map_mul, hx, zero_mul, map_zero]

include hqi in
/-- **`rad ⊆ θ(ker π)` when `q⁴ + q² + 1` and `q⁴ + 1` are units.** -/
theorem tlKernel_of_rad (hq21 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1))
    (h4 : IsUnit (q ^ 4 + 1)) (x : Hecke K q qi 2)
    (hx : ∀ y, jimboTraceOf q qi hqi 2 (x * y) = 0) : P q qi hqi x = 0 := by
  apply eq_zero_of_tv q qi hqi hq21 h3 h4
  intro s
  have hs : s ∈ Submodule.span K (Set.range (flw q qi)) := tl_mem_span_flw q qi hqi hq21 s
  induction hs using Submodule.span_induction with
  | mem z hz =>
    obtain ⟨i, rfl⟩ := hz
    have hpre : ∀ i, ∃ y, P q qi hqi y = flw q qi i := by
      intro i
      fin_cases i
      · exact ⟨1, map_one _⟩
      · exact ⟨eps q • tlEOf q qi 2 0, P_eps_tlE q qi hqi 0⟩
      · exact ⟨eps q • tlEOf q qi 2 1, P_eps_tlE q qi hqi 1⟩
      · exact ⟨(eps q • tlEOf q qi 2 0) * (eps q • tlEOf q qi 2 1), by
          rw [map_mul, P_eps_tlE, P_eps_tlE]; rfl⟩
      · exact ⟨(eps q • tlEOf q qi 2 1) * (eps q • tlEOf q qi 2 0), by
          rw [map_mul, P_eps_tlE, P_eps_tlE]; rfl⟩
    obtain ⟨y, hy⟩ := hpre i
    rw [← hy, ← map_mul, tv_P, hx]
  | zero => rw [mul_zero, map_zero]
  | add a b _ _ ha hb => rw [mul_add, map_add, ha, hb, add_zero]
  | smul r a _ ha => rw [mul_smul_comm, map_smul, ha, smul_zero]

/-- The witness `w = [3] − δ(E₀ + E₁) + E₀E₁ + E₁E₀` (`[3]` times the Jones–Wenzl
projector), with `[3] = q² + 1 + qi²`, `δ = q + qi`, `E_i = q − σ_i`. -/
noncomputable def jw : Hecke K q qi 2 :=
  (q ^ 2 + 1 + qi ^ 2) • 1 - (q + qi) • (tlEOf q qi 2 0 + tlEOf q qi 2 1)
    + tlEOf q qi 2 0 * tlEOf q qi 2 1 + tlEOf q qi 2 1 * tlEOf q qi 2 0

/-- Its image in `TL₃`. -/
noncomputable def jwT : TL :=
  (q ^ 2 + 1 + qi ^ 2) • 1 - (q + qi) • (ee 0 + ee 1) + ee 0 * ee 1 + ee 1 * ee 0

theorem P_jw : P q qi hqi (jw q qi) = jwT q qi := by
  rw [jw, jwT, map_add, map_add, map_sub, map_smul, map_smul, map_one, map_add, map_mul, map_mul,
    P_tlE, P_tlE]

include hqi in
theorem jwT_mul_e (i : Fin 2) : jwT q qi * ee i = 0 := by
  fin_cases i <;>
  · simp only [jwT, add_mul, sub_mul, smul_mul_assoc, one_mul, mul_assoc, e_sq', e010', e101',
      mul_smul_comm, smul_add, smul_smul, Fin.zero_eta, Fin.mk_one]
    match_scalars <;> first | ring1 | linear_combination (-2 : K) * hqi

include hqi in
theorem jwT_mul (t : TL) : ∃ c : K, jwT q qi * t = c • jwT q qi := by
  have ht : t ∈ Algebra.adjoin K (Set.range ee) := by
    rw [tl_adjoin_eq_top]; exact Algebra.mem_top
  induction ht using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; exact ⟨0, by rw [jwT_mul_e q qi hqi, zero_smul]⟩
  | algebraMap r =>
    exact ⟨r, by rw [Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one]⟩
  | add y z _ _ hy hz =>
    obtain ⟨a, ha⟩ := hy; obtain ⟨b, hb⟩ := hz
    exact ⟨a + b, by rw [mul_add, ha, hb, add_smul]⟩
  | mul y z _ _ hy hz =>
    obtain ⟨a, ha⟩ := hy; obtain ⟨b, hb⟩ := hz
    exact ⟨a * b, by rw [← mul_assoc, ha, smul_mul_assoc, hb, smul_smul]⟩

include hqi in
theorem jimboTrace_jw (hq21 : IsUnit (q ^ 2 + 1)) :
    jimboTraceOf q qi hqi 2 (jw q qi)
      = (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1) * (qi ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2) := by
  obtain ⟨h0, h1, h01, h10⟩ := jimboTrace_tlE q qi hqi hq21
  have h1' : jimboTraceOf q qi hqi 2 1 = 1 := (jimboMarkovOf q qi hqi hq21).tr_one 2
  rw [jw, map_add, map_add, map_sub, map_smul, map_smul, map_add, h0, h1, h01, h10]
  simp only [smul_eq_mul, h1', eps]
  have e21 := Ring.mul_inverse_cancel (q ^ 2 + 1) hq21
  linear_combination (-(Ring.inverse (q ^ 2 + 1))^2*(q^7*qi + q^6 + q^5*qi + q^4 + q^3*qi + 3*q^2 - q*qi + 1)) * hqi
    + (-(Ring.inverse (q ^ 2 + 1))*q^4 - (Ring.inverse (q ^ 2 + 1))*q^2*qi^2 + 2*(Ring.inverse (q ^ 2 + 1))*q*qi - (Ring.inverse (q ^ 2 + 1))*qi^2 - (Ring.inverse (q ^ 2 + 1)) - q^2 - qi^2 - 1) * e21

/-- **`ρ(w) ≠ 0` for every unit `q`**: its `|001⟩,|100⟩` entry is `1`. -/
theorem jimbo_jw_apply : jimboOf q qi hqi 2 (jw q qi) ![0, 0, 1] ![1, 0, 0] = 1 := by
  simp only [jw, tlEOf, map_add, map_sub, map_smul, map_mul, map_one, jimboOf_σ,
    Algebra.algebraMap_eq_smul_one]
  simp [Matrix.mul_apply, sum_states, strandBraid, braidAt, embedPair_apply, rCheck_apply,
    Fin.sum_univ_two, Matrix.one_apply, Fin.forall_fin_succ]

include hqi in
theorem P_jw_ne_zero [Nontrivial K] : P q qi hqi (jw q qi) ≠ 0 := by
  intro h
  have h1 := jimbo_jw_apply q qi hqi
  rw [jimbo_eq_rep_P, h, map_zero, Matrix.zero_apply] at h1
  exact zero_ne_one h1

include hqi in
/-- **When `(q⁴ + q² + 1)(q⁴ + 1) = 0` the radical is strictly larger**: `w` lies in it but
`θ w ∉ tlKernelPulledOf`. -/
theorem exists_rad_not_tlKernel [Nontrivial K] (hq21 : IsUnit (q ^ 2 + 1))
    (h : (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1) = 0) :
    (∀ y, jimboTraceOf q qi hqi 2 (jw q qi * y) = 0) ∧
      thetaOf hqi 2 (jw q qi) ∉ tlKernelPulledOf hqi 2 := by
  refine ⟨fun y => ?_, fun hx => P_jw_ne_zero q qi hqi ((mem_tlKernelPulled_iff_P q qi hqi _).mp hx)⟩
  obtain ⟨c, hc⟩ := jwT_mul q qi hqi (P q qi hqi y)
  rw [← tv_P q qi hqi, map_mul, P_jw, hc, map_smul, ← P_jw q qi hqi, tv_P q qi hqi,
    jimboTrace_jw q qi hqi hq21, h, zero_mul, smul_zero]

include hqi in
/-- **The exact threshold on three strands (unit sufficiency and vanishing necessity).** -/
theorem rad_eq_tlKernel_of_isUnit (hq21 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) (h4 : IsUnit (q ^ 4 + 1)) (x : Hecke K q qi 2) :
    (∀ y, jimboTraceOf q qi hqi 2 (x * y) = 0) ↔ thetaOf hqi 2 x ∈ tlKernelPulledOf hqi 2 := by
  rw [mem_tlKernelPulled_iff_P]
  exact ⟨tlKernel_of_rad q qi hqi hq21 h3 h4 x, rad_of_tlKernel q qi hqi x⟩

include hqi in
/-- **Necessity on three strands**: if `rad = θ(ker π)` over a nontrivial commutative ring with
`q² + 1` a unit, then `q⁴ + q² + 1 ≠ 0` and `q⁴ + 1 ≠ 0`. -/
theorem ne_zero_of_rad_eq_tlKernel [Nontrivial K] (hq21 : IsUnit (q ^ 2 + 1))
    (hall : ∀ x : Hecke K q qi 2, (∀ y, jimboTraceOf q qi hqi 2 (x * y) = 0) ↔
      thetaOf hqi 2 x ∈ tlKernelPulledOf hqi 2) :
    q ^ 4 + q ^ 2 + 1 ≠ 0 ∧ q ^ 4 + 1 ≠ 0 := by
  by_contra hne
  have h : (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1) = 0 := by
    rcases not_and_or.mp hne with h | h <;> simp only [not_not] at h <;> simp [h]
  obtain ⟨hr, hn⟩ := exists_rad_not_tlKernel q qi hqi hq21 h
  exact hn ((hall _).mp hr)

end Threshold

end QOU.IwahoriHecke.TLKernelThresholdThree
