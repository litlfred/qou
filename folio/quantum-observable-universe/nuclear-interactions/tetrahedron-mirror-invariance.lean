import QOU.Nuclear.TetrahedronMirrorInvariance

/-!
Sibling Lean file for [`prop:tetrahedron-mirror-invariance`](tetrahedron-mirror-invariance.md).

`tetrahedron_mirror_invariance` states all three items of the proposition in one theorem, from the
library lemmas of [`QOU.Nuclear.TetrahedronMirrorInvariance`](../lean/QOU/Nuclear/TetrahedronMirrorInvariance.lean):

1. `[n]_{q⁻¹} = [n]_q` and `[n]_{q⁻¹}! = [n]_q!` (`qint_inv`, `qfact_inv`);
2. the squared triangle coefficients, the q-Racah sum and the squared `6j` symbol are unchanged
   by `q ↦ q⁻¹`, for every choice of integer arguments (`triSq_inv`, `racahSum_inv`, `sixjSq_inv`);
3. the framing twist ratio is `q⁴`, the mirror inverts it (`twistRatio_eq`, `twistRatio_mirror`),
   and over a strict ordered ring with `q > 1` it differs from its mirror (`twistRatio_ne_mirror`).

Base ring: any commutative ring with `q` a unit (the statement's field is a special case); the
order enters only the last conjunct.

-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/tetrahedron-mirror-invariance.md
-/

set_option autoImplicit false

namespace QOU.Nuclear.TetrahedronMirrorInvarianceBlock

open QOU.Nuclear.TetrahedronMirrorInvariance

/-- **`prop:tetrahedron-mirror-invariance`, all three items.** -/
theorem tetrahedron_mirror_invariance {K : Type*} [CommRing K] (q : Kˣ)
    {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F] (p : Fˣ) (hp : 1 < (p : F)) :
    (∀ n : ℕ, qint q⁻¹ n = qint q n ∧ qfact q⁻¹ n = qfact q n) ∧
    ((∀ x y z t : ℕ, triSq q⁻¹ x y z t = triSq q x y z t) ∧
      (∀ (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) (lo hi : ℕ),
        racahSum q⁻¹ a b lo hi = racahSum q a b lo hi) ∧
      (∀ (t : Fin 4 → ℕ × ℕ × ℕ × ℕ) (a : Fin 4 → ℕ) (b : Fin 3 → ℕ) (lo hi : ℕ),
        sixjSq q⁻¹ t a b lo hi = sixjSq q t a b lo hi)) ∧
    (twistRatio q = (q : K) ^ 4 ∧ twistRatio q⁻¹ = Ring.inverse (twistRatio q) ∧
      twistRatio p⁻¹ ≠ twistRatio p) :=
  ⟨fun n => ⟨qint_inv q n, qfact_inv q n⟩,
    ⟨triSq_inv q, racahSum_inv q, sixjSq_inv q⟩,
    ⟨twistRatio_eq q, twistRatio_mirror q, twistRatio_ne_mirror p hp⟩⟩

end QOU.Nuclear.TetrahedronMirrorInvarianceBlock
