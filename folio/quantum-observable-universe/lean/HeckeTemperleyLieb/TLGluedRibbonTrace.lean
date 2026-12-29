import HeckeTemperleyLieb.TLGluedRibbon
import MathlibExt.RibbonTrace

set_option autoImplicit false

/-!
# The ribbon trace on the glued Temperley–Lieb category: one strand

In the ribbon category `TLMonObj T hε` (`TLGluedRibbon.ribbonCategory`, `δ = A² + A⁻²`,
`ι² = -1`) the quantum dimension of the one-strand object is `δ`:

* `vac_cross_cap`: closing the scaled crossing `ι σ` on two strands with the cup `δ⁻¹ e₀` and the
  cap `e₀` gives the curl `-ι A⁻³` times the cap (`e₀ σ e₀ = -A⁻³ δ e₀`);
* `coevS_braid_evS`: the same in `TLMonObj`, as a scalar on the unit;
* `dimR_strand`: `dimR [0] = δ • 𝟙`. The ribbon trace is computed with the self-duality of the
  strand (`MathlibExt.RibbonTrace.trR_eq_pairing`); the twist `ι A³` cancels the curl;
* `dimR_vpow`, `dimR_incl`: `dimR [n] = δ^{n+1} • 𝟙`, by multiplicativity of the trace.

This is the first step of the categorical S-matrix on the root-of-unity simples (bean `hkmt`).
Ring-first: no division, only `Ring.inverse` of the units `A` and `δ`.

-- Ref: [kauffman1987] https://doi.org/10.1016/0040-9383(87)90009-7
-- Ref: [turaev1994] https://doi.org/10.1515/9783110435221
-/

namespace QOU.HeckeTemperleyLieb.TLGluedBraided
/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
open CategoryTheory MonoidalCategory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLCableBraiding QOU.HeckeTemperleyLieb.TLZigzag
open QOU.HeckeTemperleyLieb.TLRectHom QOU.HeckeTemperleyLieb.TLQuotientTensor
open QOU.HeckeTemperleyLieb.TLQuotientBraiding QOU.HeckeTemperleyLieb.TLGluedAssoc
open QOU.HeckeTemperleyLieb.TLSlideIso QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLNegligible QOU.HeckeTemperleyLieb.TLQuotientModular
open QOU.HeckeTemperleyLieb.TLGluedMonoidal
section RibbonTraceStrand
variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1}
variable {A : K} (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) {ι : K}
include hA hδ

/-- **Cup, crossing, cap on one strand**: `δ⁻¹ e₀ · ι σ · e₀ = -ι A⁻³ e₀`. -/
theorem vac_cross_cap :
    vacIdem (T := T) (hε := hε) ≫ βG hε A ι (GObj.mk 0) (GObj.mk 0) ≫ evG =
      (-(ι * Ring.inverse A ^ 3)) • evG := by
  unfold vacIdem βG evG
  erw [gl_comp 1, gl_comp 1]
  rw [← gl_smul]
  refine gl_congr 1 _ _ _ _ _ _ ?_
  have hg : gen δ 1 0 * gen δ 1 0 = δ • gen δ 1 0 := gen_sq (by norm_num)
  have hC : C δ A 1 0 0 0 = A • 1 - Ring.inverse A • gen δ 1 0 :=
    X_eq (δ := δ) (A := A) (N := 1) (i := 0) (by norm_num)
  have hδu : Ring.inverse δ * δ = 1 := Ring.inverse_mul_cancel δ (IsUnit.of_mul_eq_one (a := δ) ε hε)
  have hAu : Ring.inverse A * A = 1 := Ring.inverse_mul_cancel A hA
  have key : gen δ 1 0 * ((ι ^ ((0 + 1) * (0 + 1)) • C δ A 1 0 0 0 : TLFin K δ 1)) * vacTL δ =
      (-(ι * Ring.inverse A ^ 3)) • gen δ 1 0 := by
    rw [hC, vacTL]
    simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, hg, smul_smul]
    rw [← sub_smul, smul_smul]
    congr 1
    linear_combination (ι * A - ι * Ring.inverse A * δ) * hδu - ι * A * hAu - ι * Ring.inverse A * hδ
  simp only [capQ0, brQ, vacQ]
  rw [← RingCon.coe_mul, ← RingCon.coe_mul, key]
  rfl

omit hA hδ in
/-- The cap `e₀` is `δ` times the vacuum idempotent `δ⁻¹ e₀`. -/
theorem evG_eq_smul_vacIdem : evG (T := T) (hε := hε) = δ • vacIdem := by
  unfold evG vacIdem
  rw [← gl_smul]
  refine gl_congr 1 _ _ _ _ _ _ ?_
  simp only [capQ0, vacQ, vacTL]
  rw [← RingCon.coe_smul, smul_smul, mul_comm, Ring.inverse_mul_cancel δ (IsUnit.of_mul_eq_one (a := δ) ε hε),
    one_smul]

variable (hι : ι ^ 2 = -1)
include hι

/-- The cup, the braiding and the cap of the strand compose to the scalar `-ι A⁻³ δ`. -/
theorem coevS_braid_evS :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    (coevS : 𝟙_ (TLMonObj T hε) ⟶ strand T hε ⊗ strand T hε) ≫ (β_ (strand T hε) (strand T hε)).hom ≫
      (evS : strand T hε ⊗ strand T hε ⟶ 𝟙_ _) = (-(ι * Ring.inverse A ^ 3) * δ) • 𝟙 (𝟙_ _) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  apply TLMonHom.ext
  rw [comp_f, comp_f, smul_f, id_f,
    show (β_ (strand T hε) (strand T hε)).hom.f = _ from mBraid_hom_f hA hδ hι _ _]
  rw [show (coevS (T := T) (hε := hε)).f = vacIdem from rfl,
    show (evS (T := T) (hε := hε)).f = evG from rfl, strand_p]
  erw [tensHom_id, Category.id_comp, vac_cross_cap hA hδ, evG_eq_smul_vacIdem, smul_smul]
  rfl

/-- **The quantum dimension of one strand is `δ`**: the ribbon trace of the identity on `[0]`,
closed with the cup `δ⁻¹ e₀` and cap `e₀`, is `δ` times the identity of the unit. The curl
`−ι A⁻³` from the crossing and the twist `ι A³` cancel because `ι² = −1`. -/
theorem dimR_strand :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR (strand T hε) = δ • 𝟙 (𝟙_ (TLMonObj T hε)) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  rw [MathlibExt.RibbonTrace.dimR, MathlibExt.RibbonTrace.trR_eq_pairing (strand T hε)]
  show coevS ≫ ((𝟙 _ ≫ mTwist hA hδ hι (strand T hε)) ▷ strand T hε) ≫ _ ≫ evS = _
  rw [Category.id_comp, mTwist_strand, MonoidalLinear.smul_whiskerRight, id_whiskerRight,
    Linear.smul_comp, Linear.comp_smul, Category.id_comp, coevS_braid_evS hA hδ hι, smul_smul]
  congr 1
  have hAu : Ring.inverse A * A = 1 := Ring.inverse_mul_cancel A hA
  linear_combination (-(A ^ 3 * Ring.inverse A ^ 3 * δ)) * hι
    + δ * ((Ring.inverse A * A) ^ 2 + Ring.inverse A * A + 1) * hAu

/-- **The quantum dimension of `V^{⊗(n+1)}` is `δ^{n+1}`**, by multiplicativity of the ribbon
trace (`MathlibExt.RibbonTrace.dimR_tensor`) and `dimR_strand`. -/
theorem dimR_vpow (n : ℕ) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR (Vpow T hε n) = δ ^ (n + 1) • 𝟙 (𝟙_ (TLMonObj T hε)) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  induction n with
  | zero => rw [zero_add, pow_one]; exact dimR_strand hA hδ hι
  | succ n ih =>
    show MathlibExt.RibbonTrace.dimR (Vpow T hε n ⊗ strand T hε) = _
    rw [MathlibExt.RibbonTrace.dimR_tensor, dimR_strand hA hδ hι, ih, Linear.smul_comp,
      Linear.comp_smul, Category.id_comp, smul_smul, ← pow_succ']

/-- **The quantum dimension of `[n]` (`n + 1` strands) is `δ^{n+1}`.** -/
theorem dimR_incl (n : ℕ) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR ((inclG T hε).obj (GObj.mk n)) =
      δ ^ (n + 1) • 𝟙 (𝟙_ (TLMonObj T hε)) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  rw [MathlibExt.RibbonTrace.dimR_iso (vpowIso T hε n), dimR_vpow hA hδ hι]

end RibbonTraceStrand

end QOU.HeckeTemperleyLieb.TLGluedBraided
