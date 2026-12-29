import Mathlib.Algebra.Ring.Prod
import Mathlib.Algebra.Ring.Idempotent
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Chirality one component at a time, and the gluing rule when components merge

A chirality choice over a commutative ring `T` is a root `u ∈ T` of `X² + δX + 1`. Its partner
root is `u' = −u − δ`, and `h = u − u' = 2u + δ`.

* `root_prod_iff`: over a product `A₁ × A₂` a root is exactly a pair of roots, one per factor.
  So when the vacuum ring splits by orthogonal idempotents, chirality is chosen per component,
  independently.
* `root_eq_or_partner`: over a domain (a connected component with no zero divisors) the only
  roots are `u` and `u'`. A choice there is one sign.
* `ringHom_prod_kills_factor`: a ring map from `A₁ × A₂` to a domain kills one factor. So two
  components cannot merge forward through a ring map; at a later, connected stage the maps run
  from the merged ring `B` back to the components, `g₁ : B → A₁`, `g₂ : B → A₂`.
* `mixed_chirality_obstruction`: (the gluing rule) if a root `v` of `B` restricts to
  `u` on one component and to the partner `u'` on the other, then `h` vanishes on one of the two
  components. Away from the ramified locus `h = 0`, the two components must carry matching
  choices: the relative sign is fixed by `B`.
* `mixed_chirality_obstruction_delta_sq`: so `δ² = 4` on that component.

No `sorry`; no division.
-/

set_option autoImplicit false

namespace QOU.Core.ComponentChirality

/-- `u` is a chirality root: `u² + δu + 1 = 0`. -/
def IsRoot {T : Type*} [CommRing T] (δ u : T) : Prop := u ^ 2 + δ * u + 1 = 0

theorem root_prod_iff {A₁ A₂ : Type*} [CommRing A₁] [CommRing A₂] (δ u : A₁ × A₂) :
    IsRoot δ u ↔ IsRoot δ.1 u.1 ∧ IsRoot δ.2 u.2 := by
  unfold IsRoot
  constructor
  · intro h
    exact ⟨by simpa using congrArg Prod.fst h, by simpa using congrArg Prod.snd h⟩
  · rintro ⟨h1, h2⟩
    ext <;> simpa

theorem partner_isRoot {T : Type*} [CommRing T] {δ u : T} (h : IsRoot δ u) :
    IsRoot δ (-u - δ) := by
  unfold IsRoot at *; linear_combination h

theorem root_eq_or_partner {B : Type*} [CommRing B] [IsDomain B] {δ u v : B}
    (hu : IsRoot δ u) (hv : IsRoot δ v) : v = u ∨ v = -u - δ := by
  unfold IsRoot at *
  have : (v - u) * (v - (-u - δ)) = 0 := by linear_combination hv - hu
  rcases mul_eq_zero.mp this with h | h
  · exact Or.inl (sub_eq_zero.mp h)
  · exact Or.inr (sub_eq_zero.mp h)

theorem ringHom_prod_kills_factor {A₁ A₂ B : Type*} [CommRing A₁] [CommRing A₂] [CommRing B]
    [IsDomain B] (f : A₁ × A₂ →+* B) : f (1, 0) = 0 ∨ f (0, 1) = 0 := by
  have : f (1, 0) * f (0, 1) = 0 := by rw [← map_mul, Prod.mk_mul_mk, mul_zero, zero_mul]; exact (Prod.mk_zero_zero (M := A₁) (N := A₂)) ▸ f.map_zero
  exact mul_eq_zero.mp this

/-- **Gluing rule.** Mixed chirality across two components that become one connected (domain)
stage `B` forces `h = 2u + δ` to vanish on one of the components. -/
theorem mixed_chirality_obstruction {A₁ A₂ B : Type*} [CommRing A₁] [CommRing A₂] [CommRing B]
    [IsDomain B] (g₁ : B →+* A₁) (g₂ : B →+* A₂) {δ u v : B} (hu : IsRoot δ u) (hv : IsRoot δ v)
    (h₁ : g₁ v = g₁ u) (h₂ : g₂ v = g₂ (-u - δ)) :
    g₁ (2 * u + δ) = 0 ∨ g₂ (2 * u + δ) = 0 := by
  rcases root_eq_or_partner hu hv with rfl | rfl
  · right
    have : g₂ (v - (-v - δ)) = 0 := by rw [map_sub, h₂, sub_self]
    rw [← this]; congr 1; ring
  · left
    have : g₁ (u - (-u - δ)) = 0 := by rw [map_sub, ← h₁, sub_self]
    rw [← this]; congr 1; ring

/-- **The gluing obstruction lands on a branch point.** Under the hypotheses of
`mixed_chirality_obstruction`, `δ² = 4` on one of the two components: since
`(2u + δ)² = δ² − 4` for a root `u`, the vanishing of `h = 2u + δ` there forces it. -/
theorem mixed_chirality_obstruction_delta_sq {A₁ A₂ B : Type*} [CommRing A₁] [CommRing A₂]
    [CommRing B] [IsDomain B] (g₁ : B →+* A₁) (g₂ : B →+* A₂) {δ u v : B} (hu : IsRoot δ u)
    (hv : IsRoot δ v) (h₁ : g₁ v = g₁ u) (h₂ : g₂ v = g₂ (-u - δ)) :
    g₁ δ ^ 2 = 4 ∨ g₂ δ ^ 2 = 4 := by
  have key : (2 * u + δ) ^ 2 = δ ^ 2 - 4 := by
    unfold IsRoot at hu; linear_combination 4 * hu
  rcases mixed_chirality_obstruction g₁ g₂ hu hv h₁ h₂ with h | h
  · left
    have := congrArg g₁ key
    rw [map_pow, h, map_sub, map_pow, map_ofNat] at this
    linear_combination -this
  · right
    have := congrArg g₂ key
    rw [map_pow, h, map_sub, map_pow, map_ofNat] at this
    linear_combination -this

/-- **Chirality per component, and the gluing obstruction.**
1. A pair is a root of `δ` in `A₁ × A₂` exactly when each entry is a root of the entry of `δ`.
2. If `u` is a root, `-u - δ` is a root and is inverse to `u`; over a domain there is no third.
3. A ring map from `A₁ × A₂` to a domain kills one factor.
4. If two roots `u`, `v` over a domain agree on the first component and are partners on the second,
   then `2u + δ = u - u⁻¹` restricts to `0` on one component, and `δ² = 4` there. -/
theorem component_chirality_gluing {A₁ A₂ : Type*} [CommRing A₁] [CommRing A₂] :
    (∀ δ u : A₁ × A₂, IsRoot δ u ↔ IsRoot δ.1 u.1 ∧ IsRoot δ.2 u.2) ∧
    ((∀ {T : Type*} [CommRing T] {δ u : T}, IsRoot δ u → IsRoot δ (-u - δ) ∧ u * (-u - δ) = 1) ∧
      ∀ {B : Type*} [CommRing B] [IsDomain B] {δ u v : B}, IsRoot δ u →
        (IsRoot δ v ↔ v = u ∨ v = -u - δ)) ∧
    (∀ {D : Type*} [CommRing D] [IsDomain D] (f : A₁ × A₂ →+* D), f (1, 0) = 0 ∨ f (0, 1) = 0) ∧
    ∀ {B : Type*} [CommRing B] [IsDomain B] (g₁ : B →+* A₁) (g₂ : B →+* A₂) {δ u v : B},
      IsRoot δ u → IsRoot δ v → g₁ v = g₁ u → g₂ v = g₂ (-u - δ) →
        2 * u + δ = u - (-u - δ) ∧
        (g₁ (2 * u + δ) = 0 ∧ g₁ δ ^ 2 = 4 ∨ g₂ (2 * u + δ) = 0 ∧ g₂ δ ^ 2 = 4) := by
  refine ⟨root_prod_iff, ⟨fun {T _ δ u} h => ⟨partner_isRoot h, ?_⟩, fun {B _ _ δ u v} hu =>
    ⟨root_eq_or_partner hu, ?_⟩⟩, fun f => ringHom_prod_kills_factor f, ?_⟩
  · unfold IsRoot at h
    linear_combination -h
  · rintro (rfl | rfl)
    · exact hu
    · exact partner_isRoot hu
  · intro B _ _ g₁ g₂ δ u v hu hv h₁ h₂
    have key : δ ^ 2 = (2 * u + δ) ^ 2 + 4 := by
      unfold IsRoot at hu
      linear_combination -4 * hu
    refine ⟨by ring, (mixed_chirality_obstruction g₁ g₂ hu hv h₁ h₂).imp (fun h => ⟨h, ?_⟩)
      fun h => ⟨h, ?_⟩⟩
    · rw [← map_pow, key, map_add, map_pow, h, map_ofNat]; ring
    · rw [← map_pow, key, map_add, map_pow, h, map_ofNat]; ring

end QOU.Core.ComponentChirality
