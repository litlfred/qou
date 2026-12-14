import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Group.Action.Basic
import Mathlib.Algebra.Module.NatInt
import Mathlib.Algebra.Group.Int.Units
import Mathlib.Data.Fintype.Card

/-!
# Twisted norms kill character-equivariant maps (E4, issue #14215)

Let a finite group `G` act additively on `M`, let `χ : G →* ℤˣ` be a sign character, and
let `A` be an additive group with no `|G|`-torsion. If the twisted norm
`N_χ x = ∑_g χ(g) • (g • x)` vanishes on `M`, then every `χ`-equivariant additive map
`f : M →+ A` (meaning `f (g • x) = χ(g) • f x`) is zero.

Proof: `f (N_χ x) = ∑_g χ(g) χ(g) • f x = |G| • f x`, and the left side is `f 0 = 0`.

## Use in the corpus

Bring's curve `X` carries an `S₅`-action on `H₁(X; ℤ)`, which is rationally `2·(2,1³)`
(`BringH1Standard.lean`). Neither the trivial nor the sign character occurs in it, so both
twisted norms vanish (checked exactly on the cellular `{5,4}` map,
`computations/probes/bring_theta_vertex_e4/`). Hence every `S₅`-invariant or
sign-equivariant homomorphism from `H₁(X; ℤ)` to a torsion-free group (for example the
abelianization `ℤ` of a braid group, on which any automorphism acts by `±1`) is zero.
The norm-vanishing on Bring is a cited computation, not proved here; this file proves only
the general implication, over an arbitrary target group.

No empirical input.
-/

namespace QOU.MathlibExt.TwistedNorm

open scoped BigOperators

variable {G M A : Type*} [Group G] [Fintype G] [AddCommGroup M] [DistribMulAction G M]
  [AddCommGroup A]

/-- The square of a unit of `ℤ` is `1`, read as an integer. -/
theorem int_unit_val_mul_self (u : ℤˣ) : (u : ℤ) * (u : ℤ) = 1 :=
  Int.isUnit_mul_self u.isUnit

/-- **Twisted-norm vanishing.** A `χ`-equivariant additive map into a group with no
`|G|`-torsion vanishes when the `χ`-twisted norm kills `M`. -/
theorem twisted_equivariant_eq_zero (χ : G →* ℤˣ) (f : M →+ A)
    (hf : ∀ (g : G) (x : M), f (g • x) = (χ g : ℤ) • f x)
    (hN : ∀ x : M, ∑ g : G, (χ g : ℤ) • (g • x) = 0)
    (htor : ∀ a : A, Fintype.card G • a = 0 → a = 0) (x : M) : f x = 0 := by
  apply htor
  have h1 : f (∑ g : G, (χ g : ℤ) • (g • x)) = 0 := by rw [hN x, map_zero]
  rw [map_sum] at h1
  have h2 : ∀ g : G, f ((χ g : ℤ) • (g • x)) = f x := by
    intro g
    rw [map_zsmul, hf, smul_smul, int_unit_val_mul_self, one_smul]
  simp only [h2, Finset.sum_const, Finset.card_univ] at h1
  exact h1

/-- The untwisted case: an invariant additive map into a group with no `|G|`-torsion
vanishes when the norm `∑_g g • x` kills `M`. -/
theorem invariant_eq_zero (f : M →+ A) (hf : ∀ (g : G) (x : M), f (g • x) = f x)
    (hN : ∀ x : M, ∑ g : G, g • x = 0)
    (htor : ∀ a : A, Fintype.card G • a = 0 → a = 0) (x : M) : f x = 0 :=
  twisted_equivariant_eq_zero (1 : G →* ℤˣ) f (by simpa using hf) (by simpa using hN) htor x

end QOU.MathlibExt.TwistedNorm
