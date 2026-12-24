import HeckeTemperleyLieb.HeckeH4Wedderburn
import MathlibExt.MatrixSemisimpleGeneral
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
set_option linter.unreachableTactic false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false

/-!
# QOU.Machinery.HeckeH4Semisimple — Prop-level semisimplicity + trace nondegeneracy of H₄(q)

**T2-b capstone** (beans `qou-308a` / `qou-5lbe`; route fixed by
[`docs/audits/2026-07-19-t2b-rank34-ascent-routes.md` §2]): the two honest
reachable rank-4 statements, both **det-free** — the 24×24 Gram determinant
is sympy-verified but Lean-out-of-reach (`det_fin_24` would carry 24! terms),
so nothing here touches it.

* **(i) `isSemisimpleRing_H4A`** — transfer of `IsSemisimpleRing` along the
  explicit rank-4 Wedderburn isomorphism `wedderburn₄` of
  `HeckeH4Wedderburn`, with the matrix factors supplied by
  `MatrixSemisimpleGeneral`, over any commutative semisimple ring — the rank-4 semisimplicity statement
  the cited `WenzlCriterion` / `SchurElementCriterion` classes carry, now
  *proved* rather than cited at this rank (mirrors `HeckeH3Semisimple`).
* **(ii) `exists_pairing_ne_zero₄`** — the trace-nondegeneracy half of the
  Wenzl hypothesis pair at the 3→4 rung: whenever the five per-block
  Markov weights are not zero divisors, every nonzero `y ∈ H₄(q)` pairs nontrivially
  with some `w` under the level-4 Markov trace `trM4`.  Proved from the
  block decomposition `trM4_eq_blocks` (the Wedderburn expansion
  $\mathrm{tr}_M = \sum_\lambda y_\lambda \chi_\lambda$) plus a
  block-projection witness — `w` is the `wedderburnInvV₄` preimage of the
  dual elementary matrix in a block where `y`'s image is nonzero.

The five Markov weights are sympy-solved from the 24-equation linear system
`TRM4 = Σ_λ y_λ · (block-trace rows of A)` (unique solution, verified
exactly), and `trM4_eq_blocks` re-verifies them **in Lean** by
`linear_combination` — nothing is trusted from the computation.  Their
numerators factor into the Jones degeneracy linear forms in `z` (see each
weight's docstring); the five non-zero-divisor hypotheses of (ii) are exactly
the rank-4 analogue of the factor-by-factor hypotheses of
`HeckeH3GramNondegeneracy.gramMatrix_det_mem_nonZeroDivisors`.

HONESTY (STRICT, §"Axiomatization is NOT a Proof"): every lemma is
discharged by computation — no axiom, no `sorry`, no conditional class, no
`native_decide`.

Base ring (§7c): any commutative ring in which `q`, `q ^ 2 + 1`, `q ^ 4 + q ^ 2 + 1` and
`q ^ 4 + 1` are units; no archimedean construct.

-- Ref: [wenzl1988] https://doi.org/10.1007/BF01239526
-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/

namespace QOU.Machinery.H4

variable {K : Type*} [CommRing K]

/-- **H₄(q) is a semisimple ring at every Wenzl-generic parameter
    (sorry-free):** transfer along the explicit rank-4 Wedderburn
    isomorphism, with the matrix factors supplied by
    `MatrixSemisimpleGeneral`. The base ring is semisimple: it is a factor of `H₄(q)`. -/
theorem isSemisimpleRing_H4A [IsSemisimpleRing K] (q : K) (hq : IsUnit q)
    (h2 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) (h4 : IsUnit (q ^ 4 + 1)) :
    IsSemisimpleRing (H4A K (q - Ring.inverse q)) :=
  ((wedderburn₄ q hq h2 h3 h4).symm.toRingEquiv).isSemisimpleRing

/-! ## The five per-block Markov weights

Sympy-solved (unique) from `TRM4 = Σ_λ y_λ·(block-trace rows)`, authored in
atom-separated form, re-verified in Lean by `trM4_eq_blocks`. -/

/-- Markov weight of the $(4)$ (trivial) character weight; numerator $(qz+1)((q^2+1)qz+1)((q^4+q^2+1)qz+1)$. -/
noncomputable def markovWeightPlus (q z : K) : K :=
  q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z ^ 3 + q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z ^ 2 + 2*q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z ^ 3 + 3*q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z ^ 2 + 2*q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z ^ 3 + q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z + 4*q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z ^ 2 + q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z ^ 3 + 2*q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z + 3*q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z ^ 2 + 3*q*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z + (Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))

/-- Markov weight of the $(1,1,1,1)$ (sign) character weight; numerator $-q^3(z-q)(q^2 z - (q^3 - z))((q^4+q^2)z - (q^5 - z))$. -/
noncomputable def markovWeightMinus (q z : K) : K :=
  q ^ 12*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) - 3*q ^ 11*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z + 3*q ^ 10*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z ^ 2 - q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z ^ 3 - 2*q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z + 4*q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z ^ 2 - 2*q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z ^ 3 - q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z + 3*q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z ^ 2 - 2*q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z ^ 3 + q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z ^ 2 - q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))*z ^ 3

/-- Markov weight of the $(2,2)$ block weight; numerator $-q^3(z-q)(qz+1)$ — the rank-3 degeneracy pair $(z-q)$, $(qz+1)$. -/
noncomputable def markovWeight22 (q z : K) : K :=
  q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*z - q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*z ^ 2 + q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) - q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*z

/-- Markov weight of the $(3,1)$ block weight; numerator $-q(z-q)(qz+1)((q^2+1)qz+1)$. -/
noncomputable def markovWeight31 (q z : K) : K :=
  q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))*z ^ 2 - q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))*z ^ 3 + q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))*z - q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))*z ^ 3 + 2*q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))*z - 2*q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))*z ^ 2 + q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)) - q*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))*z

/-- Markov weight of the $(2,1,1)$ block weight; numerator $q^2(z-q)(qz+1)(q^2 z - (q^3 - z))$. -/
noncomputable def markovWeight211 (q z : K) : K :=
  q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))*z - 2*q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))*z ^ 2 + q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)) + q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))*z ^ 3 - 2*q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))*z + q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))*z ^ 3 - q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))*z + q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))*z ^ 2

/-! The 24 coefficient identities behind `trM4_eq_blocks`, one for each basis vector, with `a`, `b`,
`c`, `d` the inverses of `q`, `q ^ 2 + 1`, `q ^ 4 + q ^ 2 + 1`, `q ^ 4 + 1`. -/

/-- `x ^' n` is `x ^ n` with the exponent type fixed at once. Without it each power in the long sums
below waits for a default instance, which makes them very slow to elaborate. -/
local notation:max x "^'" n:max => @HPow.hPow _ ℕ _ _ x n

private theorem block_coeff_0 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'12*b^'2*c*d + 3*q^'11*z*b^'2*c*d - 3*q^'10*z^'2*b^'2*c*d + 2*q^'9*z*b^'2*c*d - 5*q^'8*z^'2*b^'2*c*d + q^'7*z*b^'2*c*d - 3*q^'7*z*b^'2*d - 6*q^'6*z^'2*b^'2*c*d + 3*q^'6*z^'2*b^'2*d - 3*q^'6*b^'2*d - q^'5*z*b^'2*c*d - 2*q^'5*z*b^'2*c + 3*q^'5*z*b^'2*d - 5*q^'4*z^'2*b^'2*c*d + 2*q^'4*z^'2*b^'2*c - 2*q^'4*b^'2*c - 2*q^'3*z*b^'2*c*d + 2*q^'3*z*b^'2*c - 3*q^'3*z*b^'2*d - 3*q^'2*z^'2*b^'2*c*d + 3*q^'2*z^'2*b^'2*d - 3*q^'2*b^'2*d - 3*q*z*b^'2*c*d + 3*q*z*b^'2*d - b^'2*c*d + 1 = 0 := by
  linear_combination (norm := ring1) (-q^'2*b - b - 1) * hb + (3*q^'7*z*b^'2*d - 3*q^'6*z^'2*b^'2*d + 3*q^'6*b^'2*d - 3*q^'5*z*b^'2*d - q^'4*b^'2 + 3*q^'3*z*b^'2*d - 3*q^'2*z^'2*b^'2*d + 3*q^'2*b^'2*d - 2*q^'2*b^'2 - 3*q*z*b^'2*d - b^'2) * hc + (-q^'8*b^'2*c - 3*q^'6*b^'2*c + 2*q^'5*z*b^'2*c - 2*q^'4*z^'2*b^'2*c - 2*q^'4*b^'2*c - 2*q^'3*z*b^'2*c - 3*q^'2*b^'2*c - b^'2*c) * hd

private theorem block_coeff_1 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    q^'12*a*b^'2*c*d - 3*q^'11*z*a*b^'2*c*d - q^'10*z^'3*b^'2*c*d + 3*q^'10*z^'2*a*b^'2*c*d - q^'9*z^'3*a*b^'2*c*d - q^'9*z^'2*b^'2*c*d - 2*q^'9*z*a*b^'2*c*d - 2*q^'8*z^'3*b^'2*c*d + 4*q^'8*z^'2*a*b^'2*c*d - q^'8*z*b^'2*d - 2*q^'7*z^'3*a*b^'2*c*d - 3*q^'7*z^'2*b^'2*c*d - q^'7*z*a*b^'2*c*d + 2*q^'7*z*a*b^'2*d - q^'7*b^'2*d - 2*q^'6*z^'3*b^'2*c*d + q^'6*z^'3*b^'2*d + 3*q^'6*z^'2*a*b^'2*c*d - 3*q^'6*z^'2*a*b^'2*d - q^'6*z*b^'2*c*d - q^'6*z*b^'2*c + 2*q^'6*a*b^'2*d - 2*q^'5*z^'3*a*b^'2*c*d + q^'5*z^'3*a*b^'2*d - 4*q^'5*z^'2*b^'2*c*d + q^'5*z^'2*b^'2*c + q^'5*z*a*b^'2*c - 3*q^'5*z*a*b^'2*d - q^'5*b^'2*c - q^'4*z^'3*b^'2*c*d + q^'4*z^'3*b^'2*d + q^'4*z^'2*a*b^'2*c*d - q^'4*z^'2*a*b^'2*c - 2*q^'4*z*b^'2*c*d + q^'4*z*b^'2*c - 3*q^'4*z*b^'2*d + q^'4*a*b^'2*c - q^'3*z^'3*a*b^'2*c*d + q^'3*z^'3*a*b^'2*d - 3*q^'3*z^'2*b^'2*c*d + 3*q^'3*z^'2*b^'2*d - q^'3*z*a*b^'2*c - 2*q^'3*b^'2*d - 3*q^'2*z*b^'2*c*d + 2*q^'2*z*b^'2*d + q^'2*a*b^'2*d - q*z*a*b^'2*d - q*b^'2*c*d + z = 0 := by
  linear_combination (norm := ring1) (q^'11*b^'2*c*d - 3*q^'10*z*b^'2*c*d + 3*q^'9*z^'2*b^'2*c*d - q^'8*z^'3*b^'2*c*d - 2*q^'8*z*b^'2*c*d + 4*q^'7*z^'2*b^'2*c*d - 2*q^'6*z^'3*b^'2*c*d - q^'6*z*b^'2*c*d + 2*q^'6*z*b^'2*d + 3*q^'5*z^'2*b^'2*c*d - 3*q^'5*z^'2*b^'2*d + 2*q^'5*b^'2*d - 2*q^'4*z^'3*b^'2*c*d + q^'4*z^'3*b^'2*d + q^'4*z*b^'2*c - 3*q^'4*z*b^'2*d + q^'3*z^'2*b^'2*c*d - q^'3*z^'2*b^'2*c + q^'3*b^'2*c - q^'2*z^'3*b^'2*c*d + q^'2*z^'3*b^'2*d - q^'2*z*b^'2*c + q*b^'2*d - z*b^'2*d) * ha + (-q^'2*z*b - z*b - z) * hb + (q^'8*z*b^'2*d + q^'7*b^'2*d - q^'6*z^'3*b^'2*d - 2*q^'6*z*b^'2*d + 3*q^'5*z^'2*b^'2*d - 2*q^'5*b^'2*d - 2*q^'4*z^'3*b^'2*d + 6*q^'4*z*b^'2*d - q^'4*z*b^'2 - 3*q^'3*z^'2*b^'2*d + 2*q^'3*b^'2*d - q^'2*z^'3*b^'2*d - 2*q^'2*z*b^'2*d - 2*q^'2*z*b^'2 - q*b^'2*d + z*b^'2*d - z*b^'2) * hc + (-q^'8*z*b^'2*c - 2*q^'6*z*b^'2*c - q^'5*z^'2*b^'2*c + q^'5*b^'2*c - 6*q^'4*z*b^'2*c + q^'3*z^'2*b^'2*c - q^'3*b^'2*c - 2*q^'2*z*b^'2*c - z*b^'2*c) * hd

private theorem block_coeff_2 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    q^'12*a*b^'2*c*d - 3*q^'11*z*a*b^'2*c*d - q^'10*z^'3*b^'2*c*d + 3*q^'10*z^'2*a*b^'2*c*d - q^'10*z*b^'3*d - q^'9*z^'3*a*b^'2*c*d + q^'9*z^'2*b^'3*d - q^'9*z^'2*b^'2*c*d - 2*q^'9*z*a*b^'2*c*d - q^'9*b^'3*d - 2*q^'8*z^'3*b^'2*c*d + 4*q^'8*z^'2*a*b^'2*c*d - q^'8*z*b^'3*c + q^'8*z*b^'3*d - 2*q^'7*z^'3*a*b^'2*c*d + q^'7*z^'2*b^'3*c - 3*q^'7*z^'2*b^'2*c*d - q^'7*z^'2*b^'2*d + q^'7*z*a*b^'3*d - q^'7*z*a*b^'2*c*d + q^'7*z*a*b^'2*d - q^'7*b^'3*c - 2*q^'6*z^'3*b^'2*c*d + q^'6*z^'3*b^'2*d - q^'6*z^'2*a*b^'3*d + 3*q^'6*z^'2*a*b^'2*c*d - 2*q^'6*z^'2*a*b^'2*d + q^'6*z*b^'3*c - q^'6*z*b^'3*d - q^'6*z*b^'2*c*d - q^'6*z*b^'2*d + q^'6*a*b^'3*d + q^'6*a*b^'2*d - 2*q^'5*z^'3*a*b^'2*c*d + q^'5*z^'3*a*b^'2*d + q^'5*z^'2*b^'3*d - 4*q^'5*z^'2*b^'2*c*d + q^'5*z*a*b^'3*c - q^'5*z*a*b^'3*d - 2*q^'5*z*a*b^'2*d - q^'5*b^'3*d - q^'4*z^'3*b^'2*c*d + q^'4*z^'3*b^'2*d - q^'4*z^'2*a*b^'3*c + q^'4*z^'2*a*b^'2*c*d + q^'4*z*b^'3*d - 2*q^'4*z*b^'2*c*d - 2*q^'4*z*b^'2*d + q^'4*a*b^'3*c - q^'3*z^'3*a*b^'2*c*d + q^'3*z^'3*a*b^'2*d - 3*q^'3*z^'2*b^'2*c*d + 2*q^'3*z^'2*b^'2*d - q^'3*z*a*b^'3*c + q^'3*z*a*b^'3*d - q^'3*z*a*b^'2*d - q^'3*b^'2*d - q^'2*z^'2*a*b^'3*d + q^'2*z^'2*a*b^'2*d - 3*q^'2*z*b^'2*c*d + q^'2*z*b^'2*d + q^'2*a*b^'3*d - q*z*a*b^'3*d - q*b^'2*c*d + z = 0 := by
  linear_combination (norm := ring1) (q^'11*b^'2*c*d - 3*q^'10*z*b^'2*c*d + 3*q^'9*z^'2*b^'2*c*d - q^'8*z^'3*b^'2*c*d - 2*q^'8*z*b^'2*c*d + 4*q^'7*z^'2*b^'2*c*d - 2*q^'6*z^'3*b^'2*c*d + q^'6*z*b^'3*d - q^'6*z*b^'2*c*d + q^'6*z*b^'2*d - q^'5*z^'2*b^'3*d + 3*q^'5*z^'2*b^'2*c*d - 2*q^'5*z^'2*b^'2*d + q^'5*b^'3*d + q^'5*b^'2*d - 2*q^'4*z^'3*b^'2*c*d + q^'4*z^'3*b^'2*d + q^'4*z*b^'3*c - q^'4*z*b^'3*d - 2*q^'4*z*b^'2*d - q^'3*z^'2*b^'3*c + q^'3*z^'2*b^'2*c*d + q^'3*b^'3*c - q^'2*z^'3*b^'2*c*d + q^'2*z^'3*b^'2*d - q^'2*z*b^'3*c + q^'2*z*b^'3*d - q^'2*z*b^'2*d - q*z^'2*b^'3*d + q*z^'2*b^'2*d + q*b^'3*d - z*b^'3*d) * ha + (-q^'8*z*b^'2*d + q^'7*z^'2*b^'2*d - q^'7*b^'2*d - q^'6*z*b^'2*c + 2*q^'6*z*b^'2*d + q^'5*z^'2*b^'2*c - q^'5*z^'2*b^'2*d - q^'5*b^'2*c + q^'5*b^'2*d + 2*q^'4*z*b^'2*c - 2*q^'4*z*b^'2*d - q^'3*z^'2*b^'2*c + q^'3*z^'2*b^'2*d + q^'3*b^'2*c - q^'3*b^'2*d - q^'2*z*b^'2*c + 2*q^'2*z*b^'2*d - q^'2*z*b - q*z^'2*b^'2*d + q*b^'2*d - z*b^'2*d - z*b - z) * hb + (q^'8*z*b^'2*d + q^'7*b^'2*d - q^'6*z^'3*b^'2*d - 2*q^'6*z*b^'2*d + 3*q^'5*z^'2*b^'2*d - 2*q^'5*b^'2*d - 2*q^'4*z^'3*b^'2*d + 6*q^'4*z*b^'2*d - q^'4*z*b^'2 - 3*q^'3*z^'2*b^'2*d + 2*q^'3*b^'2*d - q^'2*z^'3*b^'2*d - 2*q^'2*z*b^'2*d - 2*q^'2*z*b^'2 - q*b^'2*d + z*b^'2*d - z*b^'2) * hc + (-q^'8*z*b^'2*c - 2*q^'6*z*b^'2*c - q^'5*z^'2*b^'2*c + q^'5*b^'2*c - 6*q^'4*z*b^'2*c + q^'3*z^'2*b^'2*c - q^'3*b^'2*c - 2*q^'2*z*b^'2*c - z*b^'2*c) * hd

private theorem block_coeff_3 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'12*a^'2*b^'2*c*d - q^'11*z^'3*b^'2*c*d + 3*q^'11*z*a^'2*b^'2*c*d - 3*q^'10*z^'2*a^'2*b^'2*c*d - q^'10*z^'2*b^'2*c*d + q^'9*z^'3*a^'2*b^'2*c*d - 2*q^'9*z^'3*b^'2*c*d + 2*q^'9*z*a^'2*b^'2*c*d + q^'9*z*b^'3*d - 4*q^'8*z^'2*a^'2*b^'2*c*d - q^'8*z^'2*b^'3*d - 3*q^'8*z^'2*b^'2*c*d - q^'8*z^'2*b^'2*d + q^'8*b^'3*d + 2*q^'7*z^'3*a^'2*b^'2*c*d - 2*q^'7*z^'3*b^'2*c*d + q^'7*z^'3*b^'2*d + q^'7*z*a^'2*b^'2*c*d - q^'7*z*a^'2*b^'2*d + q^'7*z*b^'3*c - q^'7*z*b^'2*c*d - q^'7*z*b^'2*d - 3*q^'6*z^'2*a^'2*b^'2*c*d + 2*q^'6*z^'2*a^'2*b^'2*d - q^'6*z^'2*b^'3*c - q^'6*z^'2*b^'3*d - 4*q^'6*z^'2*b^'2*c*d - q^'6*a^'2*b^'2*d + q^'6*b^'3*c + q^'6*b^'3*d + 2*q^'5*z^'3*a^'2*b^'2*c*d - q^'5*z^'3*a^'2*b^'2*d - q^'5*z^'3*b^'2*c*d + q^'5*z^'3*b^'2*d + 2*q^'5*z*a^'2*b^'2*d - 2*q^'5*z*b^'2*c*d - 2*q^'5*z*b^'2*d - q^'4*z^'2*a^'2*b^'2*c*d - q^'4*z^'2*b^'3*c - q^'4*z^'2*b^'3*d - 3*q^'4*z^'2*b^'2*c*d + 2*q^'4*z^'2*b^'2*d + q^'4*b^'3*c + q^'4*b^'3*d - q^'4*b^'2*d + q^'3*z^'3*a^'2*b^'2*c*d - q^'3*z^'3*a^'2*b^'2*d + q^'3*z*a^'2*b^'2*d - q^'3*z*b^'3*c - 3*q^'3*z*b^'2*c*d + q^'3*z*b^'2*d - q^'2*z^'2*a^'2*b^'2*d - q^'2*z^'2*b^'3*d + q^'2*b^'3*d - q^'2*b^'2*c*d - q*z*b^'3*d + z^'2 = 0 := by
  linear_combination (norm := ring1) (-q^'11*a*b^'2*c*d + 3*q^'10*z*a*b^'2*c*d - q^'10*b^'2*c*d - 3*q^'9*z^'2*a*b^'2*c*d + 3*q^'9*z*b^'2*c*d + q^'8*z^'3*a*b^'2*c*d - 3*q^'8*z^'2*b^'2*c*d + 2*q^'8*z*a*b^'2*c*d + q^'7*z^'3*b^'2*c*d - 4*q^'7*z^'2*a*b^'2*c*d + 2*q^'7*z*b^'2*c*d + 2*q^'6*z^'3*a*b^'2*c*d - 4*q^'6*z^'2*b^'2*c*d + q^'6*z*a*b^'2*c*d - q^'6*z*a*b^'2*d + 2*q^'5*z^'3*b^'2*c*d - 3*q^'5*z^'2*a*b^'2*c*d + 2*q^'5*z^'2*a*b^'2*d + q^'5*z*b^'2*c*d - q^'5*z*b^'2*d - q^'5*a*b^'2*d + 2*q^'4*z^'3*a*b^'2*c*d - q^'4*z^'3*a*b^'2*d - 3*q^'4*z^'2*b^'2*c*d + 2*q^'4*z^'2*b^'2*d + 2*q^'4*z*a*b^'2*d - q^'4*b^'2*d + 2*q^'3*z^'3*b^'2*c*d - q^'3*z^'3*b^'2*d - q^'3*z^'2*a*b^'2*c*d + 2*q^'3*z*b^'2*d + q^'2*z^'3*a*b^'2*c*d - q^'2*z^'3*a*b^'2*d - q^'2*z^'2*b^'2*c*d + q^'2*z*a*b^'2*d + q*z^'3*b^'2*c*d - q*z^'3*b^'2*d - q*z^'2*a*b^'2*d + q*z*b^'2*d - z^'2*b^'2*d) * ha + (q^'7*z*b^'2*d - q^'6*z^'2*b^'2*d + q^'6*b^'2*d + q^'5*z*b^'2*c - q^'5*z*b^'2*d - q^'4*z^'2*b^'2*c + q^'4*b^'2*c - q^'3*z*b^'2*c + q^'3*z*b^'2*d - q^'2*z^'2*b^'2*d - q^'2*z^'2*b + q^'2*b^'2*d - q*z*b^'2*d - z^'2*b - z^'2) * hb + (q^'8*z^'2*b^'2*d - q^'7*z^'3*b^'2*d + q^'6*z^'2*b^'2*d - q^'6*b^'2*d - q^'5*z^'3*b^'2*d + 4*q^'5*z*b^'2*d - 4*q^'4*z^'2*b^'2*d - q^'4*z^'2*b^'2 + 2*q^'4*b^'2*d + q^'3*z^'3*b^'2*d - 4*q^'3*z*b^'2*d + q^'2*z^'2*b^'2*d - 2*q^'2*z^'2*b^'2 - q^'2*b^'2*d + q*z^'3*b^'2*d + z^'2*b^'2*d - z^'2*b^'2) * hc + (-q^'8*z^'2*b^'2*c - 3*q^'6*z^'2*b^'2*c - q^'5*z*b^'2*c - 3*q^'4*z^'2*b^'2*c - q^'4*b^'2*c + q^'3*z*b^'2*c - 3*q^'2*z^'2*b^'2*c - z^'2*b^'2*c) * hd

private theorem block_coeff_4 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'12*a^'2*b^'2*c*d - q^'11*z^'3*b^'2*c*d + 3*q^'11*z*a^'2*b^'2*c*d - 3*q^'10*z^'2*a^'2*b^'2*c*d - q^'10*z^'2*b^'2*c*d + q^'9*z^'3*a^'2*b^'2*c*d - 2*q^'9*z^'3*b^'2*c*d + 2*q^'9*z*a^'2*b^'2*c*d + q^'9*z*b^'3*d - 4*q^'8*z^'2*a^'2*b^'2*c*d - q^'8*z^'2*b^'3*d - 3*q^'8*z^'2*b^'2*c*d - q^'8*z^'2*b^'2*d + q^'8*b^'3*d + 2*q^'7*z^'3*a^'2*b^'2*c*d - 2*q^'7*z^'3*b^'2*c*d + q^'7*z^'3*b^'2*d + q^'7*z*a^'2*b^'2*c*d - q^'7*z*a^'2*b^'2*d + q^'7*z*b^'3*c - q^'7*z*b^'2*c*d - q^'7*z*b^'2*d - 3*q^'6*z^'2*a^'2*b^'2*c*d + 2*q^'6*z^'2*a^'2*b^'2*d - q^'6*z^'2*b^'3*c - q^'6*z^'2*b^'3*d - 4*q^'6*z^'2*b^'2*c*d - q^'6*a^'2*b^'2*d + q^'6*b^'3*c + q^'6*b^'3*d + 2*q^'5*z^'3*a^'2*b^'2*c*d - q^'5*z^'3*a^'2*b^'2*d - q^'5*z^'3*b^'2*c*d + q^'5*z^'3*b^'2*d + 2*q^'5*z*a^'2*b^'2*d - 2*q^'5*z*b^'2*c*d - 2*q^'5*z*b^'2*d - q^'4*z^'2*a^'2*b^'2*c*d - q^'4*z^'2*b^'3*c - q^'4*z^'2*b^'3*d - 3*q^'4*z^'2*b^'2*c*d + 2*q^'4*z^'2*b^'2*d + q^'4*b^'3*c + q^'4*b^'3*d - q^'4*b^'2*d + q^'3*z^'3*a^'2*b^'2*c*d - q^'3*z^'3*a^'2*b^'2*d + q^'3*z*a^'2*b^'2*d - q^'3*z*b^'3*c - 3*q^'3*z*b^'2*c*d + q^'3*z*b^'2*d - q^'2*z^'2*a^'2*b^'2*d - q^'2*z^'2*b^'3*d + q^'2*b^'3*d - q^'2*b^'2*c*d - q*z*b^'3*d + z^'2 = 0 := by
  linear_combination (norm := ring1) (-q^'11*a*b^'2*c*d + 3*q^'10*z*a*b^'2*c*d - q^'10*b^'2*c*d - 3*q^'9*z^'2*a*b^'2*c*d + 3*q^'9*z*b^'2*c*d + q^'8*z^'3*a*b^'2*c*d - 3*q^'8*z^'2*b^'2*c*d + 2*q^'8*z*a*b^'2*c*d + q^'7*z^'3*b^'2*c*d - 4*q^'7*z^'2*a*b^'2*c*d + 2*q^'7*z*b^'2*c*d + 2*q^'6*z^'3*a*b^'2*c*d - 4*q^'6*z^'2*b^'2*c*d + q^'6*z*a*b^'2*c*d - q^'6*z*a*b^'2*d + 2*q^'5*z^'3*b^'2*c*d - 3*q^'5*z^'2*a*b^'2*c*d + 2*q^'5*z^'2*a*b^'2*d + q^'5*z*b^'2*c*d - q^'5*z*b^'2*d - q^'5*a*b^'2*d + 2*q^'4*z^'3*a*b^'2*c*d - q^'4*z^'3*a*b^'2*d - 3*q^'4*z^'2*b^'2*c*d + 2*q^'4*z^'2*b^'2*d + 2*q^'4*z*a*b^'2*d - q^'4*b^'2*d + 2*q^'3*z^'3*b^'2*c*d - q^'3*z^'3*b^'2*d - q^'3*z^'2*a*b^'2*c*d + 2*q^'3*z*b^'2*d + q^'2*z^'3*a*b^'2*c*d - q^'2*z^'3*a*b^'2*d - q^'2*z^'2*b^'2*c*d + q^'2*z*a*b^'2*d + q*z^'3*b^'2*c*d - q*z^'3*b^'2*d - q*z^'2*a*b^'2*d + q*z*b^'2*d - z^'2*b^'2*d) * ha + (q^'7*z*b^'2*d - q^'6*z^'2*b^'2*d + q^'6*b^'2*d + q^'5*z*b^'2*c - q^'5*z*b^'2*d - q^'4*z^'2*b^'2*c + q^'4*b^'2*c - q^'3*z*b^'2*c + q^'3*z*b^'2*d - q^'2*z^'2*b^'2*d - q^'2*z^'2*b + q^'2*b^'2*d - q*z*b^'2*d - z^'2*b - z^'2) * hb + (q^'8*z^'2*b^'2*d - q^'7*z^'3*b^'2*d + q^'6*z^'2*b^'2*d - q^'6*b^'2*d - q^'5*z^'3*b^'2*d + 4*q^'5*z*b^'2*d - 4*q^'4*z^'2*b^'2*d - q^'4*z^'2*b^'2 + 2*q^'4*b^'2*d + q^'3*z^'3*b^'2*d - 4*q^'3*z*b^'2*d + q^'2*z^'2*b^'2*d - 2*q^'2*z^'2*b^'2 - q^'2*b^'2*d + q*z^'3*b^'2*d + z^'2*b^'2*d - z^'2*b^'2) * hc + (-q^'8*z^'2*b^'2*c - 3*q^'6*z^'2*b^'2*c - q^'5*z*b^'2*c - 3*q^'4*z^'2*b^'2*c - q^'4*b^'2*c + q^'3*z*b^'2*c - 3*q^'2*z^'2*b^'2*c - z^'2*b^'2*c) * hd

private theorem block_coeff_5 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'12*z^'3*b^'2*c*d + q^'12*a^'3*b^'2*c*d - q^'11*z^'2*b^'2*c*d - 3*q^'11*z*a^'3*b^'2*c*d - 2*q^'10*z^'3*b^'2*c*d + 3*q^'10*z^'2*a^'3*b^'2*c*d - q^'9*z^'3*a^'3*b^'2*c*d - 3*q^'9*z^'2*b^'2*c*d - q^'9*z^'2*b^'2*d - 2*q^'9*z*a^'3*b^'2*c*d - 2*q^'8*z^'3*b^'2*c*d + q^'8*z^'3*b^'2*d + 4*q^'8*z^'2*a^'3*b^'2*c*d - q^'8*z*b^'2*c*d - q^'8*z*b^'2*d - 2*q^'7*z^'3*a^'3*b^'2*c*d - 4*q^'7*z^'2*b^'2*c*d - q^'7*z*a^'3*b^'2*c*d + q^'7*z*a^'3*b^'2*d - q^'6*z^'3*b^'2*c*d + q^'6*z^'3*b^'2*d + 3*q^'6*z^'2*a^'3*b^'2*c*d - 2*q^'6*z^'2*a^'3*b^'2*d - 2*q^'6*z*b^'2*c*d - 2*q^'6*z*b^'2*d + q^'6*a^'3*b^'2*d - 2*q^'5*z^'3*a^'3*b^'2*c*d + q^'5*z^'3*a^'3*b^'2*d - 3*q^'5*z^'2*b^'2*c*d + 2*q^'5*z^'2*b^'2*d - 2*q^'5*z*a^'3*b^'2*d - q^'5*b^'2*d + q^'4*z^'2*a^'3*b^'2*c*d - 3*q^'4*z*b^'2*c*d + q^'4*z*b^'2*d - q^'3*z^'3*a^'3*b^'2*c*d + q^'3*z^'3*a^'3*b^'2*d - q^'3*z*a^'3*b^'2*d - q^'3*b^'2*c*d + q^'2*z^'2*a^'3*b^'2*d + q*z^'2 - z^'2*a + z = 0 := by
  linear_combination (norm := ring1) (q^'11*a^'2*b^'2*c*d - 3*q^'10*z*a^'2*b^'2*c*d + q^'10*a*b^'2*c*d + 3*q^'9*z^'2*a^'2*b^'2*c*d + q^'9*z^'2*b^'2*d - 3*q^'9*z*a*b^'2*c*d + q^'9*b^'2*c*d - q^'8*z^'3*a^'2*b^'2*c*d + 3*q^'8*z^'2*a*b^'2*c*d - 2*q^'8*z*a^'2*b^'2*c*d - 3*q^'8*z*b^'2*c*d + q^'8*z*b^'2*d - q^'7*z^'3*a*b^'2*c*d + 4*q^'7*z^'2*a^'2*b^'2*c*d + 3*q^'7*z^'2*b^'2*c*d + q^'7*z^'2*b^'2*d - 2*q^'7*z*a*b^'2*c*d - 2*q^'6*z^'3*a^'2*b^'2*c*d - q^'6*z^'3*b^'2*c*d + 4*q^'6*z^'2*a*b^'2*c*d - q^'6*z*a^'2*b^'2*c*d + q^'6*z*a^'2*b^'2*d - 2*q^'6*z*b^'2*c*d + 2*q^'6*z*b^'2*d - 2*q^'5*z^'3*a*b^'2*c*d + 3*q^'5*z^'2*a^'2*b^'2*c*d - 2*q^'5*z^'2*a^'2*b^'2*d + 4*q^'5*z^'2*b^'2*c*d - q^'5*z*a*b^'2*c*d + q^'5*z*a*b^'2*d + q^'5*a^'2*b^'2*d - 2*q^'4*z^'3*a^'2*b^'2*c*d + q^'4*z^'3*a^'2*b^'2*d - 2*q^'4*z^'3*b^'2*c*d + 3*q^'4*z^'2*a*b^'2*c*d - 2*q^'4*z^'2*a*b^'2*d - 2*q^'4*z*a^'2*b^'2*d - q^'4*z*b^'2*c*d + 3*q^'4*z*b^'2*d + q^'4*a*b^'2*d - 2*q^'3*z^'3*a*b^'2*c*d + q^'3*z^'3*a*b^'2*d + q^'3*z^'2*a^'2*b^'2*c*d + 3*q^'3*z^'2*b^'2*c*d - 2*q^'3*z^'2*b^'2*d - 2*q^'3*z*a*b^'2*d + q^'3*b^'2*d - q^'2*z^'3*a^'2*b^'2*c*d + q^'2*z^'3*a^'2*b^'2*d - 2*q^'2*z^'3*b^'2*c*d + q^'2*z^'3*b^'2*d + q^'2*z^'2*a*b^'2*c*d - q^'2*z*a^'2*b^'2*d - q*z^'3*a*b^'2*c*d + q*z^'3*a*b^'2*d + q*z^'2*a^'2*b^'2*d + q*z^'2*b^'2*c*d - q*z^'2*b^'2*d - q*z^'2 - q*z*a*b^'2*d - z^'3*b^'2*c*d + z^'3*b^'2*d + z^'2*a*b^'2*d - z) * ha + (-q^'8*z^'2*a*b*d - q^'7*z*a*b*d - q^'6*z^'2*a*d - q^'5*z*a*b*d - q^'5*z*a*d + q^'4*z^'2*a*d - q^'3*z*a*b*d - q^'2*z^'2*a*d - q*z*a*b*d - q*z*a*d + z^'2*a*b*d + z^'2*a*d) * hb + (-q^'8*z^'3*b^'2*d - q^'7*z^'2*b^'2*d - q^'6*z^'3*b^'2*d - 2*q^'5*z^'2*b^'2*d + q^'5*b^'2*d - 4*q^'4*z*b^'2*d + 2*q^'3*z^'2*b^'2*d - q^'3*b^'2*d - q^'2*z^'3*b^'2*d + q*z^'2*b^'2*d - z^'3*b^'2*d) * hc + (-q^'2*z^'2*a - q*z*a + z^'2*a) * hd

private theorem block_coeff_6 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'12*z*b^'2*c*d + q^'12*a*b^'2*c*d + q^'11*z^'2*b^'2*c*d - 3*q^'11*z*a*b^'2*c*d - q^'11*b^'2*c*d - q^'10*z^'3*b^'2*c*d + 3*q^'10*z^'2*a*b^'2*c*d + q^'10*z*b^'2*c*d - q^'9*z^'3*a*b^'2*c*d - q^'9*z^'2*b^'2*c*d - 2*q^'9*z*a*b^'2*c*d - 2*q^'8*z^'3*b^'2*c*d + 4*q^'8*z^'2*a*b^'2*c*d - q^'8*z*b^'2*c*d - 2*q^'7*z^'3*a*b^'2*c*d - 2*q^'7*z^'2*b^'2*c*d - q^'7*z^'2*b^'2*d + q^'7*z*a*b^'2*d - q^'7*b^'2*c*d - 2*q^'6*z^'3*b^'2*c*d + q^'6*z^'3*b^'2*d + 2*q^'6*z^'2*a*b^'2*c*d - 2*q^'6*z^'2*a*b^'2*d - q^'6*z*b^'2*c - q^'6*z*b^'2*d + q^'6*a*b^'2*c*d + q^'6*a*b^'2*d - 2*q^'5*z^'3*a*b^'2*c*d + q^'5*z^'3*a*b^'2*d - 4*q^'5*z^'2*b^'2*c*d + q^'5*z^'2*b^'2*c - q^'5*z*a*b^'2*c*d + q^'5*z*a*b^'2*c - 2*q^'5*z*a*b^'2*d - q^'5*b^'2*c - q^'4*z^'3*b^'2*c*d + q^'4*z^'3*b^'2*d + q^'4*z^'2*a*b^'2*c*d - q^'4*z^'2*a*b^'2*c - 2*q^'4*z*b^'2*c*d + q^'4*z*b^'2*c - 2*q^'4*z*b^'2*d + q^'4*a*b^'2*c - q^'3*z^'3*a*b^'2*c*d + q^'3*z^'3*a*b^'2*d - 3*q^'3*z^'2*b^'2*c*d + 2*q^'3*z^'2*b^'2*d + q^'3*z*a*b^'2*c*d - q^'3*z*a*b^'2*c - q^'3*z*a*b^'2*d - q^'3*b^'2*d - q^'2*z^'2*a*b^'2*c*d + q^'2*z^'2*a*b^'2*d - 3*q^'2*z*b^'2*c*d + q^'2*z*b^'2*d + q^'2*a*b^'2*c*d - q*z*a*b^'2*c*d - q*b^'2*c*d + z = 0 := by
  linear_combination (norm := ring1) (q^'11*b^'2*c*d - 3*q^'10*z*b^'2*c*d + 3*q^'9*z^'2*b^'2*c*d - q^'8*z^'3*b^'2*c*d - 2*q^'8*z*b^'2*c*d + 4*q^'7*z^'2*b^'2*c*d - 2*q^'6*z^'3*b^'2*c*d + q^'6*z*b^'2*d + 2*q^'5*z^'2*b^'2*c*d - 2*q^'5*z^'2*b^'2*d + q^'5*b^'2*c*d + q^'5*b^'2*d - 2*q^'4*z^'3*b^'2*c*d + q^'4*z^'3*b^'2*d - q^'4*z*b^'2*c*d + q^'4*z*b^'2*c - 2*q^'4*z*b^'2*d + q^'3*z^'2*b^'2*c*d - q^'3*z^'2*b^'2*c + q^'3*b^'2*c - q^'2*z^'3*b^'2*c*d + q^'2*z^'3*b^'2*d + q^'2*z*b^'2*c*d - q^'2*z*b^'2*c - q^'2*z*b^'2*d - q*z^'2*b^'2*c*d + q*z^'2*b^'2*d + q*b^'2*c*d - z*b^'2*c*d) * ha + (-q^'2*z*b - z*b - z) * hb + (q^'7*z^'2*b^'2*d - q^'6*z^'3*b^'2*d + 2*q^'5*z^'2*b^'2*d - q^'5*b^'2*d - 2*q^'4*z^'3*b^'2*d + 4*q^'4*z*b^'2*d - q^'4*z*b^'2 - 2*q^'3*z^'2*b^'2*d + q^'3*b^'2*d - q^'2*z^'3*b^'2*d - 2*q^'2*z*b^'2 - q*z^'2*b^'2*d - z*b^'2) * hc + (-q^'8*z*b^'2*c - 2*q^'6*z*b^'2*c - q^'5*z^'2*b^'2*c + q^'5*b^'2*c - 6*q^'4*z*b^'2*c + q^'3*z^'2*b^'2*c - q^'3*b^'2*c - 2*q^'2*z*b^'2*c - z*b^'2*c) * hd

private theorem block_coeff_7 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'12*a^'2*b^'2*c*d - q^'11*z^'3*b^'2*c*d + 3*q^'11*z*a^'2*b^'2*c*d + q^'11*z*b^'2*c*d - 3*q^'10*z^'2*a^'2*b^'2*c*d + q^'10*z^'2*b^'3*c*d - q^'10*z^'2*b^'3*d - 3*q^'10*z^'2*b^'2*c*d + q^'10*b^'2*c*d + q^'9*z^'3*a^'2*b^'2*c*d - q^'9*z^'3*b^'3*c*d + q^'9*z^'3*b^'3*d - q^'9*z^'3*b^'2*c*d + 2*q^'9*z*a^'2*b^'2*c*d + 2*q^'9*z*b^'3*c*d - q^'9*z*b^'3*d - 2*q^'9*z*b^'2*c*d - 4*q^'8*z^'2*a^'2*b^'2*c*d - 2*q^'8*z^'2*b^'3*c*d - 3*q^'8*z^'2*b^'2*c*d + q^'8*b^'3*c*d + 2*q^'7*z^'3*a^'2*b^'2*c*d + q^'7*z^'3*b^'3*d - q^'7*z^'3*b^'2*c*d - q^'7*z*a^'2*b^'3*d + q^'7*z*a^'2*b^'2*c*d + q^'7*z*b^'3*c - 2*q^'7*z*b^'3*d - 2*q^'7*z*b^'2*c*d + 2*q^'6*z^'2*a^'2*b^'3*d - 3*q^'6*z^'2*a^'2*b^'2*c*d - 2*q^'6*z^'2*b^'3*c*d - q^'6*z^'2*b^'3*c + 2*q^'6*z^'2*b^'3*d - 2*q^'6*z^'2*b^'2*c*d - q^'6*a^'2*b^'3*d + q^'6*b^'3*c*d + q^'6*b^'3*c - q^'6*b^'3*d - q^'5*z^'3*a^'2*b^'3*d + 2*q^'5*z^'3*a^'2*b^'2*c*d + q^'5*z^'3*b^'3*c*d - 2*q^'5*z^'3*b^'2*c*d + 2*q^'5*z*a^'2*b^'3*d - 2*q^'5*z*b^'3*c*d + q^'5*z*b^'3*d - q^'5*z*b^'2*c*d - q^'4*z^'2*a^'2*b^'2*c*d + q^'4*z^'2*b^'3*c*d - q^'4*z^'2*b^'3*c - 3*q^'4*z^'2*b^'2*c*d + q^'4*b^'3*c - q^'3*z^'3*a^'2*b^'3*d + q^'3*z^'3*a^'2*b^'2*c*d - q^'3*z^'3*b^'2*c*d + q^'3*z*a^'2*b^'3*d - q^'3*z*b^'3*c - q^'3*z*b^'2*c*d - q^'2*z^'2*a^'2*b^'3*d - 2*q^'2*z^'2*b^'2*c*d - q*z*b^'2*c*d + z^'2 = 0 := by
  linear_combination (norm := ring1) (-q^'11*a*b^'2*c*d + 3*q^'10*z*a*b^'2*c*d - q^'10*b^'2*c*d - 3*q^'9*z^'2*a*b^'2*c*d + 3*q^'9*z*b^'2*c*d + q^'8*z^'3*a*b^'2*c*d - 3*q^'8*z^'2*b^'2*c*d + 2*q^'8*z*a*b^'2*c*d + q^'7*z^'3*b^'2*c*d - 4*q^'7*z^'2*a*b^'2*c*d + 2*q^'7*z*b^'2*c*d + 2*q^'6*z^'3*a*b^'2*c*d - 4*q^'6*z^'2*b^'2*c*d - q^'6*z*a*b^'3*d + q^'6*z*a*b^'2*c*d + 2*q^'5*z^'3*b^'2*c*d + 2*q^'5*z^'2*a*b^'3*d - 3*q^'5*z^'2*a*b^'2*c*d - q^'5*z*b^'3*d + q^'5*z*b^'2*c*d - q^'5*a*b^'3*d - q^'4*z^'3*a*b^'3*d + 2*q^'4*z^'3*a*b^'2*c*d + 2*q^'4*z^'2*b^'3*d - 3*q^'4*z^'2*b^'2*c*d + 2*q^'4*z*a*b^'3*d - q^'4*b^'3*d - q^'3*z^'3*b^'3*d + 2*q^'3*z^'3*b^'2*c*d - q^'3*z^'2*a*b^'2*c*d + 2*q^'3*z*b^'3*d - q^'2*z^'3*a*b^'3*d + q^'2*z^'3*a*b^'2*c*d - q^'2*z^'2*b^'2*c*d + q^'2*z*a*b^'3*d - q*z^'3*b^'3*d + q*z^'3*b^'2*c*d - q*z^'2*a*b^'3*d + q*z*b^'3*d - z^'2*b^'3*d) * ha + (q^'8*z^'2*b^'2*c*d - q^'8*z^'2*b^'2*d - q^'7*z^'3*b^'2*c*d + q^'7*z^'3*b^'2*d + 2*q^'7*z*b^'2*c*d - q^'7*z*b^'2*d - 3*q^'6*z^'2*b^'2*c*d + q^'6*z^'2*b^'2*d + q^'6*b^'2*c*d + q^'5*z^'3*b^'2*c*d - 2*q^'5*z*b^'2*c*d + q^'5*z*b^'2*c - q^'5*z*b^'2*d + q^'4*z^'2*b^'2*c*d - q^'4*z^'2*b^'2*c + q^'4*z^'2*b^'2*d + q^'4*b^'2*c - q^'4*b^'2*d - q^'3*z*b^'2*c + q^'3*z*b^'2*d + q^'2*z^'2*b^'2*d - q^'2*z^'2*b - q*z^'3*b^'2*d + q*z*b^'2*d - z^'2*b^'2*d - z^'2*b - z^'2) * hb + (q^'8*z^'2*b^'2*d - q^'7*z^'3*b^'2*d + q^'7*z*b^'2*d - q^'6*z^'2*b^'2*d + q^'5*z*b^'2*d - q^'4*z^'2*b^'2*d - q^'4*z^'2*b^'2 + q^'4*b^'2*d - q^'3*z*b^'2*d - q^'2*z^'2*b^'2*d - 2*q^'2*z^'2*b^'2 + q*z^'3*b^'2*d - q*z*b^'2*d + z^'2*b^'2*d - z^'2*b^'2) * hc + (-q^'8*z^'2*b^'2*c - 3*q^'6*z^'2*b^'2*c - q^'5*z*b^'2*c - 3*q^'4*z^'2*b^'2*c - q^'4*b^'2*c + q^'3*z*b^'2*c - 3*q^'2*z^'2*b^'2*c - z^'2*b^'2*c) * hd

private theorem block_coeff_8 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'12*z^'2*b^'2*c*d - q^'12*a^'2*b^'2*c*d + 3*q^'11*z*a^'2*b^'2*c*d - 3*q^'10*z^'2*a^'2*b^'2*c*d - 3*q^'10*z^'2*b^'2*c*d + q^'10*b^'2*c*d + q^'9*z^'3*a^'2*b^'2*c*d + 2*q^'9*z*a^'2*b^'2*c*d - 4*q^'9*z*b^'2*c*d - 4*q^'8*z^'2*a^'2*b^'2*c*d - q^'8*z^'2*b^'2*c*d - q^'8*b^'2*c*d + 2*q^'7*z^'3*a^'2*b^'2*c*d - q^'7*z^'3*b^'2*c*d - q^'7*z*b^'2*c*d - q^'7*z*b^'2*c + q^'7*z*b^'2*d - q^'6*z^'2*a^'2*b^'2*c*d - 2*q^'6*z^'2*b^'2*c*d + q^'6*z^'2*b^'2*c - q^'6*z^'2*b^'2*d - q^'6*a^'2*b^'2*c*d - q^'6*b^'2*c + q^'6*b^'2*d + q^'5*z^'3*a^'2*b^'2*c*d - 2*q^'5*z^'3*b^'2*c*d + 2*q^'5*z*a^'2*b^'2*c*d - q^'5*z*a^'2*b^'2*c - q^'5*z*b^'2*c*d + q^'5*z*b^'2*c - q^'5*z*b^'2*d - q^'4*z^'2*a^'2*b^'2*c*d + q^'4*z^'2*a^'2*b^'2*c - 3*q^'4*z^'2*b^'2*c*d - q^'4*a^'2*b^'2*c - q^'3*z^'3*b^'2*c*d + q^'3*z*a^'2*b^'2*c*d + q^'3*z*a^'2*b^'2*c - q^'3*z*b^'2*c*d + q^'3*z*b^'2*d - q^'2*z^'2*a^'2*b^'2*c*d - 2*q^'2*z^'2*b^'2*c*d - q^'2*z^'2*b^'2*d + q^'2*b^'2*d - q*z*b^'2*c*d - q*z*b^'2*d + z^'2 = 0 := by
  linear_combination (norm := ring1) (-q^'11*a*b^'2*c*d + 3*q^'10*z*a*b^'2*c*d - q^'10*b^'2*c*d - 3*q^'9*z^'2*a*b^'2*c*d + 3*q^'9*z*b^'2*c*d + q^'8*z^'3*a*b^'2*c*d - 3*q^'8*z^'2*b^'2*c*d + 2*q^'8*z*a*b^'2*c*d + q^'7*z^'3*b^'2*c*d - 4*q^'7*z^'2*a*b^'2*c*d + 2*q^'7*z*b^'2*c*d + 2*q^'6*z^'3*a*b^'2*c*d - 4*q^'6*z^'2*b^'2*c*d + 2*q^'5*z^'3*b^'2*c*d - q^'5*z^'2*a*b^'2*c*d - q^'5*a*b^'2*c*d + q^'4*z^'3*a*b^'2*c*d - q^'4*z^'2*b^'2*c*d + 2*q^'4*z*a*b^'2*c*d - q^'4*z*a*b^'2*c - q^'4*b^'2*c*d + q^'3*z^'3*b^'2*c*d - q^'3*z^'2*a*b^'2*c*d + q^'3*z^'2*a*b^'2*c + 2*q^'3*z*b^'2*c*d - q^'3*z*b^'2*c - q^'3*a*b^'2*c - q^'2*z^'2*b^'2*c*d + q^'2*z^'2*b^'2*c + q^'2*z*a*b^'2*c*d + q^'2*z*a*b^'2*c - q^'2*b^'2*c - q*z^'2*a*b^'2*c*d + q*z*b^'2*c*d + q*z*b^'2*c - z^'2*b^'2*c*d) * ha + (-q^'2*z^'2*b - z^'2*b - z^'2) * hb + (-q^'7*z*b^'2*d + q^'6*z^'2*b^'2*d - q^'6*b^'2*d + q^'5*z*b^'2*d - q^'4*z^'2*b^'2 - q^'3*z*b^'2*d + q^'2*z^'2*b^'2*d - 2*q^'2*z^'2*b^'2 - q^'2*b^'2*d + q*z*b^'2*d - z^'2*b^'2) * hc + (-q^'8*z^'2*b^'2*c + q^'7*z*b^'2*c - 4*q^'6*z^'2*b^'2*c + q^'6*b^'2*c - q^'5*z*b^'2*c - 4*q^'4*z^'2*b^'2*c + q^'3*z*b^'2*c - 4*q^'2*z^'2*b^'2*c + q^'2*b^'2*c - q*z*b^'2*c - z^'2*b^'2*c) * hd

private theorem block_coeff_9 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'12*a^'2*b^'2*c*d - q^'11*z^'3*b^'2*c*d + 3*q^'11*z*a^'2*b^'2*c*d + q^'11*z*b^'2*c*d - 3*q^'10*z^'2*a^'2*b^'2*c*d + q^'10*z^'2*b^'3*c*d - q^'10*z^'2*b^'3*d - 3*q^'10*z^'2*b^'2*c*d + q^'10*b^'2*c*d + q^'9*z^'3*a^'2*b^'2*c*d - q^'9*z^'3*b^'3*c*d + q^'9*z^'3*b^'3*d - q^'9*z^'3*b^'2*c*d + 2*q^'9*z*a^'2*b^'2*c*d + 2*q^'9*z*b^'3*c*d - q^'9*z*b^'3*d - 2*q^'9*z*b^'2*c*d - 4*q^'8*z^'2*a^'2*b^'2*c*d - 2*q^'8*z^'2*b^'3*c*d - 3*q^'8*z^'2*b^'2*c*d + q^'8*b^'3*c*d + 2*q^'7*z^'3*a^'2*b^'2*c*d + q^'7*z^'3*b^'3*d - q^'7*z^'3*b^'2*c*d - q^'7*z*a^'2*b^'3*d + q^'7*z*a^'2*b^'2*c*d + q^'7*z*b^'3*c - 2*q^'7*z*b^'3*d - 2*q^'7*z*b^'2*c*d + 2*q^'6*z^'2*a^'2*b^'3*d - 3*q^'6*z^'2*a^'2*b^'2*c*d - 2*q^'6*z^'2*b^'3*c*d - q^'6*z^'2*b^'3*c + 2*q^'6*z^'2*b^'3*d - 2*q^'6*z^'2*b^'2*c*d - q^'6*a^'2*b^'3*d + q^'6*b^'3*c*d + q^'6*b^'3*c - q^'6*b^'3*d - q^'5*z^'3*a^'2*b^'3*d + 2*q^'5*z^'3*a^'2*b^'2*c*d + q^'5*z^'3*b^'3*c*d - 2*q^'5*z^'3*b^'2*c*d + 2*q^'5*z*a^'2*b^'3*d - 2*q^'5*z*b^'3*c*d + q^'5*z*b^'3*d - q^'5*z*b^'2*c*d - q^'4*z^'2*a^'2*b^'2*c*d + q^'4*z^'2*b^'3*c*d - q^'4*z^'2*b^'3*c - 3*q^'4*z^'2*b^'2*c*d + q^'4*b^'3*c - q^'3*z^'3*a^'2*b^'3*d + q^'3*z^'3*a^'2*b^'2*c*d - q^'3*z^'3*b^'2*c*d + q^'3*z*a^'2*b^'3*d - q^'3*z*b^'3*c - q^'3*z*b^'2*c*d - q^'2*z^'2*a^'2*b^'3*d - 2*q^'2*z^'2*b^'2*c*d - q*z*b^'2*c*d + z^'2 = 0 := by
  linear_combination (norm := ring1) (-q^'11*a*b^'2*c*d + 3*q^'10*z*a*b^'2*c*d - q^'10*b^'2*c*d - 3*q^'9*z^'2*a*b^'2*c*d + 3*q^'9*z*b^'2*c*d + q^'8*z^'3*a*b^'2*c*d - 3*q^'8*z^'2*b^'2*c*d + 2*q^'8*z*a*b^'2*c*d + q^'7*z^'3*b^'2*c*d - 4*q^'7*z^'2*a*b^'2*c*d + 2*q^'7*z*b^'2*c*d + 2*q^'6*z^'3*a*b^'2*c*d - 4*q^'6*z^'2*b^'2*c*d - q^'6*z*a*b^'3*d + q^'6*z*a*b^'2*c*d + 2*q^'5*z^'3*b^'2*c*d + 2*q^'5*z^'2*a*b^'3*d - 3*q^'5*z^'2*a*b^'2*c*d - q^'5*z*b^'3*d + q^'5*z*b^'2*c*d - q^'5*a*b^'3*d - q^'4*z^'3*a*b^'3*d + 2*q^'4*z^'3*a*b^'2*c*d + 2*q^'4*z^'2*b^'3*d - 3*q^'4*z^'2*b^'2*c*d + 2*q^'4*z*a*b^'3*d - q^'4*b^'3*d - q^'3*z^'3*b^'3*d + 2*q^'3*z^'3*b^'2*c*d - q^'3*z^'2*a*b^'2*c*d + 2*q^'3*z*b^'3*d - q^'2*z^'3*a*b^'3*d + q^'2*z^'3*a*b^'2*c*d - q^'2*z^'2*b^'2*c*d + q^'2*z*a*b^'3*d - q*z^'3*b^'3*d + q*z^'3*b^'2*c*d - q*z^'2*a*b^'3*d + q*z*b^'3*d - z^'2*b^'3*d) * ha + (q^'8*z^'2*b^'2*c*d - q^'8*z^'2*b^'2*d - q^'7*z^'3*b^'2*c*d + q^'7*z^'3*b^'2*d + 2*q^'7*z*b^'2*c*d - q^'7*z*b^'2*d - 3*q^'6*z^'2*b^'2*c*d + q^'6*z^'2*b^'2*d + q^'6*b^'2*c*d + q^'5*z^'3*b^'2*c*d - 2*q^'5*z*b^'2*c*d + q^'5*z*b^'2*c - q^'5*z*b^'2*d + q^'4*z^'2*b^'2*c*d - q^'4*z^'2*b^'2*c + q^'4*z^'2*b^'2*d + q^'4*b^'2*c - q^'4*b^'2*d - q^'3*z*b^'2*c + q^'3*z*b^'2*d + q^'2*z^'2*b^'2*d - q^'2*z^'2*b - q*z^'3*b^'2*d + q*z*b^'2*d - z^'2*b^'2*d - z^'2*b - z^'2) * hb + (q^'8*z^'2*b^'2*d - q^'7*z^'3*b^'2*d + q^'7*z*b^'2*d - q^'6*z^'2*b^'2*d + q^'5*z*b^'2*d - q^'4*z^'2*b^'2*d - q^'4*z^'2*b^'2 + q^'4*b^'2*d - q^'3*z*b^'2*d - q^'2*z^'2*b^'2*d - 2*q^'2*z^'2*b^'2 + q*z^'3*b^'2*d - q*z*b^'2*d + z^'2*b^'2*d - z^'2*b^'2) * hc + (-q^'8*z^'2*b^'2*c - 3*q^'6*z^'2*b^'2*c - q^'5*z*b^'2*c - 3*q^'4*z^'2*b^'2*c - q^'4*b^'2*c + q^'3*z*b^'2*c - 3*q^'2*z^'2*b^'2*c - z^'2*b^'2*c) * hd

private theorem block_coeff_10 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'12*z^'3*b^'2*c*d + q^'12*a^'3*b^'2*c*d + q^'11*z^'2*b^'3*c*d - q^'11*z^'2*b^'2*c*d - 3*q^'11*z*a^'3*b^'2*c*d - q^'10*z^'3*b^'3*c*d - 2*q^'10*z^'3*b^'2*c*d + 3*q^'10*z^'2*a^'3*b^'2*c*d + q^'10*z*b^'3*c*d - q^'10*z*b^'2*c*d - q^'9*z^'3*a^'3*b^'2*c*d + q^'9*z^'2*b^'3*d - q^'9*z^'2*b^'2*c*d - 2*q^'9*z*a^'3*b^'2*c*d - q^'9*b^'2*c*d - q^'8*z^'3*b^'3*c*d - q^'8*z^'3*b^'3*d - 3*q^'8*z^'3*b^'2*c*d + 4*q^'8*z^'2*a^'3*b^'2*c*d + q^'8*z*b^'3*c*d + q^'8*z*b^'3*d + q^'8*z*b^'2*c*d - 2*q^'7*z^'3*a^'3*b^'2*c*d - 3*q^'7*z^'2*b^'2*c*d - q^'7*z*a^'3*b^'2*c*d - q^'7*z*a*b^'3*d - q^'6*z^'3*b^'3*c*d - q^'6*z^'3*b^'3*d - 3*q^'6*z^'3*b^'2*c*d + 3*q^'6*z^'2*a^'3*b^'2*c*d + 2*q^'6*z^'2*a*b^'3*d + q^'6*z*b^'3*c*d + 2*q^'6*z*b^'3*d - q^'6*a*b^'3*d - 2*q^'5*z^'3*a^'3*b^'2*c*d - q^'5*z^'3*a*b^'3*d - 2*q^'5*z^'2*b^'3*d - 4*q^'5*z^'2*b^'2*c*d + 2*q^'5*z*a*b^'3*d + q^'5*b^'3*d - q^'4*z^'3*b^'3*c*d - q^'4*z^'3*b^'2*c*d + q^'4*z^'2*a^'3*b^'2*c*d + q^'4*z*b^'3*c*d - q^'4*z*b^'3*d - q^'4*z*b^'2*c*d - q^'3*z^'3*a^'3*b^'2*c*d - q^'3*z^'3*a*b^'3*d - q^'3*z^'2*b^'3*c*d - 2*q^'3*z^'2*b^'2*c*d + q^'3*z*a*b^'3*d - q^'2*z^'2*a*b^'3*d - q^'2*z*b^'2*c*d + z^'3 = 0 := by
  linear_combination (norm := ring1) (q^'11*a^'2*b^'2*c*d - 3*q^'10*z*a^'2*b^'2*c*d + q^'10*a*b^'2*c*d + 3*q^'9*z^'2*a^'2*b^'2*c*d - 3*q^'9*z*a*b^'2*c*d + q^'9*b^'2*c*d - q^'8*z^'3*a^'2*b^'2*c*d + 3*q^'8*z^'2*a*b^'2*c*d - 2*q^'8*z*a^'2*b^'2*c*d - 3*q^'8*z*b^'2*c*d - q^'7*z^'3*a*b^'2*c*d + 4*q^'7*z^'2*a^'2*b^'2*c*d + 3*q^'7*z^'2*b^'2*c*d - 2*q^'7*z*a*b^'2*c*d - 2*q^'6*z^'3*a^'2*b^'2*c*d - q^'6*z^'3*b^'2*c*d + 4*q^'6*z^'2*a*b^'2*c*d - q^'6*z*a^'2*b^'2*c*d - q^'6*z*b^'3*d - 2*q^'6*z*b^'2*c*d - 2*q^'5*z^'3*a*b^'2*c*d + 3*q^'5*z^'2*a^'2*b^'2*c*d + 2*q^'5*z^'2*b^'3*d + 4*q^'5*z^'2*b^'2*c*d - q^'5*z*a*b^'2*c*d - q^'5*b^'3*d - 2*q^'4*z^'3*a^'2*b^'2*c*d - q^'4*z^'3*b^'3*d - 2*q^'4*z^'3*b^'2*c*d + 3*q^'4*z^'2*a*b^'2*c*d + 2*q^'4*z*b^'3*d - q^'4*z*b^'2*c*d - 2*q^'3*z^'3*a*b^'2*c*d + q^'3*z^'2*a^'2*b^'2*c*d + 3*q^'3*z^'2*b^'2*c*d - q^'2*z^'3*a^'2*b^'2*c*d - q^'2*z^'3*b^'3*d - 2*q^'2*z^'3*b^'2*c*d + q^'2*z^'2*a*b^'2*c*d + q^'2*z*b^'3*d - q*z^'3*a*b^'2*c*d - q*z^'2*b^'3*d + q*z^'2*b^'2*c*d - z^'3*b^'2*c*d) * ha + (q^'9*z^'2*b^'2*c*d - q^'8*z^'3*b^'2*c*d + q^'8*z*b^'2*c*d - q^'7*z^'2*b^'2*c*d + q^'7*z^'2*b^'2*d - q^'6*z^'3*b^'2*d - q^'6*z^'3*b*d + q^'6*z*b^'2*d + q^'5*z^'2*b^'2*c*d - q^'5*z^'2*b^'2*d - q^'4*z^'3*b^'2*c*d - q^'4*z^'3*b*d - q^'4*z^'3*d + q^'4*z*b^'2*c*d - q^'3*z^'2*b^'2*c*d + q^'3*z^'2*b^'2*d - q^'2*z^'3*b^'2*d - q^'2*z^'3*b*d + q^'2*z*b^'2*d - q*z^'2*b^'2*d - z^'3*b*d - z^'3*d) * hb + (-q^'8*z^'3*b^'2*d - q^'7*z^'2*b^'2*d - q^'6*z^'3*b^'2*d - q^'6*z*b^'2*d + q^'5*z^'2*b^'2*d - 2*q^'4*z^'3*b^'2*d - q^'3*z^'2*b^'2*d - q^'2*z^'3*b^'2*d - q^'2*z*b^'2*d + q*z^'2*b^'2*d - z^'3*b^'2*d) * hc + (-z^'3) * hd

private theorem block_coeff_11 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'12*z^'3*b^'2*c*d + q^'12*a^'3*b^'2*c*d + q^'11*z^'2*b^'3*c*d - q^'11*z^'2*b^'2*c*d - 3*q^'11*z*a^'3*b^'2*c*d - q^'10*z^'3*b^'3*c*d - 2*q^'10*z^'3*b^'2*c*d + 3*q^'10*z^'2*a^'3*b^'2*c*d + q^'10*z*b^'3*c*d - q^'10*z*b^'2*c*d - q^'9*z^'3*a^'3*b^'2*c*d + q^'9*z^'2*b^'3*d - q^'9*z^'2*b^'2*c*d - 2*q^'9*z*a^'3*b^'2*c*d - q^'9*b^'2*c*d - q^'8*z^'3*b^'3*c*d - q^'8*z^'3*b^'3*d - 3*q^'8*z^'3*b^'2*c*d + 4*q^'8*z^'2*a^'3*b^'2*c*d + q^'8*z*b^'3*c*d + q^'8*z*b^'3*d + q^'8*z*b^'2*c*d - 2*q^'7*z^'3*a^'3*b^'2*c*d - 3*q^'7*z^'2*b^'2*c*d - q^'7*z*a^'3*b^'2*c*d - q^'7*z*a*b^'3*d - q^'6*z^'3*b^'3*c*d - q^'6*z^'3*b^'3*d - 3*q^'6*z^'3*b^'2*c*d + 3*q^'6*z^'2*a^'3*b^'2*c*d + 2*q^'6*z^'2*a*b^'3*d + q^'6*z*b^'3*c*d + 2*q^'6*z*b^'3*d - q^'6*a*b^'3*d - 2*q^'5*z^'3*a^'3*b^'2*c*d - q^'5*z^'3*a*b^'3*d - 2*q^'5*z^'2*b^'3*d - 4*q^'5*z^'2*b^'2*c*d + 2*q^'5*z*a*b^'3*d + q^'5*b^'3*d - q^'4*z^'3*b^'3*c*d - q^'4*z^'3*b^'2*c*d + q^'4*z^'2*a^'3*b^'2*c*d + q^'4*z*b^'3*c*d - q^'4*z*b^'3*d - q^'4*z*b^'2*c*d - q^'3*z^'3*a^'3*b^'2*c*d - q^'3*z^'3*a*b^'3*d - q^'3*z^'2*b^'3*c*d - 2*q^'3*z^'2*b^'2*c*d + q^'3*z*a*b^'3*d - q^'2*z^'2*a*b^'3*d - q^'2*z*b^'2*c*d + z^'3 = 0 := by
  linear_combination (norm := ring1) (q^'11*a^'2*b^'2*c*d - 3*q^'10*z*a^'2*b^'2*c*d + q^'10*a*b^'2*c*d + 3*q^'9*z^'2*a^'2*b^'2*c*d - 3*q^'9*z*a*b^'2*c*d + q^'9*b^'2*c*d - q^'8*z^'3*a^'2*b^'2*c*d + 3*q^'8*z^'2*a*b^'2*c*d - 2*q^'8*z*a^'2*b^'2*c*d - 3*q^'8*z*b^'2*c*d - q^'7*z^'3*a*b^'2*c*d + 4*q^'7*z^'2*a^'2*b^'2*c*d + 3*q^'7*z^'2*b^'2*c*d - 2*q^'7*z*a*b^'2*c*d - 2*q^'6*z^'3*a^'2*b^'2*c*d - q^'6*z^'3*b^'2*c*d + 4*q^'6*z^'2*a*b^'2*c*d - q^'6*z*a^'2*b^'2*c*d - q^'6*z*b^'3*d - 2*q^'6*z*b^'2*c*d - 2*q^'5*z^'3*a*b^'2*c*d + 3*q^'5*z^'2*a^'2*b^'2*c*d + 2*q^'5*z^'2*b^'3*d + 4*q^'5*z^'2*b^'2*c*d - q^'5*z*a*b^'2*c*d - q^'5*b^'3*d - 2*q^'4*z^'3*a^'2*b^'2*c*d - q^'4*z^'3*b^'3*d - 2*q^'4*z^'3*b^'2*c*d + 3*q^'4*z^'2*a*b^'2*c*d + 2*q^'4*z*b^'3*d - q^'4*z*b^'2*c*d - 2*q^'3*z^'3*a*b^'2*c*d + q^'3*z^'2*a^'2*b^'2*c*d + 3*q^'3*z^'2*b^'2*c*d - q^'2*z^'3*a^'2*b^'2*c*d - q^'2*z^'3*b^'3*d - 2*q^'2*z^'3*b^'2*c*d + q^'2*z^'2*a*b^'2*c*d + q^'2*z*b^'3*d - q*z^'3*a*b^'2*c*d - q*z^'2*b^'3*d + q*z^'2*b^'2*c*d - z^'3*b^'2*c*d) * ha + (q^'9*z^'2*b^'2*c*d - q^'8*z^'3*b^'2*c*d + q^'8*z*b^'2*c*d - q^'7*z^'2*b^'2*c*d + q^'7*z^'2*b^'2*d - q^'6*z^'3*b^'2*d - q^'6*z^'3*b*d + q^'6*z*b^'2*d + q^'5*z^'2*b^'2*c*d - q^'5*z^'2*b^'2*d - q^'4*z^'3*b^'2*c*d - q^'4*z^'3*b*d - q^'4*z^'3*d + q^'4*z*b^'2*c*d - q^'3*z^'2*b^'2*c*d + q^'3*z^'2*b^'2*d - q^'2*z^'3*b^'2*d - q^'2*z^'3*b*d + q^'2*z*b^'2*d - q*z^'2*b^'2*d - z^'3*b*d - z^'3*d) * hb + (-q^'8*z^'3*b^'2*d - q^'7*z^'2*b^'2*d - q^'6*z^'3*b^'2*d - q^'6*z*b^'2*d + q^'5*z^'2*b^'2*d - 2*q^'4*z^'3*b^'2*d - q^'3*z^'2*b^'2*d - q^'2*z^'3*b^'2*d - q^'2*z*b^'2*d + q*z^'2*b^'2*d - z^'3*b^'2*d) * hc + (-z^'3) * hd

private theorem block_coeff_12 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'13*z^'2*b^'3*c*d + q^'13*z*a*b^'3*c*d + q^'12*z^'3*b^'3*c*d - q^'12*z^'3*b^'2*c*d - 2*q^'12*z^'2*a*b^'3*c*d - q^'12*z*b^'3*c*d + q^'12*a^'3*b^'2*c*d + q^'12*a*b^'3*c*d + q^'11*z^'3*a*b^'3*c*d - q^'11*z^'2*b^'3*c*d - q^'11*z^'2*b^'3*d - q^'11*z^'2*b^'2*c*d - 3*q^'11*z*a^'3*b^'2*c*d + 2*q^'10*z^'3*b^'3*c*d + q^'10*z^'3*b^'3*d - 2*q^'10*z^'3*b^'2*c*d + 3*q^'10*z^'2*a^'3*b^'2*c*d - 4*q^'10*z^'2*a*b^'3*c*d - 3*q^'10*z*b^'3*c*d - q^'10*z*b^'3*d - q^'10*z*b^'2*c*d + 2*q^'10*a*b^'3*c*d - q^'9*z^'3*a^'3*b^'2*c*d + 3*q^'9*z^'3*a*b^'3*c*d - q^'9*z^'2*b^'2*c*d - 2*q^'9*z*a^'3*b^'2*c*d - 4*q^'9*z*a*b^'3*c*d - q^'9*b^'3*c*d - q^'9*b^'2*c*d + 3*q^'8*z^'3*b^'3*c*d + q^'8*z^'3*b^'3*d - 3*q^'8*z^'3*b^'2*c*d + 4*q^'8*z^'2*a^'3*b^'2*c*d - q^'8*z^'2*a*b^'3*c*d - 3*q^'8*z*b^'3*c*d - 2*q^'8*z*b^'3*d + q^'8*z*b^'2*c*d + q^'8*a*b^'3*c*d - 2*q^'7*z^'3*a^'3*b^'2*c*d + 3*q^'7*z^'3*a*b^'3*c*d + q^'7*z^'2*b^'3*c*d + 2*q^'7*z^'2*b^'3*d - 3*q^'7*z^'2*b^'2*c*d + q^'7*z*a^'3*b^'3*d - q^'7*z*a^'3*b^'2*c*d - 3*q^'7*z*a*b^'3*c*d - q^'7*b^'3*c*d - q^'7*b^'3*d + 3*q^'6*z^'3*b^'3*c*d - 3*q^'6*z^'3*b^'2*c*d - 2*q^'6*z^'2*a^'3*b^'3*d + 3*q^'6*z^'2*a^'3*b^'2*c*d - 4*q^'6*z*b^'3*c*d + q^'6*z*b^'3*d + q^'6*a^'3*b^'3*d + q^'6*a*b^'3*c*d + q^'5*z^'3*a^'3*b^'3*d - 2*q^'5*z^'3*a^'3*b^'2*c*d + 2*q^'5*z^'3*a*b^'3*c*d + 4*q^'5*z^'2*b^'3*c*d - 4*q^'5*z^'2*b^'2*c*d - 2*q^'5*z*a^'3*b^'3*d - 3*q^'5*z*a*b^'3*c*d - 2*q^'5*b^'3*c*d + q^'4*z^'3*b^'3*c*d - q^'4*z^'3*b^'2*c*d + q^'4*z^'2*a^'3*b^'2*c*d + q^'4*z^'2*a*b^'3*c*d - q^'4*z*b^'2*c*d + q^'3*z^'3*a^'3*b^'3*d - q^'3*z^'3*a^'3*b^'2*c*d + q^'3*z^'3*a*b^'3*c*d + 2*q^'3*z^'2*b^'3*c*d - 2*q^'3*z^'2*b^'2*c*d - q^'3*z*a^'3*b^'3*d - q^'3*z*a*b^'3*c*d - q^'3*b^'3*c*d + q^'2*z^'2*a^'3*b^'3*d + q^'2*z^'2*a*b^'3*c*d + q^'2*z*b^'3*c*d - q^'2*z*b^'2*c*d + q*z^'2 - z^'2*a + z = 0 := by
  linear_combination (norm := ring1) (q^'13*z^'2*b^'3*c*d - q^'12*z^'3*b^'3*c*d + q^'12*z*b^'3*c*d + q^'11*z^'2*b^'3*c*d + q^'11*z^'2*b^'3*d - q^'11*z^'2*b^'2*c*d + q^'11*a^'2*b^'2*c*d - 2*q^'10*z^'3*b^'3*c*d - q^'10*z^'3*b^'3*d + q^'10*z^'3*b^'2*c*d - 3*q^'10*z*a^'2*b^'2*c*d + 3*q^'10*z*b^'3*c*d + q^'10*z*b^'3*d + q^'10*a*b^'2*c*d + 3*q^'9*z^'2*a^'2*b^'2*c*d - 2*q^'9*z^'2*b^'2*c*d - 3*q^'9*z*a*b^'2*c*d + q^'9*b^'3*c*d + 2*q^'9*b^'2*c*d - q^'8*z^'3*a^'2*b^'2*c*d - 3*q^'8*z^'3*b^'3*c*d - q^'8*z^'3*b^'3*d + 2*q^'8*z^'3*b^'2*c*d + q^'8*z^'3*b^'2*d + 3*q^'8*z^'2*a*b^'2*c*d - 2*q^'8*z*a^'2*b^'2*c*d + 3*q^'8*z*b^'3*c*d + 2*q^'8*z*b^'3*d - 6*q^'8*z*b^'2*c*d - q^'7*z^'3*a*b^'2*c*d + 4*q^'7*z^'2*a^'2*b^'2*c*d - q^'7*z^'2*b^'3*c*d - 2*q^'7*z^'2*b^'3*d + q^'7*z^'2*b^'2*c*d + 2*q^'7*z^'2*b^'2*d - 2*q^'7*z*a*b^'2*c*d + q^'7*b^'3*c*d + q^'7*b^'3*d - 2*q^'6*z^'3*a^'2*b^'2*c*d - 3*q^'6*z^'3*b^'3*c*d + 3*q^'6*z^'3*b^'2*c*d + 4*q^'6*z^'2*a*b^'2*c*d + q^'6*z*a^'2*b^'3*d - q^'6*z*a^'2*b^'2*c*d + 4*q^'6*z*b^'3*c*d - q^'6*z*b^'3*d - 6*q^'6*z*b^'2*c*d + q^'6*z*b^'2*d - 2*q^'5*z^'3*a*b^'2*c*d - 2*q^'5*z^'2*a^'2*b^'3*d + 3*q^'5*z^'2*a^'2*b^'2*c*d - 4*q^'5*z^'2*b^'3*c*d + 6*q^'5*z^'2*b^'2*c*d + q^'5*z^'2*b^'2*d + q^'5*z*a*b^'3*d - q^'5*z*a*b^'2*c*d + q^'5*a^'2*b^'3*d + 2*q^'5*b^'3*c*d - q^'5*b^'2*d + q^'4*z^'3*a^'2*b^'3*d - 2*q^'4*z^'3*a^'2*b^'2*c*d - q^'4*z^'3*b^'3*c*d - 2*q^'4*z^'2*a*b^'3*d + 3*q^'4*z^'2*a*b^'2*c*d - 2*q^'4*z*a^'2*b^'3*d - 4*q^'4*z*b^'2*c*d + 4*q^'4*z*b^'2*d + q^'4*a*b^'3*d + q^'3*z^'3*a*b^'3*d - 2*q^'3*z^'3*a*b^'2*c*d + q^'3*z^'2*a^'2*b^'2*c*d - 2*q^'3*z^'2*b^'3*c*d + 5*q^'3*z^'2*b^'2*c*d - q^'3*z^'2*b^'2*d - 2*q^'3*z*a*b^'3*d + q^'3*b^'3*c*d - q^'3*b^'2*c*d + q^'3*b^'2*d + q^'2*z^'3*a^'2*b^'3*d - q^'2*z^'3*a^'2*b^'2*c*d - q^'2*z^'3*b^'2*c*d + q^'2*z^'2*a*b^'2*c*d - q^'2*z*a^'2*b^'3*d - q^'2*z*b^'3*c*d + q^'2*z*b^'2*d + q*z^'3*a*b^'3*d - q*z^'3*a*b^'2*c*d + q*z^'2*a^'2*b^'3*d + 2*q*z^'2*b^'2*c*d - 2*q*z^'2*b^'2*d - q*z^'2 - q*z*a*b^'3*d - z^'3*b^'2*c*d + z^'3*b^'2*d + z^'2*a*b^'3*d - z) * ha + (-q^'12*z^'2*a*b^'2*c*d + q^'11*z^'3*a*b^'2*c*d - 2*q^'10*z^'2*a*b^'2*c*d - q^'10*z^'2*a*b^'2*d + q^'10*a*b^'2*c*d + 2*q^'9*z^'3*a*b^'2*c*d + q^'9*z^'3*a*b^'2*d - 3*q^'9*z*a*b^'2*c*d - q^'9*z*a*b^'2*d - 2*q^'8*z^'2*a*b^'2*c*d + q^'8*z^'2*a*b^'2*d - q^'8*z^'2*a*b*d + 4*q^'7*z^'3*a*b^'2*c*d - 4*q^'7*z*a*b^'2*c*d - q^'7*z*a*b^'2*d - q^'7*z*a*b*d + 2*q^'6*z^'2*a*b^'2*c*d + q^'6*z^'2*a*b^'2*d - q^'6*z^'2*a*d - q^'6*a*b^'2*d + 2*q^'5*z^'3*a*b^'2*c*d - 3*q^'5*z*a*b^'2*c*d + 2*q^'5*z*a*b^'2*d - q^'5*z*a*b*d - q^'5*z*a*d + 2*q^'4*z^'2*a*b^'2*c*d - q^'4*z^'2*a*b^'2*d + q^'4*z^'2*a*d - q^'4*a*b^'2*c*d + q^'4*a*b^'2*d + q^'3*z^'3*a*b^'2*c*d - q^'3*z*a*b^'2*d - q^'3*z*a*b*d + q^'2*z^'2*a*b^'2*c*d - q^'2*z^'2*a*b^'2*d - q^'2*z^'2*a*d + q*z^'3*a*b^'2*d - q*z*a*b^'2*d - q*z*a*b*d - q*z*a*d + z^'2*a*b^'2*d + z^'2*a*b*d + z^'2*a*d) * hb + (-q^'8*z^'3*b^'2*d - 2*q^'7*z^'2*b^'2*d - q^'6*z*b^'2*d - q^'5*z^'2*b^'2*d + q^'5*b^'2*d - 4*q^'4*z*b^'2*d + q^'3*z^'2*b^'2*d - q^'3*b^'2*d - q^'2*z*b^'2*d + 2*q*z^'2*b^'2*d - z^'3*b^'2*d) * hc + (-q^'2*z^'2*a - q*z*a + z^'2*a) * hd

private theorem block_coeff_13 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'12*z^'3*b^'2*c*d + q^'12*a^'3*b^'2*c*d + q^'11*z^'2*b^'3*c*d - q^'11*z^'2*b^'2*c*d - 3*q^'11*z*a^'3*b^'2*c*d - q^'10*z^'3*b^'3*c*d - 2*q^'10*z^'3*b^'2*c*d + 3*q^'10*z^'2*a^'3*b^'2*c*d + q^'10*z*b^'3*c*d - q^'10*z*b^'2*c*d - q^'9*z^'3*a^'3*b^'2*c*d + q^'9*z^'2*b^'3*d - q^'9*z^'2*b^'2*c*d - 2*q^'9*z*a^'3*b^'2*c*d - q^'9*b^'2*c*d - q^'8*z^'3*b^'3*c*d - q^'8*z^'3*b^'3*d - 3*q^'8*z^'3*b^'2*c*d + 4*q^'8*z^'2*a^'3*b^'2*c*d + q^'8*z*b^'3*c*d + q^'8*z*b^'3*d + q^'8*z*b^'2*c*d - 2*q^'7*z^'3*a^'3*b^'2*c*d - 3*q^'7*z^'2*b^'2*c*d - q^'7*z*a^'3*b^'2*c*d - q^'7*z*a*b^'3*d - q^'6*z^'3*b^'3*c*d - q^'6*z^'3*b^'3*d - 3*q^'6*z^'3*b^'2*c*d + 3*q^'6*z^'2*a^'3*b^'2*c*d + 2*q^'6*z^'2*a*b^'3*d + q^'6*z*b^'3*c*d + 2*q^'6*z*b^'3*d - q^'6*a*b^'3*d - 2*q^'5*z^'3*a^'3*b^'2*c*d - q^'5*z^'3*a*b^'3*d - 2*q^'5*z^'2*b^'3*d - 4*q^'5*z^'2*b^'2*c*d + 2*q^'5*z*a*b^'3*d + q^'5*b^'3*d - q^'4*z^'3*b^'3*c*d - q^'4*z^'3*b^'2*c*d + q^'4*z^'2*a^'3*b^'2*c*d + q^'4*z*b^'3*c*d - q^'4*z*b^'3*d - q^'4*z*b^'2*c*d - q^'3*z^'3*a^'3*b^'2*c*d - q^'3*z^'3*a*b^'3*d - q^'3*z^'2*b^'3*c*d - 2*q^'3*z^'2*b^'2*c*d + q^'3*z*a*b^'3*d - q^'2*z^'2*a*b^'3*d - q^'2*z*b^'2*c*d + z^'3 = 0 := by
  linear_combination (norm := ring1) (q^'11*a^'2*b^'2*c*d - 3*q^'10*z*a^'2*b^'2*c*d + q^'10*a*b^'2*c*d + 3*q^'9*z^'2*a^'2*b^'2*c*d - 3*q^'9*z*a*b^'2*c*d + q^'9*b^'2*c*d - q^'8*z^'3*a^'2*b^'2*c*d + 3*q^'8*z^'2*a*b^'2*c*d - 2*q^'8*z*a^'2*b^'2*c*d - 3*q^'8*z*b^'2*c*d - q^'7*z^'3*a*b^'2*c*d + 4*q^'7*z^'2*a^'2*b^'2*c*d + 3*q^'7*z^'2*b^'2*c*d - 2*q^'7*z*a*b^'2*c*d - 2*q^'6*z^'3*a^'2*b^'2*c*d - q^'6*z^'3*b^'2*c*d + 4*q^'6*z^'2*a*b^'2*c*d - q^'6*z*a^'2*b^'2*c*d - q^'6*z*b^'3*d - 2*q^'6*z*b^'2*c*d - 2*q^'5*z^'3*a*b^'2*c*d + 3*q^'5*z^'2*a^'2*b^'2*c*d + 2*q^'5*z^'2*b^'3*d + 4*q^'5*z^'2*b^'2*c*d - q^'5*z*a*b^'2*c*d - q^'5*b^'3*d - 2*q^'4*z^'3*a^'2*b^'2*c*d - q^'4*z^'3*b^'3*d - 2*q^'4*z^'3*b^'2*c*d + 3*q^'4*z^'2*a*b^'2*c*d + 2*q^'4*z*b^'3*d - q^'4*z*b^'2*c*d - 2*q^'3*z^'3*a*b^'2*c*d + q^'3*z^'2*a^'2*b^'2*c*d + 3*q^'3*z^'2*b^'2*c*d - q^'2*z^'3*a^'2*b^'2*c*d - q^'2*z^'3*b^'3*d - 2*q^'2*z^'3*b^'2*c*d + q^'2*z^'2*a*b^'2*c*d + q^'2*z*b^'3*d - q*z^'3*a*b^'2*c*d - q*z^'2*b^'3*d + q*z^'2*b^'2*c*d - z^'3*b^'2*c*d) * ha + (q^'9*z^'2*b^'2*c*d - q^'8*z^'3*b^'2*c*d + q^'8*z*b^'2*c*d - q^'7*z^'2*b^'2*c*d + q^'7*z^'2*b^'2*d - q^'6*z^'3*b^'2*d - q^'6*z^'3*b*d + q^'6*z*b^'2*d + q^'5*z^'2*b^'2*c*d - q^'5*z^'2*b^'2*d - q^'4*z^'3*b^'2*c*d - q^'4*z^'3*b*d - q^'4*z^'3*d + q^'4*z*b^'2*c*d - q^'3*z^'2*b^'2*c*d + q^'3*z^'2*b^'2*d - q^'2*z^'3*b^'2*d - q^'2*z^'3*b*d + q^'2*z*b^'2*d - q*z^'2*b^'2*d - z^'3*b*d - z^'3*d) * hb + (-q^'8*z^'3*b^'2*d - q^'7*z^'2*b^'2*d - q^'6*z^'3*b^'2*d - q^'6*z*b^'2*d + q^'5*z^'2*b^'2*d - 2*q^'4*z^'3*b^'2*d - q^'3*z^'2*b^'2*d - q^'2*z^'3*b^'2*d - q^'2*z*b^'2*d + q*z^'2*b^'2*d - z^'3*b^'2*d) * hc + (-z^'3) * hd

private theorem block_coeff_14 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'12*z^'3*b^'2*c*d + q^'12*a^'3*b^'2*c*d + q^'11*z^'2*b^'3*c*d - q^'11*z^'2*b^'2*c*d - 3*q^'11*z*a^'3*b^'2*c*d - q^'10*z^'3*b^'3*c*d - 2*q^'10*z^'3*b^'2*c*d + 3*q^'10*z^'2*a^'3*b^'2*c*d + q^'10*z*b^'3*c*d - q^'10*z*b^'2*c*d - q^'9*z^'3*a^'3*b^'2*c*d + q^'9*z^'2*b^'3*d - q^'9*z^'2*b^'2*c*d - 2*q^'9*z*a^'3*b^'2*c*d - q^'9*b^'2*c*d - q^'8*z^'3*b^'3*c*d - q^'8*z^'3*b^'3*d - 3*q^'8*z^'3*b^'2*c*d + 4*q^'8*z^'2*a^'3*b^'2*c*d + q^'8*z*b^'3*c*d + q^'8*z*b^'3*d + q^'8*z*b^'2*c*d - 2*q^'7*z^'3*a^'3*b^'2*c*d - 3*q^'7*z^'2*b^'2*c*d - q^'7*z*a^'3*b^'2*c*d - q^'7*z*a*b^'3*d - q^'6*z^'3*b^'3*c*d - q^'6*z^'3*b^'3*d - 3*q^'6*z^'3*b^'2*c*d + 3*q^'6*z^'2*a^'3*b^'2*c*d + 2*q^'6*z^'2*a*b^'3*d + q^'6*z*b^'3*c*d + 2*q^'6*z*b^'3*d - q^'6*a*b^'3*d - 2*q^'5*z^'3*a^'3*b^'2*c*d - q^'5*z^'3*a*b^'3*d - 2*q^'5*z^'2*b^'3*d - 4*q^'5*z^'2*b^'2*c*d + 2*q^'5*z*a*b^'3*d + q^'5*b^'3*d - q^'4*z^'3*b^'3*c*d - q^'4*z^'3*b^'2*c*d + q^'4*z^'2*a^'3*b^'2*c*d + q^'4*z*b^'3*c*d - q^'4*z*b^'3*d - q^'4*z*b^'2*c*d - q^'3*z^'3*a^'3*b^'2*c*d - q^'3*z^'3*a*b^'3*d - q^'3*z^'2*b^'3*c*d - 2*q^'3*z^'2*b^'2*c*d + q^'3*z*a*b^'3*d - q^'2*z^'2*a*b^'3*d - q^'2*z*b^'2*c*d + z^'3 = 0 := by
  linear_combination (norm := ring1) (q^'11*a^'2*b^'2*c*d - 3*q^'10*z*a^'2*b^'2*c*d + q^'10*a*b^'2*c*d + 3*q^'9*z^'2*a^'2*b^'2*c*d - 3*q^'9*z*a*b^'2*c*d + q^'9*b^'2*c*d - q^'8*z^'3*a^'2*b^'2*c*d + 3*q^'8*z^'2*a*b^'2*c*d - 2*q^'8*z*a^'2*b^'2*c*d - 3*q^'8*z*b^'2*c*d - q^'7*z^'3*a*b^'2*c*d + 4*q^'7*z^'2*a^'2*b^'2*c*d + 3*q^'7*z^'2*b^'2*c*d - 2*q^'7*z*a*b^'2*c*d - 2*q^'6*z^'3*a^'2*b^'2*c*d - q^'6*z^'3*b^'2*c*d + 4*q^'6*z^'2*a*b^'2*c*d - q^'6*z*a^'2*b^'2*c*d - q^'6*z*b^'3*d - 2*q^'6*z*b^'2*c*d - 2*q^'5*z^'3*a*b^'2*c*d + 3*q^'5*z^'2*a^'2*b^'2*c*d + 2*q^'5*z^'2*b^'3*d + 4*q^'5*z^'2*b^'2*c*d - q^'5*z*a*b^'2*c*d - q^'5*b^'3*d - 2*q^'4*z^'3*a^'2*b^'2*c*d - q^'4*z^'3*b^'3*d - 2*q^'4*z^'3*b^'2*c*d + 3*q^'4*z^'2*a*b^'2*c*d + 2*q^'4*z*b^'3*d - q^'4*z*b^'2*c*d - 2*q^'3*z^'3*a*b^'2*c*d + q^'3*z^'2*a^'2*b^'2*c*d + 3*q^'3*z^'2*b^'2*c*d - q^'2*z^'3*a^'2*b^'2*c*d - q^'2*z^'3*b^'3*d - 2*q^'2*z^'3*b^'2*c*d + q^'2*z^'2*a*b^'2*c*d + q^'2*z*b^'3*d - q*z^'3*a*b^'2*c*d - q*z^'2*b^'3*d + q*z^'2*b^'2*c*d - z^'3*b^'2*c*d) * ha + (q^'9*z^'2*b^'2*c*d - q^'8*z^'3*b^'2*c*d + q^'8*z*b^'2*c*d - q^'7*z^'2*b^'2*c*d + q^'7*z^'2*b^'2*d - q^'6*z^'3*b^'2*d - q^'6*z^'3*b*d + q^'6*z*b^'2*d + q^'5*z^'2*b^'2*c*d - q^'5*z^'2*b^'2*d - q^'4*z^'3*b^'2*c*d - q^'4*z^'3*b*d - q^'4*z^'3*d + q^'4*z*b^'2*c*d - q^'3*z^'2*b^'2*c*d + q^'3*z^'2*b^'2*d - q^'2*z^'3*b^'2*d - q^'2*z^'3*b*d + q^'2*z*b^'2*d - q*z^'2*b^'2*d - z^'3*b*d - z^'3*d) * hb + (-q^'8*z^'3*b^'2*d - q^'7*z^'2*b^'2*d - q^'6*z^'3*b^'2*d - q^'6*z*b^'2*d + q^'5*z^'2*b^'2*d - 2*q^'4*z^'3*b^'2*d - q^'3*z^'2*b^'2*d - q^'2*z^'3*b^'2*d - q^'2*z*b^'2*d + q*z^'2*b^'2*d - z^'3*b^'2*d) * hc + (-z^'3) * hd

private theorem block_coeff_15 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'13*z^'3*b^'2*c*d + q^'12*z^'2*b^'3*c*d - q^'12*z^'2*b^'2*c*d - q^'12*a^'4*b^'2*c*d - q^'11*z^'3*b^'3*c*d - 2*q^'11*z^'3*b^'2*c*d + 3*q^'11*z*a^'4*b^'2*c*d + q^'11*z*b^'3*c*d - 3*q^'10*z^'2*a^'4*b^'2*c*d - 3*q^'10*z^'2*b^'2*c*d + q^'9*z^'3*a^'4*b^'2*c*d - q^'9*z^'3*b^'3*c*d - 2*q^'9*z^'3*b^'2*c*d + 2*q^'9*z*a^'4*b^'2*c*d + 2*q^'9*z*b^'3*c*d - 4*q^'8*z^'2*a^'4*b^'2*c*d - 2*q^'8*z^'2*b^'3*c*d - q^'8*z^'2*b^'3*d - 5*q^'8*z^'2*b^'2*c*d + q^'8*b^'3*c*d + q^'8*b^'2*c*d + 2*q^'7*z^'3*a^'4*b^'2*c*d + q^'7*z^'3*b^'3*d - q^'7*z^'3*b^'2*c*d + q^'7*z*a^'4*b^'2*c*d + q^'7*z*b^'3*c - 2*q^'7*z*b^'3*d - 3*q^'7*z*b^'2*c*d - 3*q^'6*z^'2*a^'4*b^'2*c*d - 2*q^'6*z^'2*b^'3*c*d - q^'6*z^'2*b^'3*c + 2*q^'6*z^'2*b^'3*d - 3*q^'6*z^'2*b^'2*c*d + q^'6*b^'3*c*d + q^'6*b^'3*c - q^'6*b^'3*d + 2*q^'5*z^'3*a^'4*b^'2*c*d + q^'5*z^'3*b^'3*c*d - 2*q^'5*z*b^'3*c*d - 2*q^'5*z*b^'2*c*d - q^'4*z^'2*a^'4*b^'2*c*d - q^'4*z^'2*b^'3*c + 2*q^'4*z^'2*b^'3*d - q^'4*z^'2*b^'2*c*d + q^'4*b^'3*c - q^'4*b^'3*d + q^'3*z^'3*a^'4*b^'2*c*d + q^'3*z^'3*b^'3*c*d - q^'3*z^'3*b^'3*d - q^'3*z*b^'3*c*d - q^'3*z*b^'3*c + 2*q^'3*z*b^'3*d - q^'3*z*b^'2*c*d + q^'2*z^'2*b^'3*c*d - q^'2*z^'2*b^'3*d + q*z^'3 - z^'3*a + z^'2 = 0 := by
  linear_combination (norm := ring1) (q^'13*z^'3*b^'2*c*d - q^'12*z^'2*b^'3*c*d + q^'12*z^'2*b^'2*c*d + q^'11*z^'3*b^'3*c*d + 2*q^'11*z^'3*b^'2*c*d - q^'11*z*b^'3*c*d - q^'11*a^'3*b^'2*c*d + 3*q^'10*z^'2*b^'2*c*d + 3*q^'10*z*a^'3*b^'2*c*d - q^'10*a^'2*b^'2*c*d + q^'9*z^'3*b^'3*c*d + 2*q^'9*z^'3*b^'2*c*d - 3*q^'9*z^'2*a^'3*b^'2*c*d + 3*q^'9*z*a^'2*b^'2*c*d - 2*q^'9*z*b^'3*c*d - q^'9*a*b^'2*c*d + q^'8*z^'3*a^'3*b^'2*c*d - 3*q^'8*z^'2*a^'2*b^'2*c*d + 2*q^'8*z^'2*b^'3*c*d + q^'8*z^'2*b^'3*d + 5*q^'8*z^'2*b^'2*c*d + 2*q^'8*z*a^'3*b^'2*c*d + 3*q^'8*z*a*b^'2*c*d - q^'8*b^'3*c*d - q^'8*b^'2*c*d + q^'7*z^'3*a^'2*b^'2*c*d - q^'7*z^'3*b^'3*d + q^'7*z^'3*b^'2*c*d - 4*q^'7*z^'2*a^'3*b^'2*c*d - 3*q^'7*z^'2*a*b^'2*c*d + 2*q^'7*z*a^'2*b^'2*c*d - q^'7*z*b^'3*c + 2*q^'7*z*b^'3*d + 3*q^'7*z*b^'2*c*d + 2*q^'6*z^'3*a^'3*b^'2*c*d + q^'6*z^'3*a*b^'2*c*d - 4*q^'6*z^'2*a^'2*b^'2*c*d + 2*q^'6*z^'2*b^'3*c*d + q^'6*z^'2*b^'3*c - 2*q^'6*z^'2*b^'3*d + 3*q^'6*z^'2*b^'2*c*d + q^'6*z*a^'3*b^'2*c*d + 2*q^'6*z*a*b^'2*c*d - q^'6*b^'3*c*d - q^'6*b^'3*c + q^'6*b^'3*d + 2*q^'5*z^'3*a^'2*b^'2*c*d - q^'5*z^'3*b^'3*c*d - 3*q^'5*z^'2*a^'3*b^'2*c*d - 4*q^'5*z^'2*a*b^'2*c*d + q^'5*z*a^'2*b^'2*c*d + 2*q^'5*z*b^'3*c*d + 2*q^'5*z*b^'2*c*d + 2*q^'4*z^'3*a^'3*b^'2*c*d + 2*q^'4*z^'3*a*b^'2*c*d - 3*q^'4*z^'2*a^'2*b^'2*c*d + q^'4*z^'2*b^'3*c - 2*q^'4*z^'2*b^'3*d + q^'4*z^'2*b^'2*c*d + q^'4*z*a*b^'2*c*d - q^'4*b^'3*c + q^'4*b^'3*d + 2*q^'3*z^'3*a^'2*b^'2*c*d - q^'3*z^'3*b^'3*c*d + q^'3*z^'3*b^'3*d - q^'3*z^'2*a^'3*b^'2*c*d - 3*q^'3*z^'2*a*b^'2*c*d + q^'3*z*b^'3*c*d + q^'3*z*b^'3*c - 2*q^'3*z*b^'3*d + q^'3*z*b^'2*c*d + q^'2*z^'3*a^'3*b^'2*c*d + 2*q^'2*z^'3*a*b^'2*c*d - q^'2*z^'2*a^'2*b^'2*c*d - q^'2*z^'2*b^'3*c*d + q^'2*z^'2*b^'3*d + q*z^'3*a^'2*b^'2*c*d - q*z^'3 - q*z^'2*a*b^'2*c*d + z^'3*a*b^'2*c*d - z^'2) * ha + (q^'11*z^'2*a*b^'2*c*d - q^'10*z^'3*a*b^'2*c*d + q^'10*z*a*b^'2*c*d - q^'9*z^'2*a*b^'2*c*d + q^'8*z*a*b^'2*c*d - q^'7*z^'2*a*b^'2*c*d - q^'7*z^'2*a*b^'2*d + q^'7*a*b^'2*c*d + q^'6*z^'3*a*b^'2*d - q^'6*z*a*b^'2*c*d + q^'6*z*a*b^'2*c - 2*q^'6*z*a*b^'2*d - q^'5*z^'2*a*b^'2*c*d - q^'5*z^'2*a*b^'2*c + 3*q^'5*z^'2*a*b^'2*d + q^'5*a*b^'2*c - q^'5*a*b^'2*d + q^'4*z^'3*a*b^'2*c*d - q^'4*z^'3*a*b^'2*d - q^'4*z^'3*a*b - q^'4*z*a*b^'2*c*d - q^'4*z*a*b^'2*c + 2*q^'4*z*a*b^'2*d + q^'3*z^'2*a*b^'2*c*d - q^'3*z^'2*a*b^'2*d - q^'3*z^'2*a*b - q^'2*z^'3*a - q*z^'2*a*b - q*z^'2*a + z^'3*a*b + z^'3*a) * hb + (q^'7*z^'2*a*b^'2*d - q^'6*z^'3*a*b^'2*d - q^'6*z^'3*a*b^'2 + 2*q^'6*z*a*b^'2*d - 3*q^'5*z^'2*a*b^'2*d - q^'5*z^'2*a*b^'2 + q^'5*a*b^'2*d + q^'4*z^'3*a*b^'2*d - q^'4*z^'3*a*b^'2 - 2*q^'4*z*a*b^'2*d + q^'3*z^'2*a*b^'2*d - 2*q^'3*z^'2*a*b^'2 + q^'2*z^'3*a*b^'2 - q*z^'2*a*b^'2 + z^'3*a*b^'2) * hc + (-q^'10*z^'3*a*b^'2*c - q^'9*z^'2*a*b^'2*c - 2*q^'8*z^'3*a*b^'2*c - 3*q^'7*z^'2*a*b^'2*c - q^'6*z^'3*a*b^'2*c - q^'6*z*a*b^'2*c - 3*q^'5*z^'2*a*b^'2*c - q^'5*a*b^'2*c + q^'4*z^'3*a*b^'2*c + q^'4*z*a*b^'2*c - 3*q^'3*z^'2*a*b^'2*c + 2*q^'2*z^'3*a*b^'2*c - q*z^'2*a*b^'2*c + z^'3*a*b^'2*c) * hd

private theorem block_coeff_16 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'14*z^'2*b^'3*c*d + q^'13*z^'3*b^'3*c*d - q^'13*z^'3*b^'2*c*d - q^'13*z*a^'2*b^'3*c*d - q^'13*z*b^'3*c*d + 2*q^'12*z^'2*a^'2*b^'3*c*d - q^'12*z^'2*b^'3*c*d - q^'12*z^'2*b^'2*c*d - q^'12*a^'4*b^'2*c*d - q^'12*a^'2*b^'3*c*d - q^'11*z^'3*a^'2*b^'3*c*d + 2*q^'11*z^'3*b^'3*c*d - 2*q^'11*z^'3*b^'2*c*d + 3*q^'11*z*a^'4*b^'2*c*d - 3*q^'11*z*b^'3*c*d - 3*q^'10*z^'2*a^'4*b^'2*c*d + 4*q^'10*z^'2*a^'2*b^'3*c*d + q^'10*z^'2*b^'3*d - 3*q^'10*z^'2*b^'2*c*d - 2*q^'10*a^'2*b^'3*c*d - q^'10*b^'3*c*d + q^'9*z^'3*a^'4*b^'2*c*d - 3*q^'9*z^'3*a^'2*b^'3*c*d + 3*q^'9*z^'3*b^'3*c*d - q^'9*z^'3*b^'3*d - 2*q^'9*z^'3*b^'2*c*d + 2*q^'9*z*a^'4*b^'2*c*d + 4*q^'9*z*a^'2*b^'3*c*d - 3*q^'9*z*b^'3*c*d + q^'9*z*b^'3*d - 4*q^'8*z^'2*a^'4*b^'2*c*d + q^'8*z^'2*a^'2*b^'3*c*d + q^'8*z^'2*b^'3*c*d - 5*q^'8*z^'2*b^'2*c*d - q^'8*a^'2*b^'3*c*d - q^'8*b^'3*c*d + q^'8*b^'2*c*d + 2*q^'7*z^'3*a^'4*b^'2*c*d - 3*q^'7*z^'3*a^'2*b^'3*c*d + 3*q^'7*z^'3*b^'3*c*d - q^'7*z^'3*b^'3*d - q^'7*z^'3*b^'2*c*d + q^'7*z*a^'4*b^'2*c*d + 3*q^'7*z*a^'2*b^'3*c*d + q^'7*z*a^'2*b^'3*d - 4*q^'7*z*b^'3*c*d + q^'7*z*b^'3*c + 2*q^'7*z*b^'3*d - 3*q^'7*z*b^'2*c*d - 3*q^'6*z^'2*a^'4*b^'2*c*d - 2*q^'6*z^'2*a^'2*b^'3*d + 4*q^'6*z^'2*b^'3*c*d - q^'6*z^'2*b^'3*c - 2*q^'6*z^'2*b^'3*d - 3*q^'6*z^'2*b^'2*c*d - q^'6*a^'2*b^'3*c*d + q^'6*a^'2*b^'3*d - 2*q^'6*b^'3*c*d + q^'6*b^'3*c + q^'6*b^'3*d + 2*q^'5*z^'3*a^'4*b^'2*c*d - 2*q^'5*z^'3*a^'2*b^'3*c*d + q^'5*z^'3*a^'2*b^'3*d + q^'5*z^'3*b^'3*c*d + 3*q^'5*z*a^'2*b^'3*c*d - 2*q^'5*z*a^'2*b^'3*d - q^'5*z*b^'3*d - 2*q^'5*z*b^'2*c*d - q^'4*z^'2*a^'4*b^'2*c*d - q^'4*z^'2*a^'2*b^'3*c*d + 2*q^'4*z^'2*b^'3*c*d - q^'4*z^'2*b^'3*c - q^'4*z^'2*b^'2*c*d - q^'4*b^'3*c*d + q^'4*b^'3*c + q^'3*z^'3*a^'4*b^'2*c*d - q^'3*z^'3*a^'2*b^'3*c*d + q^'3*z^'3*a^'2*b^'3*d + q^'3*z*a^'2*b^'3*c*d - q^'3*z*a^'2*b^'3*d + q^'3*z*b^'3*c*d - q^'3*z*b^'3*c - q^'3*z*b^'2*c*d - q^'2*z^'2*a^'2*b^'3*c*d + q^'2*z^'2*a^'2*b^'3*d + q*z^'3 - z^'3*a + z^'2 = 0 := by
  linear_combination (norm := ring1) (q^'14*z^'2*b^'3*c*d - q^'13*z^'3*b^'3*c*d + q^'13*z^'3*b^'2*c*d + q^'13*z*b^'3*c*d + q^'12*z^'2*b^'3*c*d + q^'12*z^'2*b^'2*c*d - q^'12*z*a*b^'3*c*d - 2*q^'11*z^'3*b^'3*c*d + 2*q^'11*z^'3*b^'2*c*d + 2*q^'11*z^'2*a*b^'3*c*d + 3*q^'11*z*b^'3*c*d - q^'11*a^'3*b^'2*c*d - q^'11*a*b^'3*c*d - q^'10*z^'3*a*b^'3*c*d - q^'10*z^'2*b^'3*d + 3*q^'10*z^'2*b^'2*c*d + 3*q^'10*z*a^'3*b^'2*c*d - q^'10*a^'2*b^'2*c*d + q^'10*b^'3*c*d - 3*q^'9*z^'3*b^'3*c*d + q^'9*z^'3*b^'3*d + 2*q^'9*z^'3*b^'2*c*d - 3*q^'9*z^'2*a^'3*b^'2*c*d + 4*q^'9*z^'2*a*b^'3*c*d + 3*q^'9*z*a^'2*b^'2*c*d + 3*q^'9*z*b^'3*c*d - q^'9*z*b^'3*d - 2*q^'9*a*b^'3*c*d - q^'9*a*b^'2*c*d + q^'8*z^'3*a^'3*b^'2*c*d - 3*q^'8*z^'3*a*b^'3*c*d - 3*q^'8*z^'2*a^'2*b^'2*c*d - q^'8*z^'2*b^'3*c*d + 5*q^'8*z^'2*b^'2*c*d + 2*q^'8*z*a^'3*b^'2*c*d + 4*q^'8*z*a*b^'3*c*d + 3*q^'8*z*a*b^'2*c*d + q^'8*b^'3*c*d - q^'8*b^'2*c*d + q^'7*z^'3*a^'2*b^'2*c*d - 3*q^'7*z^'3*b^'3*c*d + q^'7*z^'3*b^'3*d + q^'7*z^'3*b^'2*c*d - 4*q^'7*z^'2*a^'3*b^'2*c*d + q^'7*z^'2*a*b^'3*c*d - 3*q^'7*z^'2*a*b^'2*c*d + 2*q^'7*z*a^'2*b^'2*c*d + 4*q^'7*z*b^'3*c*d - q^'7*z*b^'3*c - 2*q^'7*z*b^'3*d + 3*q^'7*z*b^'2*c*d - q^'7*a*b^'3*c*d + 2*q^'6*z^'3*a^'3*b^'2*c*d - 3*q^'6*z^'3*a*b^'3*c*d + q^'6*z^'3*a*b^'2*c*d - 4*q^'6*z^'2*a^'2*b^'2*c*d - 4*q^'6*z^'2*b^'3*c*d + q^'6*z^'2*b^'3*c + 2*q^'6*z^'2*b^'3*d + 3*q^'6*z^'2*b^'2*c*d + q^'6*z*a^'3*b^'2*c*d + 3*q^'6*z*a*b^'3*c*d + q^'6*z*a*b^'3*d + 2*q^'6*z*a*b^'2*c*d + 2*q^'6*b^'3*c*d - q^'6*b^'3*c - q^'6*b^'3*d + 2*q^'5*z^'3*a^'2*b^'2*c*d - q^'5*z^'3*b^'3*c*d - 3*q^'5*z^'2*a^'3*b^'2*c*d - 2*q^'5*z^'2*a*b^'3*d - 4*q^'5*z^'2*a*b^'2*c*d + q^'5*z*a^'2*b^'2*c*d + q^'5*z*b^'3*d + 2*q^'5*z*b^'2*c*d - q^'5*a*b^'3*c*d + q^'5*a*b^'3*d + 2*q^'4*z^'3*a^'3*b^'2*c*d - 2*q^'4*z^'3*a*b^'3*c*d + q^'4*z^'3*a*b^'3*d + 2*q^'4*z^'3*a*b^'2*c*d - 3*q^'4*z^'2*a^'2*b^'2*c*d - 2*q^'4*z^'2*b^'3*c*d + q^'4*z^'2*b^'3*c + q^'4*z^'2*b^'2*c*d + 3*q^'4*z*a*b^'3*c*d - 2*q^'4*z*a*b^'3*d + q^'4*z*a*b^'2*c*d + q^'4*b^'3*c*d - q^'4*b^'3*c + 2*q^'3*z^'3*a^'2*b^'2*c*d - q^'3*z^'2*a^'3*b^'2*c*d - q^'3*z^'2*a*b^'3*c*d - 3*q^'3*z^'2*a*b^'2*c*d - q^'3*z*b^'3*c*d + q^'3*z*b^'3*c + q^'3*z*b^'2*c*d + q^'2*z^'3*a^'3*b^'2*c*d - q^'2*z^'3*a*b^'3*c*d + q^'2*z^'3*a*b^'3*d + 2*q^'2*z^'3*a*b^'2*c*d - q^'2*z^'2*a^'2*b^'2*c*d + q^'2*z*a*b^'3*c*d - q^'2*z*a*b^'3*d + q*z^'3*a^'2*b^'2*c*d - q*z^'3 - q*z^'2*a*b^'3*c*d + q*z^'2*a*b^'3*d - q*z^'2*a*b^'2*c*d + z^'3*a*b^'2*c*d - z^'2) * ha + (-q^'13*z^'2*a*b^'2*c*d + q^'12*z^'3*a*b^'2*c*d - q^'12*z*a*b^'2*c*d + q^'10*z^'3*a*b^'2*c*d - 3*q^'10*z*a*b^'2*c*d + 2*q^'9*z^'2*a*b^'2*c*d + q^'9*z^'2*a*b^'2*d - 2*q^'9*a*b^'2*c*d + q^'8*z^'3*a*b^'2*c*d - q^'8*z^'3*a*b^'2*d + q^'8*z*a*b^'2*d + 3*q^'7*z^'2*a*b^'2*c*d - q^'7*z^'2*a*b^'2*d - q^'7*a*b^'2*c*d - q^'6*z^'3*a*b^'2*c*d + q^'6*z*a*b^'2*c + q^'6*z*a*b^'2*d + 2*q^'5*z^'2*a*b^'2*c*d - q^'5*z^'2*a*b^'2*c - q^'5*z^'2*a*b^'2*d - 2*q^'5*a*b^'2*c*d + q^'5*a*b^'2*c + q^'5*a*b^'2*d - q^'4*z^'3*a*b^'2*c*d - q^'4*z^'3*a*b + 3*q^'4*z*a*b^'2*c*d - q^'4*z*a*b^'2*c - q^'4*z*a*b^'2*d - q^'3*z^'2*a*b^'2*d - q^'3*z^'2*a*b - q^'2*z^'3*a*b^'2*c*d + q^'2*z^'3*a*b^'2*d - q^'2*z^'3*a + q^'2*z*a*b^'2*c*d - q^'2*z*a*b^'2*d - q*z^'2*a*b^'2*c*d + q*z^'2*a*b^'2*d - q*z^'2*a*b - q*z^'2*a + z^'3*a*b + z^'3*a) * hb + (-q^'9*z^'2*a*b^'2*d + q^'8*z^'3*a*b^'2*d - q^'8*z*a*b^'2*d + q^'7*z^'2*a*b^'2*d - q^'6*z^'3*a*b^'2 - q^'6*z*a*b^'2*d + q^'5*z^'2*a*b^'2*d - q^'5*z^'2*a*b^'2 - q^'5*a*b^'2*d - q^'4*z^'3*a*b^'2 + q^'4*z*a*b^'2*d + q^'3*z^'2*a*b^'2*d - 2*q^'3*z^'2*a*b^'2 - q^'2*z^'3*a*b^'2*d + q^'2*z^'3*a*b^'2 + q^'2*z*a*b^'2*d - q*z^'2*a*b^'2*d - q*z^'2*a*b^'2 + z^'3*a*b^'2) * hc + (-q^'10*z^'3*a*b^'2*c - q^'9*z^'2*a*b^'2*c - 2*q^'8*z^'3*a*b^'2*c - 3*q^'7*z^'2*a*b^'2*c - q^'6*z^'3*a*b^'2*c - q^'6*z*a*b^'2*c - 3*q^'5*z^'2*a*b^'2*c - q^'5*a*b^'2*c + q^'4*z^'3*a*b^'2*c + q^'4*z*a*b^'2*c - 3*q^'3*z^'2*a*b^'2*c + 2*q^'2*z^'3*a*b^'2*c - q*z^'2*a*b^'2*c + z^'3*a*b^'2*c) * hd

private theorem block_coeff_17 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'13*z^'3*b^'2*c*d - q^'12*z^'2*b^'2*c*d - q^'12*a^'4*b^'2*c*d - 2*q^'11*z^'3*b^'2*c*d + 3*q^'11*z*a^'4*b^'2*c*d + q^'11*z*b^'2*c*d - 3*q^'10*z^'2*a^'4*b^'2*c*d - 4*q^'10*z^'2*b^'2*c*d + q^'10*b^'2*c*d + q^'9*z^'3*a^'4*b^'2*c*d - 2*q^'9*z^'3*b^'2*c*d + 2*q^'9*z*a^'4*b^'2*c*d - q^'9*z*b^'2*c*d - 4*q^'8*z^'2*a^'4*b^'2*c*d - 5*q^'8*z^'2*b^'2*c*d + q^'8*b^'2*c*d + 2*q^'7*z^'3*a^'4*b^'2*c*d - q^'7*z^'3*b^'2*c*d + q^'7*z*a^'4*b^'2*c*d - q^'7*z*b^'2*c*d - q^'7*z*b^'2*c - 3*q^'6*z^'2*a^'4*b^'2*c*d - 5*q^'6*z^'2*b^'2*c*d + q^'6*z^'2*b^'2*c + 2*q^'6*b^'2*c*d - q^'6*b^'2*c + 2*q^'5*z^'3*a^'4*b^'2*c*d - q^'5*z*a^'2*b^'2*c - 4*q^'5*z*b^'2*c*d + q^'5*z*b^'2*c - q^'4*z^'2*a^'4*b^'2*c*d + q^'4*z^'2*a^'2*b^'2*c - q^'4*z^'2*b^'2*c*d - q^'4*a^'2*b^'2*c + q^'3*z^'3*a^'4*b^'2*c*d + q^'3*z*a^'2*b^'2*c - q^'2*z^'2*b^'2*c*d + q^'2*b^'2*c*d + q*z^'3 - q*z*b^'2*c*d - z^'3*a + z^'2 = 0 := by
  linear_combination (norm := ring1) (q^'13*z^'3*b^'2*c*d + q^'12*z^'2*b^'2*c*d + 2*q^'11*z^'3*b^'2*c*d - q^'11*z*b^'2*c*d - q^'11*a^'3*b^'2*c*d + 4*q^'10*z^'2*b^'2*c*d + 3*q^'10*z*a^'3*b^'2*c*d - q^'10*a^'2*b^'2*c*d - q^'10*b^'2*c*d + 2*q^'9*z^'3*b^'2*c*d - 3*q^'9*z^'2*a^'3*b^'2*c*d + 3*q^'9*z*a^'2*b^'2*c*d + q^'9*z*b^'2*c*d - q^'9*a*b^'2*c*d + q^'8*z^'3*a^'3*b^'2*c*d - 3*q^'8*z^'2*a^'2*b^'2*c*d + 5*q^'8*z^'2*b^'2*c*d + 2*q^'8*z*a^'3*b^'2*c*d + 3*q^'8*z*a*b^'2*c*d - q^'8*b^'2*c*d + q^'7*z^'3*a^'2*b^'2*c*d + q^'7*z^'3*b^'2*c*d - 4*q^'7*z^'2*a^'3*b^'2*c*d - 3*q^'7*z^'2*a*b^'2*c*d + 2*q^'7*z*a^'2*b^'2*c*d + q^'7*z*b^'2*c*d + q^'7*z*b^'2*c + 2*q^'6*z^'3*a^'3*b^'2*c*d + q^'6*z^'3*a*b^'2*c*d - 4*q^'6*z^'2*a^'2*b^'2*c*d + 5*q^'6*z^'2*b^'2*c*d - q^'6*z^'2*b^'2*c + q^'6*z*a^'3*b^'2*c*d + 2*q^'6*z*a*b^'2*c*d - 2*q^'6*b^'2*c*d + q^'6*b^'2*c + 2*q^'5*z^'3*a^'2*b^'2*c*d - 3*q^'5*z^'2*a^'3*b^'2*c*d - 4*q^'5*z^'2*a*b^'2*c*d + q^'5*z*a^'2*b^'2*c*d + 4*q^'5*z*b^'2*c*d - q^'5*z*b^'2*c + 2*q^'4*z^'3*a^'3*b^'2*c*d + 2*q^'4*z^'3*a*b^'2*c*d - 3*q^'4*z^'2*a^'2*b^'2*c*d + q^'4*z^'2*b^'2*c*d + q^'4*z*a*b^'2*c*d - q^'4*z*a*b^'2*c + 2*q^'3*z^'3*a^'2*b^'2*c*d - q^'3*z^'2*a^'3*b^'2*c*d - 3*q^'3*z^'2*a*b^'2*c*d + q^'3*z^'2*a*b^'2*c - q^'3*a*b^'2*c + q^'2*z^'3*a^'3*b^'2*c*d + 2*q^'2*z^'3*a*b^'2*c*d - q^'2*z^'2*a^'2*b^'2*c*d + q^'2*z^'2*b^'2*c*d + q^'2*z*a*b^'2*c - q^'2*b^'2*c*d + q*z^'3*a^'2*b^'2*c*d - q*z^'3 - q*z^'2*a*b^'2*c*d + q*z*b^'2*c*d + z^'3*a*b^'2*c*d - z^'2) * ha + (-q^'4*z^'3*a*b - q^'3*z^'2*a*b - q^'2*z^'3*a - q*z^'2*a*b - q*z^'2*a + z^'3*a*b + z^'3*a) * hb + (-q^'6*z^'3*a*b^'2 - q^'5*z^'2*a*b^'2 - q^'4*z^'3*a*b^'2 - 2*q^'3*z^'2*a*b^'2 + q^'2*z^'3*a*b^'2 - q*z^'2*a*b^'2 + z^'3*a*b^'2) * hc + (-q^'10*z^'3*a*b^'2*c - q^'9*z^'2*a*b^'2*c - 2*q^'8*z^'3*a*b^'2*c + q^'8*z*a*b^'2*c - 4*q^'7*z^'2*a*b^'2*c + q^'7*a*b^'2*c - q^'6*z^'3*a*b^'2*c - q^'6*z*a*b^'2*c - 4*q^'5*z^'2*a*b^'2*c + q^'4*z^'3*a*b^'2*c + q^'4*z*a*b^'2*c - 4*q^'3*z^'2*a*b^'2*c + q^'3*a*b^'2*c + 2*q^'2*z^'3*a*b^'2*c - q^'2*z*a*b^'2*c - q*z^'2*a*b^'2*c + z^'3*a*b^'2*c) * hd

private theorem block_coeff_18 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'14*z^'2*b^'3*c*d + q^'13*z^'3*b^'3*c*d - q^'13*z^'3*b^'2*c*d - q^'13*z*a^'2*b^'3*c*d - q^'13*z*b^'3*c*d + 2*q^'12*z^'2*a^'2*b^'3*c*d - q^'12*z^'2*b^'3*c*d - q^'12*z^'2*b^'2*c*d - q^'12*a^'4*b^'2*c*d - q^'12*a^'2*b^'3*c*d - q^'11*z^'3*a^'2*b^'3*c*d + 2*q^'11*z^'3*b^'3*c*d - 2*q^'11*z^'3*b^'2*c*d + 3*q^'11*z*a^'4*b^'2*c*d - 3*q^'11*z*b^'3*c*d - 3*q^'10*z^'2*a^'4*b^'2*c*d + 4*q^'10*z^'2*a^'2*b^'3*c*d + q^'10*z^'2*b^'3*d - 3*q^'10*z^'2*b^'2*c*d - 2*q^'10*a^'2*b^'3*c*d - q^'10*b^'3*c*d + q^'9*z^'3*a^'4*b^'2*c*d - 3*q^'9*z^'3*a^'2*b^'3*c*d + 3*q^'9*z^'3*b^'3*c*d - q^'9*z^'3*b^'3*d - 2*q^'9*z^'3*b^'2*c*d + 2*q^'9*z*a^'4*b^'2*c*d + 4*q^'9*z*a^'2*b^'3*c*d - 3*q^'9*z*b^'3*c*d + q^'9*z*b^'3*d - 4*q^'8*z^'2*a^'4*b^'2*c*d + q^'8*z^'2*a^'2*b^'3*c*d + q^'8*z^'2*b^'3*c*d - 5*q^'8*z^'2*b^'2*c*d - q^'8*a^'2*b^'3*c*d - q^'8*b^'3*c*d + q^'8*b^'2*c*d + 2*q^'7*z^'3*a^'4*b^'2*c*d - 3*q^'7*z^'3*a^'2*b^'3*c*d + 3*q^'7*z^'3*b^'3*c*d - q^'7*z^'3*b^'3*d - q^'7*z^'3*b^'2*c*d + q^'7*z*a^'4*b^'2*c*d + 3*q^'7*z*a^'2*b^'3*c*d + q^'7*z*a^'2*b^'3*d - 4*q^'7*z*b^'3*c*d + q^'7*z*b^'3*c + 2*q^'7*z*b^'3*d - 3*q^'7*z*b^'2*c*d - 3*q^'6*z^'2*a^'4*b^'2*c*d - 2*q^'6*z^'2*a^'2*b^'3*d + 4*q^'6*z^'2*b^'3*c*d - q^'6*z^'2*b^'3*c - 2*q^'6*z^'2*b^'3*d - 3*q^'6*z^'2*b^'2*c*d - q^'6*a^'2*b^'3*c*d + q^'6*a^'2*b^'3*d - 2*q^'6*b^'3*c*d + q^'6*b^'3*c + q^'6*b^'3*d + 2*q^'5*z^'3*a^'4*b^'2*c*d - 2*q^'5*z^'3*a^'2*b^'3*c*d + q^'5*z^'3*a^'2*b^'3*d + q^'5*z^'3*b^'3*c*d + 3*q^'5*z*a^'2*b^'3*c*d - 2*q^'5*z*a^'2*b^'3*d - q^'5*z*b^'3*d - 2*q^'5*z*b^'2*c*d - q^'4*z^'2*a^'4*b^'2*c*d - q^'4*z^'2*a^'2*b^'3*c*d + 2*q^'4*z^'2*b^'3*c*d - q^'4*z^'2*b^'3*c - q^'4*z^'2*b^'2*c*d - q^'4*b^'3*c*d + q^'4*b^'3*c + q^'3*z^'3*a^'4*b^'2*c*d - q^'3*z^'3*a^'2*b^'3*c*d + q^'3*z^'3*a^'2*b^'3*d + q^'3*z*a^'2*b^'3*c*d - q^'3*z*a^'2*b^'3*d + q^'3*z*b^'3*c*d - q^'3*z*b^'3*c - q^'3*z*b^'2*c*d - q^'2*z^'2*a^'2*b^'3*c*d + q^'2*z^'2*a^'2*b^'3*d + q*z^'3 - z^'3*a + z^'2 = 0 := by
  linear_combination (norm := ring1) (q^'14*z^'2*b^'3*c*d - q^'13*z^'3*b^'3*c*d + q^'13*z^'3*b^'2*c*d + q^'13*z*b^'3*c*d + q^'12*z^'2*b^'3*c*d + q^'12*z^'2*b^'2*c*d - q^'12*z*a*b^'3*c*d - 2*q^'11*z^'3*b^'3*c*d + 2*q^'11*z^'3*b^'2*c*d + 2*q^'11*z^'2*a*b^'3*c*d + 3*q^'11*z*b^'3*c*d - q^'11*a^'3*b^'2*c*d - q^'11*a*b^'3*c*d - q^'10*z^'3*a*b^'3*c*d - q^'10*z^'2*b^'3*d + 3*q^'10*z^'2*b^'2*c*d + 3*q^'10*z*a^'3*b^'2*c*d - q^'10*a^'2*b^'2*c*d + q^'10*b^'3*c*d - 3*q^'9*z^'3*b^'3*c*d + q^'9*z^'3*b^'3*d + 2*q^'9*z^'3*b^'2*c*d - 3*q^'9*z^'2*a^'3*b^'2*c*d + 4*q^'9*z^'2*a*b^'3*c*d + 3*q^'9*z*a^'2*b^'2*c*d + 3*q^'9*z*b^'3*c*d - q^'9*z*b^'3*d - 2*q^'9*a*b^'3*c*d - q^'9*a*b^'2*c*d + q^'8*z^'3*a^'3*b^'2*c*d - 3*q^'8*z^'3*a*b^'3*c*d - 3*q^'8*z^'2*a^'2*b^'2*c*d - q^'8*z^'2*b^'3*c*d + 5*q^'8*z^'2*b^'2*c*d + 2*q^'8*z*a^'3*b^'2*c*d + 4*q^'8*z*a*b^'3*c*d + 3*q^'8*z*a*b^'2*c*d + q^'8*b^'3*c*d - q^'8*b^'2*c*d + q^'7*z^'3*a^'2*b^'2*c*d - 3*q^'7*z^'3*b^'3*c*d + q^'7*z^'3*b^'3*d + q^'7*z^'3*b^'2*c*d - 4*q^'7*z^'2*a^'3*b^'2*c*d + q^'7*z^'2*a*b^'3*c*d - 3*q^'7*z^'2*a*b^'2*c*d + 2*q^'7*z*a^'2*b^'2*c*d + 4*q^'7*z*b^'3*c*d - q^'7*z*b^'3*c - 2*q^'7*z*b^'3*d + 3*q^'7*z*b^'2*c*d - q^'7*a*b^'3*c*d + 2*q^'6*z^'3*a^'3*b^'2*c*d - 3*q^'6*z^'3*a*b^'3*c*d + q^'6*z^'3*a*b^'2*c*d - 4*q^'6*z^'2*a^'2*b^'2*c*d - 4*q^'6*z^'2*b^'3*c*d + q^'6*z^'2*b^'3*c + 2*q^'6*z^'2*b^'3*d + 3*q^'6*z^'2*b^'2*c*d + q^'6*z*a^'3*b^'2*c*d + 3*q^'6*z*a*b^'3*c*d + q^'6*z*a*b^'3*d + 2*q^'6*z*a*b^'2*c*d + 2*q^'6*b^'3*c*d - q^'6*b^'3*c - q^'6*b^'3*d + 2*q^'5*z^'3*a^'2*b^'2*c*d - q^'5*z^'3*b^'3*c*d - 3*q^'5*z^'2*a^'3*b^'2*c*d - 2*q^'5*z^'2*a*b^'3*d - 4*q^'5*z^'2*a*b^'2*c*d + q^'5*z*a^'2*b^'2*c*d + q^'5*z*b^'3*d + 2*q^'5*z*b^'2*c*d - q^'5*a*b^'3*c*d + q^'5*a*b^'3*d + 2*q^'4*z^'3*a^'3*b^'2*c*d - 2*q^'4*z^'3*a*b^'3*c*d + q^'4*z^'3*a*b^'3*d + 2*q^'4*z^'3*a*b^'2*c*d - 3*q^'4*z^'2*a^'2*b^'2*c*d - 2*q^'4*z^'2*b^'3*c*d + q^'4*z^'2*b^'3*c + q^'4*z^'2*b^'2*c*d + 3*q^'4*z*a*b^'3*c*d - 2*q^'4*z*a*b^'3*d + q^'4*z*a*b^'2*c*d + q^'4*b^'3*c*d - q^'4*b^'3*c + 2*q^'3*z^'3*a^'2*b^'2*c*d - q^'3*z^'2*a^'3*b^'2*c*d - q^'3*z^'2*a*b^'3*c*d - 3*q^'3*z^'2*a*b^'2*c*d - q^'3*z*b^'3*c*d + q^'3*z*b^'3*c + q^'3*z*b^'2*c*d + q^'2*z^'3*a^'3*b^'2*c*d - q^'2*z^'3*a*b^'3*c*d + q^'2*z^'3*a*b^'3*d + 2*q^'2*z^'3*a*b^'2*c*d - q^'2*z^'2*a^'2*b^'2*c*d + q^'2*z*a*b^'3*c*d - q^'2*z*a*b^'3*d + q*z^'3*a^'2*b^'2*c*d - q*z^'3 - q*z^'2*a*b^'3*c*d + q*z^'2*a*b^'3*d - q*z^'2*a*b^'2*c*d + z^'3*a*b^'2*c*d - z^'2) * ha + (-q^'13*z^'2*a*b^'2*c*d + q^'12*z^'3*a*b^'2*c*d - q^'12*z*a*b^'2*c*d + q^'10*z^'3*a*b^'2*c*d - 3*q^'10*z*a*b^'2*c*d + 2*q^'9*z^'2*a*b^'2*c*d + q^'9*z^'2*a*b^'2*d - 2*q^'9*a*b^'2*c*d + q^'8*z^'3*a*b^'2*c*d - q^'8*z^'3*a*b^'2*d + q^'8*z*a*b^'2*d + 3*q^'7*z^'2*a*b^'2*c*d - q^'7*z^'2*a*b^'2*d - q^'7*a*b^'2*c*d - q^'6*z^'3*a*b^'2*c*d + q^'6*z*a*b^'2*c + q^'6*z*a*b^'2*d + 2*q^'5*z^'2*a*b^'2*c*d - q^'5*z^'2*a*b^'2*c - q^'5*z^'2*a*b^'2*d - 2*q^'5*a*b^'2*c*d + q^'5*a*b^'2*c + q^'5*a*b^'2*d - q^'4*z^'3*a*b^'2*c*d - q^'4*z^'3*a*b + 3*q^'4*z*a*b^'2*c*d - q^'4*z*a*b^'2*c - q^'4*z*a*b^'2*d - q^'3*z^'2*a*b^'2*d - q^'3*z^'2*a*b - q^'2*z^'3*a*b^'2*c*d + q^'2*z^'3*a*b^'2*d - q^'2*z^'3*a + q^'2*z*a*b^'2*c*d - q^'2*z*a*b^'2*d - q*z^'2*a*b^'2*c*d + q*z^'2*a*b^'2*d - q*z^'2*a*b - q*z^'2*a + z^'3*a*b + z^'3*a) * hb + (-q^'9*z^'2*a*b^'2*d + q^'8*z^'3*a*b^'2*d - q^'8*z*a*b^'2*d + q^'7*z^'2*a*b^'2*d - q^'6*z^'3*a*b^'2 - q^'6*z*a*b^'2*d + q^'5*z^'2*a*b^'2*d - q^'5*z^'2*a*b^'2 - q^'5*a*b^'2*d - q^'4*z^'3*a*b^'2 + q^'4*z*a*b^'2*d + q^'3*z^'2*a*b^'2*d - 2*q^'3*z^'2*a*b^'2 - q^'2*z^'3*a*b^'2*d + q^'2*z^'3*a*b^'2 + q^'2*z*a*b^'2*d - q*z^'2*a*b^'2*d - q*z^'2*a*b^'2 + z^'3*a*b^'2) * hc + (-q^'10*z^'3*a*b^'2*c - q^'9*z^'2*a*b^'2*c - 2*q^'8*z^'3*a*b^'2*c - 3*q^'7*z^'2*a*b^'2*c - q^'6*z^'3*a*b^'2*c - q^'6*z*a*b^'2*c - 3*q^'5*z^'2*a*b^'2*c - q^'5*a*b^'2*c + q^'4*z^'3*a*b^'2*c + q^'4*z*a*b^'2*c - 3*q^'3*z^'2*a*b^'2*c + 2*q^'2*z^'3*a*b^'2*c - q*z^'2*a*b^'2*c + z^'3*a*b^'2*c) * hd

private theorem block_coeff_19 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'13*z^'3*b^'2*c*d + q^'12*z^'2*b^'3*c*d - q^'12*z^'2*b^'2*c*d - q^'12*a^'4*b^'2*c*d - q^'11*z^'3*b^'3*c*d - 2*q^'11*z^'3*b^'2*c*d + 3*q^'11*z*a^'4*b^'2*c*d + q^'11*z*b^'3*c*d - 3*q^'10*z^'2*a^'4*b^'2*c*d - 3*q^'10*z^'2*b^'2*c*d + q^'9*z^'3*a^'4*b^'2*c*d - q^'9*z^'3*b^'3*c*d - 2*q^'9*z^'3*b^'2*c*d + 2*q^'9*z*a^'4*b^'2*c*d + 2*q^'9*z*b^'3*c*d - 4*q^'8*z^'2*a^'4*b^'2*c*d - 2*q^'8*z^'2*b^'3*c*d - q^'8*z^'2*b^'3*d - 5*q^'8*z^'2*b^'2*c*d + q^'8*b^'3*c*d + q^'8*b^'2*c*d + 2*q^'7*z^'3*a^'4*b^'2*c*d + q^'7*z^'3*b^'3*d - q^'7*z^'3*b^'2*c*d + q^'7*z*a^'4*b^'2*c*d + q^'7*z*b^'3*c - 2*q^'7*z*b^'3*d - 3*q^'7*z*b^'2*c*d - 3*q^'6*z^'2*a^'4*b^'2*c*d - 2*q^'6*z^'2*b^'3*c*d - q^'6*z^'2*b^'3*c + 2*q^'6*z^'2*b^'3*d - 3*q^'6*z^'2*b^'2*c*d + q^'6*b^'3*c*d + q^'6*b^'3*c - q^'6*b^'3*d + 2*q^'5*z^'3*a^'4*b^'2*c*d + q^'5*z^'3*b^'3*c*d - 2*q^'5*z*b^'3*c*d - 2*q^'5*z*b^'2*c*d - q^'4*z^'2*a^'4*b^'2*c*d - q^'4*z^'2*b^'3*c + 2*q^'4*z^'2*b^'3*d - q^'4*z^'2*b^'2*c*d + q^'4*b^'3*c - q^'4*b^'3*d + q^'3*z^'3*a^'4*b^'2*c*d + q^'3*z^'3*b^'3*c*d - q^'3*z^'3*b^'3*d - q^'3*z*b^'3*c*d - q^'3*z*b^'3*c + 2*q^'3*z*b^'3*d - q^'3*z*b^'2*c*d + q^'2*z^'2*b^'3*c*d - q^'2*z^'2*b^'3*d + q*z^'3 - z^'3*a + z^'2 = 0 := by
  linear_combination (norm := ring1) (q^'13*z^'3*b^'2*c*d - q^'12*z^'2*b^'3*c*d + q^'12*z^'2*b^'2*c*d + q^'11*z^'3*b^'3*c*d + 2*q^'11*z^'3*b^'2*c*d - q^'11*z*b^'3*c*d - q^'11*a^'3*b^'2*c*d + 3*q^'10*z^'2*b^'2*c*d + 3*q^'10*z*a^'3*b^'2*c*d - q^'10*a^'2*b^'2*c*d + q^'9*z^'3*b^'3*c*d + 2*q^'9*z^'3*b^'2*c*d - 3*q^'9*z^'2*a^'3*b^'2*c*d + 3*q^'9*z*a^'2*b^'2*c*d - 2*q^'9*z*b^'3*c*d - q^'9*a*b^'2*c*d + q^'8*z^'3*a^'3*b^'2*c*d - 3*q^'8*z^'2*a^'2*b^'2*c*d + 2*q^'8*z^'2*b^'3*c*d + q^'8*z^'2*b^'3*d + 5*q^'8*z^'2*b^'2*c*d + 2*q^'8*z*a^'3*b^'2*c*d + 3*q^'8*z*a*b^'2*c*d - q^'8*b^'3*c*d - q^'8*b^'2*c*d + q^'7*z^'3*a^'2*b^'2*c*d - q^'7*z^'3*b^'3*d + q^'7*z^'3*b^'2*c*d - 4*q^'7*z^'2*a^'3*b^'2*c*d - 3*q^'7*z^'2*a*b^'2*c*d + 2*q^'7*z*a^'2*b^'2*c*d - q^'7*z*b^'3*c + 2*q^'7*z*b^'3*d + 3*q^'7*z*b^'2*c*d + 2*q^'6*z^'3*a^'3*b^'2*c*d + q^'6*z^'3*a*b^'2*c*d - 4*q^'6*z^'2*a^'2*b^'2*c*d + 2*q^'6*z^'2*b^'3*c*d + q^'6*z^'2*b^'3*c - 2*q^'6*z^'2*b^'3*d + 3*q^'6*z^'2*b^'2*c*d + q^'6*z*a^'3*b^'2*c*d + 2*q^'6*z*a*b^'2*c*d - q^'6*b^'3*c*d - q^'6*b^'3*c + q^'6*b^'3*d + 2*q^'5*z^'3*a^'2*b^'2*c*d - q^'5*z^'3*b^'3*c*d - 3*q^'5*z^'2*a^'3*b^'2*c*d - 4*q^'5*z^'2*a*b^'2*c*d + q^'5*z*a^'2*b^'2*c*d + 2*q^'5*z*b^'3*c*d + 2*q^'5*z*b^'2*c*d + 2*q^'4*z^'3*a^'3*b^'2*c*d + 2*q^'4*z^'3*a*b^'2*c*d - 3*q^'4*z^'2*a^'2*b^'2*c*d + q^'4*z^'2*b^'3*c - 2*q^'4*z^'2*b^'3*d + q^'4*z^'2*b^'2*c*d + q^'4*z*a*b^'2*c*d - q^'4*b^'3*c + q^'4*b^'3*d + 2*q^'3*z^'3*a^'2*b^'2*c*d - q^'3*z^'3*b^'3*c*d + q^'3*z^'3*b^'3*d - q^'3*z^'2*a^'3*b^'2*c*d - 3*q^'3*z^'2*a*b^'2*c*d + q^'3*z*b^'3*c*d + q^'3*z*b^'3*c - 2*q^'3*z*b^'3*d + q^'3*z*b^'2*c*d + q^'2*z^'3*a^'3*b^'2*c*d + 2*q^'2*z^'3*a*b^'2*c*d - q^'2*z^'2*a^'2*b^'2*c*d - q^'2*z^'2*b^'3*c*d + q^'2*z^'2*b^'3*d + q*z^'3*a^'2*b^'2*c*d - q*z^'3 - q*z^'2*a*b^'2*c*d + z^'3*a*b^'2*c*d - z^'2) * ha + (q^'11*z^'2*a*b^'2*c*d - q^'10*z^'3*a*b^'2*c*d + q^'10*z*a*b^'2*c*d - q^'9*z^'2*a*b^'2*c*d + q^'8*z*a*b^'2*c*d - q^'7*z^'2*a*b^'2*c*d - q^'7*z^'2*a*b^'2*d + q^'7*a*b^'2*c*d + q^'6*z^'3*a*b^'2*d - q^'6*z*a*b^'2*c*d + q^'6*z*a*b^'2*c - 2*q^'6*z*a*b^'2*d - q^'5*z^'2*a*b^'2*c*d - q^'5*z^'2*a*b^'2*c + 3*q^'5*z^'2*a*b^'2*d + q^'5*a*b^'2*c - q^'5*a*b^'2*d + q^'4*z^'3*a*b^'2*c*d - q^'4*z^'3*a*b^'2*d - q^'4*z^'3*a*b - q^'4*z*a*b^'2*c*d - q^'4*z*a*b^'2*c + 2*q^'4*z*a*b^'2*d + q^'3*z^'2*a*b^'2*c*d - q^'3*z^'2*a*b^'2*d - q^'3*z^'2*a*b - q^'2*z^'3*a - q*z^'2*a*b - q*z^'2*a + z^'3*a*b + z^'3*a) * hb + (q^'7*z^'2*a*b^'2*d - q^'6*z^'3*a*b^'2*d - q^'6*z^'3*a*b^'2 + 2*q^'6*z*a*b^'2*d - 3*q^'5*z^'2*a*b^'2*d - q^'5*z^'2*a*b^'2 + q^'5*a*b^'2*d + q^'4*z^'3*a*b^'2*d - q^'4*z^'3*a*b^'2 - 2*q^'4*z*a*b^'2*d + q^'3*z^'2*a*b^'2*d - 2*q^'3*z^'2*a*b^'2 + q^'2*z^'3*a*b^'2 - q*z^'2*a*b^'2 + z^'3*a*b^'2) * hc + (-q^'10*z^'3*a*b^'2*c - q^'9*z^'2*a*b^'2*c - 2*q^'8*z^'3*a*b^'2*c - 3*q^'7*z^'2*a*b^'2*c - q^'6*z^'3*a*b^'2*c - q^'6*z*a*b^'2*c - 3*q^'5*z^'2*a*b^'2*c - q^'5*a*b^'2*c + q^'4*z^'3*a*b^'2*c + q^'4*z*a*b^'2*c - 3*q^'3*z^'2*a*b^'2*c + 2*q^'2*z^'3*a*b^'2*c - q*z^'2*a*b^'2*c + z^'3*a*b^'2*c) * hd

private theorem block_coeff_20 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'14*z^'3*b^'2*c*d - q^'13*z^'2*b^'2*c*d - 2*q^'12*z^'3*b^'2*c*d + q^'12*a^'5*b^'2*c*d - 2*q^'11*z^'2*b^'2*c*d - 3*q^'11*z*a^'5*b^'2*c*d - q^'11*z*a*b^'2*c*d - 3*q^'10*z^'3*b^'2*c*d + 3*q^'10*z^'2*a^'5*b^'2*c*d + 2*q^'10*z^'2*a*b^'2*c*d - q^'10*a*b^'2*c*d - q^'9*z^'3*a^'5*b^'2*c*d - q^'9*z^'3*a*b^'2*c*d - 3*q^'9*z^'2*b^'2*c*d - 2*q^'9*z*a^'5*b^'2*c*d + 2*q^'9*z*a*b^'2*c*d - 3*q^'8*z^'3*b^'2*c*d + 4*q^'8*z^'2*a^'5*b^'2*c*d - 2*q^'7*z^'3*a^'5*b^'2*c*d - q^'7*z^'3*a*b^'2*c*d - 2*q^'7*z^'2*b^'2*c*d - q^'7*z*a^'5*b^'2*c*d - 3*q^'6*z^'3*b^'2*c*d + 3*q^'6*z^'2*a^'5*b^'2*c*d + q^'6*z^'2*a*b^'2*c*d + q^'6*z*b^'2*c*d + q^'6*z*b^'2*c - q^'6*a*b^'2*c*d - 2*q^'5*z^'3*a^'5*b^'2*c*d - q^'5*z^'3*a*b^'2*c*d - 2*q^'5*z^'2*b^'2*c*d - q^'5*z^'2*b^'2*c + 2*q^'5*z*a*b^'2*c*d - q^'5*z*a*b^'2*c + q^'5*b^'2*c - 2*q^'4*z^'3*b^'2*c*d + q^'4*z^'2*a^'5*b^'2*c*d + q^'4*z^'2*a*b^'2*c + 2*q^'4*z*b^'2*c*d - q^'4*z*b^'2*c - q^'4*a*b^'2*c - q^'3*z^'3*a^'5*b^'2*c*d - q^'3*z^'3*a*b^'2*c*d - 3*q^'3*z^'2*b^'2*c*d + q^'3*z*a*b^'2*c*d + q^'3*z*a*b^'2*c + q^'3*b^'2*c*d + q^'2*z^'3 - q^'2*z^'2*a*b^'2*c*d - q^'2*z*b^'2*c*d - 2*q*z^'3*a + q*z^'2 + z^'3*a^'2 + z^'3 - z^'2*a = 0 := by
  linear_combination (norm := ring1) (q^'15*z^'3*a*b^'2*c*d + q^'14*z^'3*b^'2*c*d + q^'14*z^'2*a*b^'2*c*d + 2*q^'13*z^'3*a*b^'2*c*d + q^'13*z^'2*b^'2*c*d + 2*q^'12*z^'3*b^'2*c*d + 2*q^'12*z^'2*a*b^'2*c*d + 3*q^'11*z^'3*a*b^'2*c*d + 2*q^'11*z^'2*b^'2*c*d + q^'11*z*a*b^'2*c*d + q^'11*a^'4*b^'2*c*d + 3*q^'10*z^'3*b^'2*c*d + q^'10*z^'2*a*b^'2*c*d - 3*q^'10*z*a^'4*b^'2*c*d + q^'10*a^'3*b^'2*c*d + q^'10*a*b^'2*c*d + 4*q^'9*z^'3*a*b^'2*c*d + 3*q^'9*z^'2*a^'4*b^'2*c*d + 3*q^'9*z^'2*b^'2*c*d - 3*q^'9*z*a^'3*b^'2*c*d - 2*q^'9*z*a*b^'2*c*d + q^'9*a^'2*b^'2*c*d - q^'8*z^'3*a^'4*b^'2*c*d + 3*q^'8*z^'3*b^'2*c*d + 3*q^'8*z^'2*a^'3*b^'2*c*d + 2*q^'8*z^'2*a*b^'2*c*d - 2*q^'8*z*a^'4*b^'2*c*d - 3*q^'8*z*a^'2*b^'2*c*d - q^'7*z^'3*a^'3*b^'2*c*d + 4*q^'7*z^'3*a*b^'2*c*d + 4*q^'7*z^'2*a^'4*b^'2*c*d + 3*q^'7*z^'2*a^'2*b^'2*c*d + 2*q^'7*z^'2*b^'2*c*d - 2*q^'7*z*a^'3*b^'2*c*d - q^'7*z*a*b^'2*c*d - q^'7*z*a*b^'2*c - 2*q^'6*z^'3*a^'4*b^'2*c*d - q^'6*z^'3*a^'2*b^'2*c*d + 3*q^'6*z^'3*b^'2*c*d + 4*q^'6*z^'2*a^'3*b^'2*c*d + q^'6*z^'2*a*b^'2*c*d + q^'6*z^'2*a*b^'2*c - q^'6*z*a^'4*b^'2*c*d - 2*q^'6*z*a^'2*b^'2*c*d - q^'6*z*b^'2*c*d - q^'6*z*b^'2*c + q^'6*a*b^'2*c*d - q^'6*a*b^'2*c - 2*q^'5*z^'3*a^'3*b^'2*c*d + 3*q^'5*z^'3*a*b^'2*c*d + 3*q^'5*z^'2*a^'4*b^'2*c*d + 4*q^'5*z^'2*a^'2*b^'2*c*d + 2*q^'5*z^'2*b^'2*c*d + q^'5*z^'2*b^'2*c - q^'5*z*a^'3*b^'2*c*d - 4*q^'5*z*a*b^'2*c*d + 2*q^'5*z*a*b^'2*c - q^'5*b^'2*c - 2*q^'4*z^'3*a^'4*b^'2*c*d - 2*q^'4*z^'3*a^'2*b^'2*c*d + 2*q^'4*z^'3*b^'2*c*d + 3*q^'4*z^'2*a^'3*b^'2*c*d + 3*q^'4*z^'2*a*b^'2*c*d - q^'4*z^'2*a*b^'2*c - q^'4*z*a^'2*b^'2*c*d - 2*q^'4*z*b^'2*c*d + q^'4*z*b^'2*c - q^'4*a*b^'2*c*d + q^'4*a*b^'2*c - 2*q^'3*z^'3*a^'3*b^'2*c*d + q^'3*z^'3*a*b^'2*c*d - q^'3*z^'3*a + q^'3*z^'2*a^'4*b^'2*c*d + 3*q^'3*z^'2*a^'2*b^'2*c*d + 3*q^'3*z^'2*b^'2*c*d - q^'3*z*a*b^'2*c - q^'3*b^'2*c*d - q^'2*z^'3*a^'4*b^'2*c*d - 2*q^'2*z^'3*a^'2*b^'2*c*d - q^'2*z^'3 + q^'2*z^'2*a^'3*b^'2*c*d + q^'2*z^'2*a*b^'2*c*d - q^'2*z^'2*a + q^'2*z*b^'2*c*d - q*z^'3*a^'3*b^'2*c*d + q*z^'3*a + q*z^'2*a^'2*b^'2*c*d - q*z^'2 - z^'3*a^'2*b^'2*c*d - z^'3 + z^'2*a) * ha + (-q^'6*z^'3*a^'2*b - q^'5*z^'2*a^'2*b - q^'4*z^'3*a^'2 - q^'3*z^'2*a^'2 + q^'2*z^'3*a^'2 + q*z^'2*a^'2*b + q*z^'2*a^'2 - z^'3*a^'2*b - z^'3*a^'2) * hb + (-q^'8*z^'3*a^'2*b^'2 - q^'7*z^'2*a^'2*b^'2 - q^'6*z^'3*a^'2*b^'2 - q^'5*z^'2*a^'2*b^'2 + q^'3*z^'2*a^'2*b^'2 - q^'2*z^'3*a^'2*b^'2 + q*z^'2*a^'2*b^'2 - z^'3*a^'2*b^'2) * hc + (-q^'12*z^'3*a^'2*b^'2*c - q^'11*z^'2*a^'2*b^'2*c - 2*q^'10*z^'3*a^'2*b^'2*c - 2*q^'9*z^'2*a^'2*b^'2*c - 2*q^'8*z^'3*a^'2*b^'2*c - q^'8*z*a^'2*b^'2*c - q^'7*a^'2*b^'2*c - 2*q^'6*z^'3*a^'2*b^'2*c + 2*q^'6*z*a^'2*b^'2*c + q^'5*a^'2*b^'2*c - 2*q^'4*z^'3*a^'2*b^'2*c - q^'4*z*a^'2*b^'2*c + 2*q^'3*z^'2*a^'2*b^'2*c - 2*q^'2*z^'3*a^'2*b^'2*c + q*z^'2*a^'2*b^'2*c - z^'3*a^'2*b^'2*c) * hd

private theorem block_coeff_21 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'15*z^'2*b^'3*c*d + q^'14*z^'3*b^'3*c*d - q^'14*z^'3*b^'2*c*d - q^'14*z*b^'3*c*d - q^'13*z^'2*b^'3*c*d - q^'13*z^'2*b^'2*c*d + q^'13*z*a^'3*b^'3*c*d + 2*q^'12*z^'3*b^'3*c*d - 2*q^'12*z^'3*b^'2*c*d - 2*q^'12*z^'2*a^'3*b^'3*c*d - 3*q^'12*z*b^'3*c*d + q^'12*a^'5*b^'2*c*d + q^'12*a^'3*b^'3*c*d + q^'11*z^'3*a^'3*b^'3*c*d - 3*q^'11*z^'2*b^'2*c*d - 3*q^'11*z*a^'5*b^'2*c*d - q^'11*b^'3*c*d + 3*q^'10*z^'3*b^'3*c*d - 2*q^'10*z^'3*b^'2*c*d + 3*q^'10*z^'2*a^'5*b^'2*c*d - 4*q^'10*z^'2*a^'3*b^'3*c*d - 3*q^'10*z*b^'3*c*d - q^'10*z*b^'2*c*d + 2*q^'10*a^'3*b^'3*c*d - q^'9*z^'3*a^'5*b^'2*c*d + 3*q^'9*z^'3*a^'3*b^'3*c*d + q^'9*z^'2*b^'3*c*d - q^'9*z^'2*b^'3*d - 3*q^'9*z^'2*b^'2*c*d - 2*q^'9*z*a^'5*b^'2*c*d - 4*q^'9*z*a^'3*b^'3*c*d - q^'9*b^'3*c*d + 3*q^'8*z^'3*b^'3*c*d + q^'8*z^'3*b^'3*d - 2*q^'8*z^'3*b^'2*c*d + 4*q^'8*z^'2*a^'5*b^'2*c*d - q^'8*z^'2*a^'3*b^'3*c*d - 4*q^'8*z*b^'3*c*d + q^'8*z*b^'3*c - q^'8*z*b^'3*d - 2*q^'8*z*b^'2*c*d + q^'8*a^'3*b^'3*c*d - 2*q^'7*z^'3*a^'5*b^'2*c*d + 3*q^'7*z^'3*a^'3*b^'3*c*d + 4*q^'7*z^'2*b^'3*c*d - q^'7*z^'2*b^'3*c - q^'7*z^'2*b^'2*c*d - q^'7*z*a^'5*b^'2*c*d - 3*q^'7*z*a^'3*b^'3*c*d + q^'7*z*a*b^'3*d - 2*q^'7*b^'3*c*d + q^'7*b^'3*c - q^'7*b^'2*c*d + q^'6*z^'3*b^'3*c*d + q^'6*z^'3*b^'3*d - 2*q^'6*z^'3*b^'2*c*d + 3*q^'6*z^'2*a^'5*b^'2*c*d - 2*q^'6*z^'2*a*b^'3*d - q^'6*z*b^'3*c - 2*q^'6*z*b^'3*d + q^'6*z*b^'2*c*d + q^'6*a^'3*b^'3*c*d + q^'6*a*b^'3*d - 2*q^'5*z^'3*a^'5*b^'2*c*d + 2*q^'5*z^'3*a^'3*b^'3*c*d + q^'5*z^'3*a*b^'3*d + 2*q^'5*z^'2*b^'3*c*d + 2*q^'5*z^'2*b^'3*d - 2*q^'5*z^'2*b^'2*c*d - 3*q^'5*z*a^'3*b^'3*c*d - q^'5*z*a*b^'3*c - 2*q^'5*z*a*b^'3*d - q^'5*b^'3*c*d - q^'5*b^'3*d - q^'4*z^'3*b^'2*c*d + q^'4*z^'2*a^'5*b^'2*c*d + q^'4*z^'2*a^'3*b^'3*c*d + q^'4*z^'2*a*b^'3*c + q^'4*z*b^'3*c*d + q^'4*z*b^'3*d - q^'4*a*b^'3*c - q^'3*z^'3*a^'5*b^'2*c*d + q^'3*z^'3*a^'3*b^'3*c*d + q^'3*z^'3*a*b^'3*d - q^'3*z^'2*b^'2*c*d - q^'3*z*a^'3*b^'3*c*d + q^'3*z*a*b^'3*c - q^'3*z*a*b^'3*d + q^'2*z^'3 + q^'2*z^'2*a^'3*b^'3*c*d + q^'2*z^'2*a*b^'3*d - 2*q*z^'3*a + 2*q*z^'2 + z^'3*a^'2 - 2*z^'2*a + z = 0 := by
  linear_combination (norm := ring1) (q^'16*z^'2*a*b^'3*c*d - q^'15*z^'3*a*b^'3*c*d + q^'15*z^'3*a*b^'2*c*d + q^'15*z^'2*b^'3*c*d + q^'15*z*a*b^'3*c*d - q^'14*z^'3*b^'3*c*d + q^'14*z^'3*b^'2*c*d + q^'14*z^'2*a*b^'3*c*d + q^'14*z^'2*a*b^'2*c*d + q^'14*z*b^'3*c*d - 2*q^'13*z^'3*a*b^'3*c*d + 2*q^'13*z^'3*a*b^'2*c*d + q^'13*z^'2*b^'3*c*d + q^'13*z^'2*b^'2*c*d + 3*q^'13*z*a*b^'3*c*d - 2*q^'12*z^'3*b^'3*c*d + 2*q^'12*z^'3*b^'2*c*d + 3*q^'12*z^'2*a*b^'2*c*d + q^'12*z*a^'2*b^'3*c*d + 3*q^'12*z*b^'3*c*d + q^'12*a*b^'3*c*d - 3*q^'11*z^'3*a*b^'3*c*d + 2*q^'11*z^'3*a*b^'2*c*d - 2*q^'11*z^'2*a^'2*b^'3*c*d + 3*q^'11*z^'2*b^'2*c*d + 3*q^'11*z*a*b^'3*c*d + q^'11*z*a*b^'2*c*d + q^'11*a^'4*b^'2*c*d + q^'11*a^'2*b^'3*c*d + q^'11*b^'3*c*d + q^'10*z^'3*a^'2*b^'3*c*d - 3*q^'10*z^'3*b^'3*c*d + 2*q^'10*z^'3*b^'2*c*d - q^'10*z^'2*a*b^'3*c*d + q^'10*z^'2*a*b^'3*d + 3*q^'10*z^'2*a*b^'2*c*d - 3*q^'10*z*a^'4*b^'2*c*d + 3*q^'10*z*b^'3*c*d + q^'10*z*b^'2*c*d + q^'10*a^'3*b^'2*c*d + q^'10*a*b^'3*c*d - 3*q^'9*z^'3*a*b^'3*c*d - q^'9*z^'3*a*b^'3*d + 2*q^'9*z^'3*a*b^'2*c*d + 3*q^'9*z^'2*a^'4*b^'2*c*d - 4*q^'9*z^'2*a^'2*b^'3*c*d - q^'9*z^'2*b^'3*c*d + q^'9*z^'2*b^'3*d + 3*q^'9*z^'2*b^'2*c*d - 3*q^'9*z*a^'3*b^'2*c*d + 4*q^'9*z*a*b^'3*c*d - q^'9*z*a*b^'3*c + q^'9*z*a*b^'3*d + 2*q^'9*z*a*b^'2*c*d + 2*q^'9*a^'2*b^'3*c*d + q^'9*a^'2*b^'2*c*d + q^'9*b^'3*c*d - q^'8*z^'3*a^'4*b^'2*c*d + 3*q^'8*z^'3*a^'2*b^'3*c*d - 3*q^'8*z^'3*b^'3*c*d - q^'8*z^'3*b^'3*d + 2*q^'8*z^'3*b^'2*c*d + 3*q^'8*z^'2*a^'3*b^'2*c*d - 4*q^'8*z^'2*a*b^'3*c*d + q^'8*z^'2*a*b^'3*c + q^'8*z^'2*a*b^'2*c*d - 2*q^'8*z*a^'4*b^'2*c*d - 4*q^'8*z*a^'2*b^'3*c*d - 3*q^'8*z*a^'2*b^'2*c*d + 4*q^'8*z*b^'3*c*d - q^'8*z*b^'3*c + q^'8*z*b^'3*d + 2*q^'8*z*b^'2*c*d + 2*q^'8*a*b^'3*c*d - q^'8*a*b^'3*c + q^'8*a*b^'2*c*d - q^'7*z^'3*a^'3*b^'2*c*d - q^'7*z^'3*a*b^'3*c*d - q^'7*z^'3*a*b^'3*d + 2*q^'7*z^'3*a*b^'2*c*d + 4*q^'7*z^'2*a^'4*b^'2*c*d - q^'7*z^'2*a^'2*b^'3*c*d + 3*q^'7*z^'2*a^'2*b^'2*c*d - 4*q^'7*z^'2*b^'3*c*d + q^'7*z^'2*b^'3*c + q^'7*z^'2*b^'2*c*d - 2*q^'7*z*a^'3*b^'2*c*d + q^'7*z*a*b^'3*c + q^'7*z*a*b^'3*d - q^'7*z*a*b^'2*c*d + q^'7*a^'2*b^'3*c*d + 2*q^'7*b^'3*c*d - q^'7*b^'3*c + q^'7*b^'2*c*d - 2*q^'6*z^'3*a^'4*b^'2*c*d + 3*q^'6*z^'3*a^'2*b^'3*c*d - q^'6*z^'3*a^'2*b^'2*c*d - q^'6*z^'3*b^'3*c*d - q^'6*z^'3*b^'3*d + 2*q^'6*z^'3*b^'2*c*d + 4*q^'6*z^'2*a^'3*b^'2*c*d - 2*q^'6*z^'2*a*b^'3*c*d + 2*q^'6*z^'2*a*b^'2*c*d - q^'6*z*a^'4*b^'2*c*d - 3*q^'6*z*a^'2*b^'3*c*d - 2*q^'6*z*a^'2*b^'2*c*d + q^'6*z*b^'3*c + 2*q^'6*z*b^'3*d - q^'6*z*b^'2*c*d + q^'6*a*b^'3*c*d - 2*q^'5*z^'3*a^'3*b^'2*c*d - q^'5*z^'3*a*b^'3*d + q^'5*z^'3*a*b^'2*c*d + 3*q^'5*z^'2*a^'4*b^'2*c*d + 4*q^'5*z^'2*a^'2*b^'2*c*d - 2*q^'5*z^'2*b^'3*c*d - 2*q^'5*z^'2*b^'3*d + 2*q^'5*z^'2*b^'2*c*d - q^'5*z*a^'3*b^'2*c*d - q^'5*z*a*b^'3*c*d + q^'5*z*a*b^'3*c + q^'5*z*a*b^'3*d + q^'5*a^'2*b^'3*c*d + q^'5*b^'3*c*d + q^'5*b^'3*d - 2*q^'4*z^'3*a^'4*b^'2*c*d + 2*q^'4*z^'3*a^'2*b^'3*c*d - 2*q^'4*z^'3*a^'2*b^'2*c*d + q^'4*z^'3*b^'2*c*d + 3*q^'4*z^'2*a^'3*b^'2*c*d - q^'4*z^'2*a*b^'3*c + q^'4*z^'2*a*b^'2*c*d - 3*q^'4*z*a^'2*b^'3*c*d - q^'4*z*a^'2*b^'2*c*d - q^'4*z*b^'3*c*d - q^'4*z*b^'3*d + q^'4*a*b^'3*c - 2*q^'3*z^'3*a^'3*b^'2*c*d - q^'3*z^'3*a*b^'3*d - q^'3*z^'3*a + q^'3*z^'2*a^'4*b^'2*c*d + q^'3*z^'2*a^'2*b^'3*c*d + 3*q^'3*z^'2*a^'2*b^'2*c*d + q^'3*z^'2*b^'2*c*d - q^'3*z*a*b^'3*c + q^'3*z*a*b^'3*d - q^'2*z^'3*a^'4*b^'2*c*d + q^'2*z^'3*a^'2*b^'3*c*d - 2*q^'2*z^'3*a^'2*b^'2*c*d - q^'2*z^'3 + q^'2*z^'2*a^'3*b^'2*c*d - q^'2*z^'2*a*b^'3*d - 2*q^'2*z^'2*a - q^'2*z*a^'2*b^'3*c*d - q*z^'3*a^'3*b^'2*c*d + 2*q*z^'3*a + q*z^'2*a^'2*b^'3*c*d + q*z^'2*a^'2*b^'2*c*d - 2*q*z^'2 - q*z*a - z^'3*a^'2*b^'2*c*d + 2*z^'2*a - z) * ha + (-q^'15*z^'2*a^'2*b^'2*c*d + q^'14*z^'3*a^'2*b^'2*c*d - q^'14*z*a^'2*b^'2*c*d + q^'12*z^'3*a^'2*b^'2*c*d - 2*q^'12*z*a^'2*b^'2*c*d - q^'11*a^'2*b^'2*c*d + 2*q^'10*z^'3*a^'2*b^'2*c*d - q^'9*z^'2*a^'2*b^'2*c*d - q^'9*z^'2*a^'2*b^'2*d + q^'9*a^'2*b^'2*c*d + 2*q^'8*z^'3*a^'2*b^'2*c*d + q^'8*z^'3*a^'2*b^'2*d - 4*q^'8*z*a^'2*b^'2*c*d + q^'8*z*a^'2*b^'2*c - q^'8*z*a^'2*b^'2*d + q^'7*z^'2*a^'2*b^'2*c*d - q^'7*z^'2*a^'2*b^'2*c + q^'7*z^'2*a^'2*b^'2*d - q^'7*a^'2*b^'2*c*d + q^'7*a^'2*b^'2*c + 2*q^'6*z^'3*a^'2*b^'2*c*d - q^'6*z^'3*a^'2*b - 2*q^'6*z*a^'2*b^'2*c + q^'5*z^'2*a^'2*b^'2*c - q^'5*z^'2*a^'2*b^'2*d - 2*q^'5*z^'2*a^'2*b + q^'5*a^'2*b^'2*c*d - q^'5*a^'2*b^'2*c + q^'4*z^'3*a^'2*b^'2*c*d + q^'4*z^'3*a^'2*b^'2*d + q^'4*z^'3*a^'2*b - q^'4*z^'3*a^'2 - 2*q^'4*z*a^'2*b^'2*c*d + q^'4*z*a^'2*b^'2*c - q^'4*z*a^'2*b^'2*d - q^'4*z*a^'2*b + q^'3*z^'2*a^'2*b^'2*d - 2*q^'3*z^'2*a^'2 + q^'2*z^'3*a^'2*b^'2*c*d + q^'2*z^'3*a^'2*b + 2*q^'2*z^'3*a^'2 - q^'2*z*a^'2*b^'2*c*d - q^'2*z*a^'2*b - q^'2*z*a^'2 + q*z^'2*a^'2*b^'2*c*d + 2*q*z^'2*a^'2*b + 2*q*z^'2*a^'2 - z^'3*a^'2*b - z^'3*a^'2) * hb + (q^'9*z^'2*a^'2*b^'2*d - q^'8*z^'3*a^'2*b^'2*d - q^'8*z^'3*a^'2*b^'2 + q^'8*z*a^'2*b^'2*d - q^'7*z^'2*a^'2*b^'2*d - 2*q^'7*z^'2*a^'2*b^'2 - q^'6*z*a^'2*b^'2 + q^'5*z^'2*a^'2*b^'2*d - 2*q^'5*z^'2*a^'2*b^'2 - q^'4*z^'3*a^'2*b^'2*d + 2*q^'4*z^'3*a^'2*b^'2 + q^'4*z*a^'2*b^'2*d - 2*q^'4*z*a^'2*b^'2 - q^'3*z^'2*a^'2*b^'2*d + 2*q^'3*z^'2*a^'2*b^'2 - q^'2*z*a^'2*b^'2 + 2*q*z^'2*a^'2*b^'2 - z^'3*a^'2*b^'2) * hc + (-q^'12*z^'3*a^'2*b^'2*c - 2*q^'11*z^'2*a^'2*b^'2*c - q^'10*z^'3*a^'2*b^'2*c - q^'10*z*a^'2*b^'2*c - 4*q^'9*z^'2*a^'2*b^'2*c + q^'8*z^'3*a^'2*b^'2*c - 4*q^'8*z*a^'2*b^'2*c - q^'7*z^'2*a^'2*b^'2*c - q^'7*a^'2*b^'2*c + 2*q^'6*z^'3*a^'2*b^'2*c - 2*q^'6*z*a^'2*b^'2*c + q^'5*z^'2*a^'2*b^'2*c + q^'5*a^'2*b^'2*c + q^'4*z^'3*a^'2*b^'2*c - 4*q^'4*z*a^'2*b^'2*c + 4*q^'3*z^'2*a^'2*b^'2*c - q^'2*z^'3*a^'2*b^'2*c - q^'2*z*a^'2*b^'2*c + 2*q*z^'2*a^'2*b^'2*c - z^'3*a^'2*b^'2*c) * hd

private theorem block_coeff_22 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'14*z^'3*b^'2*c*d - q^'13*z^'2*b^'2*c*d - 2*q^'12*z^'3*b^'2*c*d + q^'12*a^'5*b^'2*c*d - 2*q^'11*z^'2*b^'2*c*d - 3*q^'11*z*a^'5*b^'2*c*d - q^'11*z*a*b^'2*c*d - 3*q^'10*z^'3*b^'2*c*d + 3*q^'10*z^'2*a^'5*b^'2*c*d + 2*q^'10*z^'2*a*b^'2*c*d - q^'10*a*b^'2*c*d - q^'9*z^'3*a^'5*b^'2*c*d - q^'9*z^'3*a*b^'2*c*d - 3*q^'9*z^'2*b^'2*c*d - 2*q^'9*z*a^'5*b^'2*c*d + 2*q^'9*z*a*b^'2*c*d - 3*q^'8*z^'3*b^'2*c*d + 4*q^'8*z^'2*a^'5*b^'2*c*d - 2*q^'7*z^'3*a^'5*b^'2*c*d - q^'7*z^'3*a*b^'2*c*d - 2*q^'7*z^'2*b^'2*c*d - q^'7*z*a^'5*b^'2*c*d - 3*q^'6*z^'3*b^'2*c*d + 3*q^'6*z^'2*a^'5*b^'2*c*d + q^'6*z^'2*a*b^'2*c*d + q^'6*z*b^'2*c*d + q^'6*z*b^'2*c - q^'6*a*b^'2*c*d - 2*q^'5*z^'3*a^'5*b^'2*c*d - q^'5*z^'3*a*b^'2*c*d - 2*q^'5*z^'2*b^'2*c*d - q^'5*z^'2*b^'2*c + 2*q^'5*z*a*b^'2*c*d - q^'5*z*a*b^'2*c + q^'5*b^'2*c - 2*q^'4*z^'3*b^'2*c*d + q^'4*z^'2*a^'5*b^'2*c*d + q^'4*z^'2*a*b^'2*c + 2*q^'4*z*b^'2*c*d - q^'4*z*b^'2*c - q^'4*a*b^'2*c - q^'3*z^'3*a^'5*b^'2*c*d - q^'3*z^'3*a*b^'2*c*d - 3*q^'3*z^'2*b^'2*c*d + q^'3*z*a*b^'2*c*d + q^'3*z*a*b^'2*c + q^'3*b^'2*c*d + q^'2*z^'3 - q^'2*z^'2*a*b^'2*c*d - q^'2*z*b^'2*c*d - 2*q*z^'3*a + q*z^'2 + z^'3*a^'2 + z^'3 - z^'2*a = 0 := by
  linear_combination (norm := ring1) (q^'15*z^'3*a*b^'2*c*d + q^'14*z^'3*b^'2*c*d + q^'14*z^'2*a*b^'2*c*d + 2*q^'13*z^'3*a*b^'2*c*d + q^'13*z^'2*b^'2*c*d + 2*q^'12*z^'3*b^'2*c*d + 2*q^'12*z^'2*a*b^'2*c*d + 3*q^'11*z^'3*a*b^'2*c*d + 2*q^'11*z^'2*b^'2*c*d + q^'11*z*a*b^'2*c*d + q^'11*a^'4*b^'2*c*d + 3*q^'10*z^'3*b^'2*c*d + q^'10*z^'2*a*b^'2*c*d - 3*q^'10*z*a^'4*b^'2*c*d + q^'10*a^'3*b^'2*c*d + q^'10*a*b^'2*c*d + 4*q^'9*z^'3*a*b^'2*c*d + 3*q^'9*z^'2*a^'4*b^'2*c*d + 3*q^'9*z^'2*b^'2*c*d - 3*q^'9*z*a^'3*b^'2*c*d - 2*q^'9*z*a*b^'2*c*d + q^'9*a^'2*b^'2*c*d - q^'8*z^'3*a^'4*b^'2*c*d + 3*q^'8*z^'3*b^'2*c*d + 3*q^'8*z^'2*a^'3*b^'2*c*d + 2*q^'8*z^'2*a*b^'2*c*d - 2*q^'8*z*a^'4*b^'2*c*d - 3*q^'8*z*a^'2*b^'2*c*d - q^'7*z^'3*a^'3*b^'2*c*d + 4*q^'7*z^'3*a*b^'2*c*d + 4*q^'7*z^'2*a^'4*b^'2*c*d + 3*q^'7*z^'2*a^'2*b^'2*c*d + 2*q^'7*z^'2*b^'2*c*d - 2*q^'7*z*a^'3*b^'2*c*d - q^'7*z*a*b^'2*c*d - q^'7*z*a*b^'2*c - 2*q^'6*z^'3*a^'4*b^'2*c*d - q^'6*z^'3*a^'2*b^'2*c*d + 3*q^'6*z^'3*b^'2*c*d + 4*q^'6*z^'2*a^'3*b^'2*c*d + q^'6*z^'2*a*b^'2*c*d + q^'6*z^'2*a*b^'2*c - q^'6*z*a^'4*b^'2*c*d - 2*q^'6*z*a^'2*b^'2*c*d - q^'6*z*b^'2*c*d - q^'6*z*b^'2*c + q^'6*a*b^'2*c*d - q^'6*a*b^'2*c - 2*q^'5*z^'3*a^'3*b^'2*c*d + 3*q^'5*z^'3*a*b^'2*c*d + 3*q^'5*z^'2*a^'4*b^'2*c*d + 4*q^'5*z^'2*a^'2*b^'2*c*d + 2*q^'5*z^'2*b^'2*c*d + q^'5*z^'2*b^'2*c - q^'5*z*a^'3*b^'2*c*d - 4*q^'5*z*a*b^'2*c*d + 2*q^'5*z*a*b^'2*c - q^'5*b^'2*c - 2*q^'4*z^'3*a^'4*b^'2*c*d - 2*q^'4*z^'3*a^'2*b^'2*c*d + 2*q^'4*z^'3*b^'2*c*d + 3*q^'4*z^'2*a^'3*b^'2*c*d + 3*q^'4*z^'2*a*b^'2*c*d - q^'4*z^'2*a*b^'2*c - q^'4*z*a^'2*b^'2*c*d - 2*q^'4*z*b^'2*c*d + q^'4*z*b^'2*c - q^'4*a*b^'2*c*d + q^'4*a*b^'2*c - 2*q^'3*z^'3*a^'3*b^'2*c*d + q^'3*z^'3*a*b^'2*c*d - q^'3*z^'3*a + q^'3*z^'2*a^'4*b^'2*c*d + 3*q^'3*z^'2*a^'2*b^'2*c*d + 3*q^'3*z^'2*b^'2*c*d - q^'3*z*a*b^'2*c - q^'3*b^'2*c*d - q^'2*z^'3*a^'4*b^'2*c*d - 2*q^'2*z^'3*a^'2*b^'2*c*d - q^'2*z^'3 + q^'2*z^'2*a^'3*b^'2*c*d + q^'2*z^'2*a*b^'2*c*d - q^'2*z^'2*a + q^'2*z*b^'2*c*d - q*z^'3*a^'3*b^'2*c*d + q*z^'3*a + q*z^'2*a^'2*b^'2*c*d - q*z^'2 - z^'3*a^'2*b^'2*c*d - z^'3 + z^'2*a) * ha + (-q^'6*z^'3*a^'2*b - q^'5*z^'2*a^'2*b - q^'4*z^'3*a^'2 - q^'3*z^'2*a^'2 + q^'2*z^'3*a^'2 + q*z^'2*a^'2*b + q*z^'2*a^'2 - z^'3*a^'2*b - z^'3*a^'2) * hb + (-q^'8*z^'3*a^'2*b^'2 - q^'7*z^'2*a^'2*b^'2 - q^'6*z^'3*a^'2*b^'2 - q^'5*z^'2*a^'2*b^'2 + q^'3*z^'2*a^'2*b^'2 - q^'2*z^'3*a^'2*b^'2 + q*z^'2*a^'2*b^'2 - z^'3*a^'2*b^'2) * hc + (-q^'12*z^'3*a^'2*b^'2*c - q^'11*z^'2*a^'2*b^'2*c - 2*q^'10*z^'3*a^'2*b^'2*c - 2*q^'9*z^'2*a^'2*b^'2*c - 2*q^'8*z^'3*a^'2*b^'2*c - q^'8*z*a^'2*b^'2*c - q^'7*a^'2*b^'2*c - 2*q^'6*z^'3*a^'2*b^'2*c + 2*q^'6*z*a^'2*b^'2*c + q^'5*a^'2*b^'2*c - 2*q^'4*z^'3*a^'2*b^'2*c - q^'4*z*a^'2*b^'2*c + 2*q^'3*z^'2*a^'2*b^'2*c - 2*q^'2*z^'3*a^'2*b^'2*c + q*z^'2*a^'2*b^'2*c - z^'3*a^'2*b^'2*c) * hd

private theorem block_coeff_23 {q z a b c d : K} (ha : q * a = 1) (hb : (q ^ 2 + 1) * b = 1)
    (hc : (q ^ 4 + q ^ 2 + 1) * c = 1) (hd : (q ^ 4 + 1) * d = 1) :
    -q^'15*z^'3*b^'2*c*d - q^'14*z^'2*b^'2*c*d - 2*q^'13*z^'3*b^'2*c*d - 2*q^'12*z^'2*b^'2*c*d - q^'12*a^'6*b^'2*c*d - 3*q^'11*z^'3*b^'2*c*d + 3*q^'11*z*a^'6*b^'2*c*d + q^'11*z*a^'2*b^'2*c*d - 3*q^'10*z^'2*a^'6*b^'2*c*d - 2*q^'10*z^'2*a^'2*b^'2*c*d - 3*q^'10*z^'2*b^'2*c*d + q^'10*a^'2*b^'2*c*d + q^'9*z^'3*a^'6*b^'2*c*d + q^'9*z^'3*a^'2*b^'2*c*d - 3*q^'9*z^'3*b^'2*c*d + 2*q^'9*z*a^'6*b^'2*c*d - 2*q^'9*z*a^'2*b^'2*c*d + q^'9*z*b^'2*c*d - 4*q^'8*z^'2*a^'6*b^'2*c*d - 4*q^'8*z^'2*b^'2*c*d + q^'8*b^'2*c*d + 2*q^'7*z^'3*a^'6*b^'2*c*d + q^'7*z^'3*a^'2*b^'2*c*d - 2*q^'7*z^'3*b^'2*c*d + q^'7*z*a^'6*b^'2*c*d - 3*q^'6*z^'2*a^'6*b^'2*c*d - q^'6*z^'2*a^'2*b^'2*c*d - 4*q^'6*z^'2*b^'2*c*d + q^'6*a^'2*b^'2*c*d + q^'6*b^'2*c*d + 2*q^'5*z^'3*a^'6*b^'2*c*d + q^'5*z^'3*a^'2*b^'2*c*d - 2*q^'5*z*a^'2*b^'2*c*d - q^'5*z*b^'2*c*d - 2*q^'5*z*b^'2*c - q^'4*z^'2*a^'6*b^'2*c*d - 2*q^'4*z^'2*b^'2*c*d + 2*q^'4*z^'2*b^'2*c + q^'4*b^'2*c*d - 2*q^'4*b^'2*c + q^'3*z^'3*a^'6*b^'2*c*d + q^'3*z^'3*a^'2*b^'2*c*d + q^'3*z^'3*b^'2*c*d + q^'3*z^'3 - q^'3*z*a^'2*b^'2*c*d - 2*q^'3*z*b^'2*c*d + 2*q^'3*z*b^'2*c - 3*q^'2*z^'3*a + q^'2*z^'2*a^'2*b^'2*c*d + q^'2*z^'2*b^'2*c*d + q^'2*z^'2 + 3*q*z^'3*a^'2 + 2*q*z^'3 - 2*q*z^'2*a - z^'3*a^'3 - 2*z^'3*a + z^'2*a^'2 + z^'2 = 0 := by
  linear_combination (norm := ring1) (q^'17*z^'3*a^'2*b^'2*c*d + q^'16*z^'3*a*b^'2*c*d + q^'16*z^'2*a^'2*b^'2*c*d + 2*q^'15*z^'3*a^'2*b^'2*c*d + q^'15*z^'3*b^'2*c*d + q^'15*z^'2*a*b^'2*c*d + 2*q^'14*z^'3*a*b^'2*c*d + 2*q^'14*z^'2*a^'2*b^'2*c*d + q^'14*z^'2*b^'2*c*d + 3*q^'13*z^'3*a^'2*b^'2*c*d + 2*q^'13*z^'3*b^'2*c*d + 2*q^'13*z^'2*a*b^'2*c*d + 3*q^'12*z^'3*a*b^'2*c*d + 3*q^'12*z^'2*a^'2*b^'2*c*d + 2*q^'12*z^'2*b^'2*c*d + 3*q^'11*z^'3*a^'2*b^'2*c*d + 3*q^'11*z^'3*b^'2*c*d + 3*q^'11*z^'2*a*b^'2*c*d - 2*q^'11*z*a^'2*b^'2*c*d - q^'11*a^'5*b^'2*c*d + 3*q^'10*z^'3*a*b^'2*c*d + 6*q^'10*z^'2*a^'2*b^'2*c*d + 3*q^'10*z^'2*b^'2*c*d + 3*q^'10*z*a^'5*b^'2*c*d - q^'10*z*a*b^'2*c*d - q^'10*a^'4*b^'2*c*d - 2*q^'10*a^'2*b^'2*c*d + q^'9*z^'3*a^'2*b^'2*c*d + 3*q^'9*z^'3*b^'2*c*d - 3*q^'9*z^'2*a^'5*b^'2*c*d + 4*q^'9*z^'2*a*b^'2*c*d + 3*q^'9*z*a^'4*b^'2*c*d + 2*q^'9*z*a^'2*b^'2*c*d - q^'9*z*b^'2*c*d - q^'9*a^'3*b^'2*c*d - q^'9*a*b^'2*c*d + q^'8*z^'3*a^'5*b^'2*c*d + 2*q^'8*z^'3*a*b^'2*c*d - 3*q^'8*z^'2*a^'4*b^'2*c*d + 4*q^'8*z^'2*a^'2*b^'2*c*d + 4*q^'8*z^'2*b^'2*c*d + 2*q^'8*z*a^'5*b^'2*c*d + 3*q^'8*z*a^'3*b^'2*c*d - q^'8*a^'2*b^'2*c*d - q^'8*b^'2*c*d + q^'7*z^'3*a^'4*b^'2*c*d - q^'7*z^'3*a^'2*b^'2*c*d + 2*q^'7*z^'3*b^'2*c*d - 4*q^'7*z^'2*a^'5*b^'2*c*d - 3*q^'7*z^'2*a^'3*b^'2*c*d + 4*q^'7*z^'2*a*b^'2*c*d + 2*q^'7*z*a^'4*b^'2*c*d + q^'7*z*a^'2*b^'2*c*d + 2*q^'7*z*a^'2*b^'2*c - q^'7*a*b^'2*c*d + 2*q^'6*z^'3*a^'5*b^'2*c*d + q^'6*z^'3*a^'3*b^'2*c*d - 4*q^'6*z^'2*a^'4*b^'2*c*d + 3*q^'6*z^'2*a^'2*b^'2*c*d - 2*q^'6*z^'2*a^'2*b^'2*c + 4*q^'6*z^'2*b^'2*c*d + q^'6*z*a^'5*b^'2*c*d + 2*q^'6*z*a^'3*b^'2*c*d + q^'6*z*a*b^'2*c*d + 2*q^'6*z*a*b^'2*c - 2*q^'6*a^'2*b^'2*c*d + 2*q^'6*a^'2*b^'2*c - q^'6*b^'2*c*d + 2*q^'5*z^'3*a^'4*b^'2*c*d - 2*q^'5*z^'3*a^'2*b^'2*c*d - q^'5*z^'3*a^'2 - 3*q^'5*z^'2*a^'5*b^'2*c*d - 4*q^'5*z^'2*a^'3*b^'2*c*d + 2*q^'5*z^'2*a*b^'2*c*d - 2*q^'5*z^'2*a*b^'2*c + q^'5*z*a^'4*b^'2*c*d + 4*q^'5*z*a^'2*b^'2*c*d - 2*q^'5*z*a^'2*b^'2*c + q^'5*z*b^'2*c*d + 2*q^'5*z*b^'2*c - q^'5*a*b^'2*c*d + 2*q^'5*a*b^'2*c + 2*q^'4*z^'3*a^'5*b^'2*c*d + 2*q^'4*z^'3*a^'3*b^'2*c*d - q^'4*z^'3*a*b^'2*c*d - q^'4*z^'3*a - 3*q^'4*z^'2*a^'4*b^'2*c*d - q^'4*z^'2*a^'2*b^'2*c*d - q^'4*z^'2*a^'2 + 2*q^'4*z^'2*b^'2*c*d - 2*q^'4*z^'2*b^'2*c + q^'4*z*a^'3*b^'2*c*d + 2*q^'4*z*a*b^'2*c*d - 2*q^'4*z*a*b^'2*c - q^'4*b^'2*c*d + 2*q^'4*b^'2*c + 2*q^'3*z^'3*a^'4*b^'2*c*d - q^'3*z^'3*a^'2*b^'2*c*d + q^'3*z^'3*a^'2 - q^'3*z^'3*b^'2*c*d - q^'3*z^'3 - q^'3*z^'2*a^'5*b^'2*c*d - 3*q^'3*z^'2*a^'3*b^'2*c*d - q^'3*z^'2*a*b^'2*c*d - q^'3*z^'2*a + q^'3*z*a^'2*b^'2*c*d + 2*q^'3*z*b^'2*c*d - 2*q^'3*z*b^'2*c + q^'2*z^'3*a^'5*b^'2*c*d + 2*q^'2*z^'3*a^'3*b^'2*c*d + q^'2*z^'3*a - q^'2*z^'2*a^'4*b^'2*c*d - q^'2*z^'2*a^'2*b^'2*c*d + q^'2*z^'2*a^'2 - q^'2*z^'2*b^'2*c*d - q^'2*z^'2 + q*z^'3*a^'4*b^'2*c*d - q*z^'3*a^'2 - 2*q*z^'3 - q*z^'2*a^'3*b^'2*c*d + q*z^'2*a + z^'3*a^'3*b^'2*c*d + 2*z^'3*a - z^'2*a^'2 - z^'2) * ha + (-q^'8*z^'3*a^'3*b - q^'7*z^'2*a^'3*b - q^'6*z^'3*a^'3 - q^'5*z^'2*a^'3 + q^'4*z^'3*a^'3 + q^'3*z^'2*a^'3 - q^'2*z^'3*a^'3 - q*z^'2*a^'3*b - q*z^'2*a^'3 + z^'3*a^'3*b + z^'3*a^'3) * hb + (-q^'10*z^'3*a^'3*b^'2 - q^'9*z^'2*a^'3*b^'2 - q^'8*z^'3*a^'3*b^'2 - q^'7*z^'2*a^'3*b^'2 - q^'3*z^'2*a^'3*b^'2 + q^'2*z^'3*a^'3*b^'2 - q*z^'2*a^'3*b^'2 + z^'3*a^'3*b^'2) * hc + (-q^'14*z^'3*a^'3*b^'2*c - q^'13*z^'2*a^'3*b^'2*c - 2*q^'12*z^'3*a^'3*b^'2*c - 2*q^'11*z^'2*a^'3*b^'2*c - 2*q^'10*z^'3*a^'3*b^'2*c - 2*q^'9*z^'2*a^'3*b^'2*c - q^'8*z^'3*a^'3*b^'2*c + 2*q^'8*z*a^'3*b^'2*c - 4*q^'7*z^'2*a^'3*b^'2*c + 2*q^'7*a^'3*b^'2*c + q^'6*z^'3*a^'3*b^'2*c - 2*q^'6*z*a^'3*b^'2*c - 2*q^'5*z^'2*a^'3*b^'2*c + 2*q^'4*z^'3*a^'3*b^'2*c - 2*q^'3*z^'2*a^'3*b^'2*c + 2*q^'2*z^'3*a^'3*b^'2*c - q*z^'2*a^'3*b^'2*c + z^'3*a^'3*b^'2*c) * hd

set_option maxHeartbeats 6400000 in
/-- The basis values of the Markov trace, as the weighted sum of the diagonal rows of the coordinate
matrix `coordM`: one identity for each basis vector. -/
private theorem TRM4_eq_rows (q z : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) (h4 : IsUnit (q ^ 4 + 1)) (i : Fin 24) :
    TRM4 z (q - Ring.inverse q) i =
      markovWeightPlus q z * coordMRow0 q i + markovWeightMinus q z * coordMRow1 q i
        + markovWeight22 q z * (coordMRow2 q i + coordMRow5 q i)
        + markovWeight31 q z * (coordMRow6 q i + coordMRow10 q i + coordMRow14 q i)
        + markovWeight211 q z * (coordMRow15 q i + coordMRow19 q i + coordMRow23 q i) := by
  have ha := Ring.mul_inverse_cancel _ hq
  have hb := Ring.mul_inverse_cancel _ h2
  have hc := Ring.mul_inverse_cancel _ h3
  have hd := Ring.mul_inverse_cancel _ h4
  simp only [TRM4, markovWeightPlus, markovWeightMinus, markovWeight22, markovWeight31,
    markovWeight211, coordMRow0, coordMRow1, coordMRow2, coordMRow5, coordMRow6, coordMRow10,
    coordMRow14, coordMRow15, coordMRow19, coordMRow23]
  generalize Ring.inverse q = a at *
  generalize Ring.inverse (q ^ 2 + 1) = b at *
  generalize Ring.inverse (q ^ 4 + q ^ 2 + 1) = c at *
  generalize Ring.inverse (q ^ 4 + 1) = d at *
  fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  · linear_combination (norm := ring1) block_coeff_0 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_1 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_2 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_3 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_4 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_5 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_6 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_7 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_8 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_9 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_10 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_11 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_12 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_13 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_14 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_15 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_16 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_17 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_18 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_19 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_20 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_21 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_22 (z := z) ha hb hc hd
  · linear_combination (norm := ring1) block_coeff_23 (z := z) ha hb hc hd

/-- **The Wedderburn block decomposition of the level-4 Markov trace
    (sorry-free):** `trM4 = Σ_λ y_λ·χ_λ` with the five explicit weights. Both sides are linear in
    `v`, and each character is a sum of rows of `coordM` (`homVec_eq_mulVec`), so it is enough to
    compare the values on the 24 basis vectors (`TRM4_eq_rows`). -/
theorem trM4_eq_blocks (q z : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) (h4 : IsUnit (q ^ 4 + 1)) (v : Fin 24 → K) :
    trM4 z (q - (Ring.inverse q)) v =
      markovWeightPlus q z * chiNF₄ q v
        + markovWeightMinus q z * chiNF₄ (-(Ring.inverse q)) v
        + markovWeight22 q z * (blockOf22 q v).trace
        + markovWeight31 q z * (blockOf31 q v).trace
        + markovWeight211 q z * (blockOf211 q v).trace := by
  have hv := fun i => congrFun (homVec_eq_mulVec q v) i
  have e0 : chiNF₄ q v = ∑ i, coordMRow0 q i * v i := hv 0
  have e1 : chiNF₄ (-(Ring.inverse q)) v = ∑ i, coordMRow1 q i * v i := hv 1
  have e2 : blockOf22 q v 0 0 = ∑ i, coordMRow2 q i * v i := hv 2
  have e5 : blockOf22 q v 1 1 = ∑ i, coordMRow5 q i * v i := hv 5
  have e6 : blockOf31 q v 0 0 = ∑ i, coordMRow6 q i * v i := hv 6
  have e10 : blockOf31 q v 1 1 = ∑ i, coordMRow10 q i * v i := hv 10
  have e14 : blockOf31 q v 2 2 = ∑ i, coordMRow14 q i * v i := hv 14
  have e15 : blockOf211 q v 0 0 = ∑ i, coordMRow15 q i * v i := hv 15
  have e19 : blockOf211 q v 1 1 = ∑ i, coordMRow19 q i * v i := hv 19
  have e23 : blockOf211 q v 2 2 = ∑ i, coordMRow23 q i * v i := hv 23
  rw [Matrix.trace_fin_two, Matrix.trace_fin_three, Matrix.trace_fin_three, e0, e1, e2, e5, e6, e10, e14, e15, e19, e23]
  simp only [trM4, ← Finset.sum_add_distrib, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [TRM4_eq_rows q z hq h2 h3 h4 i]; ring

set_option maxHeartbeats 1600000 in
/-- **Trace nondegeneracy of the level-4 Markov pairing (sorry-free)** —
    the rank-4 analogue of `HeckeH3GramNondegeneracy.exists_pairing_ne_zero`,
    proved **det-free** (audit route (ii)): whenever the five per-block
    Markov weights are not zero divisors, every nonzero `y` pairs nontrivially with
    some `w` under `trM4`.  The witness is the `wedderburnInvV₄` preimage of
    the dual elementary matrix in a block where `y`'s image is nonzero.
    This is the trace-nondegeneracy half of the Wenzl hypothesis pair at
    the 3→4 tower rung — what a future genuine `WenzlTowerStep` instance
    consumes.

    🛑 Measured 2026-09-27: **nothing in the corpus consumes `WenzlTowerStep`** — 27
    occurrences, of which 1 class definition, 2 discharge targets and 24 prose mentions,
    and **zero** instance-hypothesis positions. So an instance unblocks no consumer, and
    at a Hecke carrier its conclusion is free outright
    (`isSemisimpleRing_hecke_generic`; see
    `QOU.Machinery.HeckeRank.wenzlTowerStep_vacuous_of_isSemisimpleRing`). The sentence
    above is kept as the record of what this file did not do; read it as naming an open
    question, not a live blocker. Bean `qou-s7z2`.
    -/
theorem exists_pairing_ne_zero₄ (q z : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) (h4 : IsUnit (q ^ 4 + 1))
    (hWp : markovWeightPlus q z ∈ nonZeroDivisors K) (hWm : markovWeightMinus q z ∈ nonZeroDivisors K)
    (hW22 : markovWeight22 q z ∈ nonZeroDivisors K) (hW31 : markovWeight31 q z ∈ nonZeroDivisors K)
    (hW211 : markovWeight211 q z ∈ nonZeroDivisors K)
    (y : Fin 24 → K) (hy : y ≠ 0) :
    ∃ w : Fin 24 → K, trM4 z (q - (Ring.inverse q)) (mulNF₄ (q - (Ring.inverse q)) y w) ≠ 0 := by
  -- the stacked image of a nonzero element is nonzero (coordM invertible)
  have hnz : homVec q y ≠ 0 := by
    intro hc
    apply hy
    have hmv := congrArg (fun u => (coordMInv q).mulVec u) hc
    simpa [homVec_eq_mulVec, Matrix.mulVec_mulVec,
      coordMInv_mul_coordM q hq h2 h3 h4, Matrix.one_mulVec,
      Matrix.mulVec_zero] using hmv
  obtain ⟨i, hi⟩ : ∃ i, homVec q y i ≠ 0 := by
    by_contra hall
    push_neg at hall
    exact hnz (funext fun i => hall i)
  fin_cases i
  · -- component: `chiNF₄ q y`
    refine ⟨wedderburnInvV₄ q 1 0 0 0 0, ?_⟩
    have hcomp : chiNF₄ q y ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hWp).mp h)
  · -- component: `chiNF₄ (-q⁻¹) y`
    refine ⟨wedderburnInvV₄ q 0 1 0 0 0, ?_⟩
    have hcomp : chiNF₄ (-(Ring.inverse q)) y ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hWm).mp h)
  · -- component: `blockOf22 q y 0 0`
    refine ⟨wedderburnInvV₄ q 0 0 (Matrix.of ![![(1 : K), 0], ![0, 0]]) 0 0, ?_⟩
    have hcomp : blockOf22 q y 0 0 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf22 q y * Matrix.of ![![(1 : K), 0], ![0, 0]]).trace = blockOf22 q y 0 0 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_two,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW22).mp h)
  · -- component: `blockOf22 q y 0 1`
    refine ⟨wedderburnInvV₄ q 0 0 (Matrix.of ![![(0 : K), 0], ![1, 0]]) 0 0, ?_⟩
    have hcomp : blockOf22 q y 0 1 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf22 q y * Matrix.of ![![(0 : K), 0], ![1, 0]]).trace = blockOf22 q y 0 1 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_two,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW22).mp h)
  · -- component: `blockOf22 q y 1 0`
    refine ⟨wedderburnInvV₄ q 0 0 (Matrix.of ![![(0 : K), 1], ![0, 0]]) 0 0, ?_⟩
    have hcomp : blockOf22 q y 1 0 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf22 q y * Matrix.of ![![(0 : K), 1], ![0, 0]]).trace = blockOf22 q y 1 0 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_two,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW22).mp h)
  · -- component: `blockOf22 q y 1 1`
    refine ⟨wedderburnInvV₄ q 0 0 (Matrix.of ![![(0 : K), 0], ![0, 1]]) 0 0, ?_⟩
    have hcomp : blockOf22 q y 1 1 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf22 q y * Matrix.of ![![(0 : K), 0], ![0, 1]]).trace = blockOf22 q y 1 1 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_two,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW22).mp h)
  · -- component: `blockOf31 q y 0 0`
    refine ⟨wedderburnInvV₄ q 0 0 0 (Matrix.of ![![(1 : K), 0, 0], ![0, 0, 0], ![0, 0, 0]]) 0, ?_⟩
    have hcomp : blockOf31 q y 0 0 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf31 q y * Matrix.of ![![(1 : K), 0, 0], ![0, 0, 0], ![0, 0, 0]]).trace = blockOf31 q y 0 0 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW31).mp h)
  · -- component: `blockOf31 q y 0 1`
    refine ⟨wedderburnInvV₄ q 0 0 0 (Matrix.of ![![(0 : K), 0, 0], ![1, 0, 0], ![0, 0, 0]]) 0, ?_⟩
    have hcomp : blockOf31 q y 0 1 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf31 q y * Matrix.of ![![(0 : K), 0, 0], ![1, 0, 0], ![0, 0, 0]]).trace = blockOf31 q y 0 1 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW31).mp h)
  · -- component: `blockOf31 q y 0 2`
    refine ⟨wedderburnInvV₄ q 0 0 0 (Matrix.of ![![(0 : K), 0, 0], ![0, 0, 0], ![1, 0, 0]]) 0, ?_⟩
    have hcomp : blockOf31 q y 0 2 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf31 q y * Matrix.of ![![(0 : K), 0, 0], ![0, 0, 0], ![1, 0, 0]]).trace = blockOf31 q y 0 2 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW31).mp h)
  · -- component: `blockOf31 q y 1 0`
    refine ⟨wedderburnInvV₄ q 0 0 0 (Matrix.of ![![(0 : K), 1, 0], ![0, 0, 0], ![0, 0, 0]]) 0, ?_⟩
    have hcomp : blockOf31 q y 1 0 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf31 q y * Matrix.of ![![(0 : K), 1, 0], ![0, 0, 0], ![0, 0, 0]]).trace = blockOf31 q y 1 0 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW31).mp h)
  · -- component: `blockOf31 q y 1 1`
    refine ⟨wedderburnInvV₄ q 0 0 0 (Matrix.of ![![(0 : K), 0, 0], ![0, 1, 0], ![0, 0, 0]]) 0, ?_⟩
    have hcomp : blockOf31 q y 1 1 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf31 q y * Matrix.of ![![(0 : K), 0, 0], ![0, 1, 0], ![0, 0, 0]]).trace = blockOf31 q y 1 1 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW31).mp h)
  · -- component: `blockOf31 q y 1 2`
    refine ⟨wedderburnInvV₄ q 0 0 0 (Matrix.of ![![(0 : K), 0, 0], ![0, 0, 0], ![0, 1, 0]]) 0, ?_⟩
    have hcomp : blockOf31 q y 1 2 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf31 q y * Matrix.of ![![(0 : K), 0, 0], ![0, 0, 0], ![0, 1, 0]]).trace = blockOf31 q y 1 2 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW31).mp h)
  · -- component: `blockOf31 q y 2 0`
    refine ⟨wedderburnInvV₄ q 0 0 0 (Matrix.of ![![(0 : K), 0, 1], ![0, 0, 0], ![0, 0, 0]]) 0, ?_⟩
    have hcomp : blockOf31 q y 2 0 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf31 q y * Matrix.of ![![(0 : K), 0, 1], ![0, 0, 0], ![0, 0, 0]]).trace = blockOf31 q y 2 0 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW31).mp h)
  · -- component: `blockOf31 q y 2 1`
    refine ⟨wedderburnInvV₄ q 0 0 0 (Matrix.of ![![(0 : K), 0, 0], ![0, 0, 1], ![0, 0, 0]]) 0, ?_⟩
    have hcomp : blockOf31 q y 2 1 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf31 q y * Matrix.of ![![(0 : K), 0, 0], ![0, 0, 1], ![0, 0, 0]]).trace = blockOf31 q y 2 1 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW31).mp h)
  · -- component: `blockOf31 q y 2 2`
    refine ⟨wedderburnInvV₄ q 0 0 0 (Matrix.of ![![(0 : K), 0, 0], ![0, 0, 0], ![0, 0, 1]]) 0, ?_⟩
    have hcomp : blockOf31 q y 2 2 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf31 q y * Matrix.of ![![(0 : K), 0, 0], ![0, 0, 0], ![0, 0, 1]]).trace = blockOf31 q y 2 2 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW31).mp h)
  · -- component: `blockOf211 q y 0 0`
    refine ⟨wedderburnInvV₄ q 0 0 0 0 (Matrix.of ![![(1 : K), 0, 0], ![0, 0, 0], ![0, 0, 0]]), ?_⟩
    have hcomp : blockOf211 q y 0 0 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf211 q y * Matrix.of ![![(1 : K), 0, 0], ![0, 0, 0], ![0, 0, 0]]).trace = blockOf211 q y 0 0 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW211).mp h)
  · -- component: `blockOf211 q y 0 1`
    refine ⟨wedderburnInvV₄ q 0 0 0 0 (Matrix.of ![![(0 : K), 0, 0], ![1, 0, 0], ![0, 0, 0]]), ?_⟩
    have hcomp : blockOf211 q y 0 1 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf211 q y * Matrix.of ![![(0 : K), 0, 0], ![1, 0, 0], ![0, 0, 0]]).trace = blockOf211 q y 0 1 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW211).mp h)
  · -- component: `blockOf211 q y 0 2`
    refine ⟨wedderburnInvV₄ q 0 0 0 0 (Matrix.of ![![(0 : K), 0, 0], ![0, 0, 0], ![1, 0, 0]]), ?_⟩
    have hcomp : blockOf211 q y 0 2 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf211 q y * Matrix.of ![![(0 : K), 0, 0], ![0, 0, 0], ![1, 0, 0]]).trace = blockOf211 q y 0 2 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW211).mp h)
  · -- component: `blockOf211 q y 1 0`
    refine ⟨wedderburnInvV₄ q 0 0 0 0 (Matrix.of ![![(0 : K), 1, 0], ![0, 0, 0], ![0, 0, 0]]), ?_⟩
    have hcomp : blockOf211 q y 1 0 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf211 q y * Matrix.of ![![(0 : K), 1, 0], ![0, 0, 0], ![0, 0, 0]]).trace = blockOf211 q y 1 0 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW211).mp h)
  · -- component: `blockOf211 q y 1 1`
    refine ⟨wedderburnInvV₄ q 0 0 0 0 (Matrix.of ![![(0 : K), 0, 0], ![0, 1, 0], ![0, 0, 0]]), ?_⟩
    have hcomp : blockOf211 q y 1 1 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf211 q y * Matrix.of ![![(0 : K), 0, 0], ![0, 1, 0], ![0, 0, 0]]).trace = blockOf211 q y 1 1 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW211).mp h)
  · -- component: `blockOf211 q y 1 2`
    refine ⟨wedderburnInvV₄ q 0 0 0 0 (Matrix.of ![![(0 : K), 0, 0], ![0, 0, 0], ![0, 1, 0]]), ?_⟩
    have hcomp : blockOf211 q y 1 2 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf211 q y * Matrix.of ![![(0 : K), 0, 0], ![0, 0, 0], ![0, 1, 0]]).trace = blockOf211 q y 1 2 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW211).mp h)
  · -- component: `blockOf211 q y 2 0`
    refine ⟨wedderburnInvV₄ q 0 0 0 0 (Matrix.of ![![(0 : K), 0, 1], ![0, 0, 0], ![0, 0, 0]]), ?_⟩
    have hcomp : blockOf211 q y 2 0 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf211 q y * Matrix.of ![![(0 : K), 0, 1], ![0, 0, 0], ![0, 0, 0]]).trace = blockOf211 q y 2 0 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW211).mp h)
  · -- component: `blockOf211 q y 2 1`
    refine ⟨wedderburnInvV₄ q 0 0 0 0 (Matrix.of ![![(0 : K), 0, 0], ![0, 0, 1], ![0, 0, 0]]), ?_⟩
    have hcomp : blockOf211 q y 2 1 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf211 q y * Matrix.of ![![(0 : K), 0, 0], ![0, 0, 1], ![0, 0, 0]]).trace = blockOf211 q y 2 1 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW211).mp h)
  · -- component: `blockOf211 q y 2 2`
    refine ⟨wedderburnInvV₄ q 0 0 0 0 (Matrix.of ![![(0 : K), 0, 0], ![0, 0, 0], ![0, 0, 1]]), ?_⟩
    have hcomp : blockOf211 q y 2 2 ≠ 0 := by
      simpa only [homVec, wvec, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val, Fin.isValue] using hi
    rw [trM4_eq_blocks q z hq h2 h3 h4,
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) q (root_q q hq),
      chiNF₄_mulNF₄ (q - (Ring.inverse q)) (-(Ring.inverse q)) (root_negInv q hq),
      blockOf22_mulNF₄ q hq h2, blockOf31_mulNF₄ q hq h2 h3,
      blockOf211_mulNF₄ q hq h2 h3,
      chiNF₄_wedderburnInvV₄_plus q hq h2 h3 h4,
      chiNF₄_wedderburnInvV₄_minus q hq h2 h3 h4,
      blockOf22_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf31_wedderburnInvV₄ q hq h2 h3 h4,
      blockOf211_wedderburnInvV₄ q hq h2 h3 h4]
    have htr : (blockOf211 q y * Matrix.of ![![(0 : K), 0, 0], ![0, 0, 0], ![0, 0, 1]]).trace = blockOf211 q y 2 2 := by
      simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Fin.isValue]
    rw [htr]
    simp only [mul_one, mul_zero, Matrix.mul_zero, Matrix.trace_zero,
      add_zero, zero_add]
    exact fun h => hcomp ((mul_left_mem_nonZeroDivisors_eq_zero_iff hW211).mp h)

end QOU.Machinery.H4
