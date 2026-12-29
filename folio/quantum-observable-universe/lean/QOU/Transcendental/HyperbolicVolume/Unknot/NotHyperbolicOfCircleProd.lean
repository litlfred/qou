import QOU.Transcendental.HyperbolicVolume.Unknot.VolEqTopOfIsometry

/-!
# Unlinks are not hyperbolic: `not_hyperbolic_of_circle_prod`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Unknot`.

Archimedean step: T3 `not_hyperbolic_of_circle_prod`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics _root_.MathlibExt

namespace QOU.HyperbolicVolume

/-- `H³` is contractible. -/
instance : ContractibleSpace H3 := by
  have h1 : Convex ℝ (range H3.coords) := by
    rw [show range H3.coords = {x : ℂ × ℝ | 0 < x.2} from
      Subset.antisymm (range_subset_iff.2 H3.pos) fun x h => ⟨⟨x.1, x.2, h⟩, rfl⟩]
    exact (convex_Ioi (0 : ℝ)).linear_preimage (LinearMap.snd ℝ ℂ ℝ)
  haveI := h1.contractibleSpace ⟨_, ⟨⟨0, 1, one_pos⟩, rfl⟩⟩
  exact H3.isOpenEmbedding_coords.toIsEmbedding.toHomeomorph.contractibleSpace

instance : LocallyPathConnectedSpace H3 := by
  haveI := H3.isOpenEmbedding_coords.isOpen_range.locPathConnectedSpace
  exact H3.isOpenEmbedding_coords.locPathConnectedSpace

/-- **Complete hyperbolic structures.** `X` is a quotient of `H³`: there is a surjective covering `H³ → X` whose fibres
are orbits of isometries over `X`. -/
structure IsHyperbolicCover {X : Type*} [TopologicalSpace X] (q : H3 → X) : Prop where
  cov : IsCoveringMap q
  surj : Function.Surjective q
  deck : ∀ y y', q y = q y' → ∃ f : H3 → H3, Isometry f ∧ (∀ z, q (f z) = q z) ∧ f y = y'

/-- `X` has a complete hyperbolic structure of finite volume: some measurable set of finite volume in `H³` covers `X`. -/
def IsHyperbolicOfFiniteVolume (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ q : H3 → X, IsHyperbolicCover q ∧ ∃ F : Set H3, MeasurableSet F ∧ q '' F = univ ∧ H3.vol F < ⊤

/-- **A space homeomorphic to `S¹ × ℂ` has no complete hyperbolic structure of finite volume.** -/
theorem not_hyperbolic_of_circle_prod {X : Type*} [TopologicalSpace X] (h : Circle × ℂ ≃ₜ X) :
    ¬ IsHyperbolicOfFiniteVolume X := by
  rintro ⟨q, hq, F, hF, hFX, hv⟩
  letI := CircleComplement.shift
  obtain ⟨hP, hPs, hfib⟩ := CircleComplement.isCoveringMap h
  have hsm : ∀ (n : Multiplicative ℤ) (x : ℝ × ℂ), n • x = (x.1 + (n.toAdd : ℝ) * (2 * Real.pi), x.2) := fun _ _ => rfl
  haveI : ContinuousConstSMul (Multiplicative ℤ) (ℝ × ℂ) := ⟨fun n => by simp only [hsm]; fun_prop⟩
  obtain ⟨a, hac, ha1, ham, haq, hao, haf⟩ := DeckGroup.exists_action hP hq.cov hPs hfib (fun n x hx => by
    have h1 := congrArg Prod.fst hx
    rw [hsm] at h1
    have h2 : (n.toAdd : ℝ) * (2 * Real.pi) = 0 := by linarith
    have h3 : (n.toAdd : ℝ) = 0 := (mul_eq_zero.1 h2).resolve_right (by positivity)
    exact Multiplicative.toAdd.injective (by exact_mod_cast h3))
  have hiso : ∀ n, Isometry (a n) := fun n => by
    obtain ⟨f, hf, hfq, hfy⟩ := hq.deck pO (a n pO) (haq n pO).symm
    have h1 : f = a n := hq.cov.eq_of_comp_eq hf.continuous (hac n)
      (funext fun y => by change q (f y) = q (a n y); rw [hfq, haq]) pO hfy
    rw [← h1]; exact hf
  let A : Multiplicative ℤ →* (H3 ≃ᵢ H3) :=
    { toFun := fun n => ⟨⟨a n, a n⁻¹, fun y => by rw [← ham, inv_mul_cancel, ha1],
        fun y => by rw [← ham, mul_inv_cancel, ha1]⟩, hiso n⟩
      map_one' := IsometryEquiv.ext ha1
      map_mul' := fun m n => IsometryEquiv.ext (ham m n) }
  have hA : ∀ n y, A n y = a n y := fun _ _ => rfl
  refine hv.ne (vol_eq_top_of_isometry (A (Multiplicative.ofAdd 1)) (fun p hp => ?_) hF fun p => ?_)
  · rw [hA, hA, ← ham] at hp
    have h1 := haf _ p hp
    exact absurd (congrArg Multiplicative.toAdd h1) (by decide)
  · obtain ⟨y, hy, hyp⟩ : q p ∈ q '' F := hFX ▸ mem_univ _
    obtain ⟨n, hn⟩ := hao p y hyp.symm
    refine ⟨n.toAdd, ?_⟩
    rw [← map_zpow, ← ofAdd_zsmul, smul_eq_mul, mul_one, ofAdd_toAdd, hA, hn]
    exact hy

end QOU.HyperbolicVolume
