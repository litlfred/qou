import MathlibExt.PermFiveAutInner
import QOU.MathlibExt.BringGenus.AutomorphismGroupAnyField
import QOU.MathlibExt.RiemannHurwitz.GenusFourMaximal

/-!
# Curves of genus 4 with a faithful action of `S₅`

`E` is the function field of a curve of genus 4 over an algebraically closed field `k` of
characteristic zero, on which `S₅` acts faithfully.

* `exists_isBring_of_perm_five`: **`E` is the function field of Bring's curve**, with coordinates
  `z₀, …, z₄` that `S₅` permutes: `π (zᵢ / zⱼ) = z_{π i} / z_{π j}`.
* `existsUnique_equivariant`: for two such curves there is exactly one isomorphism that commutes with
  the actions of `S₅`. The isomorphism is unique for every field `k` with `30 ≠ 0`
  (`IsBring.existsUnique_equivariant`).

**Why.** The image of `S₅` has 120 elements, and 120 automorphisms in genus 4 force Bring's curve
(`card_le_of_genus_four`, from the Riemann–Hurwitz formula). The automorphism group of Bring's curve
is `S₅`, permuting the coordinates (`IsBring.autEquivPerm'`), so the given action differs from this one
by an automorphism of `S₅`. Every automorphism of `S₅` is inner (`PermFiveAut.mulAut_eq_conj`), so
renumbering the coordinates makes the two actions equal. Two equivariant isomorphisms differ by an
automorphism of the curve that commutes with `S₅`; as the centre of `S₅` is trivial, it is the identity.

-- Ref: [riera-rodriguez-1992] Riera, Rodríguez, The period matrix of Bring's curve, p. 3.
-/

set_option autoImplicit false

open Polynomial Equiv

universe u v

namespace RiemannRoch

namespace Hyperelliptic

/-- The centre of `S₅` is trivial. -/
theorem perm_five_centre : ∀ c : Perm (Fin 5), c * swap 0 1 = swap 0 1 * c →
    c * finRotate 5 = finRotate 5 * c → c = 1 := by decide +kernel

section anyField

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] {z : Fin 5 → F}
  {F₂ : Type*} [Field F₂] [Algebra k F₂] {z₂ : Fin 5 → F₂}

/-- A faithful action of `S₅` on Bring's curve is the permutation of suitable coordinates. -/
theorem IsBring.exists_renumber (h : IsBring k z) (h30 : (30 : k) ≠ 0)
    {ρ : Perm (Fin 5) →* (F ≃ₐ[k] F)} (hρ : Function.Injective ρ) :
    ∃ c : Perm (Fin 5), ∀ π i j,
      ρ π ((z ∘ c) i / (z ∘ c) j) = (z ∘ c) (π i) / (z ∘ c) (π j) := by
  obtain ⟨φ, hφ⟩ := IsBring.autEquivPerm' h h30
  have hinj : Function.Injective (φ.symm.toMonoidHom.comp ρ) := φ.symm.injective.comp hρ
  let α : MulAut (Perm (Fin 5)) :=
    MulEquiv.ofBijective (φ.symm.toMonoidHom.comp ρ) (Finite.injective_iff_bijective.1 hinj)
  obtain ⟨c, hc⟩ := PermFiveAut.mulAut_eq_conj α
  refine ⟨c, fun π i j => ?_⟩
  have h1 : φ.symm (ρ π) = c * π * c⁻¹ := (DFunLike.congr_fun hc π : α π = _)
  have h2 : ρ π = φ (c * π * c⁻¹) := by rw [← h1, MulEquiv.apply_symm_apply]
  rw [h2]
  simp only [Function.comp_apply]
  rw [hφ]
  simp

/-- **Two copies of Bring's curve are isomorphic, compatibly with `S₅`, in exactly one way.** -/
theorem IsBring.existsUnique_equivariant (h : IsBring k z) (h₂ : IsBring k z₂)
    (h30 : (30 : k) ≠ 0) {ρ : Perm (Fin 5) →* (F ≃ₐ[k] F)} {ρ₂ : Perm (Fin 5) →* (F₂ ≃ₐ[k] F₂)}
    (hρ : Function.Injective ρ) (hρ₂ : Function.Injective ρ₂) :
    ∃! e : F ≃ₐ[k] F₂, ∀ π x, e (ρ π x) = ρ₂ π (e x) := by
  have h2 : (2 : k) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have h5 : (5 : k) ≠ 0 := fun h => h30 (by linear_combination 6 * h)
  obtain ⟨c, hc⟩ := IsBring.exists_renumber h h30 hρ
  obtain ⟨c₂, hc₂⟩ := IsBring.exists_renumber h₂ h30 hρ₂
  have b := IsBring.perm h c
  obtain ⟨e, he⟩ := b.exists_equiv' (IsBring.perm h₂ c₂) h2 h5
  have heq : ∀ π x, e (ρ π x) = ρ₂ π (e x) := fun π x => by
    refine b.hom_ext (((ρ π).trans e : F ≃ₐ[k] F₂) : F →+* F₂)
      ((e.trans (ρ₂ π) : F ≃ₐ[k] F₂) : F →+* F₂) (fun a => ?_) (fun i j => ?_) x
    · change e (ρ π (algebraMap k F a)) = ρ₂ π (e (algebraMap k F a))
      simp only [AlgEquiv.commutes]
    · change e (ρ π _) = ρ₂ π (e _)
      rw [hc, he, he, hc₂]
  refine ⟨e, heq, fun e' he' => ?_⟩
  -- the two isomorphisms differ by an automorphism that commutes with `S₅`
  obtain ⟨φ, hφ⟩ := IsBring.autEquivPerm' b h30
  have hφρ : ∀ π, φ π = ρ π := fun π => AlgEquiv.ext fun x =>
    b.hom_ext ((φ π : F ≃ₐ[k] F) : F →+* F) ((ρ π : F ≃ₐ[k] F) : F →+* F)
      (fun a => by
        change φ π (algebraMap k F a) = ρ π (algebraMap k F a)
        rw [AlgEquiv.commutes, AlgEquiv.commutes])
      (fun i j => by
        change φ π _ = ρ π _
        rw [hφ, hc]) x
  let τ : F ≃ₐ[k] F := e'.trans e.symm
  have hcomm : ∀ π, φ.symm τ * π = π * φ.symm τ := fun π => φ.injective (by
    rw [map_mul, map_mul, MulEquiv.apply_symm_apply, hφρ]
    refine AlgEquiv.ext fun x => e.injective ?_
    change e (e.symm (e' (ρ π x))) = e (ρ π (e.symm (e' x)))
    rw [AlgEquiv.apply_symm_apply, heq, AlgEquiv.apply_symm_apply, he'])
  have h1 := perm_five_centre _ (hcomm _) (hcomm _)
  have hτ : τ = 1 := by rw [← φ.apply_symm_apply τ, h1, map_one]
  refine AlgEquiv.ext fun x => e.symm.injective ?_
  rw [AlgEquiv.symm_apply_apply]
  exact DFunLike.congr_fun hτ x

end anyField

section genusFour

variable {k : Type u} [Field k] [IsAlgClosed k] [CharZero k]
  {E : Type v} [Field E] [Algebra k E] [Algebra k[X] E] [Algebra (RatFunc k) E]
  [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E]
  [FiniteDimensional (RatFunc k) E] [Algebra.IsSeparable (RatFunc k) E]

/-- **A curve of genus 4 with a faithful action of `S₅` is Bring's curve**, and the action permutes the
five coordinates. -/
theorem exists_isBring_of_perm_five (hg : genus k E = 4) {ρ : Perm (Fin 5) →* (E ≃ₐ[k] E)}
    (hρ : Function.Injective ρ) :
    ∃ z : Fin 5 → E, IsBring k z ∧ ∀ π i j, ρ π (z i / z j) = z (π i) / z (π j) := by
  have h2 : (2 : k) ≠ 0 := two_ne_zero
  have h5 : (5 : k) ≠ 0 := by norm_num
  have h30 : (30 : k) ≠ 0 := by norm_num
  haveI : Finite ρ.range := Finite.of_surjective _ ρ.rangeRestrict_surjective
  have hcard : Nat.card ρ.range = 120 := by
    rw [← Nat.card_congr (MonoidHom.ofInjective hρ).toEquiv, Nat.card_eq_fintype_card,
      Fintype.card_perm, Fintype.card_fin]
    rfl
  obtain ⟨x, t, hm⟩ := (card_le_of_genus_four hg ρ.range).2 hcard
  obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
  obtain ⟨F, _, _, z, hz⟩ := exists_isBring k
  obtain ⟨x', t', hm', -⟩ := hz.exists_model hζ h2 h5
  obtain ⟨ψ, -, -⟩ := hm'.exists_equiv hm
  have hE := IsBring.map hz ψ
  obtain ⟨c, hc⟩ := IsBring.exists_renumber hE h30 hρ
  exact ⟨_, IsBring.perm hE c, hc⟩

end genusFour

/-- **Two curves of genus 4 with faithful actions of `S₅` are isomorphic, compatibly with the actions, in
exactly one way.** -/
theorem existsUnique_equivariant {k : Type u} [Field k] [IsAlgClosed k] [CharZero k]
    {E : Type v} [Field E] [Algebra k E] [Algebra k[X] E] [Algebra (RatFunc k) E]
    [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E]
    [FiniteDimensional (RatFunc k) E] [Algebra.IsSeparable (RatFunc k) E]
    {E₂ : Type*} [Field E₂] [Algebra k E₂] [Algebra k[X] E₂] [Algebra (RatFunc k) E₂]
    [IsScalarTower k[X] (RatFunc k) E₂] [IsScalarTower k k[X] E₂] [IsScalarTower k (RatFunc k) E₂]
    [FiniteDimensional (RatFunc k) E₂] [Algebra.IsSeparable (RatFunc k) E₂]
    (hg : genus k E = 4) (hg₂ : genus k E₂ = 4) {ρ : Perm (Fin 5) →* (E ≃ₐ[k] E)}
    {ρ₂ : Perm (Fin 5) →* (E₂ ≃ₐ[k] E₂)} (hρ : Function.Injective ρ)
    (hρ₂ : Function.Injective ρ₂) :
    ∃! e : E ≃ₐ[k] E₂, ∀ π x, e (ρ π x) = ρ₂ π (e x) := by
  obtain ⟨z, hz, -⟩ := exists_isBring_of_perm_five hg hρ
  obtain ⟨z₂, hz₂, -⟩ := exists_isBring_of_perm_five hg₂ hρ₂
  exact IsBring.existsUnique_equivariant hz hz₂ (by norm_num) hρ hρ₂

end Hyperelliptic

end RiemannRoch
