import BraidKnotOctonion.QuantumSl2MarkovTraceEnd
import Mathlib.Tactic.Module

/-!
# The `U_q(sl₂)` invariant is not constant: the trefoil at `N = 2`, over a commutative ring

The invariant of `QuantumSl2MarkovTraceEnd` is `J(β) = θ^{−w(β)} tr(K^{⊗(n+1)} ρ_n(β))`. This
file computes it on the closure of `σ³ ∈ B₂`, the trefoil, in the fundamental colour `N = 2`
(`m = 1`), and shows that its value differs from the value on the unknot.

* `rCheck1_vb10`: on `V₂ ⊗ V₂`, `Ř (v₁ ⊗ v₀) = s⁻¹ v₀ ⊗ v₁ + s⁻¹(q − q⁻¹) v₁ ⊗ v₀`; the other
  three basis vectors are eigen-up-to-flip (`rCheck_vb0`, `rCheck_vbLast`).
* `rCheck1_sq`: the Hecke relation `Ř² = (s − s⁻³) Ř + s⁻²`.
* `rCheck1_hecke`: with `q = s²` and `σ = q^{1/2} Ř = s Ř`, this is the repo's Hecke form
  `(σ − q)(σ + q⁻¹) = 0` (convention §7a).
* `jonesSl2_trefoil`: `J(trefoil) = [2] · (q⁻² + q⁻⁶ − q⁻⁸)`, `q = s²`, `[2] = q + q⁻¹`.
  Up to the variable `t = q²` this is the Jones polynomial `t⁻¹ + t⁻³ − t⁻⁴` of a trefoil.
* `jonesSl2_unknot`: `J(unknot) = [2]`.
* `jonesSl2_trefoil_ne_unknot`: at `s = 2` over `ℚ` the values on the braids `σ³ ∈ B₂` and
  `1 ∈ B₁` differ, so the invariant is not constant. Reading this as "the trefoil and the
  unknot are different knots" also needs Markov's theorem (braids with the same closure are
  related by Markov moves), which is not formalised here (issue #8902).

The trace of `σ³` is computed from the Hecke relation and the two traces the Markov moves
already give: `tr(K⊗K · 1) = [2]²` and `tr(K⊗K · Ř) = θ[2]` (positive stabilisation of the
one-strand identity).

## Base ring (§7c)

`[CommRing R]` with `s * si = 1`, `IsUnit (s² − si²)` and `IsUnit [2]!`; `s⁻¹` is `si`.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. X.6 (the trefoil)
-/

namespace QOU.Mass.QuantumSl2.Trefoil

open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg
open QOU.IwahoriHecke.TensorEmbed (coxA)
open QOU.IwahoriHecke.BraidGroup (BraidGroupN braidGen)
open QOU.Torsion.MassTraceMarkovClass (artinTower)
open QOU.MathlibExt.MarkovMoves
open scoped TensorProduct

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option synthInstance.maxHeartbeats 200000

variable {R : Type*} [CommRing R] {s si : R} (hsi : s * si = 1)

local notation "Ř" => rCheck s si hsi 1

theorem zpowOf_neg_one : zpowOf s si hsi (-1) = si := by
  simpa using zpowOf_neg_natCast s si hsi 1

theorem zpowOf_one : zpowOf s si hsi 1 = s := by
  simpa using zpowOf_natCast s si hsi 1

/-- The one non-monomial column of `Ř` on `V₂ ⊗ V₂`. -/
theorem rCheck1_vb10 :
    Ř (vb 1 1 ⊗ₜ vb 1 0) = si • (vb 1 0 ⊗ₜ vb 1 1) + (si * (s ^ 2 - si ^ 2)) • (vb 1 1 ⊗ₜ vb 1 0) := by
  have hE : irrepE (s ^ 2) (si ^ 2) 1 (vb 1 1) = vb 1 0 := by
    rw [irrepE_vb, dif_neg (by decide)]
    simp
  have hF : irrepF (s ^ 2) (si ^ 2) 1 (vb 1 0) = vb 1 1 := by
    rw [irrepF_vb, dif_pos (by decide)]
    simp
  have hS : emb 1 1 (rSum s si (irrepE (s ^ 2) (si ^ 2) 1) (irrepF (s ^ 2) (si ^ 2) 1) 1)
      (vb 1 1 ⊗ₜ vb 1 0) = vb 1 1 ⊗ₜ vb 1 0 + (s ^ 2 - si ^ 2) • (vb 1 0 ⊗ₜ vb 1 1) := by
    unfold rSum
    rw [Finset.sum_range_succ, Finset.sum_range_one, map_add, LinearMap.add_apply,
      map_smul, map_smul, LinearMap.smul_apply, LinearMap.smul_apply, emb_tmul_apply,
      emb_tmul_apply, rcoefOf_zero, one_smul, pow_zero, pow_zero, pow_one, pow_one, hE, hF,
      Module.End.one_apply, Module.End.one_apply]
    congr 1
    congr 1
    simp [rcoefOf, qfactOf]
  rw [rCheck, Module.End.mul_apply, rMat_eq hsi 1, Module.End.mul_apply, hS, map_add,
    LinearMap.map_smul, cartanTheta_tb, cartanTheta_tb]
  simp only [wt, Fin.val_zero, Fin.val_one, Nat.cast_zero, Nat.cast_one]
  norm_num [zpowOf_neg_one hsi, map_add, LinearMap.map_smul, smul_smul]
  exact congrArg (· • (vb 1 1 ⊗ₜ[R] vb 1 0 : V R 1 ⊗[R] V R 1)) (mul_comm _ _)


theorem rCheck1_vb00 : Ř (vb 1 0 ⊗ₜ vb 1 0) = s • (vb 1 0 ⊗ₜ vb 1 0) := by
  rw [rCheck_vb0]; norm_num [wt, zpowOf_one hsi]

theorem rCheck1_vb01 : Ř (vb 1 0 ⊗ₜ vb 1 1) = si • (vb 1 1 ⊗ₜ vb 1 0) := by
  rw [rCheck_vb0]; norm_num [wt, zpowOf_neg_one hsi]

theorem rCheck1_vb11 : Ř (vb 1 1 ⊗ₜ vb 1 1) = s • (vb 1 1 ⊗ₜ vb 1 1) := by
  have h := rCheck_vbLast hsi 1 1
  rw [show (Fin.last 1 : Fin 2) = 1 from rfl] at h
  rw [h]; norm_num [wt, zpowOf_one hsi]

/-- **The Hecke relation** `Ř² = (s − s⁻³) Ř + s⁻²` on `V₂ ⊗ V₂`. -/
theorem rCheck1_sq : Ř * Ř = (s - si ^ 3) • Ř + si ^ 2 • (1 : Module.End R (V R 1 ⊗[R] V R 1)) := by
  refine ext_tb fun p r => ?_
  rw [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply,
    Module.End.one_apply]
  fin_cases p <;> fin_cases r <;>
    simp only [Fin.zero_eta, Fin.mk_one, rCheck1_vb00 hsi, rCheck1_vb01 hsi, rCheck1_vb10 hsi,
      rCheck1_vb11 hsi, LinearMap.map_smul, map_add, smul_add, smul_smul] <;>
    match_scalars <;> first
    | ring1
    | linear_combination (norm := ring1) si ^ 2 * hsi
    | linear_combination (norm := ring1) (s * si) * hsi
    | linear_combination (norm := ring1) ((s ^ 2 - si ^ 2) * s * si) * hsi

/-- **The repo's Hecke form.** With `q = s²` and `σ = q^{1/2} Ř = s Ř`, the relation
`rCheck1_sq` is `(σ − q)(σ + q⁻¹) = 0`. -/
theorem rCheck1_hecke :
    (s • Ř - (s ^ 2) • (1 : Module.End R (V R 1 ⊗[R] V R 1)))
      * (s • Ř + (si ^ 2) • (1 : Module.End R (V R 1 ⊗[R] V R 1))) = 0 := by
  refine ext_tb fun p r => ?_
  rw [Module.End.mul_apply, LinearMap.zero_apply]
  simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.one_apply]
  fin_cases p <;> fin_cases r <;>
    simp only [Fin.zero_eta, Fin.mk_one, rCheck1_vb00 hsi, rCheck1_vb01 hsi, rCheck1_vb10 hsi,
      rCheck1_vb11 hsi, LinearMap.map_smul, map_add, map_sub, smul_add, smul_sub, smul_smul] <;>
    match_scalars <;> first
    | ring1
    | linear_combination (norm := ring1) (s * si * (s ^ 2 - si ^ 2)) * hsi
    | linear_combination (norm := ring1) (s * si * (s ^ 2 - si ^ 2) ^ 2) * hsi

/-! ### Linearity of the site and trace maps -/

section Linear

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {n : ℕ}

theorem site_add (i j : Fin n) (K K' : ι × ι → ι × ι → R) :
    site i j (K + K') = site i j K + site i j K' := by
  refine LinearMap.ext fun f => funext fun a => ?_
  simp only [site_apply, LinearMap.add_apply, Pi.add_apply, add_mul, Finset.sum_add_distrib]

theorem site_smul (i j : Fin n) (c : R) (K : ι × ι → ι × ι → R) :
    site i j (c • K) = c • site i j K := by
  refine LinearMap.ext fun f => funext fun a => ?_
  simp only [site_apply, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, Finset.mul_sum,
    mul_assoc]

theorem wtrace_add (c : ι → R) (A B : Module.End R ((Fin n → ι) → R)) :
    wtrace c (A + B) = wtrace c A + wtrace c B := by
  simp only [wtrace, coef, LinearMap.add_apply, Pi.add_apply, mul_add, Finset.sum_add_distrib]

theorem wtrace_smul (c : ι → R) (r : R) (A : Module.End R ((Fin n → ι) → R)) :
    wtrace c (r • A) = r * wtrace c A := by
  simp only [wtrace, coef, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => by ring

end Linear

theorem ent_add (f g : Module.End R (V R 1 ⊗[R] V R 1)) : ent (f + g) = ent f + ent g := by
  funext i j; simp [ent]

theorem ent_smul (c : R) (f : Module.End R (V R 1 ⊗[R] V R 1)) : ent (c • f) = c • ent f := by
  funext i j; simp [ent]

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * 1)))

/-- `[2] = q + q⁻¹`, the quantum dimension of `V₂`, as the sum of the weights. -/
theorem sum_qWt : ∑ r : Fin 2, qWt hsi 1 r = s ^ 2 + si ^ 2 := by
  rw [Fin.sum_univ_two]
  simp only [qWt, wt, Fin.val_zero, Fin.val_one, Nat.cast_zero, Nat.cast_one]
  norm_num
  rw [show (-2 : ℤ) = -((2 : ℕ) : ℤ) by norm_num, zpowOf_neg_natCast,
    show (2 : ℤ) = ((2 : ℕ) : ℤ) by norm_num, zpowOf_natCast]

/-- The generator `σ₀ ∈ B₂`. -/
abbrev sig : BraidGroupN 1 := braidGen (coxA 1) 0

/-- `ρ(σ)`, the braiding on the two strands. -/
noncomputable abbrev rho1 : Module.End R ((Fin 2 → Fin 2) → R) := site 0 1 (ent Ř)

theorem rep_sig : ((rCheckRep hsi 1 hu hfact 1 sig :
    (Module.End R ((Fin 2 → Fin 2) → R))ˣ) : Module.End R ((Fin 2 → Fin 2) → R)) = rho1 hsi := by
  rw [rCheckRep_braidGen]
  rfl

private theorem h01 : (0 : Fin 2) ≠ 1 := by decide

/-- `ρ(σ)³ = ((s − s⁻³)² + s⁻²) ρ(σ) + (s − s⁻³) s⁻²`. -/
theorem rho1_cube :
    rho1 hsi ^ 3 = ((s - si ^ 3) ^ 2 + si ^ 2) • rho1 hsi
      + ((s - si ^ 3) * si ^ 2) • (1 : Module.End R ((Fin 2 → Fin 2) → R)) := by
  have hcube : Ř * Ř * Ř = ((s - si ^ 3) ^ 2 + si ^ 2) • Ř
      + ((s - si ^ 3) * si ^ 2) • (1 : Module.End R (V R 1 ⊗[R] V R 1)) := by
    rw [rCheck1_sq hsi, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul, rCheck1_sq hsi]
    module
  rw [pow_succ, sq, site_mul h01, site_mul h01, kmul_ent, kmul_ent, hcube, ent_add, ent_smul,
    ent_smul, site_add, site_smul, site_smul, ← kone_ent, site_one h01]

include hu hfact in
/-- `tr(K⊗K · ρ(σ)) = θ [2]`, by positive stabilisation of the one-strand identity. -/
theorem wtrace_sig :
    wtrace (qWt hsi 1) (rho1 hsi) = s ^ 3 * (s ^ 2 + si ^ 2) := by
  have h := qtrace_stab hsi 1 hu hfact 0 1
  have e3 : zpowOf s si hsi (((1 : ℕ) : ℤ) * (((1 : ℕ) : ℤ) + 2)) = s ^ 3 := by
    rw [show ((1 : ℕ) : ℤ) * (((1 : ℕ) : ℤ) + 2) = ((3 : ℕ) : ℤ) by norm_num, zpowOf_natCast]
  rw [qtrace_one, sum_qWt, map_one, one_mul, e3] at h
  rw [← h, ← rep_sig hsi hu hfact]
  rfl

/-- `tr(K⊗K) = [2]²`. -/
theorem wtrace_one2 :
    wtrace (qWt hsi 1) (1 : Module.End R ((Fin 2 → Fin 2) → R)) = (s ^ 2 + si ^ 2) ^ 2 := by
  simp only [wtrace, siteWt, coef_one, if_true, mul_one]
  rw [← Fintype.prod_sum (fun (_ : Fin 2) (r : Fin 2) => qWt hsi 1 r), Fin.prod_univ_two, sum_qWt]
  ring

/-- The quantum trace of `σ³ ∈ B₂`. -/
theorem qtrace_trefoil :
    qtrace hsi 1 hu hfact ⟨1, sig ^ 3⟩
      = ((s - si ^ 3) ^ 2 + si ^ 2) * (s ^ 3 * (s ^ 2 + si ^ 2))
        + ((s - si ^ 3) * si ^ 2) * (s ^ 2 + si ^ 2) ^ 2 := by
  simp only [qtrace]
  rw [map_pow, Units.val_pow_eq_pow_val, rep_sig hsi hu hfact, rho1_cube, wtrace_add,
    wtrace_smul, wtrace_smul, wtrace_sig hsi hu hfact, wtrace_one2]

theorem writhe_sig_cube :
    Multiplicative.toAdd (artinFraming.w 1 (sig ^ 3)) = 3 := by
  simp [artinFraming, map_pow, sig]

/-- **The trefoil.** `J(σ³) = [2] (q⁻² + q⁻⁶ − q⁻⁸)`, `q = s²`, `q⁻¹ = si²`. -/
theorem jonesSl2_trefoil :
    normalise artinFraming (thetaU hsi 1)⁻¹ 1 (qtrace hsi 1 hu hfact) ⟨1, sig ^ 3⟩
      = (s ^ 2 + si ^ 2) * ((si ^ 2) ^ 2 + (si ^ 2) ^ 6 - (si ^ 2) ^ 8) := by
  rw [normalise_apply, writhe_sig_cube, qtrace_trefoil hsi hu hfact]
  simp only [one_pow, mul_one]
  have hth : ((((thetaU hsi 1)⁻¹ ^ (3 : ℤ)) : Rˣ) : R) = si ^ 9 := by
    rw [← zpow_neg_one, ← zpow_mul, thetaU, ← zpow_mul]
    rw [show ((1 : ℕ) : ℤ) * ((1 : ℕ) + 2) * (-1 * 3) = -((9 : ℕ) : ℤ) by norm_num]
    exact zpowOf_neg_natCast s si hsi 9
  rw [hth]
  linear_combination (norm := ring1) (si ^ 4 * (s ^ 2 + si ^ 2) * (s ^ 4 * si ^ 4 - 2 * s ^ 3 * si ^ 7
    + s ^ 3 * si ^ 3 + s ^ 2 * si ^ 10 + s ^ 2 * si ^ 2 + s * si + si ^ 8 + 1)) * hsi

/-- **The unknot.** `J(1 ∈ B₁) = [2]`. -/
theorem jonesSl2_unknot :
    normalise artinFraming (thetaU hsi 1)⁻¹ 1 (qtrace hsi 1 hu hfact) ⟨0, 1⟩ = s ^ 2 + si ^ 2 := by
  rw [normalise_apply, qtrace_one, sum_qWt]
  simp [artinFraming]

/-- `s = 2`, `si = 1/2` over `ℚ`: the genericity hypotheses at `m = 1`. -/
theorem hsi_two : (2 : ℚ) * (1 / 2) = 1 := by norm_num

theorem hu_two : IsUnit ((2 : ℚ) ^ 2 - (1 / 2) ^ 2) := by
  exact Ne.isUnit (by norm_num)

theorem hfact_two : IsUnit (qfactOf ((2 : ℚ) ^ 2) ((1 / 2) ^ 2) (2 * 1)) := by
  refine Ne.isUnit ?_
  norm_num [qfactOf, qintOf, Finset.prod_range_succ, Finset.sum_range_succ]

/-- **The invariant is not constant.** At `s = 2` its values on the braids `σ³ ∈ B₂` and
`1 ∈ B₁` differ: `69887/262144 ≠ 17/4`. That the trefoil and the unknot are different knots
also needs Markov's theorem, which is not formalised here (issue #8902). -/
theorem jonesSl2_trefoil_ne_unknot :
    normalise artinFraming (thetaU hsi_two 1)⁻¹ 1 (qtrace hsi_two 1 hu_two hfact_two) ⟨1, sig ^ 3⟩
      ≠ normalise artinFraming (thetaU hsi_two 1)⁻¹ 1 (qtrace hsi_two 1 hu_two hfact_two) ⟨0, 1⟩ := by
  rw [jonesSl2_trefoil, jonesSl2_unknot]
  norm_num

end QOU.Mass.QuantumSl2.Trefoil
