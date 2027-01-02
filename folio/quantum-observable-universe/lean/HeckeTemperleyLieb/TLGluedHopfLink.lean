import HeckeTemperleyLieb.TLGluedJWDim
import MathlibExt.RibbonPartialTrace

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The Hopf link of a Jones–Wenzl object and the strand

In the ribbon category `TLMonObj T hε` (`δ = A² + A⁻²`, `ι² = -1`):

* `mTwist_cornerM`: on a corner `([n], x)` with `x θ_n = c x` in `TL_{n+1}`, the twist is the
  scalar `ι^{(n+1)²} c`;
* `twist_jwM`: on the Jones–Wenzl object `p_n` it is `ι^{(n+1)²} (A³)^{n+1} A^{n(n+1)}`;
* `twist_capI`, `twist_rem`: the complement of `p_{n+1}` in `p_n ⊗ [0]` has the twist of `p_{n-1}`
  (of the unit when `n = 0`);
* `smul_sR_jw_strand`: the **balancing formula** for `p_n` and the strand,
  `θ_n θ_V · sR(p_n, V) = θ_{n+1} dim p_{n+1} + θ_{n-1} dim p_{n-1}`, from the fusion rule
  `p_n ⊗ [0] ≅ p_{n+1} ⊕ p_{n-1}` (`KaroubiTLJW.fusion_sum`) and
  `MathlibExt.RibbonTrace.smul_sR_eq_split`.

This is the first column of the categorical `S`-matrix on the Jones–Wenzl simples (bean `hkmt`).
Ring-first: no division, only `Ring.inverse` of units.

-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994
-- Ref: [kauffman-lins1994] Kauffman–Lins, Temperley–Lieb Recoupling Theory, Princeton 1994
-/

/-
Copyright (c) 2026 litlfred. All rights reserved.
-/

namespace QOU.HeckeTemperleyLieb.TLGluedBraided

open CategoryTheory MonoidalCategory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLCableBraiding QOU.HeckeTemperleyLieb.TLZigzag
open QOU.HeckeTemperleyLieb.TLRectHom QOU.HeckeTemperleyLieb.TLQuotientTensor
open QOU.HeckeTemperleyLieb.TLQuotientBraiding QOU.HeckeTemperleyLieb.TLGluedAssoc
open QOU.HeckeTemperleyLieb.TLSlideIso QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLNegligible QOU.HeckeTemperleyLieb.TLQuotientModular
open QOU.HeckeTemperleyLieb.TLGluedMonoidal
open QOU.HeckeTemperleyLieb.KaroubiTLJW (iP gL rem capI xF yF)

section HopfLink

variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1}

theorem glE_smul (n : ℕ) (c : K) (x : TLFin K δ n) :
    glE T hε n (c • x) = c • glE T hε n x := by
  unfold glE
  rw [← gl_smul]
  exact gl_congr n _ _ _ _ _ _ (RingCon.coe_smul _ _ _)

variable {A : K} {ι : K}

theorem θG_mk (n : ℕ) :
    θG hε A ι (GObj.mk n : GObj T hε) = ι ^ ((n + 1) * (n + 1)) • glE T hε n (twist δ A n) := by
  unfold θG glE
  rw [← gl_smul]
  rfl

variable (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hι : ι ^ 2 = -1)
include hA hδ hι

/-- **The twist on a corner** `([n], x)` with `x θ_n = c x` is the scalar `ι^{(n+1)²} c`. -/
theorem mTwist_cornerM (n : ℕ) (x : TLFin K δ n) (hx : x * x = x) {c : K}
    (hc : x * twist δ A n = c • x) :
    mTwist hA hδ hι (cornerM T hε n x hx) = (ι ^ ((n + 1) * (n + 1)) * c) • 𝟙 _ := by
  apply TLMonHom.ext
  rw [smul_f, id_f]
  show glE T hε n x ≫ θG hε A ι (GObj.mk n) = _ • glE T hε n x
  rw [θG_mk, Linear.comp_smul, glE_comp, (twist_comm hA hδ n x).eq, hc, glE_smul, smul_smul]

/-- The same, for the balanced structure of `ribbonCategory`. -/
theorem twist_cornerM (n : ℕ) (x : TLFin K δ n) (hx : x * x = x) {c : K}
    (hc : x * twist δ A n = c • x) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.BalancedCategory.twist (cornerM T hε n x hx) = (ι ^ ((n + 1) * (n + 1)) * c) • 𝟙 _ :=
  mTwist_cornerM hA hδ hι n x hx hc

/-- The level-`n` twist eigenvalue of `p_n`. -/
noncomputable abbrev θjw (A : K) (n : ℕ) : K := (A ^ 3) ^ (n + 1) * A ^ (n * (n + 1))

/-- **The twist on the Jones–Wenzl object** `p_n`. -/
theorem twist_jwM (n : ℕ) (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.BalancedCategory.twist (jwM T hε n hg) = (ι ^ ((n + 1) * (n + 1)) * θjw A n) • 𝟙 _ :=
  twist_cornerM hA hδ hι n _ _ (jw_mul_twist (jw_spec_of_isUnit δ n hg))

omit hA hδ hι in
/-- **Murray–von Neumann corners are isomorphic**: `([n], xy) ≅ ([n], yx)` when both are
idempotent, by `yxy` and `xyx`. -/
noncomputable def cornerMvnIso {n : ℕ} (x y : TLFin K δ n) (h₁ : x * y * (x * y) = x * y)
    (h₂ : y * x * (y * x) = y * x) :
    cornerM T hε n (x * y) h₁ ≅ cornerM T hε n (y * x) h₂ where
  hom := ⟨glE T hε n (y * x * y), by
    show glE T hε n (x * y) ≫ glE T hε n (y * x * y) ≫ glE T hε n (y * x) = _
    rw [glE_comp, glE_comp]
    congr 1
    calc y * x * (y * x * y) * (x * y) = y * (x * y * (x * y)) * (x * y) := by noncomm_ring
      _ = y * x * y := by rw [h₁, mul_assoc y, h₁, ← mul_assoc]⟩
  inv := ⟨glE T hε n (x * y * x), by
    show glE T hε n (y * x) ≫ glE T hε n (x * y * x) ≫ glE T hε n (x * y) = _
    rw [glE_comp, glE_comp]
    congr 1
    calc x * y * (x * y * x) * (y * x) = x * (y * x * (y * x)) * (y * x) := by noncomm_ring
      _ = x * y * x := by rw [h₂, mul_assoc x, h₂, ← mul_assoc]⟩
  hom_inv_id := by
    apply TLMonHom.ext
    show glE T hε n (y * x * y) ≫ glE T hε n (x * y * x) = glE T hε n (x * y)
    rw [glE_comp]
    congr 1
    calc x * y * x * (y * x * y) = x * y * (x * y) * (x * y) := by noncomm_ring
      _ = x * y := by rw [h₁, h₁]
  inv_hom_id := by
    apply TLMonHom.ext
    show glE T hε n (x * y * x) ≫ glE T hε n (y * x * y) = glE T hε n (y * x)
    rw [glE_comp]
    congr 1
    calc y * x * y * (x * y * x) = y * x * (y * x) * (y * x) := by noncomm_ring
      _ = y * x := by rw [h₂, h₂]

omit hA hδ hι in
theorem cornerM_congr {n : ℕ} {x y : TLFin K δ n} (hx : x * x = x) (hy : y * y = y) (h : x = y) :
    cornerM T hε n x hx = cornerM T hε n y hy := by
  subst h; rfl

omit hA hδ hι in
theorem cornerM_vacTL : cornerM T hε 1 (vacTL δ) (vacTL_idem (IsUnit.of_mul_eq_one (a := δ) ε hε)) =
    𝟙_ (TLMonObj T hε) := rfl

/-- **The twist on the cap complement** `s_n`: for `n = m + 1` it is that of `p_m` (with the
framing sign `ι^{(m+3)²}`), and for `n = 0` it is `1` (`s_0` is the unit). -/
theorem twist_capI_succ (m : ℕ) (hg : ∀ k ≤ m + 1 + 1, IsUnit (qint δ (k + 1))) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.BalancedCategory.twist
        (cornerM T hε (m + 1 + 1) (capI (m + 1)) (KJ.capI_idem (m + 1) hg)) =
      (ι ^ ((m + 1 + 1 + 1) * (m + 1 + 1 + 1)) * θjw A m) • 𝟙 _ := by
  refine twist_cornerM hA hδ hι _ _ _ ?_
  have hS := jw_spec_of_isUnit δ m (fun k hk => hg k (by omega))
  rw [capI_succ m hg, ← (twist_comm hA hδ _ _).eq, twist_capEmb hA hδ,
    (twist_comm hA hδ _ _).eq, jw_mul_twist hS, capEmb_smul]

theorem twist_capI_zero (hg : ∀ k ≤ 0 + 1, IsUnit (qint δ (k + 1))) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.BalancedCategory.twist
        (cornerM T hε (0 + 1) (capI 0) (KJ.capI_idem 0 hg)) = (1 : K) • 𝟙 _ := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  rw [cornerM_congr _ (vacTL_idem (IsUnit.of_mul_eq_one (a := δ) ε hε)) (capI_zero hg), cornerM_vacTL,
    MathlibExt.BalancedCategory.twist_unit, one_smul]

/-- The complement `r_n` of `p_{n+1}` in `p_n ⊗ [0]` has the twist of `s_n`. -/
theorem twist_rem (n : ℕ) (hg : ∀ k ≤ n + 1, IsUnit (qint δ (k + 1))) {c : K}
    (hc : letI := braidedCategory (T := T) (hε := hε) hA hδ hι
      letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
      MathlibExt.BalancedCategory.twist
        (cornerM T hε (n + 1) (capI n) (KJ.capI_idem n hg)) = c • 𝟙 _) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.BalancedCategory.twist
        (cornerM T hε (n + 1) (rem n) (KJ.rem_idem n hg)) = c • 𝟙 _ := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  have h₁ : xF (δ := δ) n * yF n * (xF n * yF n) = xF n * yF n := by
    rw [KJ.xF_mul_yF n hg, KJ.rem_idem n hg]
  have h₂ : yF (δ := δ) n * xF n * (yF n * xF n) = yF n * xF n := by
    rw [KJ.yF_mul_xF n hg, KJ.capI_idem n hg]
  rw [cornerM_congr _ h₁ (KJ.xF_mul_yF n hg).symm]
  refine MathlibExt.RibbonTrace.twist_eq_smul_of_iso (R := K) (cornerMvnIso _ _ h₁ h₂) ?_
  rwa [cornerM_congr h₂ _ (KJ.yF_mul_xF n hg)]

omit hA hδ hι in
/-- **Fusion with one strand**: `p_n ⊗ V` splits as `p_{n+1} ⊕ r_n`. -/
theorem isSplit_rem (n : ℕ) (hg : ∀ k ≤ n + 1, IsUnit (qint δ (k + 1)))
    (hg' : ∀ k ≤ n, IsUnit (qint δ (k + 1))) :
    MathlibExt.RibbonTrace.IsSplit (jwM T hε n hg' ⊗ strand T hε) (jwM T hε (n + 1) hg)
      (cornerM T hε (n + 1) (rem n) (KJ.rem_idem n hg)) := by
  have hp : (jwM T hε n hg' ⊗ strand T hε).p = glE T hε (n + 1) (iP n) := by
    exact tensHom_glE_id n _
  have hJ := KJ.jw_idem (n + 1) hg
  have hR := KJ.rem_idem n hg
  have hPJ : iP (δ := δ) n * jw δ (n + 1) = jw δ (n + 1) := by
    rw [KJ.fusion_sum n, add_mul, hJ, KaroubiTLJW.rem_mul_jw n hg, add_zero]
  have hJP : jw δ (n + 1) * iP (δ := δ) n = jw δ (n + 1) := by
    rw [KJ.fusion_sum n, mul_add, hJ, KaroubiTLJW.jw_mul_rem n hg, add_zero]
  have hPR := KaroubiTLJW.iP_mul_rem n hg
  have hRP := KaroubiTLJW.rem_mul_iP n hg
  let i₁ : jwM T hε (n + 1) hg ⟶ jwM T hε n hg' ⊗ strand T hε := ⟨glE T hε (n + 1) (jw δ (n + 1)), by
    show glE T hε (n + 1) (jw δ (n + 1)) ≫ glE T hε (n + 1) (jw δ (n + 1)) ≫
      (jwM T hε n hg' ⊗ strand T hε).p = _
    rw [hp, glE_comp, glE_comp, hPJ, hJ]⟩
  let r₁ : jwM T hε n hg' ⊗ strand T hε ⟶ jwM T hε (n + 1) hg := ⟨glE T hε (n + 1) (jw δ (n + 1)), by
    show (jwM T hε n hg' ⊗ strand T hε).p ≫ glE T hε (n + 1) (jw δ (n + 1)) ≫
      glE T hε (n + 1) (jw δ (n + 1)) = _
    rw [hp, glE_comp, glE_comp, hJ, hJP]⟩
  let i₂ : cornerM T hε (n + 1) (rem n) hR ⟶ jwM T hε n hg' ⊗ strand T hε :=
    ⟨glE T hε (n + 1) (rem n), by
      show glE T hε (n + 1) (rem n) ≫ glE T hε (n + 1) (rem n) ≫
        (jwM T hε n hg' ⊗ strand T hε).p = _
      rw [hp, glE_comp, glE_comp, hPR, hR]⟩
  let r₂ : jwM T hε n hg' ⊗ strand T hε ⟶ cornerM T hε (n + 1) (rem n) hR :=
    ⟨glE T hε (n + 1) (rem n), by
      show (jwM T hε n hg' ⊗ strand T hε).p ≫ glE T hε (n + 1) (rem n) ≫
        glE T hε (n + 1) (rem n) = _
      rw [hp, glE_comp, glE_comp, hR, hRP]⟩
  have h₁ : i₁ ≫ r₁ = 𝟙 _ := TLMonHom.ext (glE_idem hJ)
  have h₂ : i₂ ≫ r₂ = 𝟙 _ := TLMonHom.ext (glE_idem hR)
  have hW : r₁ ≫ i₁ + r₂ ≫ i₂ = 𝟙 _ := by
    apply TLMonHom.ext
    rw [add_f, comp_f, comp_f, id_f, hp]
    show glE T hε (n + 1) (jw δ (n + 1)) ≫ glE T hε (n + 1) (jw δ (n + 1)) +
      glE T hε (n + 1) (rem n) ≫ glE T hε (n + 1) (rem n) = _
    rw [glE_idem hJ, glE_idem hR, ← glE_add, ← KJ.fusion_sum n]
  exact ⟨i₁, r₁, i₂, r₂, h₁, h₂, hW⟩

/-- **The balancing formula for `p_n` and the strand**: with `θ_V = ι A³` and `c` the twist of the
cap complement `s_n`,
`θ_n θ_V · sR(p_n, V) = θ_{n+1} dim p_{n+1} + c · dim r_n`. -/
theorem smul_sR_jw_strand (n : ℕ) (hg : ∀ k ≤ n + 1, IsUnit (qint δ (k + 1))) {c : K}
    (hc : letI := braidedCategory (T := T) (hε := hε) hA hδ hι
      letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
      MathlibExt.BalancedCategory.twist
        (cornerM T hε (n + 1) (capI n) (KJ.capI_idem n hg)) = c • 𝟙 _) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    ((ι ^ ((n + 1) * (n + 1)) * θjw A n) * (ι * A ^ 3)) •
        MathlibExt.RibbonTrace.sR (jwM T hε n (fun k hk => hg k (by omega))) (strand T hε) =
      (ι ^ ((n + 1 + 1) * (n + 1 + 1)) * θjw A (n + 1)) •
          MathlibExt.RibbonTrace.dimR (jwM T hε (n + 1) hg) +
        c • MathlibExt.RibbonTrace.dimR (cornerM T hε (n + 1) (rem n) (KJ.rem_idem n hg)) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  have hg' : ∀ k ≤ n, IsUnit (qint δ (k + 1)) := fun k hk => hg k (by omega)
  obtain ⟨i₁, r₁, i₂, r₂, h₁, h₂, hW⟩ := isSplit_rem (T := T) (hε := hε) n hg hg'
  have hV : MathlibExt.BalancedCategory.twist (strand T hε) = (ι * A ^ 3) • 𝟙 _ :=
    mTwist_strand hA hδ hι
  exact MathlibExt.RibbonTrace.smul_sR_eq_split i₁ r₁ i₂ r₂ h₁ h₂ hW
    (twist_jwM hA hδ hι n hg') hV (twist_jwM hA hδ hι (n + 1) hg) (twist_rem hA hδ hι n hg hc)

/-- **The Hopf link of `p_{m+1}` and the strand**, as a scalar equation:
`θ_{m+1} θ_V · sR(p_{m+1}, V) = ι^{(m+3)²} (θ_{m+2} [m+4] + θ_m [m+2])`. -/
theorem sR_jw_strand_succ (m : ℕ) (hg : ∀ k ≤ m + 1 + 1, IsUnit (qint δ (k + 1))) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    ((ι ^ ((m + 1 + 1) * (m + 1 + 1)) * θjw A (m + 1)) * (ι * A ^ 3)) •
        MathlibExt.RibbonTrace.sR (jwM T hε (m + 1) (fun k hk => hg k (by omega))) (strand T hε) =
      (ι ^ ((m + 1 + 1 + 1) * (m + 1 + 1 + 1)) *
        (θjw A (m + 1 + 1) * qint δ (m + 1 + 1 + 2) + θjw A m * qint δ (m + 2))) •
          𝟙 (𝟙_ (TLMonObj T hε)) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  have hg' : ∀ k ≤ m, IsUnit (qint δ (k + 1)) := fun k hk => hg k (by omega)
  have h₁ : xF (δ := δ) (m + 1) * yF (m + 1) * (xF (m + 1) * yF (m + 1)) = xF (m + 1) * yF (m + 1) := by
    rw [KJ.xF_mul_yF (m + 1) hg, KJ.rem_idem (m + 1) hg]
  have h₂ : yF (δ := δ) (m + 1) * xF (m + 1) * (yF (m + 1) * xF (m + 1)) =
      yF (m + 1) * xF (m + 1) := by
    rw [KJ.yF_mul_xF (m + 1) hg, KJ.capI_idem (m + 1) hg]
  have hrem : MathlibExt.RibbonTrace.dimR
      (cornerM T hε (m + 1 + 1) (rem (m + 1)) (KJ.rem_idem (m + 1) hg)) =
      qint δ (m + 2) • 𝟙 (𝟙_ (TLMonObj T hε)) := by
    rw [dimR_cornerM_congr hA hδ hι _ h₁ (KJ.xF_mul_yF (m + 1) hg).symm,
      dimR_cornerM_mvn hA hδ hι _ _ h₁ h₂,
      dimR_cornerM_congr hA hδ hι h₂ (KJ.capI_idem (m + 1) hg) (KJ.yF_mul_xF (m + 1) hg), dimR_capI_succ hA hδ hι m hg,
      dimR_jw hA hδ hι m hg']
  rw [smul_sR_jw_strand hA hδ hι (m + 1) hg (twist_capI_succ hA hδ hι m hg),
    dimR_jw hA hδ hι (m + 1 + 1) hg, hrem, smul_smul, smul_smul, ← add_smul]
  congr 1
  ring

/-- **The Hopf link of `p_0` and the strand**:
`θ_0 θ_V · sR(p_0, V) = ι⁴ θ_1 [3] + 1`. -/
theorem sR_jw_strand_zero (hg : ∀ k ≤ 0 + 1, IsUnit (qint δ (k + 1))) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    ((ι ^ ((0 + 1) * (0 + 1)) * θjw A 0) * (ι * A ^ 3)) •
        MathlibExt.RibbonTrace.sR (jwM T hε 0 (fun k hk => hg k (by omega))) (strand T hε) =
      (ι ^ ((0 + 1 + 1) * (0 + 1 + 1)) * θjw A (0 + 1) * qint δ (0 + 1 + 2) + 1) •
          𝟙 (𝟙_ (TLMonObj T hε)) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  have h₁ : xF (δ := δ) 0 * yF 0 * (xF 0 * yF 0) = xF 0 * yF 0 := by
    rw [KJ.xF_mul_yF 0 hg, KJ.rem_idem 0 hg]
  have h₂ : yF (δ := δ) 0 * xF 0 * (yF 0 * xF 0) = yF 0 * xF 0 := by
    rw [KJ.yF_mul_xF 0 hg, KJ.capI_idem 0 hg]
  have hrem : MathlibExt.RibbonTrace.dimR
      (cornerM T hε (0 + 1) (rem 0) (KJ.rem_idem 0 hg)) = 𝟙 (𝟙_ (TLMonObj T hε)) := by
    rw [dimR_cornerM_congr hA hδ hι _ h₁ (KJ.xF_mul_yF 0 hg).symm,
      dimR_cornerM_mvn hA hδ hι _ _ h₁ h₂,
      dimR_cornerM_congr hA hδ hι h₂ (KJ.capI_idem 0 hg) (KJ.yF_mul_xF 0 hg), dimR_capI_zero hA hδ hι hg]
  rw [smul_sR_jw_strand hA hδ hι 0 hg (twist_capI_zero hA hδ hι hg),
    dimR_jw hA hδ hι (0 + 1) hg, hrem, smul_smul, one_smul, ← one_smul K (𝟙 (𝟙_ (TLMonObj T hε))),
    smul_smul, mul_one, ← add_smul, one_smul]

end HopfLink

end QOU.HeckeTemperleyLieb.TLGluedBraided
