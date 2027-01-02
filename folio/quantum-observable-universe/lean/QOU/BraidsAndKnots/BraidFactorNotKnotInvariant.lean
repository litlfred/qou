import HeckeTemperleyLieb.MarkovMoveInvariance
import QOU.StandardModel.N69CentralProjectionNonCircularBridge

/-!
# The "knot factor" is a function of the braid, not of the knot

`prop:knot-factor-spectral-form` attaches to a braid `β` with mirror `β*` the number
`τ(π(β) β*)`, where `π` is the projection of the Hecke algebra onto its centre and `τ` is the
Markov trace with `τ(1) = 1`. This file evaluates it on three strands, for the mirror that
inverts every letter and keeps the order.

* `mirrorFactor` is `2 [3]_q` times that number. The factor clears the denominators of `π`
  (`h3_cleared_EZ_exact_universal_properties`: `h3ClearedEZ` is `2 [3]_q π`), so every identity
  below holds over an arbitrary commutative ring with `q` invertible.
* `σ₀σ₁` and `σ₀σ₁⁻¹` are Markov equivalent to the trivial braid on one strand
  (`unknot_pos_equiv`, `unknot_neg_equiv`): both close to the unknot. Their values differ by
  `(1 + hz - z²) h² (h² + 2)`.
* `σ₀³σ₁` and `σ₀³σ₁⁻¹` are both Markov equivalent to `σ₀³` on two strands, the trefoil, and
  the value on `σ₀³σ₁` equals the value on `σ₀σ₁` for every `q` and `z`.
* On the figure-eight word `(σ₀σ₁⁻¹)²` the character of the two-dimensional block is
  `(1 + h²)² - 2` (`chi21_figureEight`), and the factor is not `1 - h²`
  (`mirrorFactor_figureEight_at_one`).
* At the Jones parameter `z (q² + 1) = q³` in an ordered commutative ring the two values of the
  unknot are different for every `q > 0`, `q ≠ 1` (`mirrorFactor_unknot_ne`).

So no function of the closure gives the factor.

-- Ref: [leitner2026] quantum-observable-universe/mass-endomorphism/knot-factor-spectral-derivation.md
-/

set_option autoImplicit false

namespace QOU.BraidKnot.BraidFactorNotKnotInvariant

open QOU.StandardModel.N69CentralProjectionNonCircularBridge
open QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance

/-! ### Words and their two readings -/

/-- A word on three strands: a letter is a generator index and a sign (`true` for `σᵢ`,
`false` for `σᵢ⁻¹`). -/
abbrev Word := List (Fin 2 × Bool)

/-- The mirror word: every letter inverted, order kept. -/
def mirror (w : Word) : Word := w.map fun l => (l.1, !l.2)

/-- The braid of a word. -/
def toBraid (w : Word) : BraidGroup 2 :=
  (w.map fun l => if l.2 then σ l.1 else (σ l.1)⁻¹).prod

section Hecke

variable {R : Type*} [CommRing R]

/-- The Hecke element of a letter; the inverse of a generator `g` is `g - h`. -/
def letter (h : R) (l : Fin 2 × Bool) : H3 R :=
  let g : H3 R := if l.1 = 0 then h3S else h3T
  if l.2 then g else h3Sub g (h3Smul h h3One)

/-- The Hecke element of a word. -/
def toHecke (h : R) (w : Word) : H3 R := (w.map (letter h)).foldr (h3Mul h) h3One

/-- The letters `σᵢ` and `σᵢ⁻¹` are inverse to each other in the Hecke algebra. -/
theorem letter_mul_inv (h : R) (i : Fin 2) :
    h3Mul h (letter h (i, true)) (letter h (i, false)) = h3One ∧
      h3Mul h (letter h (i, false)) (letter h (i, true)) = h3One := by
  fin_cases i <;> constructor <;> ext <;>
    simp [letter, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Sub, h3Smul, h3One, h3S, h3T]

/-- `2 [3]_q τ(π(β) β*)` for the word `w`, with `τ` the Markov trace of parameter `z`. -/
def mirrorFactor (q qi z : R) (w : Word) : R :=
  h3Trace (q - qi) 1 z (z ^ 2)
    (h3Mul (q - qi) (h3ClearedEZ q qi (toHecke (q - qi) w)) (toHecke (q - qi) (mirror w)))

/-- The words used below. -/
def unknotPos : Word := [(0, true), (1, true)]
def unknotNeg : Word := [(0, true), (1, false)]
def trefoilPos : Word := [(0, true), (0, true), (0, true), (1, true)]
def trefoilNeg : Word := [(0, true), (0, true), (0, true), (1, false)]

/-- `h3ClearedEZ` written with `h = q - q⁻¹` only. -/
def clearedCentre (h : R) (x : H3 R) : H3 R :=
  let c12 := (h ^ 2 + 2) * (x.c1 + x.c2) - h * (x.c3 + x.c4) + 2 * x.c5
  let c34 := -h * (x.c1 + x.c2) + 3 * (x.c3 + x.c4) + 2 * h * x.c5
  ⟨2 * (h ^ 2 + 3) * x.c0, c12, c12, c34, c34,
    2 * (x.c1 + x.c2) + 2 * h * (x.c3 + x.c4) + 2 * (h ^ 2 + 1) * x.c5⟩

theorem h3ClearedEZ_eq {q qi : R} (hq : q * qi = 1) (x : H3 R) :
    h3ClearedEZ q qi x = clearedCentre (q - qi) x := by
  have h22 : q ^ 2 + qi ^ 2 = (q - qi) ^ 2 + 2 := by linear_combination 2 * hq
  have h3 : qThree q qi = (q - qi) ^ 2 + 3 := by unfold qThree; linear_combination 2 * hq
  have h21 : q ^ 2 - 1 + qi ^ 2 = (q - qi) ^ 2 + 1 := by linear_combination 2 * hq
  simp only [h3ClearedEZ, clearedCentre, h22, h3, h21]

macro "factor_eval" hq:ident : tactic => `(tactic| (
  rw [mirrorFactor, h3ClearedEZ_eq $hq]
  simp [clearedCentre, toHecke, mirror, letter, unknotPos, unknotNeg, trefoilPos, trefoilNeg,
    h3Trace, h3Mul, h3MulLeftS, h3MulLeftT, h3Add, h3Sub, h3Smul, h3One, h3S, h3T]
  try ring))

variable {q qi : R} (z : R)

/-- The trivial braid has factor `1`: the cleared value is `2 [3]_q`. -/
theorem mirrorFactor_nil (hq : q * qi = 1) : mirrorFactor q qi z [] = 2 * ((q - qi) ^ 2 + 3) := by
  factor_eval hq

/-- The unknot as `σ₀σ₁`. -/
theorem mirrorFactor_unknotPos (hq : q * qi = 1) :
    mirrorFactor q qi z unknotPos
      = 2 * ((q - qi) ^ 2 + 3) - 3 * (1 + (q - qi) * z - z ^ 2) := by
  factor_eval hq

/-- The unknot as `σ₀σ₁⁻¹`. -/
theorem mirrorFactor_unknotNeg (hq : q * qi = 1) :
    mirrorFactor q qi z unknotNeg
      = 2 * ((q - qi) ^ 2 + 3)
        + (1 + (q - qi) * z - z ^ 2) * ((1 + (q - qi) ^ 2) ^ 2 - 4) := by
  factor_eval hq

/-- The trefoil as `σ₀³σ₁` has the value of the unknot as `σ₀σ₁`. -/
theorem mirrorFactor_trefoilPos (hq : q * qi = 1) :
    mirrorFactor q qi z trefoilPos
      = 2 * ((q - qi) ^ 2 + 3) - 3 * (1 + (q - qi) * z - z ^ 2) := by
  factor_eval hq

/-- The trefoil as `σ₀³σ₁⁻¹`. -/
theorem mirrorFactor_trefoilNeg (hq : q * qi = 1) :
    mirrorFactor q qi z trefoilNeg
      = 2 * ((q - qi) ^ 2 + 3)
        + (1 + (q - qi) * z - z ^ 2)
          * ((1 + 3 * (q - qi) ^ 2 + (q - qi) ^ 4) ^ 2 - 4) := by
  factor_eval hq

/-- The figure-eight knot as `(σ₀σ₁⁻¹)²`. -/
theorem mirrorFactor_figureEight (hq : q * qi = 1) :
    mirrorFactor q qi z (unknotNeg ++ unknotNeg)
      = 2 * ((q - qi) ^ 2 + 3)
        + (1 + (q - qi) * z - z ^ 2) * (((1 + (q - qi) ^ 2) ^ 2 - 2) ^ 2 - 4) := by
  factor_eval hq

/-- At `q = 1`, `2z = 1`, four times the cleared value of the figure-eight word is `15`, where
`1 - h²` would give `24`: on this word the factor is not `1 - h²`. -/
theorem mirrorFactor_figureEight_at_one {w : R} (hw : 2 * w = 1) :
    4 * mirrorFactor 1 1 w (unknotNeg ++ unknotNeg) = 15 := by
  rw [mirrorFactor_figureEight w (one_mul (1 : R))]
  linear_combination (3 * (2 * w + 1)) * hw

/-- The two-dimensional character of the figure-eight word `(σ₀σ₁⁻¹)²` and of its mirror is
`(1 + h²)² - 2`. It is `-1` only where `h² (h² + 2) = 0`, for instance at `q = 1`. -/
theorem chi21_figureEight (h : R) :
    chi21 h (toHecke h (unknotNeg ++ unknotNeg)) = (1 + h ^ 2) ^ 2 - 2 ∧
      chi21 h (toHecke h (mirror (unknotNeg ++ unknotNeg))) = (1 + h ^ 2) ^ 2 - 2 := by
  constructor <;>
    (simp [chi21, toHecke, mirror, letter, unknotNeg, h3Mul, h3MulLeftS, h3MulLeftT, h3Add,
      h3Sub, h3Smul, h3One, h3S, h3T]
     ring)

end Hecke

/-! ### The closures -/

theorem incl_zero : incl 1 (σ 0) = (σ 0 : BraidGroup 2) := incl_σ 1 0

theorem sigma_equiv_one : MarkovEquiv ⟨0, 1⟩ ⟨1, σ 0⟩ := by
  have := MarkovStep.stab 0 1
  rw [map_one, one_mul] at this
  exact .rel _ _ this

/-- `σ₀σ₁` closes to the unknot. -/
theorem unknot_pos_equiv : MarkovEquiv ⟨0, 1⟩ ⟨2, toBraid unknotPos⟩ := by
  have := MarkovStep.stab 1 (σ 0)
  rw [incl_zero] at this
  refine .trans _ _ _ sigma_equiv_one (.rel _ _ ?_)
  simpa [toBraid, unknotPos] using this

/-- `σ₀σ₁⁻¹` closes to the unknot. -/
theorem unknot_neg_equiv : MarkovEquiv ⟨0, 1⟩ ⟨2, toBraid unknotNeg⟩ := by
  have := MarkovStep.stabInv 1 (σ 0)
  rw [incl_zero] at this
  refine .trans _ _ _ sigma_equiv_one (.rel _ _ ?_)
  simpa [toBraid, unknotNeg] using this

/-- `σ₀³σ₁` and `σ₀³σ₁⁻¹` close to the closure of `σ₀³` on two strands, the trefoil. -/
theorem trefoil_equiv :
    MarkovEquiv ⟨1, σ 0 ^ 3⟩ ⟨2, toBraid trefoilPos⟩ ∧
      MarkovEquiv ⟨1, σ 0 ^ 3⟩ ⟨2, toBraid trefoilNeg⟩ := by
  have hp := MarkovStep.stab 1 (σ 0 ^ 3)
  have hn := MarkovStep.stabInv 1 (σ 0 ^ 3)
  rw [map_pow, incl_zero] at hp hn
  exact ⟨.rel _ _ (by simpa [toBraid, trefoilPos, pow_succ, mul_assoc] using hp),
    .rel _ _ (by simpa [toBraid, trefoilNeg, pow_succ, mul_assoc] using hn)⟩

/-! ### The factor is not a function of the closure -/

/-- **Over every commutative ring**: two braids that close to the unknot have factors that differ
by `(1 + hz - z²) h² (h² + 2)`, two braids that close to the trefoil have factors that differ by
`(1 + hz - z²) ((1 + 3h² + h⁴)² - 1)`, and one braid of each knot share a factor. -/
theorem braid_factor_not_knot_invariant {R : Type*} [CommRing R] {q qi : R} (z : R)
    (hq : q * qi = 1) :
    MarkovEquiv ⟨2, toBraid unknotPos⟩ ⟨2, toBraid unknotNeg⟩ ∧
    mirrorFactor q qi z unknotNeg - mirrorFactor q qi z unknotPos
      = (1 + (q - qi) * z - z ^ 2) * ((q - qi) ^ 2 * ((q - qi) ^ 2 + 2)) ∧
    MarkovEquiv ⟨2, toBraid trefoilPos⟩ ⟨2, toBraid trefoilNeg⟩ ∧
    mirrorFactor q qi z trefoilNeg - mirrorFactor q qi z trefoilPos
      = (1 + (q - qi) * z - z ^ 2) * ((1 + 3 * (q - qi) ^ 2 + (q - qi) ^ 4) ^ 2 - 1) ∧
    mirrorFactor q qi z trefoilPos = mirrorFactor q qi z unknotPos := by
  refine ⟨.trans _ _ _ (.symm _ _ unknot_pos_equiv) unknot_neg_equiv, ?_,
    .trans _ _ _ (.symm _ _ trefoil_equiv.1) trefoil_equiv.2, ?_, ?_⟩
  · rw [mirrorFactor_unknotNeg z hq, mirrorFactor_unknotPos z hq]; ring
  · rw [mirrorFactor_trefoilNeg z hq, mirrorFactor_trefoilPos z hq]; ring
  · rw [mirrorFactor_trefoilPos z hq, mirrorFactor_unknotPos z hq]

/-- **At the Jones parameter** `z (q² + 1) = q³`, in an ordered commutative ring, the two braids
of the unknot have different factors for every `q > 0` with `q ≠ 1`. -/
theorem mirrorFactor_unknot_ne {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi z : R} (hq : q * qi = 1) (hpos : 0 < q) (hne : q ≠ 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    mirrorFactor q qi z unknotNeg ≠ mirrorFactor q qi z unknotPos := by
  intro heq
  have hdiff := (braid_factor_not_knot_invariant z hq).2.1
  rw [heq, sub_self] at hdiff
  have hw : (1 + (q - qi) * z - z ^ 2) * (q ^ 2 + 1) ^ 2 = q ^ 4 + q ^ 2 + 1 := by
    linear_combination ((q - qi) * (q ^ 2 + 1) - z * (q ^ 2 + 1) - q ^ 3) * hz
      - q ^ 2 * (q ^ 2 + 1) * hq
  have hh : q - qi ≠ 0 := by
    intro h0
    have h1 : (q - 1) * (q + 1) = 0 := by linear_combination q * h0 + hq
    rcases mul_eq_zero.mp h1 with h | h
    · exact hne (by linear_combination h)
    · linarith
  have hw0 : (1 + (q - qi) * z - z ^ 2) ≠ 0 := by
    intro h0
    rw [h0, zero_mul] at hw
    have : 0 < q ^ 4 + q ^ 2 + 1 := by positivity
    exact this.ne hw
  have h2 : (q - qi) ^ 2 + 2 ≠ 0 := by positivity
  exact mul_ne_zero hw0 (mul_ne_zero (pow_ne_zero 2 hh) h2) hdiff.symm

end QOU.BraidKnot.BraidFactorNotKnotInvariant
