import HeckeTemperleyLieb.TLGluedRibbonTrace
import HeckeTemperleyLieb.KaroubiTLJW

set_option autoImplicit false

/-!
# Quantum dimensions of the Jones–Wenzl objects of the glued Temperley–Lieb category

In the ribbon category `TLMonObj T hε` (`δ = A² + A⁻²`, `ι² = -1`) the Jones–Wenzl projector
`p_n` on `n + 1` strands is an object `jwM n = ([n], p_n)`. Its ribbon quantum dimension is the
Chebyshev number `[n + 2]`:

* `dimR_corner`: the quantum dimension of a corner `(X, e)` is the ribbon trace of `e` on `X`.
  So quantum dimension is additive over a sum of idempotents and equal for Murray–von Neumann
  equivalent idempotents `xy`, `yx` (cyclicity of the trace).
* `dimR_unit`: the unit has quantum dimension `1`.
* `dimR_jw_fusion`: the fusion rule `p_n ⊗ p_1 = p_{n+1} + r_n` (`KaroubiTLJW.fusion_sum`), with
  `r_n ~ s_n` and `s_n = p_{n-1} ⊗ (δ⁻¹ cup-cap)` (`KaroubiTLJW.cap_eq_of_key`,
  `sandwich_succ`), gives `δ · d_n = d_{n+1} + d_{n-1}` (and `δ · d_0 = d_1 + 1`).
* `dimR_jw`: `dimR (jwM n) = [n + 2] • 𝟙`, whenever `[1], …, [n + 1]` are units.

This is the step "dimensions of the simples" of the categorical S-matrix on the root-of-unity
simples (bean `hkmt`). Ring-first: no division, only `Ring.inverse` of units.

-- Ref: [kauffman-lins1994] Temperley–Lieb recoupling theory, ch. 3 (loop value of `p_n`).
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
open QOU.HeckeTemperleyLieb.KaroubiTLJW (iP gL rem capI xF yF)

namespace KJ
export QOU.HeckeTemperleyLieb.KaroubiTLJW (jw_idem fusion_sum rem_idem capI_idem xF_mul_yF
  yF_mul_xF cap_eq cap_eq_of_key sandwich_succ)
end KJ

section LevelCorners

variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1}

variable (T hε) in
/-- A Temperley–Lieb element `x ∈ TL_{n+1}` as an endomorphism of `[n]` in the glued category. -/
noncomputable def glE (n : ℕ) (x : TLFin K δ n) : (GObj.mk n : GObj T hε) ⟶ GObj.mk n :=
  gl T hε n le_rfl rfl le_rfl rfl (x : Q T n) (mem_top n _)

theorem glE_comp (n : ℕ) (x y : TLFin K δ n) :
    glE T hε n x ≫ glE T hε n y = glE T hε n (y * x) := by
  unfold glE
  rw [gl_comp n]
  exact gl_congr n _ _ _ _ _ _ (RingCon.coe_mul _ _ _).symm

theorem glE_add (n : ℕ) (x y : TLFin K δ n) :
    glE T hε n (x + y) = glE T hε n x + glE T hε n y := by
  unfold glE
  rw [← gl_add n]
  exact gl_congr n _ _ _ _ _ _ (RingCon.coe_add _ _ _)

theorem glE_one (n : ℕ) : glE T hε n 1 = 𝟙 (GObj.mk n) := by
  unfold glE
  rw [← gl_id n]
  exact gl_congr n _ _ _ _ _ _ (RingCon.coe_one _)

theorem glE_idem {n : ℕ} {x : TLFin K δ n} (hx : x * x = x) :
    glE T hε n x ≫ glE T hε n x = glE T hε n x := by
  rw [glE_comp, hx]

variable (T hε) in
/-- **The corner object** `([n], x)` of an idempotent `x ∈ TL_{n+1}`. -/
noncomputable def cornerM (n : ℕ) (x : TLFin K δ n) (hx : x * x = x) : TLMonObj T hε :=
  ⟨GObj.mk n, glE T hε n x, glE_idem hx⟩

/-- One more strand on the right of `([n], x)` is `([n+1], ι x)`. -/
theorem tensHom_glE_id (n : ℕ) (x : TLFin K δ n) :
    tensHom (glE T hε n x) (𝟙 (GObj.mk 0)) = glE T hε (n + 1) (incl δ n x) := by
  rw [← gl_id 0]
  unfold glE
  rw [tensHom_gl]
  refine gl_congr (n + 1) _ _ _ _ _ _ ?_
  rw [tensLvl_base T _ (mem_top 0 1), ← RingCon.coe_one, tensQ_coe, tens_one_right,
    ← inclIter_eq_pl]
  rfl

/-- The unit on the right of `([m], x)` is `([m+2], δ⁻¹ ι²(x) e_{m+1})`, the cup map. -/
theorem tensHom_glE_vac (m : ℕ) (x : TLFin K δ m) :
    tensHom (glE T hε m x) vacIdem = glE T hε (m + 1 + 1) (capEmb δ m x) := by
  unfold glE vacIdem
  rw [tensHom_gl]
  refine gl_congr (m + 1 + 1) _ _ _ _ _ _ ?_
  rw [tensLvl_base T _ (mem_top 1 _), tensQ_vacQ_right (hε := hε), capQ_coe]

end LevelCorners

section JWDim

variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1}
variable {A : K} (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) {ι : K} (hι : ι ^ 2 = -1)
include hA hδ hι

/-- **The quantum dimension of a corner is the trace of its idempotent.** -/
theorem dimR_corner (P : TLMonObj T hε) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR P = MathlibExt.RibbonTrace.trR ((inclG T hε).map P.p) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  let i : P ⟶ (inclG T hε).obj P.X := ⟨P.p, by
    show P.p ≫ P.p ≫ 𝟙 P.X = P.p
    rw [Category.comp_id, P.idem]⟩
  let r : (inclG T hε).obj P.X ⟶ P := ⟨P.p, by
    show 𝟙 P.X ≫ P.p ≫ P.p = P.p
    rw [Category.id_comp, P.idem]⟩
  rw [MathlibExt.RibbonTrace.dimR_retract i r (TLMonHom.ext P.idem)]
  congr 1
  exact TLMonHom.ext P.idem

/-- **Murray–von Neumann equivalent corners have the same quantum dimension.** -/
theorem dimR_corner_mvn {X Y : GObj T hε} (f : X ⟶ Y) (g : Y ⟶ X)
    (h₁ : (f ≫ g) ≫ (f ≫ g) = f ≫ g) (h₂ : (g ≫ f) ≫ (g ≫ f) = g ≫ f) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR (⟨X, f ≫ g, h₁⟩ : TLMonObj T hε) =
      MathlibExt.RibbonTrace.dimR (⟨Y, g ≫ f, h₂⟩ : TLMonObj T hε) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  rw [dimR_corner hA hδ hι, dimR_corner hA hδ hι]
  dsimp only
  rw [Functor.map_comp, Functor.map_comp, MathlibExt.RibbonTrace.trR_comp_comm]

/-- **The quantum dimension is additive over a sum of idempotents.** -/
theorem dimR_corner_add (P : TLMonObj T hε) (e₁ e₂ : P.X ⟶ P.X) (h₁ : e₁ ≫ e₁ = e₁)
    (h₂ : e₂ ≫ e₂ = e₂) (hp : P.p = e₁ + e₂) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR P =
      MathlibExt.RibbonTrace.dimR (⟨P.X, e₁, h₁⟩ : TLMonObj T hε) +
        MathlibExt.RibbonTrace.dimR (⟨P.X, e₂, h₂⟩ : TLMonObj T hε) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  rw [dimR_corner hA hδ hι, dimR_corner hA hδ hι, dimR_corner hA hδ hι, hp, Functor.map_add,
    MathlibExt.RibbonTrace.trR_add]

/-- **The unit has quantum dimension `1`.** From `dimR (strand ⊗ 𝟙) = dimR strand = δ` and
`dimR (strand ⊗ 𝟙) = δ · dimR 𝟙`, cancelling the unit `δ`. -/
theorem dimR_unit :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR (𝟙_ (TLMonObj T hε)) = 𝟙 (𝟙_ (TLMonObj T hε)) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  have h := MathlibExt.RibbonTrace.dimR_iso (ρ_ (strand T hε))
  rw [MathlibExt.RibbonTrace.dimR_tensor, dimR_strand hA hδ hι, Linear.comp_smul,
    Category.comp_id] at h
  have h' := congrArg (fun u => ε • u) h
  simp only [smul_smul] at h'
  rwa [mul_comm ε δ, hε, one_smul, one_smul] at h'

theorem dimR_cornerM (n : ℕ) (x : TLFin K δ n) (hx : x * x = x) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR (cornerM T hε n x hx) =
      MathlibExt.RibbonTrace.trR ((inclG T hε).map (glE T hε n x)) :=
  dimR_corner hA hδ hι _

theorem dimR_cornerM_congr {n : ℕ} {x y : TLFin K δ n} (hx : x * x = x) (hy : y * y = y)
    (h : x = y) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR (cornerM T hε n x hx) =
      MathlibExt.RibbonTrace.dimR (cornerM T hε n y hy) := by
  subst h; rfl

/-- **Additivity** over `x = y + z` with idempotents `y`, `z`. -/
theorem dimR_cornerM_add {n : ℕ} {x y z : TLFin K δ n} (hx : x * x = x) (hy : y * y = y)
    (hz : z * z = z) (h : x = y + z) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR (cornerM T hε n x hx) =
      MathlibExt.RibbonTrace.dimR (cornerM T hε n y hy) +
        MathlibExt.RibbonTrace.dimR (cornerM T hε n z hz) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  rw [dimR_cornerM hA hδ hι, dimR_cornerM hA hδ hι, dimR_cornerM hA hδ hι, h, glE_add,
    Functor.map_add, MathlibExt.RibbonTrace.trR_add]

/-- **Murray–von Neumann:** the corners of `xy` and `yx` have the same quantum dimension. -/
theorem dimR_cornerM_mvn {n : ℕ} (x y : TLFin K δ n) (h₁ : x * y * (x * y) = x * y)
    (h₂ : y * x * (y * x) = y * x) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR (cornerM T hε n (x * y) h₁) =
      MathlibExt.RibbonTrace.dimR (cornerM T hε n (y * x) h₂) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  rw [dimR_cornerM hA hδ hι, dimR_cornerM hA hδ hι, ← glE_comp, ← glE_comp, Functor.map_comp,
    Functor.map_comp, MathlibExt.RibbonTrace.trR_comp_comm]

/-- Tensoring with the strand multiplies the quantum dimension by `δ`. -/
theorem dimR_tensor_strand (P : TLMonObj T hε) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR (P ⊗ strand T hε) = δ • MathlibExt.RibbonTrace.dimR P := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  rw [MathlibExt.RibbonTrace.dimR_tensor, dimR_strand hA hδ hι, Linear.smul_comp,
    Category.id_comp]

/-- `([n], x) ⊗ [0] = ([n+1], ι x)`, as quantum dimensions. -/
theorem dimR_cornerM_tensor_strand (n : ℕ) (x : TLFin K δ n) (hx : x * x = x)
    (hx' : incl δ n x * incl δ n x = incl δ n x) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR (cornerM T hε n x hx ⊗ strand T hε) =
      MathlibExt.RibbonTrace.dimR (cornerM T hε (n + 1) (incl δ n x) hx') := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  rw [dimR_corner hA hδ hι, dimR_cornerM hA hδ hι, ← tensHom_glE_id]
  rfl

/-- `([m], x) ⊗ 𝟙 = ([m+2], cup map of x)`, as quantum dimensions. -/
theorem dimR_cornerM_tensor_unit (m : ℕ) (x : TLFin K δ m) (hx : x * x = x)
    (hx' : capEmb δ m x * capEmb δ m x = capEmb δ m x) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR (cornerM T hε (m + 1 + 1) (capEmb δ m x) hx') =
      MathlibExt.RibbonTrace.dimR (cornerM T hε m x hx) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  rw [← MathlibExt.RibbonTrace.dimR_iso (ρ_ (cornerM T hε m x hx)), dimR_cornerM hA hδ hι,
    dimR_corner hA hδ hι (cornerM T hε m x hx ⊗ 𝟙_ _), ← tensHom_glE_vac]
  rfl

/-! ### The Jones–Wenzl objects -/

omit hA hδ hι in
/-- The idempotence hypothesis of `p_n`, as used below. -/
theorem jw_idem' (n : ℕ) (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) : jw δ n * jw δ n = jw δ n :=
  KJ.jw_idem n hg

variable (T hε) in
/-- **The Jones–Wenzl object** `([n], p_n)`, given `[1], …, [n+1]` units. -/
noncomputable def jwM (n : ℕ) (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) : TLMonObj T hε :=
  cornerM T hε n (jw δ n) (jw_idem' n hg)

omit hA hδ hι in
theorem capI_zero (hg : ∀ k ≤ 0 + 1, IsUnit (qint δ (k + 1))) :
    capI (δ := δ) 0 = vacTL δ := by
  obtain ⟨Q, hQ, -, hc⟩ := KJ.cap_eq 0 hg
  have hQ1 : Q = 1 := by
    have : (1 : TLFin K δ 0) * Q = 1 := hQ
    rwa [one_mul] at this
  rw [hc, hQ1, map_one, one_mul, vacTL, gen_of_lt (by norm_num)]
  rfl

omit hA hδ hι in
theorem capI_succ (m : ℕ) (hg : ∀ k ≤ m + 1 + 1, IsUnit (qint δ (k + 1))) :
    capI (δ := δ) (m + 1) = capEmb δ m (jw δ m) := by
  rw [KJ.cap_eq_of_key (m + 1) hg (iP m) (KJ.sandwich_succ m (fun k hk => hg k (by omega)))]
  rfl

/-- **The fusion recursion:** `δ · dim p_n = dim p_{n+1} + dim s_n`, with
`s_n = KaroubiTLJW.capI n` the complement of `p_{n+1}` in `p_n ⊗ p_1` up to equivalence. -/
theorem dimR_jw_fusion (n : ℕ) (hg : ∀ k ≤ n + 1, IsUnit (qint δ (k + 1))) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    δ • MathlibExt.RibbonTrace.dimR (jwM T hε n (fun k hk => hg k (by omega))) =
      MathlibExt.RibbonTrace.dimR (jwM T hε (n + 1) hg) +
        MathlibExt.RibbonTrace.dimR (cornerM T hε (n + 1) (capI n) (KJ.capI_idem n hg)) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  have hg' : ∀ k ≤ n, IsUnit (qint δ (k + 1)) := fun k hk => hg k (by omega)
  have hiP : iP (δ := δ) n * iP n = iP n := by
    rw [← map_mul, jw_idem' n hg']
  rw [← dimR_tensor_strand hA hδ hι, jwM, dimR_cornerM_tensor_strand hA hδ hι n _ _ hiP,
    dimR_cornerM_add hA hδ hι hiP (jw_idem' (n + 1) hg) (KJ.rem_idem n hg) (KJ.fusion_sum n)]
  refine congrArg (MathlibExt.RibbonTrace.dimR (jwM T hε (n + 1) hg) + ·) ?_
  have h₁ : xF (δ := δ) n * yF n * (xF n * yF n) = xF n * yF n := by
    rw [KJ.xF_mul_yF n hg, KJ.rem_idem n hg]
  have h₂ : yF (δ := δ) n * xF n * (yF n * xF n) = yF n * xF n := by
    rw [KJ.yF_mul_xF n hg, KJ.capI_idem n hg]
  rw [dimR_cornerM_congr hA hδ hι _ h₁ (KJ.xF_mul_yF n hg).symm,
    dimR_cornerM_mvn hA hδ hι _ _ h₁ h₂,
    dimR_cornerM_congr hA hδ hι h₂ _ (KJ.yF_mul_xF n hg)]

/-- The complement at `n = 0` is the unit: `dim s_0 = 1`. -/
theorem dimR_capI_zero (hg : ∀ k ≤ 0 + 1, IsUnit (qint δ (k + 1))) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR (cornerM T hε (0 + 1) (capI 0) (KJ.capI_idem 0 hg)) =
      𝟙 (𝟙_ (TLMonObj T hε)) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  rw [dimR_cornerM_congr hA hδ hι _ (vacTL_idem (IsUnit.of_mul_eq_one (a := δ) ε hε)) (capI_zero hg),
    ← dimR_unit hA hδ hι, dimR_cornerM hA hδ hι, dimR_corner hA hδ hι (𝟙_ _)]
  rfl

/-- The complement at `n = m + 1` is `p_m ⊗ 𝟙`: `dim s_{m+1} = dim p_m`. -/
theorem dimR_capI_succ (m : ℕ) (hg : ∀ k ≤ m + 1 + 1, IsUnit (qint δ (k + 1))) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR (cornerM T hε (m + 1 + 1) (capI (m + 1)) (KJ.capI_idem (m + 1) hg)) =
      MathlibExt.RibbonTrace.dimR (jwM T hε m (fun k hk => hg k (by omega))) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  have hc : capEmb δ m (jw δ m) * capEmb δ m (jw δ m) = capEmb δ m (jw δ m) := by
    rw [← capI_succ m hg, KJ.capI_idem (m + 1) hg]
  rw [dimR_cornerM_congr hA hδ hι _ hc (capI_succ m hg), jwM,
    dimR_cornerM_tensor_unit hA hδ hι]

/-- `p_0 = 1` is the strand: `dim p_0 = δ`. -/
theorem dimR_jw_zero (hg : ∀ k ≤ 0, IsUnit (qint δ (k + 1))) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR (jwM T hε 0 hg) = δ • 𝟙 (𝟙_ (TLMonObj T hε)) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  rw [← dimR_strand hA hδ hι, jwM, dimR_cornerM hA hδ hι, dimR_corner hA hδ hι (strand T hε)]
  show _ = MathlibExt.RibbonTrace.trR ((inclG T hε).map (𝟙 (GObj.mk 0)))
  rw [← glE_one]
  rfl

/-- **The quantum dimension of the Jones–Wenzl object `p_n` is `[n + 2]`**, the Chebyshev number
(`[2] = δ`), whenever `[1], …, [n + 1]` are units. -/
theorem dimR_jw : ∀ (n : ℕ) (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))),
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.RibbonTrace.dimR (jwM T hε n hg) = qint δ (n + 2) • 𝟙 (𝟙_ (TLMonObj T hε))
  | 0, hg => by rw [dimR_jw_zero hA hδ hι, qint_two]
  | 1, hg => by
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    have h := dimR_jw_fusion (T := T) (hε := hε) hA hδ hι 0 hg
    rw [dimR_capI_zero hA hδ hι hg, dimR_jw_zero hA hδ hι, smul_smul] at h
    rw [eq_sub_of_add_eq h.symm, qint_add_two, qint_two, qint_one, sub_smul, one_smul]
  | n + 2, hg => by
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    have h := dimR_jw_fusion (T := T) (hε := hε) hA hδ hι (n + 1) hg
    rw [dimR_capI_succ hA hδ hι n hg, dimR_jw (n + 1), dimR_jw n, smul_smul] at h
    rw [eq_sub_of_add_eq h.symm, ← sub_smul, qint_add_two δ (n + 2)]

end JWDim

end QOU.HeckeTemperleyLieb.TLGluedBraided
