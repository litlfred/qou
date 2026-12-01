import MathlibExt.PairwiseCumulantVanishing
import QOU.MassTheory.InteractionFactorAlgebraicCore
import Mathlib.Algebra.Order.Ring.Int

/-!
# The interaction amplitude cannot factorise over pairs

`QOU.Mass.InteractionFactorAlgebraicCore` formulates the self/mutual partition
over any strictly ordered commutative ring `K` and value ring `R` equipped with a
positive multiplicative-to-additive free-energy homomorphism
`L : PosMulAddHom K R`: if the assembly amplitude is `(∏ Tᵢ)·I` — constituent
self-traces times an **interaction factor** `I` — then the mass-deficit binding
is `L.bindingFreeEnergy I = - L(I)`.

If each *pair* carries its own positive interaction factor `I i j` and a
cluster's interaction factor is the product over the pairs inside it,

    I(S) = ∏_{i<j ∈ S} I_ij ,

then applying `L.bindingFreeEnergy` turns the product over pairs into a sum over
bonds, which is pairwise-additive in the sense of
`PairwiseCumulantVanishing.IsPairwise`. Consequently every such assembly has
identically vanishing 3-body and 4-body connected cumulants (`b₃ = 0`, `b₄ = 0`),
independent of the specific choice of `L`.

Ground rings (§7c): generic `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`
for positive interaction amplitudes and `[CommRing R]` for additive binding
energies — purely algebraic, no `ℝ` or transcendental functions.

-- Ref: [leitner2026] mass-theory; beans `qou-w6vh`, `qou-brng`, `qou-bhzt`, `qou-dk7p`.
-/

set_option autoImplicit false

namespace QOU.Mass.InteractionFactorNotPairwise

open QOU.Mass.PairwiseCumulantVanishing
open QOU.Mass.InteractionFactorAlgebraicCore

/-- An interaction factor assigned **per pair** in a strictly ordered commutative
ring `K`, with every factor strictly positive so any positive
multiplicative-to-additive homomorphism `L : PosMulAddHom K R` applies to all
sub-cluster products. -/
structure PairFactorised (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] where
  /-- Interaction factor of the pair `{i, j}`. -/
  I : Fin 4 → Fin 4 → K
  /-- Strict positivity of each pair factor. -/
  pos : ∀ i j, 0 < I i j

namespace PairFactorised

variable {K R : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [CommRing R]
variable (P : PairFactorised K)

/-- The interaction factor of the triple `{i, j, k}`: the product over its three pairs. -/
def tripleI (i j k : Fin 4) : K := P.I i j * P.I i k * P.I j k

/-- The interaction factor of the four-component assembly: the product over its six pairs. -/
def quadI : K :=
  P.I 0 1 * P.I 0 2 * P.I 0 3 * P.I 1 2 * P.I 1 3 * P.I 2 3

/-- The `R`-valued `BindingMap` induced by `P` under a positive
multiplicative-to-additive homomorphism `L : PosMulAddHom K R`. -/
def toBindingMap (L : PosMulAddHom K R) : BindingMap R where
  pair i j := L.bindingFreeEnergy (P.I i j)
  triple i j k := L.bindingFreeEnergy (P.tripleI i j k)
  quad := L.bindingFreeEnergy P.quadI

end PairFactorised

section Theorems

variable {K R : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [CommRing R]

omit [IsStrictOrderedRing K] in
/-- `L.bindingFreeEnergy` turns a product of positive factors into a sum. -/
theorem bindingFreeEnergy_mul (L : PosMulAddHom K R) {a b : K}
    (ha : 0 < a) (hb : 0 < b) :
    L.bindingFreeEnergy (a * b) = L.bindingFreeEnergy a + L.bindingFreeEnergy b :=
  PosMulAddHom.bindingFreeEnergy_mul L ha hb

/-- **A pair-factorised interaction gives a pairwise-additive binding** under
any positive multiplicative-to-additive map `L`. -/
theorem isPairwise_of_pairFactorised (L : PosMulAddHom K R) (P : PairFactorised K) :
    (P.toBindingMap L).IsPairwise := by
  have hpos := P.pos
  constructor
  · intro i j k
    show L.bindingFreeEnergy (P.tripleI i j k) = _
    unfold PairFactorised.tripleI
    rw [bindingFreeEnergy_mul L (mul_pos (hpos i j) (hpos i k)) (hpos j k),
        bindingFreeEnergy_mul L (hpos i j) (hpos i k)]
    rfl
  · show L.bindingFreeEnergy P.quadI = _
    unfold PairFactorised.quadI BindingMap.pairSum
    have h2 : 0 < P.I 0 1 * P.I 0 2 := mul_pos (hpos 0 1) (hpos 0 2)
    have h3 : 0 < P.I 0 1 * P.I 0 2 * P.I 0 3 := mul_pos h2 (hpos 0 3)
    have h4 : 0 < P.I 0 1 * P.I 0 2 * P.I 0 3 * P.I 1 2 := mul_pos h3 (hpos 1 2)
    have h5 : 0 < P.I 0 1 * P.I 0 2 * P.I 0 3 * P.I 1 2 * P.I 1 3 :=
      mul_pos h4 (hpos 1 3)
    rw [bindingFreeEnergy_mul L h5 (hpos 2 3),
        bindingFreeEnergy_mul L h4 (hpos 1 3),
        bindingFreeEnergy_mul L h3 (hpos 1 2),
        bindingFreeEnergy_mul L h2 (hpos 0 3),
        bindingFreeEnergy_mul L (hpos 0 1) (hpos 0 2)]
    rfl

/-- **Hence its 3-body cumulant vanishes identically.** -/
theorem pairFactorised_b3_eq_zero (L : PosMulAddHom K R) (P : PairFactorised K)
    (i j k : Fin 4) :
    (P.toBindingMap L).b3 i j k = 0 :=
  b3_eq_zero_of_isPairwise (isPairwise_of_pairFactorised L P) i j k

/-- **And its 4-body cumulant vanishes identically.** -/
theorem pairFactorised_b4_eq_zero (L : PosMulAddHom K R) (P : PairFactorised K) :
    (P.toBindingMap L).b4 = 0 :=
  b4_eq_zero_of_isPairwise (isPairwise_of_pairFactorised L P)

/-- **The exclusion.** A nonzero 3-body cumulant refutes any pair-factorised
interaction amplitude. -/
theorem not_pairFactorised_of_b3_ne_zero {L : PosMulAddHom K R}
    {P : PairFactorised K} {i j k : Fin 4}
    (h : (P.toBindingMap L).b3 i j k ≠ 0) : False :=
  h (pairFactorised_b3_eq_zero L P i j k)

/-- **Non-vacuity.** Over `ℤ` (and any strictly ordered commutative ring), the
trivial unit interaction `I ≡ 1` inhabits `PairFactorised` and has vanishing
3-body cumulant under every `L : PosMulAddHom ℤ ℤ`. -/
theorem trivial_pairFactorised_binding_zero (L : PosMulAddHom ℤ ℤ) :
    ((⟨fun _ _ => (1 : ℤ), fun _ _ => Int.zero_lt_one⟩ : PairFactorised ℤ).toBindingMap L).b3 0 1 2 = 0 :=
  pairFactorised_b3_eq_zero L _ 0 1 2

end Theorems

end QOU.Mass.InteractionFactorNotPairwise
