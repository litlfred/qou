import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Logic.Equiv.Defs

/-!
# The Descartes theorem: equivariant rigidity of Bring's curve and terminality

Owner ruling 2026-12-11 ("Formalise now"), block `thm:descartes`. The earlier reference
`QOU.Archimedean.descartes` returned a context field asserting that every hom-set into the Bring
universe is a singleton. Here the argument of the block is proved.

* `equivariant_iso_exists_unique`: for any group `G` with trivial centre and only inner
  automorphisms, acting faithfully on `X` and `Y` with images the full automorphism groups, and
  any nonempty set of isomorphisms `X ≃ Y` that is a torsor under `Aut Y` and conjugates `Aut X`
  onto `Aut Y`, there is exactly one `G`-equivariant isomorphism.
* `s5_center_trivial`: the centre of `S₅` is trivial (by `decide`).
* `riemann_hurwitz_degree_one`: `6 = 6d + R` with `d ≥ 1`, `R ≥ 0` forces `d = 1`, `R = 0`.
* `s5_not_cyclic`: `S₅` is not cyclic, so it fixes no point of a curve (stabilisers of points
  under finite automorphism groups of curves are cyclic) and an equivariant map is non-constant.
* `terminal_of_lift`: under the lifting hypothesis of item 2, every hom-set into the Bring
  universe has exactly one element.
* `descartes_rigidity`: the block.

Cited, not formalised: that a genus-`4` curve with a faithful `S₅`-action is Bring's curve and
has automorphism group exactly `S₅` [edge1978, weber2005]; Hölder's theorem that every
automorphism of `S₅` is inner; Riemann–Hurwitz itself; cyclicity of point stabilisers.
-/

namespace QOU.BringsSurface.DescartesRigidity

open Equiv

section Rigidity

variable {G X Y : Type*} [Group G]

/-- Equivariance of `f : X ≃ Y` for actions `ρ`, `ρ'`. -/
def IsEquivariant (ρ : G →* Perm X) (ρ' : G →* Perm Y) (f : X ≃ Y) : Prop :=
  ∀ g x, f (ρ g x) = ρ' g (f x)

/-- **Unique equivariant isomorphism.** Hypotheses: `G` has trivial centre and only inner
automorphisms; `ρ`, `ρ'` are faithful with images `AutX`, `AutY`; `Iso` is a nonempty set of
isomorphisms, a torsor under `AutY` (`f' ∈ Iso ↔ f' = f · b`, `b ∈ AutY`), and conjugation by an
isomorphism carries `AutX` onto `AutY`. -/
theorem equivariant_iso_exists_unique (ρ : G →* Perm X) (ρ' : G →* Perm Y)
    (hρ : Function.Injective ρ) (hρ' : Function.Injective ρ')
    (hcentre : ∀ k : G, (∀ g, k * g = g * k) → k = 1)
    (hinner : ∀ θ : G →* G, Function.Bijective θ → ∃ h, ∀ g, θ g = h * g * h⁻¹)
    (Iso : Set (X ≃ Y)) (f₀ : X ≃ Y) (hf₀ : f₀ ∈ Iso)
    (htorsor : ∀ f ∈ Iso, ∀ f' : X ≃ Y, f' ∈ Iso ↔ ∃ k : G, f' = f.trans (ρ' k))
    (hconj : ∀ f ∈ Iso, ∀ a : Perm X, (∃ g, a = ρ g) ↔
      ∃ g', (f.symm.trans a).trans f = ρ' g') :
    ∃! f : X ≃ Y, f ∈ Iso ∧ IsEquivariant ρ ρ' f := by
  -- the automorphism `θ` of `G` induced by conjugation with `f₀`
  have hθ : ∀ g, ∃ g', (f₀.symm.trans (ρ g)).trans f₀ = ρ' g' := fun g =>
    (hconj f₀ hf₀ (ρ g)).1 ⟨g, rfl⟩
  choose θf hθf using hθ
  have conj_mul : ∀ a b : Perm X, (f₀.symm.trans (a * b)).trans f₀ =
      (f₀.symm.trans a).trans f₀ * (f₀.symm.trans b).trans f₀ := by
    intro a b; ext y; simp [Perm.mul_apply]
  let θ : G →* G :=
    { toFun := θf
      map_one' := hρ' (by rw [← hθf, map_one, map_one]; ext y; simp)
      map_mul' := fun a b => hρ' (by rw [← hθf, map_mul, map_mul, conj_mul, hθf, hθf]) }
  have hθinj : Function.Injective θ := by
    intro a b h
    apply hρ
    have e : (f₀.symm.trans (ρ a)).trans f₀ = (f₀.symm.trans (ρ b)).trans f₀ := by
      rw [hθf, hθf]; exact congrArg ρ' h
    ext x
    have := congrArg (fun p : Perm Y => f₀.symm (p (f₀ x))) e
    simpa using this
  have hθsurj : Function.Surjective θ := by
    intro g'
    obtain ⟨g, hg⟩ := (hconj f₀ hf₀ ((f₀.trans (ρ' g')).trans f₀.symm)).2
      ⟨g', by ext y; simp⟩
    refine ⟨g, hρ' ?_⟩
    show ρ' (θf g) = ρ' g'
    rw [← hθf, ← hg]; ext y; simp
  obtain ⟨h, hh⟩ := hinner θ ⟨hθinj, hθsurj⟩
  -- the equivariant isomorphism `f = ρ'(h⁻¹) ∘ f₀`
  have hcore : ∀ g x, f₀ (ρ g x) = ρ' (h * g * h⁻¹) (f₀ x) := by
    intro g x
    rw [← hh g]
    show f₀ (ρ g x) = ρ' (θf g) (f₀ x)
    rw [← hθf]; simp
  refine ⟨f₀.trans (ρ' h⁻¹), ⟨(htorsor f₀ hf₀ _).2 ⟨h⁻¹, rfl⟩, ?_⟩, ?_⟩
  · intro g x
    simp only [Equiv.trans_apply, hcore]
    rw [← Perm.mul_apply, ← map_mul, ← Perm.mul_apply (ρ' g), ← map_mul]
    congr 2; group
  · rintro f' ⟨hf', heq⟩
    obtain ⟨k, rfl⟩ := (htorsor f₀ hf₀ f').1 hf'
    -- equivariance of `f₀ · ρ'(k)` makes `k h` central
    have hc : ∀ g, (k * h) * g = g * (k * h) := by
      intro g
      have hperm : ρ' (k * (h * g * h⁻¹)) = ρ' (g * k) := by
        ext y
        obtain ⟨x, rfl⟩ := f₀.surjective y
        have e1 := heq g x
        simp only [Equiv.trans_apply, hcore] at e1
        rw [map_mul ρ' k, map_mul ρ' g, Perm.mul_apply, Perm.mul_apply]
        exact e1
      have e := hρ' hperm
      calc (k * h) * g = k * (h * g * h⁻¹) * h := by group
        _ = g * k * h := by rw [e]
        _ = g * (k * h) := by group
    have hk : k = h⁻¹ := eq_inv_of_mul_eq_one_left (hcentre _ hc)
    subst hk
    rfl

set_option maxRecDepth 100000 in
/-- `S₅` has trivial centre: an element commuting with the four adjacent transpositions is the
identity. -/
theorem s5_center_trivial : ∀ k : Perm (Fin 5), (∀ g, k * g = g * k) → k = 1 := by
  intro k hk
  have key : ∀ k : Perm (Fin 5), k * swap 0 1 = swap 0 1 * k → k * swap 1 2 = swap 1 2 * k →
      k * swap 2 3 = swap 2 3 * k → k * swap 3 4 = swap 3 4 * k → k = 1 := by decide
  exact key k (hk _) (hk _) (hk _) (hk _)

/-- `S₅` is not cyclic (it is not even commutative), so it fixes no point of a curve on which it
acts faithfully: point stabilisers of finite automorphism groups of curves are cyclic. -/
theorem s5_not_cyclic : ¬ IsCyclic (Perm (Fin 5)) := by
  have hne : swap (0 : Fin 5) 1 * swap 1 2 ≠ swap 1 2 * swap 0 1 := by decide
  intro h
  exact hne ((IsCyclic.commGroup (α := Perm (Fin 5))).mul_comm (swap 0 1) (swap 1 2))

/-- **Riemann–Hurwitz between genus-`4` curves.** `2·4 − 2 = d (2·4 − 2) + R` with `d ≥ 1` and
`R ≥ 0` forces `d = 1` and `R = 0`: every non-constant map is an isomorphism. -/
theorem riemann_hurwitz_degree_one (d R : ℕ) (hd : 1 ≤ d)
    (h : (2 * 4 - 2 : ℤ) = d * (2 * 4 - 2) + R) : d = 1 ∧ R = 0 := by
  omega

/-- The Euler characteristic `−6` of a closed orientable surface forces genus `4`. -/
theorem genus_of_euler (g : ℕ) (h : (2 - 2 * g : ℤ) = -6) : g = 4 := by omega

/-- **Terminality under the lifting hypothesis (item 2).** If the morphisms from each object `U`
to the Bring universe correspond bijectively to the equivariant isomorphisms of base curves,
and there is exactly one of those, then each hom-set has exactly one element. -/
theorem terminal_of_lift {Obj : Type*} (Hom : Obj → Type*) (Eqv : Obj → Type*)
    (lift : ∀ U, Hom U ≃ Eqv U) (huniq : ∀ U, Nonempty (Unique (Eqv U))) :
    ∀ U, Nonempty (Unique (Hom U)) := by
  intro U
  obtain ⟨u⟩ := huniq U
  exact ⟨(lift U).unique⟩

end Rigidity

/-- **`thm:descartes`.** (1) For `G = S₅` (trivial centre, proved; only inner automorphisms,
Hölder, a hypothesis), faithful actions on two curves whose images are their full automorphism
groups, and isomorphisms forming an `Aut`-torsor that conjugates one automorphism group onto
the other, there is exactly one equivariant isomorphism; Euler characteristic `−6` forces genus
`4`, a non-constant map between genus-`4` curves is an isomorphism, and `S₅` is not cyclic so an
equivariant map is non-constant. (2) Under the lifting hypothesis each hom-set into the Bring
universe has exactly one element. -/
theorem descartes_rigidity {X Y : Type*} (ρ : Perm (Fin 5) →* Perm X)
    (ρ' : Perm (Fin 5) →* Perm Y) (hρ : Function.Injective ρ) (hρ' : Function.Injective ρ')
    (hinner : ∀ θ : Perm (Fin 5) →* Perm (Fin 5), Function.Bijective θ →
      ∃ h, ∀ g, θ g = h * g * h⁻¹)
    (Iso : Set (X ≃ Y)) (f₀ : X ≃ Y) (hf₀ : f₀ ∈ Iso)
    (htorsor : ∀ f ∈ Iso, ∀ f' : X ≃ Y, f' ∈ Iso ↔ ∃ k, f' = f.trans (ρ' k))
    (hconj : ∀ f ∈ Iso, ∀ a : Perm X, (∃ g, a = ρ g) ↔
      ∃ g', (f.symm.trans a).trans f = ρ' g') :
    (∃! f : X ≃ Y, f ∈ Iso ∧ IsEquivariant ρ ρ' f) ∧
    (∀ g : ℕ, (2 - 2 * g : ℤ) = -6 → g = 4) ∧
    (∀ d R : ℕ, 1 ≤ d → (2 * 4 - 2 : ℤ) = d * (2 * 4 - 2) + R → d = 1 ∧ R = 0) ∧
    ¬ IsCyclic (Perm (Fin 5)) ∧
    (∀ {Obj : Type} (Hom Eqv : Obj → Type), (∀ U, Hom U ≃ Eqv U) →
      (∀ U, Nonempty (Unique (Eqv U))) → ∀ U, Nonempty (Unique (Hom U))) :=
  ⟨equivariant_iso_exists_unique ρ ρ' hρ hρ' s5_center_trivial hinner Iso f₀ hf₀ htorsor hconj,
    genus_of_euler, riemann_hurwitz_degree_one, s5_not_cyclic,
    fun Hom Eqv lift huniq => terminal_of_lift Hom Eqv lift huniq⟩


end QOU.BringsSurface.DescartesRigidity
