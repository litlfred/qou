import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic

/-!
# Frobenius self-pairing with the antipode

For a self-dual Frobenius algebra `(A, τ)` with antipode
`star : A → A` (the anti-involution `σ_i ↦ σ_i⁻¹`, reverse word
order), the normalised Frobenius self-pairing of a braid word `β ∈ A` is

```
τ(β · star β) / τ(1 · 1).
```

On braid words the antipode is the group inverse, so this is `1` for every
braid (`QOU.BraidKnot.ChiralitySelfPairing.selfPairing_inverse`). It is not
the chirality factor, which is the ribbon-framed writhe factor
`QOU.BraidKnot.ChiralityWritheRibbon.chiralityFactor`.

-- Ref: [leitner2026] rem:antipode-self-pairing-is-one
-- Ref: [jones1987] V.F.R. Jones, "Hecke algebra representations of braid groups and link polynomials," Ann. of Math. 126 (1987)
-/

namespace QOU.BraidKnot

variable {A : Type*} {R : Type*} [Ring A] [DivisionRing R]

/-- The normalised **Frobenius self-pairing** of `β ∈ A` with
respect to a trace `τ : A → R` and an antipode `star : A → A`:
`τ(β · star β) / τ(1 · 1)`. -/
noncomputable def antipodeSelfPairing
    (τ : A → R) (star : A → A) (β : A) : R :=
  τ (β * star β) / τ ((1 : A) * (1 : A))

/-- The self-pairing of the identity braid is `1` whenever the
self-pairing of `1` is non-degenerate (`star 1 = 1` and
`τ (1 * 1) ≠ 0`). -/
theorem antipodeSelfPairing_one
    (τ : A → R) (star : A → A)
    (hstar : star (1 : A) = 1) (hτ : τ ((1 : A) * (1 : A)) ≠ 0) :
    antipodeSelfPairing τ star (1 : A) = 1 := by
  unfold antipodeSelfPairing
  rw [hstar]
  exact div_self hτ

end QOU.BraidKnot
