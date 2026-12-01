import Mathlib.Algebra.Category.ModuleCat.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import MathlibExt.RiemannRochRationalAndGlobalResidueZero
import MathlibExt.CellularHodgeAndDolbeaultSplit
import QOU.BringsSurface.BringRegularMap
import QOU.MassTheory.brings_riemann_hurwitz
import QOU.Core.Structures

/-!
# Constructive Bring `{5, 4}` Riemann–Hurwitz, Rational Gauss–Bonnet, and Cellular Hodge Carrier Realisations

Beans `qou-mq3p` (Slices 2 & 3) and `qou-dk7p` (Constructive Algebra Package D).
Strict base-ring discipline: **zero `ℝ`, zero `ℂ`, zero `Real.pi`, zero `NormedSpace`**.

Connects the Tier-A pure-algebra modules `MathlibExt.RiemannRochRationalAndGlobalResidueZero`
and `MathlibExt.CellularHodgeAndDolbeaultSplit` (which carry zero `QOU.*` imports per `BP008`)
to the `QOU.*` model carriers:

1. **Bring `{5, 4}` Dart-Map Riemann–Hurwitz (`bringDartMapHurwitzContext`):**
   Packages `QOU.BringRegularMap` (`Equiv.Perm (Fin 5)`, 120 darts) as a `FiniteDartMap` and
   discharges `QOU.ArchimedeanUniverse.BringsRiemannHurwitzContext` constructively (`g = 4`,
   `g(ℙ¹) = 0`, `deg = 4`, `R_tot = 14`, `n_branch = 6`) with zero `ℂ`/`ℝ`.
2. **Exact Rational Gauss–Bonnet on Bring `{5, 4}` (`bringRegularMap_gauss_bonnet_right_pentagon`):**
   Evaluates vertex curvature (`0`) and face curvature (`-6 = χ(Σ₄)`) at the uniform right-angled
   pentagonal corner angle `θ = 1/2` (`90°` in rational half-turns).
3. **Genuine Non-Toy Inhabitants of `QOU.HodgeInvolution` & `QOU.CatHodgeInvolution`:**
   `cellularHodgeInvolution`, `bringCellularHodgeInvolution`, `cellularCatHodgeInvolution`,
   `bringCatHodgeInvolution` (in `ModuleCat GaussianRat`), and `catHodge_isSelfDual_iff_proj10`.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.ConstructiveRRAndCellularHodgeBridge

open CategoryTheory QOU.MathlibExt.RiemannRochRational QOU.MathlibExt.CellularHodge

/-- Bring's `{5, 4}` regular map packaged as a `FiniteDartMap (Equiv.Perm (Fin 5))`, where
`σ` is right multiplication by `S` (order `4`) and `α` is right multiplication by `A` (order `2`). -/
def bringDartMap : FiniteDartMap (Equiv.Perm (Fin 5)) where
  σ := Equiv.mulRight QOU.BringRegularMap.S
  α := Equiv.mulRight QOU.BringRegularMap.A
  α_sq := by
    ext x
    have hA2 : QOU.BringRegularMap.A ^ 2 = 1 := by decide
    simp [← sq, hA2]
  α_free := by
    intro x h
    have h1 : x * QOU.BringRegularMap.A = x * 1 := by simpa using h
    have hA : QOU.BringRegularMap.A = 1 := mul_left_cancel h1
    revert hA; decide

/-- Constructive genus `4` of Bring's surface derived from `BringRegularMap.euler` (`χ = -6`)
and `divDeg_canonicalDivP1` (`χ(ℙ¹) = 2 ⟹ g(ℙ¹) = 0`), discharging
`QOU.MassTheory.BringsRiemannHurwitzContext` with `0` `ℂ` and `0` `ℝ`. -/
noncomputable def bringDartMapHurwitzContext : QOU.MassTheory.BringsRiemannHurwitzContext where
  g_Sigma := ((2 - (((Subgroup.zpowers QOU.BringRegularMap.S).index : ℤ) -
    (Subgroup.zpowers QOU.BringRegularMap.A).index +
    (Subgroup.zpowers (QOU.BringRegularMap.S * QOU.BringRegularMap.A)).index)) / 2).toNat
  genus_Sigma := by
    rw [QOU.BringRegularMap.euler.1]
    decide
  g_P1 := ((-divDeg (canonicalDivP1 ℚ) - 2) / 2).toNat
  genus_P1 := by
    rw [divDeg_canonicalDivP1]
    decide
  deg := orderOf QOU.BringRegularMap.S
  deg_is_four := QOU.BringRegularMap.orderOf_S
  n_branch := QOU.MassTheory.bringsCanonicalCover.numBranchPoints
  branch_is_six := rfl

/-- Applying `brings_riemann_hurwitz` to `bringDartMapHurwitzContext` constructively yields
`deg = 4`, `R_tot = 14`, and `n_branch = 6`. -/
theorem bringDartMap_riemann_hurwitz_derived :
    letI := bringDartMapHurwitzContext
    bringDartMapHurwitzContext.deg = 4 ∧
      QOU.MassTheory.BringsRiemannHurwitzContext.R_tot = 14 ∧
      bringDartMapHurwitzContext.n_branch = 6 := by
  letI := bringDartMapHurwitzContext
  exact QOU.MassTheory.brings_riemann_hurwitz

/-- Instantiation on **Bring's `{5, 4}` surface (`D = Equiv.Perm (Fin 5)`, 120 darts)** at the
uniform right-angled pentagonal hyperbolic metric `θ(d) = 1/2` (`90°` per corner):
total vertex curvature `= 0` (smooth at all 30 4-valent vertices) and total face curvature
`= -6 = χ(Σ₄)` across the 24 right-angled pentagons! -/
theorem bringRegularMap_gauss_bonnet_right_pentagon :
    let θ : Equiv.Perm (Fin 5) → ℚ := fun _ => 1 / 2
    ((Subgroup.zpowers QOU.BringRegularMap.S).index : ℚ) - (1 / 2 : ℚ) * ∑ d, θ d = 0 ∧
      ((Subgroup.zpowers (QOU.BringRegularMap.S * QOU.BringRegularMap.A)).index : ℚ) -
        (1 / 2 : ℚ) * (Fintype.card (Equiv.Perm (Fin 5)) : ℚ) + (1 / 2 : ℚ) * ∑ d, θ d = -6 := by
  intro θ
  have hcard : Fintype.card (Equiv.Perm (Fin 5)) = 120 := by
    rw [Fintype.card_perm]; rfl
  rw [QOU.BringRegularMap.index_S, QOU.BringRegularMap.index_SA]
  simp only [θ, Finset.sum_const, Finset.card_univ, hcard, nsmul_eq_mul]
  norm_num

/-- **Genuine non-toy inhabitant of `QOU.HodgeInvolution`** (`QOU/Core/Structures.lean:102`)
on cellular `ℚ[i]`-1-cochains `(E ⊕ E) → GaussianRat` for any edge set `E`. -/
def cellularHodgeInvolution (E : Type*) : QOU.HodgeInvolution ((E ⊕ E) → GaussianRat) where
  star := chiralStarLin E
  star_sq ω := LinearMap.congr_fun (chiralStarLin_sq E) ω

/-- Concrete specialization to the 120-dart / 60-edge cellular complex of Bring's `{5, 4}` surface
(`E = Equiv.Perm (Fin 5)`). -/
def bringCellularHodgeInvolution :
    QOU.HodgeInvolution ((Equiv.Perm (Fin 5) ⊕ Equiv.Perm (Fin 5)) → GaussianRat) :=
  cellularHodgeInvolution (Equiv.Perm (Fin 5))

/-- **Genuine non-toy inhabitant of `QOU.CatHodgeInvolution`** (`QOU/Core/Structures.lean:87`)
in the category `ModuleCat GaussianRat` on cellular 1-cochains `(E ⊕ E) → GaussianRat`. -/
def cellularCatHodgeInvolution (E : Type*) :
    QOU.CatHodgeInvolution (ModuleCat.of GaussianRat ((E ⊕ E) → GaussianRat)) where
  star := ModuleCat.ofHom (chiralStarLin E)
  star_sq := by
    rw [← ModuleCat.ofHom_comp, chiralStarLin_sq E]
    rfl

/-- Concrete categorical Hodge involution on Bring's `{5, 4}` surface in `ModuleCat GaussianRat`. -/
def bringCatHodgeInvolution :
    QOU.CatHodgeInvolution
      (ModuleCat.of GaussianRat ((Equiv.Perm (Fin 5) ⊕ Equiv.Perm (Fin 5)) → GaussianRat)) :=
  cellularCatHodgeInvolution (Equiv.Perm (Fin 5))

/-- Self-dual morphisms into `(E ⊕ E) → GaussianRat` under `cellularCatHodgeInvolution` are
precisely morphisms landing in the `(1, 0)`-Dolbeault eigenspace `proj10 E ω = ω`. -/
theorem catHodge_isSelfDual_iff_proj10 (E : Type*)
    {W : ModuleCat GaussianRat}
    (f : W ⟶ ModuleCat.of GaussianRat ((E ⊕ E) → GaussianRat)) :
    (cellularCatHodgeInvolution E).IsSelfDual f ↔
      ∀ w : W, proj10 E (f w) = f w := by
  unfold QOU.CatHodgeInvolution.IsSelfDual cellularCatHodgeInvolution
  constructor
  · intro h w
    have hw : chiralStarLin E (f w) = f w := by
      have := ConcreteCategory.congr_hom h w
      simpa using this
    refine funext fun x => ?_
    simp only [proj10, GaussianRat.two_inv_eq, LinearMap.smul_apply, LinearMap.add_apply,
      LinearMap.id_apply, hw, Pi.smul_apply, Pi.add_apply, smul_eq_mul]
    ext <;> simp <;> ring
  · intro h
    refine ModuleCat.hom_ext (LinearMap.ext fun w => funext fun x => ?_)
    have hw := congrArg (fun g => g x) (h w)
    simp only [proj10, GaussianRat.two_inv_eq, LinearMap.smul_apply, LinearMap.add_apply,
      LinearMap.id_apply, Pi.smul_apply, Pi.add_apply, smul_eq_mul] at hw
    change chiralStarLin E (f w) x = f w x
    ext
    · have hre := congrArg GaussianRat.re hw
      simp at hre
      linarith
    · have him := congrArg GaussianRat.im hw
      simp at him
      linarith

end QOU.BringsSurface.ConstructiveRRAndCellularHodgeBridge
