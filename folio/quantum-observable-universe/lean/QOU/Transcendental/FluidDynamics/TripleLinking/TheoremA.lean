import QOU.Transcendental.FluidDynamics.TripleLinking.LinkInvariants

/-!
# STATEMENT ONLY, NOT PROVED: Pontryagin's `ν` of the characteristic map is twice Milnor's `μ`

DeTurck, Gluck, Komendarczyk, Melvin, Shonkwiler and Vela-Vick, Theorem A, second statement, in the form of
Remark 1 of the source: `2 (μ(L) - μ(L')) ≡ ν(g_L, g_L')` modulo `2 gcd (p, q, r)` for two three-component
links `L`, `L'` in `S³` with the same pairwise linking numbers `p`, `q`, `r`. The first statement is proved in
`QOU.TripleLinking.degrees_charMap`. The source only sketches its two proofs.

**Milnor's `μ`** (`IsMilnor`). Let `d = gcd (p, q, r)`. A map `φ` from the homotopy classes of loops in the complement
of `X ∪ Y`, based at the point `Z(0)`, to the truncated Magnus series `1 + aX + bY + zXY` over `ℤ/d`, multiplicative for
the composition of loops, such that `a` and `b` are the linking numbers with `X` and `Y`. Then `φ[Z] = 1 + μ XY`.

**Pontryagin's `ν`** (`IsPontryagin`). The source defines `ν(g, g')` by a difference cocycle with values in `π₃(S²) = ℤ`.
Here `SU(2) = S³` acts on `S²` by rotations: `ν(g, g') = n` if `g` is homotopic to `(s, t, u) ↦ w v w̄`, `v = g'(s, t, u)`,
for a map `w : T³ → S³` of degree `-n`. The two definitions agree: up to homotopy `w` is constant on the 2-skeleton, and on
the 3-cell the action changes the map by `-deg w` times the class of the Hopf map. The sign is the one for which the Hopf
integral `∫ α ∧ dα`, `dα = g^*(area)`, of `w ↦ w i w̄` is `-deg w`, where `S³` has the orientation of the basis `1, i, j, k`.

-- Ref: [dgkmsv2009] Theorem A and Remark 1
-- Ref: [milnor1954] J. Milnor, *Link groups*
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open BraidKnotOctonion.MilnorTriple

namespace QOU.TripleLinking

/-- **DeTurck, Gluck, Komendarczyk, Melvin, Shonkwiler, Vela-Vick, Theorem A, second statement.** For two links with the same
linking numbers `p`, `q`, `r`: Milnor's numbers `μ`, `μ'` exist and are unique in `ℤ/d`, `d = gcd (p, q, r)`, and the numbers `n`
with `ν(g_L, g_L') = n` are exactly those congruent to `2 (μ - μ')` modulo `2 d`.

Cited result: deturck-melvin-gluck-komendarczyk-shonkwiler-2008-triple-lin#theorem:A -/
def PontryaginEqTwoMilnor : Prop :=
  ∀ (L L' : Link3) (p q r : ℤ), L.HasLinking p q r → L'.HasLinking p q r →
    let d := Int.gcd p (Int.gcd q r)
    (∃! m : ZMod d, L.IsMilnor d m) ∧
      ∀ k k' n : ℤ, L.IsMilnor d k → L'.IsMilnor d k' →
        (IsPontryagin L.char L'.char n ↔ n ≡ 2 * (k - k') [ZMOD 2 * d])

end QOU.TripleLinking
