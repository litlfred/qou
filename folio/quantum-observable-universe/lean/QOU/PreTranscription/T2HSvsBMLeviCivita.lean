import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# N28: the Heckenberger–Schmüdgen and Bhowmick–Mukhopadhyay Levi-Civita connections differ

Setting: Woronowicz's 4D bicovariant calculus `Γ_+` on `O(SL_q(2))` with a central bi-invariant
metric `g` (`β = −q⁴ α` in Heckenberger–Schmüdgen q-alg/9512001, §4). Every bicovariant left
connection is `∇ = Σᵢ λᵢ Aᵢ` with HS's six morphisms `A₁ … A₆`, which span a 5-dimensional space
(one kernel direction).

What is computed (sympy, exact over `ℚ(q, α)`; scripts listed in
`docs/audits/2026-12-19-n28-literature-claims-settled.md`), not formalised here:
* Torsion-free plus the HS compatibility `(id⊗g)(∇ηᵢ⊗ηⱼ) + (g⊗id)(ηᵢ⊗σ∇ηⱼ) = 0` on all of
  `V⊗V` has a unique solution modulo the kernel: the HS family `hsFamily` below (it reproduces
  HS's own `λ₁ … λ₆`).
* Torsion-free plus the Bhowmick–Mukhopadhyay compatibility
  `(g⊗id)(id⊗σ)(id⊗∇) P_sym = 0` (arXiv:1912.04689, left form) also has a unique solution modulo
  the kernel: the BM family `bmFamily` below.
* `bmEq63` is one of the BM compatibility equations (an `α`-multiple of it, with the prefactor
  `2α/q²` removed). It is constant along the kernel direction.

What is formalised: `bmEq63` vanishes on the BM family and is `q²(q² − 1)²/2 ≠ 0` on the HS
family. So the two conventions both have a Levi-Civita connection, and the two connections are
different whenever `q² ≠ 1`. The claim "only one compatibility convention is non-empty" is false.
-/

namespace QOU.PreTranscription.T2HSvsBMLeviCivita

variable {R : Type*} [CommRing R]

/-- One Bhowmick–Mukhopadhyay metric-compatibility equation on the coefficients
`(λ₁, …, λ₆)` of a bicovariant left connection `∇ = Σ λᵢ Aᵢ` (prefactor `2α/q²` removed). -/
def bmEq63 (q l1 l3 l4 l5 l6 : R) : R :=
  -l1 - q ^ 4 * l3 + (q ^ 6 - 2 * q ^ 4 + q ^ 2) * l4 + (q ^ 4 - q ^ 6) * l5
    + (-q ^ 5 + 2 * q ^ 3 - q) * l6

/-- The HS Levi-Civita family at the central metric, parameter `l6` along the kernel, written
without division. -/
structure HSFamily (q l1 l2 l3 l4 l5 l6 : R) : Prop where
  h1 : 2 * l1 = -q ^ 2 * (q ^ 2 - 2) * (2 * q ^ 3 * l6 - q ^ 2 + 1)
  h2 : 2 * l2 = -(q ^ 4 - 3 * q ^ 2 + 2 * q * l6 + 2)
  h3 : 2 * q ^ 2 * l3 = -(2 * q ^ 3 * l6 - q ^ 2 + 1)
  h4 : 2 * q ^ 2 * l4 = -(2 * q ^ 3 * l6 - q ^ 2 + 1)
  h5 : 2 * q ^ 4 * l5 = -(q ^ 4 - 2 * q * l6 - 1)

/-- The BM Levi-Civita family at the central metric, parameter `l6` along the kernel. -/
structure BMFamily (q l1 l2 l3 l4 l5 l6 : R) : Prop where
  h1 : (q ^ 4 + 1) * l1 = -q ^ 2 * (q ^ 9 * l6 - q ^ 8 - 2 * q ^ 7 * l6 + 2 * q ^ 6
    + q ^ 5 * l6 - 2 * q ^ 4 - 2 * q ^ 3 * l6 + 3 * q ^ 2 - 2)
  h2 : (q ^ 4 + 1) * l2 = -(q ^ 8 - 2 * q ^ 6 + q ^ 5 * l6 + 2 * q ^ 4 - 3 * q ^ 2
    + q * l6 + 2)
  h3 : q ^ 2 * (q ^ 4 + 1) * l3 = -(q ^ 7 * l6 + q ^ 3 * l6 - q ^ 2 + 1)
  h4 : q ^ 2 * (q ^ 4 + 1) * l4 = -(q ^ 7 * l6 + q ^ 3 * l6 - q ^ 2 + 1)
  h5 : q ^ 4 * (q ^ 4 + 1) * l5 = -(q ^ 8 - q ^ 6 - q ^ 5 * l6 + q ^ 2 - q * l6 - 1)

/-- On the HS family, `2q⁴ · bmEq63 = q⁶ (q² − 1)²`, whatever the kernel parameter. -/
theorem bmEq63_hs (q l1 l2 l3 l4 l5 l6 : R) (h : HSFamily q l1 l2 l3 l4 l5 l6) :
    2 * q ^ 4 * bmEq63 q l1 l3 l4 l5 l6 = q ^ 6 * (q ^ 2 - 1) ^ 2 := by
  unfold bmEq63
  linear_combination -q ^ 4 * h.h1 - q ^ 6 * h.h3 + q ^ 4 * (q ^ 4 - 2 * q ^ 2 + 1) * h.h4
    + (q ^ 4 - q ^ 6) * h.h5

/-- On the BM family, `q⁴ (q⁴ + 1) · bmEq63 = 0`, whatever the kernel parameter. -/
theorem bmEq63_bm (q l1 l2 l3 l4 l5 l6 : R) (h : BMFamily q l1 l2 l3 l4 l5 l6) :
    q ^ 4 * (q ^ 4 + 1) * bmEq63 q l1 l3 l4 l5 l6 = 0 := by
  unfold bmEq63
  linear_combination -q ^ 4 * h.h1 - q ^ 6 * h.h3 + q ^ 4 * (q ^ 4 - 2 * q ^ 2 + 1) * h.h4
    + (q ^ 4 - q ^ 6) * h.h5

/-- **The two Levi-Civita connections differ.** Over a domain, if `q ≠ 0` and `q² ≠ 1`, no
connection lies in both families: the HS Levi-Civita connection violates the BM equation
`bmEq63`, which every BM Levi-Civita connection satisfies. -/
theorem hs_not_bm [IsDomain R] (q l1 l2 l3 l4 l5 l6 : R) (hq : q ≠ 0) (h1 : q ^ 2 - 1 ≠ 0)
    (hs : HSFamily q l1 l2 l3 l4 l5 l6) (hb : q ^ 4 + 1 ≠ 0)
    (bm : BMFamily q l1 l2 l3 l4 l5 l6) : False := by
  have e1 := bmEq63_hs q l1 l2 l3 l4 l5 l6 hs
  have e2 := bmEq63_bm q l1 l2 l3 l4 l5 l6 bm
  have z : bmEq63 q l1 l3 l4 l5 l6 = 0 := by
    rcases mul_eq_zero.mp e2 with h | h
    · exact absurd h (mul_ne_zero (pow_ne_zero 4 hq) hb)
    · exact h
  rw [z, mul_zero] at e1
  exact mul_ne_zero (pow_ne_zero 6 hq) (pow_ne_zero 2 h1) e1.symm

end QOU.PreTranscription.T2HSvsBMLeviCivita
