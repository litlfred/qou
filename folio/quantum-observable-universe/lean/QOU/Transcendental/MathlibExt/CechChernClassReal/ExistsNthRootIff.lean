import QOU.Transcendental.MathlibExt.CechChernClassReal.KappaKappaSection
import QOU.Transcendental.MathlibExt.CechChernClassReal

/-!
# `CechChernClassReal`, Kummer step 7 of 7: `exists_nthRoot_iff`

Split from `QOU.Transcendental.MathlibExt.CechChernClassReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which this chain follows. Names and namespaces are unchanged.

Archimedean step: T3 exists_nthRoot_iff
-/

set_option autoImplicit false

universe w' w v u

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension

namespace Cech

variable (n : ℕ)

variable (X : Type) [TopologicalSpace X]

variable [NeZero n]

variable {X} {I : Type} {U : I → Opens X}
  (γ : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U)
  (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U)
  (hξ : IsRealLift γ ξ)

/-- **Kummer criterion.** `γ` has an `n`-th root — a `U(1)`-valued 1-cocycle `η`
with `ηⁿ = γ` — **iff** `c₁(γ)` is `n`-divisible modulo integer coboundaries,
`c₁ = δβ + n·θ` with `β` an integer 1-cochain and `θ` an integer 2-cochain. -/
theorem exists_nthRoot_iff :
    (∃ η : PresheafOfGroups.OneCocycle (contPresheaf X Circle) U,
      ∀ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j),
        η.ev i j a b ^ n = γ.ev i j a b) ↔
    ∃ (β : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℤ)) U)
      (θ : TwoCochain U (contPresheaf X (Multiplicative ℤ))),
      ∀ (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k),
        (chernClass γ ξ hξ).ev i j k a b c =
          β.ev i j a b * β.ev j k b c * (β.ev i k a c)⁻¹ * θ.ev i j k a b c ^ n := by
  refine ⟨fun ⟨η, hη⟩ => ?_, exists_nthRoot_of_dvd n γ ξ hξ⟩
  obtain ⟨α, hα⟩ := ((kummerExtension n X).exists_lift_iff γ (localRoot n ξ)
    (localRoot_lift n γ ξ hξ)).1 ⟨η, fun i j T a b => (kummer_π_apply n _ _).trans (hη i j a b)⟩
  set β := liftRootsCochain n α
  -- `d := c₁ · (δβ)⁻¹` is pointwise divisible by `n`.
  let d : ∀ (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k),
      (contPresheaf X (Multiplicative ℤ)).obj (op T) := fun i j k T a b c =>
    (chernClass γ ξ hξ).ev i j k a b c * (β.ev i j a b * β.ev j k b c * (β.ev i k a c)⁻¹)⁻¹
  have hκβ : ∀ (i j : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j),
      (postcomp X (kappa n) (continuous_kappa n)).app _ (β.ev i j a b) = α.ev i j a b := by
    intro i j T a b
    exact ContinuousMap.ext fun x => kappa_kappaSection n _
  have hd : ∀ (i j k : I) ⦃T : Opens X⦄ (a : T ⟶ U i) (b : T ⟶ U j) (c : T ⟶ U k)
      (x : T), (n : ℤ) ∣ Multiplicative.toAdd (sec (d i j k a b c) x) := by
    intro i j k T a b c x
    have h1 : (postcomp X (kappa n) (continuous_kappa n)).app _ (d i j k a b c) = 1 := by
      simp only [d, map_mul, map_inv, hκβ]
      rw [← kummer_obstruction n γ ξ hξ, hα]
      group
    rw [← kappa_eq_one_iff]
    exact congrArg (fun F : C(T, rootsOfUnityCircle n) => F x) h1
  let θ : TwoCochain U (contPresheaf X (Multiplicative ℤ)) :=
    { ev := fun i j k T a b c => (divN n).comp (sec (d i j k a b c))
      ev_precomp := by
        intro i j k T T' φ a b c
        have : (contPresheaf X (Multiplicative ℤ)).map φ.op (d i j k a b c) =
            d i j k (φ ≫ a) (φ ≫ b) (φ ≫ c) := by
          simp only [d, map_mul, map_inv, TwoCochain.ev_precomp,
            PresheafOfGroups.OneCochain.ev_precomp]
        rw [← this]; rfl }
  refine ⟨β, θ, fun i j k T a b c => ?_⟩
  have hθ : θ.ev i j k a b c ^ n = d i j k a b c := by
    apply ContinuousMap.ext
    intro x
    apply Multiplicative.toAdd.injective
    change Multiplicative.toAdd ((Multiplicative.ofAdd
      (Multiplicative.toAdd (sec (d i j k a b c) x) / n)) ^ n) = _
    rw [toAdd_pow, toAdd_ofAdd, nsmul_eq_mul, mul_comm]
    exact Int.ediv_mul_cancel (hd i j k a b c x)
  rw [hθ]
  simp only [d]
  rw [contPresheaf_comm _ ((chernClass γ ξ hξ).ev i j k a b c)]
  group

end Cech

end CentralExtension
