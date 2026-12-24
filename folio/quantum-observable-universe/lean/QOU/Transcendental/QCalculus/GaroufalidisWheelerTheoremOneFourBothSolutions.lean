/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothSolutions.GLowAn

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `modular_both_solutions`

Theorem 1.4 for `U` and `V`, for `|q| < 1` and for `|q| > 1`.

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.4 and §3.2.

Archimedean step: T3 `modular_both_solutions`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero cocycle cutPlane latticeTranslates jfac actT monodromyLawAt_iff)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b U gSol ULocus VLocus InLattice Resonant kappaU kappaV img Mexp Mexp_modular)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (numerator_ne_zero)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta)

open scoped MatrixGroups

variable {n : ℕ}

/-- **Theorem 1.4 on both half planes, for both fundamental solutions** (Garoufalidis–Wheeler). For every `γ ∈ SL(2, ℤ)` one
function `F` on the cut plane of `γ`, analytic in `(z, τ)` off the resonances and finitely many lattice translates and
meromorphic in `z`, is

* for `Im τ > 0` the cocycle of `U` with weights `(0, 1, …, 1)` and the cocycle of `V` with weight `0`;
* for `Im τ < 0` the cocycle of `U` with weights `(0, -1, …, -1)` and the cocycle of `V` with weight `0`, where the solutions
  for `|q| > 1` are read by the conventions of the source.

Each cocycle is compared with `F` on its own domain: the points `(z, p, τ)` where, there and at the image under `γ`, the
series of that solution converge and define a fundamental matrix. The domains of `U` and `V` need not meet: for `r ≥ 2` and
real parameters no point lies in both. The resonant `τ` are excluded. For `γ = -T^k` and `r ≥ 2` no point lies in a domain
together with its image, because `γ` sends `z` to `-z`; the four comparisons are empty there. -/
theorem modular_both_solutions (γ : SL(2, ℤ)) (p : Param n) :
    ∃ S : Finset ℂ, ∃ F : ℂ → ℂ → Fin (n + 1) → Fin (n + 1) → ℂ,
      (∀ z τ, ULocus z p τ → ULocus (img γ z p τ).1 (img γ z p τ).2.1 (img γ z p τ).2.2 → τ ∉ Resonant p → z ∉ latticeTranslates S τ →
        ∀ i j, F z τ i j = cocycle kappaU U γ z p τ i j) ∧
      (∀ z τ, VLocus z p τ → VLocus (img γ z p τ).1 (img γ z p τ).2.1 (img γ z p τ).2.2 → τ ∉ Resonant p → z ∉ latticeTranslates S τ →
        ∀ i j, F z τ i j = cocycle kappaV QOU.QCalculus.GaroufalidisWheelerHypergeometric.V γ z p τ i j) ∧
      (∀ z τ, ULowLocus z p τ → ULowLocus (img γ z p τ).1 (img γ z p τ).2.1 (img γ z p τ).2.2 → τ ∉ Resonant p → z ∉ latticeTranslates S τ →
        ∀ i j, F z τ i j = cocycle (fun i => -kappaU i) ULow γ z p τ i j) ∧
      (∀ z τ, VLowLocus z p τ → VLowLocus (img γ z p τ).1 (img γ z p τ).2.1 (img γ z p τ).2.2 → τ ∉ Resonant p → z ∉ latticeTranslates S τ →
        ∀ i j, F z τ i j = cocycle kappaV VLow γ z p τ i j) ∧
      (∀ τ ∈ cutPlane γ, τ ∉ Resonant p → ∀ z, z ∉ latticeTranslates S τ → ∀ i j, AnalyticAt ℂ (fun x : ℂ × ℂ => F x.1 x.2 i j) (z, τ)) ∧
      ∀ τ ∈ cutPlane γ, τ ∉ Resonant p → ∀ i j, MeromorphicOn (fun z => F z τ i j) Set.univ := by
  obtain ⟨F, an, hM, hF, hL⟩ := half_cut (n := n) γ
  have cut : ∀ τ : ℂ, τ.im ≠ 0 → τ ∈ cutPlane γ := fun τ hτ => by unfold cutPlane; simp only; split_ifs <;> simp [hτ]
  have an2 : ∀ τ ∈ cutPlane γ, τ ∉ Resonant p → ∀ z, z ∉ latticeTranslates {0, -formShift p} τ → ∀ i j, AnalyticAt ℂ (fun x : ℂ × ℂ => entry (F x.1 p x.2) i j) (z, τ) :=
    fun τ hτ hr z hz i j => ana_two ((an z p τ hτ (off_lat hr hz) i j).comp (φ := fun x : ℂ × ℂ => (x.1, p, x.2))
      (analyticAt_fst.prod (analyticAt_const.prod analyticAt_snd)) rfl)
  have cF : ∀ τ : ℂ, τ.im ≠ 0 → τ ∉ Resonant p → ∀ z, z ∉ latticeTranslates {0, -formShift p} τ → ∀ i j, ContinuousAt (fun y => entry (F y p τ) i j) z := fun τ hτ hr z hz i j =>
    ContinuousAt.comp (f := fun y : ℂ => (y, τ)) (g := fun x : ℂ × ℂ => entry (F x.1 p x.2) i j) (an2 τ (cut τ hτ) hr z hz i j).continuousAt (by fun_prop)
  have near : ∀ τ : ℂ, τ.im ≠ 0 → τ ∉ Resonant p → ∀ z, ∀ᶠ y in 𝓝[≠] z, RegularPoint y p τ ∧ PrefactorRegular y p τ ∧ ∀ l, ¬ InLattice (y + p.1 l) τ := fun τ hτ hr z => by
    filter_upwards [lat_isolated_both hτ 0 z, lat_isolated_both hτ (formShift p) z, eventually_all.2 fun k => lat_isolated_both hτ (p.2 k) z, eventually_all.2 fun l => lat_isolated_both hτ (p.1 l) z]
      with y h1 h2 h3 h4 using ⟨⟨hr, by rwa [add_zero] at h1, h2⟩, h3, h4⟩
  have de := QOU.QCalculus.GaroufalidisWheelerConnection.differentiable_e
  have k2 : ∀ τ : ℂ, (scale fun i : Fin (n + 1) => jfac γ τ ^ (-kappaV i)) = 1 := fun τ => by rw [← scale_one]; congr 1
  refine ⟨{0, -formShift p}, fun z τ => entry (F z p τ), fun z τ hU hU' hr hz i j => ?_, fun z τ hV hV' hr hz i j => ?_, fun z τ hU hU' hr hz i j => ?_, fun z τ hV hV' hr hz i j => ?_, an2,
    fun τ hτ hr i j z _ => hM z p τ hτ hr i j⟩
  · have R := off_lat hr hz
    have hE := PrefactorRegular_of hU
    show entry (F z p τ) i j = _
    rw [hF z p τ hU.1 R hE]
    exact (cocycle_entry kappaU (U_eq hU) (U_eq hU') (wronskCont_det hU.1 R.rp (hE.en hU.1 R.rp)) i j).symm
  · have R := off_lat hr hz
    have hj := jfac_ne γ hV.1
    have R' := R.act γ hj
    have uV : IsUnit (ofEntries (QOU.QCalculus.GaroufalidisWheelerHypergeometric.V z p τ)) := unit_of_det hV
    have dv : ∀ i : ℕ, Differentiable ℂ fun y : ℂ => y / jfac γ τ + i * actT γ τ := fun i => by fun_prop
    rw [cocycle_entry kappaV (U := QOU.QCalculus.GaroufalidisWheelerHypergeometric.V) (γ := γ) (fun i j => (entry_ofEntries _ i j).symm) (fun i j => (entry_ofEntries _ i j).symm) uV i j, k2, mul_one]
    refine eq_of_punctured (cF τ hV.1.ne' hr z hz i j) (quot_cont (A := fun y => QOU.QCalculus.GaroufalidisWheelerHypergeometric.V (y / jfac γ τ) ((jfac γ τ)⁻¹ • p) (actT γ τ))
      (B := fun y => QOU.QCalculus.GaroufalidisWheelerHypergeometric.V y p τ)
      (fun i l => gSol_an hV'.1 R'.nr l (dv i) (lat_translate R'.zl 0 (i : ℕ) (by simp only [img]; push_cast; ring)) (hV'.2.1 i).1)
      (fun i l => gSol_an hV.1 hr l (u := fun y => y + (i : ℕ) * τ) (by fun_prop) (lat_translate R.zl 0 (i : ℕ) (by push_cast; ring)) (hV.2.1 i).1) uV i j) ?_
    have op : ∀ (τ : ℂ) (p : Param n) (u : ℂ → ℂ), Differentiable ℂ u → ‖e τ * (∏ k : Fin n, e (p.2 k)) / ((∏ k, a p k) * e (u z))‖ < 1 →
        ∀ᶠ y in 𝓝[≠] z, ‖e τ * (∏ k : Fin n, e (p.2 k)) / ((∏ k, a p k) * e (u y))‖ < 1 := fun τ p u hu hT =>
      ((ContinuousAt.norm (continuousAt_const.div (continuousAt_const.mul (de.comp hu).continuous.continuousAt)
        (mul_ne_zero (Finset.prod_ne_zero_iff.2 fun i _ => a_ne _ _) (e_ne_zero _)))).eventually_lt_const hT).filter_mono nhdsWithin_le_nhds
    filter_upwards [near τ hV.1.ne' hr z, eventually_all.2 fun i : Fin (n + 1) => op τ p (fun y => y + (i : ℕ) * τ) (by fun_prop) (hV.2.1 i).1,
      eventually_all.2 fun i : Fin (n + 1) => op (actT γ τ) ((jfac γ τ)⁻¹ • p) _ (dv i) (hV'.2.1 i).1] with y h1 h2 h3
    rw [hF y p τ hV.1 h1.1 h1.2.1, cocV_up γ hV.1 h1.1 h1.2.1 h1.2.2 h2 h3]
  · have R := off_lat hr hz
    have hE := PrefactorRegular_of_low hU
    have hj := jfac_ne_low γ hU.1
    show entry (F z p τ) i j = _
    rw [hL z p τ hU.1 R hE, cocycle_entry (fun i => -kappaU i) (U := ULow) (γ := γ) (ULow_eq' hU R) (ULow_eq' hU' (R.act γ hj)) (lowerWronsk_unit hU.1 R.rp hE) i j, lowerCocycle]
    simp only [neg_neg]
  · have R := off_lat hr hz
    have hj := jfac_ne_low γ hV.1
    have R' := R.act γ hj
    have uV := hV.2.2.2
    have dv : ∀ i : ℕ, Differentiable ℂ fun y : ℂ => y / jfac γ τ + i * actT γ τ := fun i => by fun_prop
    have integrand := EV_of_low hV
    have hA' := EV_of_low hV'
    rw [cocycle_entry kappaV (U := VLow) (γ := γ) (fun i j => (entry_ofEntries _ i j).symm) (fun i j => (entry_ofEntries _ i j).symm) uV i j, k2, mul_one]
    refine eq_of_punctured (cF τ hV.1.ne hr z hz i j) (quot_cont (A := fun y => VLow (y / jfac γ τ) ((jfac γ τ)⁻¹ • p) (actT γ τ)) (B := fun y => VLow y p τ)
      (fun i l => gLow_an hV'.1 R'.nr l (dv i) (lat_translate R'.zl 0 (i : ℕ) (by simp only [img]; push_cast; ring)) (lat_translate (hA' l) 0 (i : ℕ) (by simp only [img]; push_cast; ring)) (hV'.2.1 i))
      (fun i l => gLow_an hV.1 hr l (u := fun y => y + (i : ℕ) * τ) (by fun_prop) (lat_translate R.zl 0 (i : ℕ) (by push_cast; ring)) (lat_translate (integrand l) 0 (i : ℕ) (by push_cast; ring)) (hV.2.1 i))
      uV i j) ?_
    have op : ∀ u : ℂ → ℂ, Differentiable ℂ u → ‖(e (u z))⁻¹‖ < 1 → ∀ᶠ y in 𝓝[≠] z, ‖(e (u y))⁻¹‖ < 1 := fun u hu hT =>
      ((((de.comp hu).continuous.continuousAt.inv₀ (e_ne_zero _)).norm).eventually_lt_const hT).filter_mono nhdsWithin_le_nhds
    filter_upwards [near τ hV.1.ne hr z, eventually_all.2 fun i : Fin (n + 1) => op (fun y => y + (i : ℕ) * τ) (by fun_prop) (hV.2.1 i),
      eventually_all.2 fun i : Fin (n + 1) => op _ (dv i) (hV'.2.1 i)] with y h1 h2 h3
    rw [hL y p τ hV.1 h1.1 h1.2.1, cocV_low γ hV.1 h1.1 h1.2.1 h1.2.2 h2 h3]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
