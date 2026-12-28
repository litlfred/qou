import QOU.InformationTheory.BlockRigidity
import QOU.Core.HeckeGoldmanIwahori
import Mathlib.LinearAlgebra.Span.Basic

/-!
# Block rigidity and the Goldman–Iwahori involution: every item

`prop:block-rigidity`. The three items for a central idempotent of any algebra over a commutative ring, and
the paragraph on the Hecke algebra: an automorphism that fixes the block units fixes the centre, and the
Goldman–Iwahori involution `θ(σ_i) = -σ_i⁻¹` exchanges the two one-dimensional characters and their block
units.
-/

set_option autoImplicit false

namespace QOU.GoldmanIwahori

open QOU.Information

universe u v

section Sign

variable {R : Type u} [CommRing R] {m : ℕ} {q q' : R}

/-- The sign character `ε₋(σ_i) = -q⁻¹`, as the trivial character after `θ`. -/
def signCharacter (hq : q * q' = 1) : Hecke R m q q' →ₐ[R] R := (trivialChar hq).comp (theta (m := m)).toAlgHom

theorem signCharacter_gen (hq : q * q' = 1) (i : Fin m) :
    signCharacter hq (gen (q := q) (q' := q') i) = -q' := trivialChar_theta_gen hq i

/-- **`θ` exchanges the two characters and their units.** Let `ε₊(σ_i) = q` and `ε₋(σ_i) = -q⁻¹`. Then
`ε₊ ∘ θ = ε₋` and `ε₋ ∘ θ = ε₊`. If `e` is the unit of the block of `ε₊`, that is `x e = ε₊(x) e` for all `x`
and `ε₊(e) = 1`, then `θ(e)` is the unit of the block of `ε₋`. With at least one generator and
`q + q⁻¹ ≠ 0` it is different from `e`, and `θ` is not inner. -/
theorem theta_exchanges (hq : q * q' = 1) :
    (∀ i : Fin m, gen (q := q) (q' := q') i * (-(theta (gen i))) = 1) ∧
    (∀ i : Fin m, trivialChar hq (gen (q := q) (q' := q') i) = q ∧
      signCharacter hq (gen (q := q) (q' := q') i) = -q') ∧
    (∀ x : Hecke R m q q', trivialChar hq (theta x) = signCharacter hq x ∧
      signCharacter hq (theta x) = trivialChar hq x) ∧
    (∀ e : Hecke R m q q', (∀ x, x * e = trivialChar hq x • e) → trivialChar hq e = 1 →
      (∀ x, x * theta e = signCharacter hq x • theta e) ∧ signCharacter hq (theta e) = 1 ∧
        (0 < m → q + q' ≠ 0 → theta e ≠ e)) ∧
    (0 < m → q + q' ≠ 0 → ¬ ∃ u : (Hecke R m q q')ˣ, ∀ x : Hecke R m q q',
      theta x = (u : Hecke R m q q') * x * ↑u⁻¹) := by
  have h2 : ∀ x : Hecke R m q q', signCharacter hq (theta x) = trivialChar hq x := fun x => by
    show trivialChar hq (theta (theta x)) = _
    rw [theta_theta]
  refine ⟨gen_mul_neg_theta, fun i => ⟨trivialChar_gen hq i, signCharacter_gen hq i⟩,
    fun x => ⟨rfl, h2 x⟩, fun e he h1 => ⟨fun x => ?_, (h2 e).trans h1, fun hm h0 h => h0 ?_⟩,
    theta_not_inner hq⟩
  · have h := congrArg theta (he (theta x))
    rw [map_mul, theta_theta, map_smul] at h
    exact h
  · have h3 : signCharacter hq e = 1 := by rw [← h]; exact (h2 e).trans h1
    have h4 := congrArg (signCharacter hq) (he (gen ⟨0, hm⟩))
    rw [map_mul, map_smul, h3, signCharacter_gen, trivialChar_gen, smul_eq_mul] at h4
    linear_combination -h4

end Sign

/-- **`prop:block-rigidity`, every item.** (1) A derivation vanishes on a central idempotent `z` and maps the
block `zA` to itself; an automorphism sends central idempotents to central idempotents; an inner
automorphism fixes the centre, so an automorphism that moves a central element is not inner. (2) If the
centre is spanned by elements `e_l`, an automorphism that fixes every `e_l` fixes the centre. (3) The
Goldman–Iwahori involution of the Hecke algebra exchanges the two one-dimensional characters and the
units of their blocks (`theta_exchanges`). -/
theorem block_rigidity_every_item :
    (∀ {R : Type u} {A : Type v} [CommRing R] [Ring A] [Algebra R A],
      (∀ {z : A}, IsCentralIdempotent z →
        (∀ D : A →ₗ[R] A, IsDerivation D → D z = 0 ∧ ∀ a : A, D (z * a) = z * D a) ∧
        ∀ φ : A ≃ₐ[R] A, IsCentralIdempotent (φ z)) ∧
      (∀ {c : A}, (∀ a, c * a = a * c) → (∀ u : Aˣ, (u : A) * c * ((u⁻¹ : Aˣ) : A) = c) ∧
        ∀ φ : A ≃ₐ[R] A, φ c ≠ c → ¬ ∃ u : Aˣ, ∀ x : A, φ x = (u : A) * x * ((u⁻¹ : Aˣ) : A)) ∧
      ∀ {ι : Type} (e : ι → A), (∀ c : A, (∀ a, c * a = a * c) → c ∈ Submodule.span R (Set.range e)) →
        ∀ φ : A ≃ₐ[R] A, (∀ l, φ (e l) = e l) → ∀ c : A, (∀ a, c * a = a * c) → φ c = c) ∧
    ∀ {R : Type u} [CommRing R] {m : ℕ} {q q' : R} (hq : q * q' = 1),
      type_of% (theta_exchanges (m := m) hq) := by
  refine ⟨fun {R A} _ _ _ => ⟨fun hz => ⟨fun D hD => (block_rigidity hz).1 D hD,
    fun φ => (block_rigidity (R := R) hz).2.1 φ⟩, fun {c} hc => ?_, fun e he φ hφ c hc => ?_⟩,
    fun hq => theta_exchanges hq⟩
  · have h : ∀ u : Aˣ, (u : A) * c * ((u⁻¹ : Aˣ) : A) = c := fun u => by
      rw [← hc, mul_assoc, Units.mul_inv, mul_one]
    exact ⟨h, fun φ hφ ⟨u, hu⟩ => hφ ((hu c).trans (h u))⟩
  · refine Submodule.span_induction (p := fun x _ => φ x = x) ?_ (map_zero φ) ?_ ?_ (he c hc)
    · rintro _ ⟨l, rfl⟩; exact hφ l
    · intro x y _ _ hx hy; rw [map_add, hx, hy]
    · intro r x _ hx; rw [map_smul, hx]

end QOU.GoldmanIwahori
