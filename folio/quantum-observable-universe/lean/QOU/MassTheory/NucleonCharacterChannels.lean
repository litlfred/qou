import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Ring.Defs

/-!
# Character channels of the single-wrap nucleons in `H₃(q)`

Content blocks: `prop:neutron-qvalue-symbolic`,
`prop:deuteron-binding-dressing-proton-net` (owner ruling 2026-12-14, "Full
rework in characters").

An element of `H₃(q)` is written in the basis
`T₁, T_{s₀}, T_{s₁}, T_{s₀s₁}, T_{s₁s₀}, T_{s₀s₁s₀}` (in the paper:
`γ, σ₀, σ₁, L₊, L₋, e⁻`), with Hecke relation `T² = (q − q⁻¹)T + 1`. Its
three characters are linear in the coefficients:

* `χ₃`   — the trivial character, `T_w ↦ q^{ℓ(w)}`;
* `χ₂₁`  — the two-dimensional character, values `2, h, h, −1, −1, 0`;
* `χ₁₁₁` — the sign character, `T_w ↦ (−q⁻¹)^{ℓ(w)}`.

The coefficient sum (`net`) is none of these at `q ≠ 1`; it is `χ₃` at `q = 1`.

Results, all over a commutative ring with `q * qi = 1` (no field, no
fractions; the nucleons are stated doubled to avoid `h/2`):

* the two nucleons have the same two-dimensional character
  (`chi21_neutron_eq_proton`);
* `χ₃(n) − χ₃(p) = −h q⁻¹ χ₃(p)` and `χ₁₁₁(n) − χ₁₁₁(p) = h q χ₁₁₁(p)`
  (the character form of the old `Δnet = −h net(p)`);
* at convention D, `z = q³/(q² + 1)`, the Markov trace is
  `(q²+1)² tr = (q⁴+1) χ₃ + q² χ₂₁`, so the sign character carries weight
  `0` (`markov_trace_split_conventionD`).

No measured value enters.
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/neutron-qvalue-symbolic.md
-/

namespace QOU.MassTheory.NucleonCharacterChannels

variable {R : Type*} [CommRing R]

/-- Coefficients of an element of `H₃(q)` in the basis
`T₁, T_{s₀}, T_{s₁}, T_{s₀s₁}, T_{s₁s₀}, T_{s₀s₁s₀}`. -/
structure H3Elt (R : Type*) where
  c1 : R
  c0 : R
  c1' : R
  c01 : R
  c10 : R
  c010 : R

/-- Trivial character `T_w ↦ q^{ℓ(w)}`. -/
def chi3 (q : R) (x : H3Elt R) : R :=
  x.c1 + q * x.c0 + q * x.c1' + q ^ 2 * x.c01 + q ^ 2 * x.c10 + q ^ 3 * x.c010

/-- Sign character `T_w ↦ (−q⁻¹)^{ℓ(w)}`. -/
def chi111 (qi : R) (x : H3Elt R) : R :=
  x.c1 - qi * x.c0 - qi * x.c1' + qi ^ 2 * x.c01 + qi ^ 2 * x.c10 - qi ^ 3 * x.c010

/-- Two-dimensional character: `2, h, h, −1, −1, 0` with `h = q − qi`. -/
def chi21 (q qi : R) (x : H3Elt R) : R :=
  2 * x.c1 + (q - qi) * x.c0 + (q - qi) * x.c1' - x.c01 - x.c10

/-- Markov trace on the basis: `1, z, z, z², z², h z² + z`. -/
def markovTr (q qi z : R) (x : H3Elt R) : R :=
  x.c1 + z * x.c0 + z * x.c1' + z ^ 2 * x.c01 + z ^ 2 * x.c10
    + ((q - qi) * z ^ 2 + z) * x.c010

/-- Twice the single-wrap proton `L₊ − (h/2) σ₀`. -/
def twoProton (q qi : R) : H3Elt R :=
  ⟨0, -(q - qi), 0, 2, 0, 0⟩

/-- Twice the single-wrap neutron `L₊ − h σ₀ − (h/2) σ₁ + (h²/2) γ`. -/
def twoNeutron (q qi : R) : H3Elt R :=
  ⟨(q - qi) ^ 2, -2 * (q - qi), -(q - qi), 2, 0, 0⟩

/-- The two nucleons have the same two-dimensional character. -/
theorem chi21_neutron_eq_proton (q qi : R) :
    chi21 q qi (twoNeutron q qi) = chi21 q qi (twoProton q qi) := by
  simp only [chi21, twoNeutron, twoProton]; ring

/-- Trivial channel: `χ₃(2n) − χ₃(2p) = −h q⁻¹ χ₃(2p)`. -/
theorem chi3_neutron_sub_proton (q qi : R) (hq : q * qi = 1) :
    chi3 q (twoNeutron q qi) - chi3 q (twoProton q qi)
      = -((q - qi) * qi) * chi3 q (twoProton q qi) := by
  simp only [chi3, twoNeutron, twoProton]
  linear_combination ((q - qi) * (q + qi)) * hq

/-- Sign channel: `χ₁₁₁(2n) − χ₁₁₁(2p) = h q χ₁₁₁(2p)`. -/
theorem chi111_neutron_sub_proton (q qi : R) (hq : q * qi = 1) :
    chi111 qi (twoNeutron q qi) - chi111 qi (twoProton q qi)
      = ((q - qi) * q) * chi111 qi (twoProton q qi) := by
  simp only [chi111, twoNeutron, twoProton]
  linear_combination (-((q - qi) * (q + qi))) * hq

/-- At convention D, `z = q³ w` with `w (q² + 1) = 1`, the Markov trace
splits over the trivial and two-dimensional characters with weights
`(q⁴+1)` and `q²` (over `(q²+1)²`); the sign character carries weight `0`. -/
theorem markov_trace_split_conventionD (q qi w : R) (hq : q * qi = 1)
    (hw : w * (q ^ 2 + 1) = 1) (x : H3Elt R) :
    (q ^ 2 + 1) ^ 2 * markovTr q qi (q ^ 3 * w) x
      = (q ^ 4 + 1) * chi3 q x + q ^ 2 * chi21 q qi x := by
  simp only [markovTr, chi3, chi21]
  linear_combination
    (x.c0 + x.c1') * (q * hq + q ^ 3 * (q ^ 2 + 1) * hw)
    + (x.c01 + x.c10) * (q ^ 6 * (q ^ 2 * w + w + 1) * hw)
    + x.c010 * (-(q ^ 5 * w ^ 2 * (q ^ 2 + 1) ^ 2) * hq
        + q ^ 3 * (q ^ 6 * w + q ^ 4 - q ^ 2 * w + 1) * hw)

/-- **The neutron–proton trace difference lives in the trivial channel.**
At convention D, `(q²+1)² tr(2n − 2p) = −(q⁴+1) h q⁻¹ χ₃(2p)`: the
two-dimensional channels cancel and the sign channel has weight `0`. This is
the character form of the old `Δnet = −h net(p)`, with `h q⁻¹` in place of
`h` and `χ₃` in place of the coefficient sum. -/
theorem markov_trace_neutron_sub_proton (q qi w : R) (hq : q * qi = 1)
    (hw : w * (q ^ 2 + 1) = 1) :
    (q ^ 2 + 1) ^ 2 * (markovTr q qi (q ^ 3 * w) (twoNeutron q qi)
        - markovTr q qi (q ^ 3 * w) (twoProton q qi))
      = -(q ^ 4 + 1) * ((q - qi) * qi) * chi3 q (twoProton q qi) := by
  have hn := markov_trace_split_conventionD q qi w hq hw (twoNeutron q qi)
  have hp := markov_trace_split_conventionD q qi w hq hw (twoProton q qi)
  have h21 := chi21_neutron_eq_proton q qi
  have h3 := chi3_neutron_sub_proton q qi hq
  linear_combination hn - hp + q ^ 2 * h21 + (q ^ 4 + 1) * h3

/-- `χ₃` of the doubled proton is `q² + 1`. -/
theorem chi3_twoProton (q qi : R) (hq : q * qi = 1) :
    chi3 q (twoProton q qi) = q ^ 2 + 1 := by
  simp only [chi3, twoProton]
  linear_combination hq

section Ordered

variable {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]

/-- **The trace separates the nucleons away from `q = 1`.** For `q > 0` at
convention D, the single-wrap neutron and proton have equal Markov traces
if and only if `q = 1`. In particular they stay separated at the silver mean
`q = 1 + √2`, where only the coefficient sum (`net`, not a character) of
`n − p` vanishes. -/
theorem markov_trace_neutron_eq_proton_iff (q qi w : S) (hq0 : 0 < q)
    (hq : q * qi = 1) (hw : w * (q ^ 2 + 1) = 1) :
    markovTr q qi (q ^ 3 * w) (twoNeutron q qi)
        = markovTr q qi (q ^ 3 * w) (twoProton q qi) ↔ q = 1 := by
  have hd := markov_trace_neutron_sub_proton q qi w hq hw
  rw [chi3_twoProton q qi hq] at hd
  have hqi : 0 < qi := by
    by_contra h
    push_neg at h
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le h
    linarith
  have hA : 0 < (q ^ 2 + 1) ^ 2 := by positivity
  constructor
  · intro he
    have h0 : (q ^ 4 + 1) * qi * (q ^ 2 + 1) * (q - qi) = 0 := by
      rw [he, sub_self, mul_zero] at hd
      linear_combination hd
    have hpos : 0 < (q ^ 4 + 1) * qi * (q ^ 2 + 1) := by positivity
    have hz : q - qi = 0 := by
      rcases mul_eq_zero.mp h0 with h | h
      · exact absurd h hpos.ne'
      · exact h
    have hsq : q * q = 1 := by linear_combination q * hz + hq
    nlinarith
  · intro h1
    subst h1
    have hqi1 : qi = 1 := by linear_combination hq
    subst hqi1
    have : (1 ^ 2 + 1 : S) ^ 2 * (markovTr 1 1 (1 ^ 3 * w) (twoNeutron 1 1)
        - markovTr 1 1 (1 ^ 3 * w) (twoProton 1 1)) = 0 := by
      rw [hd]; ring
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h hA.ne'
    · exact sub_eq_zero.mp h

end Ordered

end QOU.MassTheory.NucleonCharacterChannels
