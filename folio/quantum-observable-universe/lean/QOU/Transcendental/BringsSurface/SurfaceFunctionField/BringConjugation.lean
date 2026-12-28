/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.BringFixedPoints
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.AntiholoOfCoords
import Mathlib.GroupTheory.NoncommCoprod

set_option autoImplicit false

/-!
# Complex conjugation on Bring's curve: `bring_conjugation`

The conformal and anticonformal maps of Bring's curve to itself are the permutations of the coordinates and their compositions with the
complex conjugation. They form the group `S₅ × ⟨c⟩` of order `240`.

*Proof.* The equations have rational coefficients, so the conjugate of a point of the curve is a point of the curve. This defines `c`. It
is antiholomorphic because it conjugates the coordinates (`antiholo_of_coords`), and it commutes with the permutations of the
coordinates. If `c p = p`, then the coordinates satisfy `Fᵢ = a · conj Fᵢ`, so `0 = ∑ Fᵢ² = a ∑ |Fᵢ|²` and all coordinates are zero,
which is not possible. If `f` is antiholomorphic, then `c ∘ f` is holomorphic, so it is a permutation of the coordinates. The map `c` is
not a permutation of the coordinates: it commutes with all of them, the centre of `S₅` is trivial, and `c` is not the identity. ∎

Archimedean step: T3 `bring_conjugation`
-/

open Filter Topology MvPolynomial Equiv ComplexConjugate

open scoped Manifold ContDiff

namespace RiemannSurfaceField

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

/-- **The conformal and anticonformal maps of `X` to itself.** -/
def conformalGroup (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X] : Subgroup (Perm X) where
  carrier := {f | (MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f ∧ MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f.symm) ∨ (Antiholo f ∧ Antiholo f.symm)}
  one_mem' := Or.inl ⟨mdifferentiable_id, mdifferentiable_id⟩
  mul_mem' := by
    rintro a b (ha | ha) (hb | hb)
    · exact Or.inl ⟨ha.1.comp hb.1, hb.2.comp ha.2⟩
    · exact Or.inr ⟨(antiholo_comp (f := b) (g := a)).2.1 ha.1 hb.1, (antiholo_comp (f := a.symm) (g := b.symm)).2.2 hb.2 ha.2⟩
    · exact Or.inr ⟨(antiholo_comp (f := b) (g := a)).2.2 ha.1 hb.1, (antiholo_comp (f := a.symm) (g := b.symm)).2.1 hb.2 ha.2⟩
    · exact Or.inl ⟨(antiholo_comp (f := b) (g := a)).1 ha.1 hb.1, (antiholo_comp (f := a.symm) (g := b.symm)).1 hb.2 ha.2⟩
  inv_mem' := by
    rintro a (ha | ha)
    · exact Or.inl ⟨ha.2, ha.1⟩
    · exact Or.inr ⟨ha.2, ha.1⟩

variable (X : CompactRiemannSurface) (hX : IsCurve X bringEqs)

include hX

/-- **Complex conjugation on Bring's curve.** Let `X` be a given Riemann surface of Bring's curve, embedded by `F` in `ℙ⁴`. The
permutations `π` of the coordinates give all biholomorphic maps `Φ π`. The complex conjugation `c` of the coordinates is an
antiholomorphic involution of `X` without a fixed point, and commutes with every `Φ π`. The maps `c ∘ Φ π` are all antiholomorphic
bijections with an antiholomorphic inverse. The group of all conformal and anticonformal maps is `S₅ × ⟨c⟩`, of order `240`. -/
theorem bring_conjugation : ∃ (F : X.X → X.X → Fin 5 → ℂ) (Φ : Perm (Fin 5) ≃* biholo X.X) (c : Perm X.X), IsEmbedding F ∧
    (∀ v : Fin 5 → ℂ, v ≠ 0 → ((∀ P ∈ bringEqs, eval v P = 0) ↔ ∃ x, ∃ a : ℂ, a ≠ 0 ∧ v = a • F x x)) ∧
    (∀ π p, ∃ a : ℂ, a ≠ 0 ∧ ∀ i, F (Φ π • p) (Φ π • p) (π i) = a * F p p i) ∧
    (∀ p, ∃ a : ℂ, a ≠ 0 ∧ ∀ i, F (c p) (c p) i = a * conj (F p p i)) ∧
    Antiholo c ∧ c * c = 1 ∧ (∀ p, c p ≠ p) ∧ (∀ π p, c (Φ π • p) = Φ π • c p) ∧
    (∀ f : Perm X.X, (Antiholo f ∧ Antiholo f.symm) ↔ ∃ π, ∀ p, f p = Φ π • c p) ∧
    (∃ E : Perm (Fin 5) × Subgroup.zpowers c ≃* conformalGroup X.X, ∀ π γ p, (E (π, γ)).1 p = Φ π • γ.1 p) ∧
    Nat.card (Subgroup.zpowers c) = 2 ∧ Nat.card (conformalGroup X.X) = 240 := by
  obtain ⟨F, Φ, -, hF, hI, hΦ, -⟩ := bring_fixed_points X hX
  have hF0 : ∀ p, F p p ≠ 0 := fun p e => by
    obtain ⟨-, j, hj, -⟩ := hF.immersion p
    exact hj (congrFun e j)
  have hev : ∀ v : Fin 5 → ℂ, (∀ P ∈ bringEqs, eval v P = 0) ↔ ∑ i, v i = 0 ∧ ∑ i, v i ^ 2 = 0 ∧ ∑ i, v i ^ 3 = 0 := fun v => by
    simp [bringEqs, map_sum]
  have hFe : ∀ p, ∑ i, F p p i = 0 ∧ ∑ i, F p p i ^ 2 = 0 ∧ ∑ i, F p p i ^ 3 = 0 := fun p =>
    (hev _).1 ((hI _ (hF0 p)).2 ⟨p, 1, one_ne_zero, (one_smul _ _).symm⟩)
  -- two points with proportional coordinates are equal
  have hinj : ∀ (p q : X.X) (w : Fin 5 → ℂ) (a b : ℂ) (τ : Perm (Fin 5)), b ≠ 0 → (∀ i, F p p (τ i) = a * w i) →
      (∀ i, F q q (τ i) = b * w i) → p = q := fun p q w a b τ hb h1 h2 => by
    refine hF.inj p q (a * b⁻¹) (funext fun i => ?_)
    obtain ⟨j, rfl⟩ := τ.surjective i
    rw [Pi.smul_apply, h1, h2, smul_eq_mul, mul_assoc, inv_mul_cancel_left₀ hb]
  -- the conjugation
  have hc : ∀ p, ∃ q, ∃ a : ℂ, a ≠ 0 ∧ ∀ i, F q q i = a * conj (F p p i) := fun p => by
    obtain ⟨h1, h2, h3⟩ := hFe p
    have hv : (fun i => conj (F p p i)) ≠ 0 := fun e => hF0 p (funext fun i => by simpa using congrFun e i)
    obtain ⟨q, a, ha, hq⟩ := (hI _ hv).1 ((hev _).2 ⟨by simpa using congrArg conj h1, by simpa using congrArg conj h2,
      by simpa using congrArg conj h3⟩)
    refine ⟨q, a⁻¹, inv_ne_zero ha, fun i => ?_⟩
    rw [show conj (F p p i) = a * F q q i from congrFun hq i, inv_mul_cancel_left₀ ha]
  choose c a ha hc using hc
  have hcc : ∀ p, c (c p) = p := fun p => hinj _ _ (F p p) (a (c p) * conj (a p)) 1 1 one_ne_zero
    (fun i => by rw [Perm.one_apply, hc, hc, map_mul, Complex.conj_conj, mul_assoc]) fun i => (one_mul _).symm
  let C : Perm X.X := ⟨c, c, hcc, hcc⟩
  have hC : Antiholo c := antiholo_of_coords hF hF fun p => ⟨a p, ha p, hc p⟩
  have hfix : ∀ p, c p ≠ p := fun p e => hF0 p (by
    have h1 : ∀ i, F p p i = a p * conj (F p p i) := fun i => by
      have := hc p i
      rwa [e] at this
    have h2 : a p * ∑ i, (Complex.normSq (F p p i) : ℂ) = 0 := by
      rw [← (hFe p).2.1, Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Complex.normSq_eq_conj_mul_self, ← mul_assoc, ← h1, sq]
    have h3 : ∑ i, Complex.normSq (F p p i) = 0 := by exact_mod_cast (mul_eq_zero.1 h2).resolve_left (ha p)
    funext i
    exact Complex.normSq_eq_zero.1 ((Finset.sum_eq_zero_iff_of_nonneg fun i _ => Complex.normSq_nonneg _).1 h3 i (Finset.mem_univ i)))
  have hcomm : ∀ π p, c (Φ π • p) = Φ π • c p := fun π p => by
    obtain ⟨b, hb, h1⟩ := hΦ π p
    obtain ⟨b', hb', h2⟩ := hΦ π (c p)
    exact hinj _ _ (fun i => conj (F p p i)) (a (Φ π • p) * conj b) (b' * a p) π (mul_ne_zero hb' (ha p))
      (fun i => by rw [hc, h1, map_mul, mul_assoc]) fun i => by rw [h2, hc, mul_assoc]
  have hanti : ∀ f : Perm X.X, (Antiholo f ∧ Antiholo f.symm) ↔ ∃ π, ∀ p, f p = Φ π • c p := fun f => by
    constructor
    · rintro ⟨h1, h2⟩
      obtain ⟨π, hπ⟩ := Φ.surjective ⟨C * f, (antiholo_comp (f := f) (g := c)).1 hC h1,
        (antiholo_comp (f := c) (g := f.symm)).1 h2 hC⟩
      refine ⟨π, fun p => ?_⟩
      rw [← hcomm, hπ]
      exact (hcc (f p)).symm
    · rintro ⟨π, hπ⟩
      have e : f = (Φ π).1 * C := Equiv.ext hπ
      subst e
      exact ⟨(antiholo_comp (f := c) (g := (Φ π).1)).2.1 (Φ π).2.1 hC,
        (antiholo_comp (f := (Φ π).1.symm) (g := c)).2.2 hC (Φ π).2.2⟩
  -- `c` is not a permutation of the coordinates
  have hne : ∀ π, C ≠ (Φ π).1 := fun π e => by
    have h1 : π = 1 := by
      have key : ∀ π : Perm (Fin 5), (∀ τ, π * τ = τ * π) → π = 1 := by
        set_option maxRecDepth 20000 in decide
      refine key π fun τ => Φ.injective (Subtype.ext (Equiv.ext fun p => by
        rw [map_mul, map_mul, Subgroup.coe_mul, Subgroup.coe_mul, ← e]
        exact hcomm τ p))
    obtain ⟨p⟩ : Nonempty X.X := inferInstance
    refine hfix p ?_
    rw [h1, map_one] at e
    exact congrArg (· p) e
  have hCC : C * C = 1 := Equiv.ext hcc
  have hz : ∀ γ : Subgroup.zpowers C, γ = 1 ∨ γ.1 = C := by
    rintro ⟨γ, n, rfl⟩
    rcases Int.even_or_odd' n with ⟨k, rfl | rfl⟩
    · refine Or.inl (Subtype.ext ?_)
      simp [zpow_mul, zpow_two, hCC]
    · refine Or.inr ?_
      simp [zpow_add, zpow_mul, zpow_two, hCC]
  let ι : Perm (Fin 5) →* Perm X.X := (biholo X.X).subtype.comp Φ.toMonoidHom
  have hcz : ∀ π (γ : Subgroup.zpowers C), Commute (ι π) ((Subgroup.zpowers C).subtype γ) := fun π γ => by
    rcases hz γ with rfl | h
    · simp
    · rw [Subgroup.coe_subtype, h]
      exact Equiv.ext fun p => (hcomm π p).symm
  let E := MonoidHom.noncommCoprod ι (Subgroup.zpowers C).subtype hcz
  have hEa : ∀ π γ, E (π, γ) = (Φ π).1 * γ.1 := fun π γ => rfl
  have hE : Function.Injective E := (injective_iff_map_eq_one E).2 fun ⟨π, γ⟩ h => by
    rw [hEa] at h
    rcases hz γ with rfl | hγ
    · have h1 : Φ π = 1 := Subtype.ext (by simpa using h)
      rw [(map_eq_one_iff Φ Φ.injective).1 h1]
      rfl
    · rw [hγ] at h
      refine absurd ?_ (hne π)
      rw [eq_inv_of_mul_eq_one_left h, inv_eq_of_mul_eq_one_left hCC]
  have hEr : E.range = conformalGroup X.X := by
    ext f
    constructor
    · rintro ⟨⟨π, γ⟩, rfl⟩
      rw [hEa]
      rcases hz γ with rfl | hγ
      · exact Or.inl ((mul_one (Φ π).1).symm ▸ (Φ π).2)
      · rw [hγ]
        exact Or.inr ((hanti _).2 ⟨π, fun _ => rfl⟩)
    · rintro (h | h)
      · obtain ⟨π, hπ⟩ := Φ.surjective ⟨f, h⟩
        exact ⟨(π, 1), by rw [hEa, hπ]; simp⟩
      · obtain ⟨π, hπ⟩ := (hanti f).1 h
        exact ⟨(π, ⟨C, Subgroup.mem_zpowers C⟩), Equiv.ext fun p => (hπ p).symm⟩
  let E' := (MonoidHom.ofInjective hE).trans (MulEquiv.subgroupCongr hEr)
  have hcard : Nat.card (Subgroup.zpowers C) = 2 := by
    rw [Nat.card_zpowers]
    refine orderOf_eq_prime (by rw [sq, hCC]) fun e => ?_
    obtain ⟨p⟩ : Nonempty X.X := inferInstance
    exact hfix p (congrArg (· p) e)
  refine ⟨F, Φ, C, hF, hI, hΦ, fun p => ⟨a p, ha p, hc p⟩, hC, hCC, hfix, hcomm, hanti, ⟨E', fun π γ p => rfl⟩, hcard, ?_⟩
  rw [← Nat.card_congr E'.toEquiv, Nat.card_prod, hcard, Nat.card_eq_fintype_card, Fintype.card_perm]
  rfl

end RiemannSurfaceField
