import QOU.Transcendental.MathlibExt.CechChernClassReal
import QOU.Transcendental.MathlibExt.CechChernClassReal.ExistsNthRootIff
import MathlibExt.CechColimitConverse
import QOU.Core.Cech.OpenCover

/-!
# The Čech first Chern class as a cohomology class

Bean `qou-bvxd` (parent `qou-533l`). `MathlibExt.CechChernClass` builds the
first Chern class `c₁ = chernClass γ ξ hξ` of a `U(1)`-valued 1-cocycle `γ` as
an integer **2-cochain**, relative to a local real lift `ξ`. This file promotes
it to a **class**, using the Čech `H²` of `MathlibExt.CechGerbe` (one cover) and
the colimit `Ȟ²` of `MathlibExt.CechColimit` (all open covers), and proves the
class-level forms of the statements that file proves at cochain level.

Everything here is algebra on cochains of the presheaves `C(-,ℤ)`, `C(-,ℝ)`,
`C(-,U(1))`. No analytic input is used beyond what `CechChernClass` already
uses (`exp(2πik) = 1`), and no number enters.

## One cover

* `chernCocycle γ ξ hξ`: `c₁` packaged as a `TwoCocycle U C(-,ℤ)`.
* `chernH2 γ ξ hξ ∈ H2 U C(-,ℤ)`: its class.
* `chernH2_indep_lift`: the class does not depend on the real lift.
* `chernClass_conj`, `chernH2_conj`: **gauge invariance.** If `γ'ᵢⱼ = hᵢ γᵢⱼ hⱼ⁻¹`
  for a 0-cochain `h = exp(i s)` with a real lift `s`, then for the conjugated
  lift `ξ'ᵢⱼ = sᵢ + ξᵢⱼ − sⱼ` the Chern **cochains** of `γ` and `γ'` are equal,
  so their classes agree.
* `chernH2_eq_one_iff`: `c₁ = 1` in `H²` iff `γ = exp(iη)` for a real
  **cocycle** `η` (the class form of `exists_realCocycle_iff`).
* `chernH2_mul`: additivity, `[c₁(γγ')] = [c₁(γ) · c₁(γ')]` for any lifts.

## Kummer, with a cocycle quotient

* `exists_nthRoot_iff_cocycle`: `γ` has an `n`-th root iff `c₁ = δβ · θⁿ` with
  `θ` an integer 2-**cocycle** (not merely a cochain). The improvement over
  `exists_nthRoot_iff` is that `θ` is automatically closed, because `C(T,ℤ)`
  has no `n`-torsion. So the root exists iff `[c₁] ∈ n · H²` on the cover.

## All open covers

* `IsOpenCover`: a `Cover` of `⊤ : Opens X` whose members cover `X`;
  `isCoverDirected_open`: these are directed, via `{Vᵢ ∩ Wⱼ}` (`Cover.inter`).
* `cechChern`: `c₁` in the colimit `Ȟ²(X; C(-,ℤ))` over open covers, with
  `cechChern_indep_lift` and `cechChern_pull` (cover independence).
* `cechChern_eq_one_iff`: the colimit class is trivial iff, on some open
  refinement, `γ` is `exp(iη)` for a real cocycle `η`.

## Relation to `BraidKnotOctonion/CechKummerSurface`

That file (route R3) defines the same cocycle as
`CechGerbe.chernCocycle` for an abstract directed predicate `Cov` and proves
the Kummer class is `κ_*[c₁]`. This file supplies the concrete predicate
`IsOpenCover X` together with its directedness, which `cechClass_eq_one_iff`
needs.

## Not done here

Existence of local real lifts after refinement for an arbitrary cocycle, the
comparison `Ȟ²(X; C(-,ℤ)) ≅ H²(X; ℤ)`, and `c₁ = e = χ` (Poincaré–Hopf) are
still open: see `docs/audits/2026-10-12-t3-d1-chern.md` and bean `qou-bvxd`.

Archimedean step: T3 `chernH2_indep_lift`. The remaining 10 statement(s) of this file are one per module in the `CechChernClassH2/` chain; import `QOU.Transcendental.MathlibExt.CechChernClassH2.CechChernEqOneIff` for all of them.
-/

-- Ref: [manuscript] lifting-and-descent, thm:qu-to-qou items 2-3 (Čech c₁ as a class)

open CategoryTheory Opposite TopologicalSpace CentralExtension.CechGerbe

namespace CentralExtension

namespace Cech

/-! ### Torsion-freeness of `C(T, ℤ)` -/

/-- `C(T, ℤ)` (written multiplicatively) has no `n`-torsion, `n ≠ 0`. -/
theorem contInt_pow_injective {T : Type} [TopologicalSpace T] {n : ℕ} (hn : n ≠ 0)
    {f g : C(T, Multiplicative ℤ)} (h : f ^ n = g ^ n) : f = g := by
  apply ContinuousMap.ext
  intro x
  have hx : (f x) ^ n = (g x) ^ n := by
    have := congrArg (fun F : C(T, Multiplicative ℤ) => F x) h
    simpa using this
  apply Multiplicative.toAdd.injective
  have hx' := congrArg Multiplicative.toAdd hx
  rw [toAdd_pow, toAdd_pow, nsmul_eq_mul, nsmul_eq_mul] at hx'
  exact mul_left_cancel₀ (by exact_mod_cast hn) hx'

/-- In a commutative group, if `c = D · tⁿ` on four faces and both `c` and `D`
satisfy the 2-cocycle identity, then so does `tⁿ`. -/
theorem core_pow_cocycle {G : Type*} [CommGroup G] (n : ℕ)
    (c₁ c₂ c₃ c₄ D₁ D₂ D₃ D₄ t₁ t₂ t₃ t₄ : G)
    (h₁ : c₁ = D₁ * t₁ ^ n) (h₂ : c₂ = D₂ * t₂ ^ n) (h₃ : c₃ = D₃ * t₃ ^ n)
    (h₄ : c₄ = D₄ * t₄ ^ n) (hc : c₁ * c₂ = c₃ * c₄) (hD : D₁ * D₂ = D₃ * D₄) :
    (t₁ * t₂) ^ n = (t₃ * t₄) ^ n := by
  have e₁ : t₁ ^ n = D₁⁻¹ * c₁ := by rw [h₁]; group
  have e₂ : t₂ ^ n = D₂⁻¹ * c₂ := by rw [h₂]; group
  have e₃ : t₃ ^ n = D₃⁻¹ * c₃ := by rw [h₃]; group
  have e₄ : t₄ ^ n = D₄⁻¹ * c₄ := by rw [h₄]; group
  rw [mul_pow, mul_pow, e₁, e₂, e₃, e₄]
  calc D₁⁻¹ * c₁ * (D₂⁻¹ * c₂) = (D₁ * D₂)⁻¹ * (c₁ * c₂) := by
        rw [mul_inv]; ac_rfl
    _ = (D₃ * D₄)⁻¹ * (c₃ * c₄) := by rw [hc, hD]
    _ = D₃⁻¹ * c₃ * (D₄⁻¹ * c₄) := by rw [mul_inv]; ac_rfl

/-- The coboundary of a 1-cochain is a 2-cocycle, in a commutative group. -/
theorem core_coboundary_cocycle {G : Type*} [CommGroup G]
    (bij bjk bik bkl bil bjl : G) :
    (bij * bjk * bik⁻¹) * (bik * bkl * bil⁻¹) =
      (bjk * bkl * bjl⁻¹) * (bij * bjl * bil⁻¹) := by
  calc (bij * bjk * bik⁻¹) * (bik * bkl * bil⁻¹)
      = bij * bjk * bkl * bil⁻¹ * (bik⁻¹ * bik) := by ac_rfl
    _ = bij * bjk * bkl * bil⁻¹ * (bjl * bjl⁻¹) := by simp
    _ = (bjk * bkl * bjl⁻¹) * (bij * bjl * bil⁻¹) := by ac_rfl

variable {X : Type} [TopologicalSpace X] {I : Type} {U : I → Opens X}
variable (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
  (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
  (hξ : IsRealLift γ ξ)

/-! ### The class on one cover -/

/-- `c₁` packaged as a Čech 2-cocycle of `C(-,ℤ)`. -/
noncomputable def chernCocycle : TwoCocycle U (contPresheaf X (Multiplicative ℤ)) where
  toTwoCochain := chernClass γ ξ hξ
  cocycle := chernClass_cocycle γ ξ hξ

/-- **The first Chern class in `H²(U; C(-,ℤ))`.** -/
noncomputable def chernH2 : H2 U (contPresheaf X (Multiplicative ℤ)) :=
  (chernCocycle γ ξ hξ).class

/-- The class does not depend on the local real lift. -/
theorem chernH2_indep_lift
    (ξ' : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
    (hξ' : IsRealLift γ ξ') :
    chernH2 γ ξ' hξ' = chernH2 γ ξ hξ := by
  obtain ⟨t, ht⟩ := chernClass_lift_change γ ξ hξ ξ' hξ'
  exact (Quot.sound ⟨t, ht⟩ : (chernCocycle γ ξ hξ).class = (chernCocycle γ ξ' hξ').class).symm

/-! ### Gauge invariance -/

section Conj

variable (s : ∀ i, (contPresheaf X (Multiplicative ℝ)).obj (op (U i)))

/-- The real lift conjugated by a real 0-cochain: `ξ'ᵢⱼ = sᵢ + ξᵢⱼ − sⱼ`. -/
def conjLift : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U where
  ev i j T a b := (contPresheaf X (Multiplicative ℝ)).map a.op (s i) * ξ.ev i j a b *
    ((contPresheaf X (Multiplicative ℝ)).map b.op (s j))⁻¹
  ev_precomp i j T T' φ a b := by
    simp only [map_mul, map_inv, PresheafOfGroups.OneCochain.ev_precomp]
    rw [← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply,
      ← Functor.map_comp, ← Functor.map_comp]
    rfl

variable (γ' : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
  (hγ' : ∀ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j),
    γ'.ev i j a b = (expExtension X).π.app (op T)
        ((contPresheaf X (Multiplicative ℝ)).map a.op (s i)) * γ.ev i j a b *
      ((expExtension X).π.app (op T) ((contPresheaf X (Multiplicative ℝ)).map b.op (s j)))⁻¹)

end Conj

/-! ### Kummer with a closed quotient -/

section Kummer

variable (n : ℕ) [NeZero n]

end Kummer

/-! ### The colimit over open covers -/

section Colimit

variable (𝒰 : Cover.{0} (⊤ : Opens X)) (h𝒰 : IsOpenCover X 𝒰)
  (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) 𝒰.obj)
  (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) 𝒰.obj)
  (hξ : IsRealLift γ ξ)

/-- **The first Chern class in `Ȟ²(X; C(-,ℤ))`**, the colimit over open covers. -/
noncomputable def cechChern : CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X) :=
  (expExtension X).cechObstruction 𝒰 h𝒰 γ ξ hξ

end Colimit

end Cech

end CentralExtension
