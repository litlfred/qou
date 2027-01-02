import QOU.Transcendental.MathlibExt.CechChernClassReal.ContinuousRealToCircle

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `CechChernClassReal`, step 6 of 13: `chernClass_formula`

Split from `QOU.Transcendental.MathlibExt.CechChernClassReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CechChernClassReal.lean`.

Archimedean step: T1 chernClass_formula
-/

set_option autoImplicit false
universe w' w v u
open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension
namespace Cech

variable (X : Type) [TopologicalSpace X]

/-- **The exponential sequence** `0 → C(-,ℤ) → C(-,ℝ) → C(-,U(1))` of presheaves on
the opens of `X` (written multiplicatively), with `ℤ → ℝ` the map `k ↦ 2πk` and
`ℝ → U(1)` the map `t ↦ exp(it)`. Exactness is proved on every open set: a
continuous real function with `exp(i f) = 1` is `2π` times a continuous (hence
locally constant) integer-valued function. Surjectivity of `C(V,ℝ) → C(V,U(1))`
is **not** claimed (it fails, e.g., for `V` an annulus). -/
noncomputable def expExtension :
    PresheafCentralExtension (contPresheaf X (Multiplicative ℤ))
      (contPresheaf X (Multiplicative ℝ)) (contPresheaf X Circle) where
  ι := postcomp X intToReal continuous_intToReal
  π := postcomp X realToCircle continuous_realToCircle
  injective T f g h := by
    apply ContinuousMap.ext
    intro x
    have hx : Multiplicative.toAdd (intToReal (sec f x)) =
        Multiplicative.toAdd (intToReal (sec g x)) :=
      congrArg (fun F : C(T.unop, Multiplicative ℝ) => Multiplicative.toAdd (F x)) h
    rw [toAdd_intToReal, toAdd_intToReal] at hx
    have h2 : (2 * Real.pi) ≠ 0 := by positivity
    have h3 : ((Multiplicative.toAdd (sec f x) : ℤ) : ℝ) = (Multiplicative.toAdd (sec g x) : ℤ) :=
      mul_right_cancel₀ h2 hx
    exact Multiplicative.toAdd.injective (by exact_mod_cast h3)
  exact T e := by
    constructor
    · intro he
      have hx : ∀ x : T.unop, ∃ n : ℤ,
          Multiplicative.toAdd (sec e x) = n * (2 * Real.pi) := by
        intro x
        have := congrArg (fun F : C(T.unop, Circle) => F x) he
        exact Circle.exp_eq_one.1 this
      choose n hn using hx
      have hcont : Continuous n := by
        rw [Int.isClosedEmbedding_coe_real.isEmbedding.continuous_iff]
        have : ((↑) ∘ n : T.unop → ℝ) = fun x =>
            Multiplicative.toAdd (sec e x) / (2 * Real.pi) := by
          funext x
          have h2 : (2 * Real.pi) ≠ 0 := by positivity
          simp [hn x, h2]
        rw [this]
        exact (continuous_toAdd.comp (sec e).continuous).div_const _
      refine ⟨(⟨fun x => Multiplicative.ofAdd (n x), continuous_ofAdd.comp hcont⟩ :
        C(T.unop, Multiplicative ℤ)), ?_⟩
      apply ContinuousMap.ext
      intro x
      apply Multiplicative.toAdd.injective
      erw [postcomp_apply, toAdd_intToReal, hn x]
      rfl
    · rintro ⟨a, rfl⟩
      apply ContinuousMap.ext
      intro x
      change realToCircle (intToReal (sec a x)) = 1
      rw [realToCircle_apply, toAdd_intToReal]
      exact Circle.exp_int_mul_two_pi _
  central T a e := contPresheaf_comm T _ _
  comm T x y := contPresheaf_comm T x y

end Cech

/-! ### The Čech first Chern class -/

namespace Cech

variable {X : Type} [TopologicalSpace X] {I : Type} {U : I → Opens X}

/-- A local **real lift** of a `U(1)`-valued 1-cocycle `γ`: a 1-cochain `ξ` of
continuous real functions on the overlaps with `exp(i ξ) = γ`. Such a lift
exists when every overlap admits a continuous logarithm (e.g. for a cover by
opens with simply connected overlaps); that existence statement is **not**
proved here and is an explicit hypothesis. -/
def IsRealLift (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
    (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U) : Prop :=
  ∀ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j),
    (expExtension X).π.app (op T) (ξ.ev i j a b) = γ.ev i j a b

/-- **The Čech first Chern class** (cochain level) of a `U(1)`-valued 1-cocycle
`γ`, relative to a local real lift `ξ`: the obstruction of `γ` for the
exponential sequence. Concretely `2π · c₁ᵢⱼₖ = ξᵢⱼ + ξⱼₖ − ξᵢₖ`. -/
noncomputable def chernClass (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
    (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
    (hξ : IsRealLift γ ξ) : TwoCochain U (contPresheaf X (Multiplicative ℤ)) :=
  (expExtension X).obstruction γ ξ hξ

variable (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
  (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
  (hξ : IsRealLift γ ξ)

/-- The defining formula: `2π · c₁ᵢⱼₖ(x) = ξᵢⱼ(x) + ξⱼₖ(x) − ξᵢₖ(x)`. -/
theorem chernClass_formula (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j)
    (c : T ⟶ U k) (x : T) :
    ((Multiplicative.toAdd (sec ((chernClass γ ξ hξ).ev i j k a b c) x) : ℤ) : ℝ) *
        (2 * Real.pi) =
      Multiplicative.toAdd (sec (ξ.ev i j a b) x) +
        Multiplicative.toAdd (sec (ξ.ev j k b c) x) -
        Multiplicative.toAdd (sec (ξ.ev i k a c) x) := by
  have h := congrArg (fun F => Multiplicative.toAdd (sec (V := op T) F x))
    ((expExtension X).ι_obstruction γ ξ hξ i j k a b c)
  have e : sec (V := op T) (ξ.ev i j a b * ξ.ev j k b c * (ξ.ev i k a c)⁻¹) x =
      sec (ξ.ev i j a b) x * sec (ξ.ev j k b c) x * (sec (ξ.ev i k a c) x)⁻¹ := rfl
  rw [← toAdd_intToReal]
  refine h.trans ?_
  beta_reduce
  rw [e, toAdd_mul, toAdd_mul, toAdd_inv]
  ring

end Cech
end CentralExtension
