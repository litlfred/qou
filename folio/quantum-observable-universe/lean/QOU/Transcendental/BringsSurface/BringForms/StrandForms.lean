/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.GroupTheory.SpecificGroups.Alternating
import QOU.Transcendental.BringsSurface.BringForms.Representation
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.InvariantForms
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.RiemannHurwitzQuotient

set_option autoImplicit false

/-!
# Five differentials of Bring's curve come from five elliptic quotients

Let `X` be a Riemann surface of Bring's curve, and let `Alt(i)` be the group of the even permutations that fix the symbol `i`. The
quotient `Y = X / Alt(i)` has genus 1, and its nonzero holomorphic differential pulls back to the form of `uᵢ = 5 eᵢ - (1, …, 1)`.

**Why.** The form of `a` is invariant under `Alt(i)` exactly when `a ∘ π - a` is constant for every `π` in `Alt(i)`. A cycle of length
3 shows that the constant is zero. So the four coordinates `a j` with `j ≠ i` are equal, and `a` is a multiple of `uᵢ` modulo constants.
The invariant forms are the forms of `Y`, so the genus of `Y` is 1.

Archimedean step: T3 `strand_forms`
-/

open MulAction Equiv

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected CompactSurface

namespace RiemannSurfaceField

theorem strand_forms (X : CompactRiemannSurface) (hX : IsCurve X bringEqs) :
    ∃ (F : X.X → X.X → Fin 5 → ℂ) (Φ : Perm (Fin 5) ≃* biholo X.X) (L : (Fin 5 → ℂ) →ₗ[ℂ] holomorphicForms X), IsEmbedding F ∧
      (∀ π p, ∃ c : ℂ, c ≠ 0 ∧ ∀ i, F (Φ π • p) (Φ π • p) (π i) = c * F p p i) ∧
      Function.Surjective L ∧ (∀ a, L a = 0 ↔ ∀ i j, a i = a j) ∧ (∀ a x, (L a).1 x = 0 ↔ ∑ i, a i * F x x i = 0) ∧
      (∀ π a, pullback (Φ π : Perm X.X) (L a).1 = ((Perm.sign π : ℤ) : ℂ) • (L (a ∘ π)).1) ∧
      ∀ i : Fin 5, ∃ (Y : CompactRiemannSurface) (q : X.X → Y.X), MDifferentiable 𝓘(ℂ) 𝓘(ℂ) q ∧ Function.Surjective q ∧
        (∀ p p', q p = q p' ↔ ∃ π : Perm (Fin 5), π i = i ∧ Perm.sign π = 1 ∧ Φ π • p' = p) ∧
        QOU.BringsSurface.ReyesCaroccaCorrected.genus Y = 1 ∧
        ∃ η ∈ holomorphicForms Y, η ≠ 0 ∧ pullback q η = (L fun j => if j = i then 4 else -1).1 := by
  obtain ⟨F, Φ, L, hF, -, hΦ, -, hLs, hL0, hLz, hLp, -⟩ := bring_forms_representation X hX
  -- linear algebra over a module whose subtraction is not found quickly by the instance search
  have key : ∀ {V : Type} [AddCommMonoid V] [Module ℂ V] (T : (Fin 5 → ℂ) →ₗ[ℂ] V) (a b : Fin 5 → ℂ), T (a - b) = 0 ↔ T a = T b :=
    fun {V} _ _ T a b => by
      letI := Module.addCommMonoidToAddCommGroup ℂ (M := V)
      rw [map_sub, sub_eq_zero]
  have key' : ∀ {V : Type} [AddCommMonoid V] [Module ℂ V] (v : V), v ≠ 0 → Module.finrank ℂ (Submodule.span ℂ {v}) = 1 :=
    fun {V} _ _ v hv => by
      letI := Module.addCommMonoidToAddCommGroup ℂ (M := V)
      exact finrank_span_singleton hv
  refine ⟨F, Φ, L, hF, hΦ, hLs, hL0, hLz, hLp, fun i => ?_⟩
  let G : Subgroup (Perm (Fin 5)) := stabilizer (Perm (Fin 5)) i ⊓ alternatingGroup (Fin 5)
  have hG : ∀ π, π ∈ G ↔ π i = i ∧ Perm.sign π = 1 := fun π => Iff.rfl
  haveI : Finite (G.map Φ.toMonoidHom) := Finite.of_equiv G (G.equivMapOfInjective Φ.toMonoidHom Φ.injective).toEquiv
  obtain ⟨Y, q, -, h1, h2, h3, -, -⟩ := RiemannSurfaceQuotient.riemann_hurwitz_quotient X (G.map Φ.toMonoidHom)
  obtain ⟨N, hN, hNi, hNr, hNg⟩ := invariant_forms (G.map Φ.toMonoidHom) h1 h2 h3
  set u : Fin 5 → ℂ := fun j => if j = i then 4 else -1 with hu
  have hu0 : L u ≠ 0 := fun h => by
    obtain ⟨j, hj⟩ := exists_ne i
    have h4 := (hL0 u).1 h i j
    simp only [hu, if_pos, if_neg hj] at h4
    norm_num at h4
  -- the invariant forms are the multiples of the form of `u`
  have hr : LinearMap.range N = Submodule.span ℂ {L u} := by
    ext ω
    rw [hNr, Submodule.mem_span_singleton]
    constructor
    · intro h
      obtain ⟨a, rfl⟩ := hLs ω
      have h4 : ∀ π ∈ G, ∀ j k, a (π j) - a j = a (π k) - a k := fun π hπ j k => by
        have h5 := h (Φ π) ⟨π, hπ, rfl⟩
        rw [hLp, ((hG π).1 hπ).2, Units.val_one, Int.cast_one, one_smul] at h5
        have h6 : L (a ∘ π - a) = 0 := (key L _ _).2 (Subtype.ext h5)
        exact (hL0 _).1 h6 j k
      have h5 : ∀ j k, j ≠ i → k ≠ i → a j = a k := fun j k hj hk => by
        by_cases hjk : j = k
        · rw [hjk]
        obtain ⟨l, hl⟩ : ∃ l : Fin 5, l ≠ i ∧ l ≠ j ∧ l ≠ k := (by decide : ∀ i j k : Fin 5, ∃ l, l ≠ i ∧ l ≠ j ∧ l ≠ k) i j k
        have h6 : swap j k * swap k l ∈ G := (hG _).2 ⟨by
          rw [Perm.mul_apply, swap_apply_of_ne_of_ne hk.symm hl.1.symm, swap_apply_of_ne_of_ne hj.symm hk.symm], by
          rw [Perm.sign_mul, Perm.sign_swap hjk, Perm.sign_swap hl.2.2.symm]; rfl⟩
        have h7 := h4 _ h6 j i
        rw [((hG _).1 h6).1, sub_self, Perm.mul_apply, swap_apply_of_ne_of_ne hjk hl.2.1.symm, swap_apply_left] at h7
        exact (sub_eq_zero.1 h7).symm
      obtain ⟨j, hj⟩ := exists_ne i
      refine ⟨(a i - a j) / 5, ?_⟩
      rw [← map_smul, ← key, hL0]
      have h6 : ∀ k, (((a i - a j) / 5 : ℂ) • u - a : Fin 5 → ℂ) k = -(a i + 4 * a j) / 5 := fun k => by
        by_cases hk : k = i
        · subst hk; simp only [hu, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, if_pos]; ring
        · simp only [hu, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, if_neg hk, h5 k j hk hj]; ring
      exact fun k l => (h6 k).trans (h6 l).symm
    · rintro ⟨c, rfl⟩ h ⟨π, hπ, rfl⟩
      have h4 := (hG π).1 hπ
      have h5 : u ∘ π = u := funext fun j => by
        have : π j = i ↔ j = i := ⟨fun h => π.injective (h.trans h4.1.symm), fun h => by rw [h, h4.1]⟩
        simp only [hu, Function.comp_apply, this]
      rw [← map_smul]
      show pullback (Φ π : Perm X.X) (L (c • u)).1 = _
      rw [hLp, h4.2, Units.val_one, Int.cast_one, one_smul]
      show (L (c • (u ∘ π))).1 = _
      rw [h5]
  obtain ⟨η, hη⟩ : L u ∈ LinearMap.range N := hr ▸ Submodule.mem_span_singleton_self _
  refine ⟨Y, q, h1, h2, fun p p' => (h3 p p').trans ?_, ?_, η.1, η.2, fun h => hu0 ?_, ?_⟩
  · constructor
    · rintro ⟨⟨h, π, hπ, rfl⟩, rfl⟩
      exact ⟨π, hπ.1, hπ.2, rfl⟩
    · rintro ⟨π, h4, h5, rfl⟩
      exact ⟨⟨Φ π, π, ⟨h4, h5⟩, rfl⟩, rfl⟩
  · rw [← hNg, hr, key' _ hu0]
  · rw [← hη, show η = 0 from Subtype.ext h, map_zero]
  · rw [← hN, hη]

end RiemannSurfaceField
