/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Tactic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.GroupTheory.Perm.Fin

/-!
# The weakest single premise for conductor 7: the flavour twist has odd projective order

Audit of every route to conductor 7 and to `W`: `docs/audits/2026-12-26-conductor-seven-routes.md`.
Follow-on to `QOU.EightfoldWay.FlavourLevelSelection` (#15641), which proves: an irreducible
3-dimensional `B₃` representation with finite projective image `G`, not projectively self-dual
(complex), and **primitive**, has `G = PSL(2,7)` and twist conductor `N = 7`; primitivity is
needed (the monomial witness there is complex with `N = 14`).

Here primitivity is replaced by a statement about one number. In the imprimitive case `G`
permutes three lines transitively through `π : G → S₃` with image `ℤ/3` or `S₃`:
* `cyclic_type_cube_scalar`: if `σ₁` acts by a monomial map with a 3-cycle (image `ℤ/3`), then
  `σ₁³` is the scalar `d₁d₂d₃`, so `N ∣ 3`: spherical, hence real (`FlavourLevelSelection` step 2);
* `transposition_type_even`: if `π(σ₁)` is a transposition (image `S₃`, the strand permutation),
  then `σ₁^N` scalar forces `2 ∣ N`.
So a complex imprimitive representation has even `N`, and **odd `N` forces primitivity**, hence
`N = 7` (`odd_conductor_forces_seven`). Conversely the primitive complex case has `N = 7`, odd.
Under the standing hypotheses (irreducible, finite image, complex), "N is odd" is equivalent to
primitivity, and it is the weakest arithmetic condition on `N` that works: every even `N`
realised by an imprimitive complex representation (for example `N = 14`, the witness of #15641)
satisfies all the other hypotheses.

`FlavourOddConductorPremise` is that premise as a class. It has **no instance**: nothing on main
derives the oddness of the flavour twist. Adopting it is an owner choice.

Tier: proved (the two imprimitive lemmas, the arithmetic). Cited, as fields of
`FlavourTwistDichotomy`: Blichfeldt's list and the `(2,3)`-generation step of
`FlavourLevelSelection` (primitive ⇒ projective orders in `{1,2,3,4,5,7}`), the spherical bound
there (complex ⇒ `6 ≤ N`), and the imprimitive structure (`G/K = ℤ/3` or `S₃`, `K` diagonal).
No measured input.
-/

namespace QOU.EightfoldWay.FlavourOddConductorPremise

/-- A vector of the 3-dimensional generation space, in the basis of the three permuted lines. -/
@[ext] structure V3 (R : Type*) where
  x : R
  y : R
  z : R

variable {R : Type*} [CommRing R]

/-- A monomial map `D ∘ C` with the 3-cycle `C : e₁ ↦ e₂ ↦ e₃ ↦ e₁` and diagonal `D`. -/
def cycMono (d₁ d₂ d₃ : R) (v : V3 R) : V3 R := ⟨d₁ * v.z, d₂ * v.x, d₃ * v.y⟩

/-- **Cyclic type.** The cube of a monomial map with a 3-cycle is the scalar `d₁d₂d₃`; so the
projective order of `σ₁` divides 3. -/
theorem cyclic_type_cube_scalar (d₁ d₂ d₃ : R) (v : V3 R) :
    cycMono d₁ d₂ d₃ (cycMono d₁ d₂ d₃ (cycMono d₁ d₂ d₃ v)) =
      ⟨d₁ * d₂ * d₃ * v.x, d₁ * d₂ * d₃ * v.y, d₁ * d₂ * d₃ * v.z⟩ := by
  ext <;> simp only [cycMono] <;> ring

/-- **Transposition type.** If the line permutation `π : G →* Perm (Fin 3)` sends `σ` to a
transposition and kills `σ ^ N` (a scalar fixes every line), then `N` is even. -/
theorem transposition_type_even {G : Type*} [Group G] (π : G →* Equiv.Perm (Fin 3)) (σ : G)
    (i j : Fin 3) (hij : i ≠ j) (hσ : π σ = Equiv.swap i j) (N : ℕ) (hN : π (σ ^ N) = 1) :
    2 ∣ N := by
  rw [map_pow, hσ] at hN
  rcases Nat.even_or_odd N with ⟨k, rfl⟩ | ⟨k, rfl⟩
  · exact ⟨k, by ring⟩
  · exfalso
    have hsq : Equiv.swap i j ^ 2 = 1 := by
      rw [pow_two, Equiv.swap_mul_self]
    have : Equiv.swap i j ^ (2 * k + 1) = Equiv.swap i j := by
      rw [pow_succ, pow_mul, hsq, one_pow, one_mul]
    rw [this] at hN
    have := congrArg (fun f => f i) hN
    simp [Equiv.swap_apply_left] at this
    exact hij this.symm

/-- What `FlavourLevelSelection` and the imprimitive analysis give for the conductor `N` of an
irreducible, finite, complex 3-dimensional `B₃` representation (fields are cited or proved
elsewhere): it is not spherical, and it is primitive (orders of `A₅ ∪ PSL(2,7)`), or imprimitive
of cyclic type (`N ∣ 3`), or imprimitive of transposition type (`2 ∣ N`). -/
structure FlavourTwistDichotomy (N : ℕ) : Prop where
  not_spherical : 6 ≤ N
  cases : N ∈ ({1, 2, 3, 4, 5, 7} : Finset ℕ) ∨ N ∣ 3 ∨ 2 ∣ N

/-- **Odd conductor forces 7.** -/
theorem odd_conductor_forces_seven (N : ℕ) (h : FlavourTwistDichotomy N) (hodd : Odd N) :
    N = 7 := by
  obtain ⟨h6, hc⟩ := h
  rcases hc with hp | h3 | h2
  · simp only [Finset.mem_insert, Finset.mem_singleton] at hp
    omega
  · have := Nat.le_of_dvd (by norm_num) h3; omega
  · obtain ⟨k, hk⟩ := hodd; omega

/-- The converse: `N = 7` is odd, so on the dichotomy "odd" and "conductor 7" coincide. -/
theorem seven_odd : Odd (7 : ℕ) := ⟨3, rfl⟩

/-- Oddness cannot be weakened to "not divisible by 3" or "N ≥ 6": the transposition type
allows every even `N ≥ 6` on the dichotomy (e.g. `N = 14`, the monomial witness of #15641). -/
theorem even_fourteen_on_dichotomy : FlavourTwistDichotomy 14 ∧ ¬ (3 ∣ 14) ∧ ¬ Odd (14 : ℕ) := by
  refine ⟨⟨by norm_num, Or.inr (Or.inr ⟨7, rfl⟩)⟩, by norm_num, ?_⟩
  rintro ⟨k, hk⟩; omega

/-- **The premise, as a class with no instance.** The flavour twist conductor is odd. -/
class FlavourOddConductorPremise (N : ℕ) : Prop where
  odd : Odd N

/-- Under the premise, the dichotomy gives conductor 7. -/
theorem conductor_seven_of_premise (N : ℕ) [FlavourOddConductorPremise N]
    (h : FlavourTwistDichotomy N) : N = 7 :=
  odd_conductor_forces_seven N h FlavourOddConductorPremise.odd

end QOU.EightfoldWay.FlavourOddConductorPremise
