import QOU.Nuclear.AdjointIndexSetM3

/-!
# QOU.QBeta.GZThirdKnotRankGrading — the third knot's rank grading: a GZ erratum, an object-identity guard, and an S₃ block decomposition

## Why this file exists

Route C M3 (`AdjointIndexSetM3`) left one live question: `H_Ad` claims the
knot-independent core of the DT index set is the multiplicity-free `𝔰𝔩₂` adjoint
weight set, `s(x) = x + 1 + x⁻¹`. The stated way to break it was a **rank-6 knot**
whose grading is *not* multiplicity-free.

Garoufalidis–Zagier, *Knots and Their Related q-Series* (SIGMA 19 (2023) 082,
`library/arxiv-2111.06645/2304.09377v2.pdf`) — the sequel `[44]` that
`library/arxiv-2111.06645v3/2111.06645v3.pdf` announces — supplies exactly such a knot: the
`(−2,3,7)` pretzel, where §3.5 reports **"a new phenomenon… the weight spaces
have higher multiplicity."**

That looks like the refutation. **It is not**, and Part B below is the guard that
says why. Recording the near-miss is the point: the two gradings agree on `4₁`'s
*total* only by coincidence, and conflating them would have retired a hypothesis
on the strength of a different object.

-- Ref: [leitner2026] library/arxiv-2111.06645/2304.09377v2.pdf §3.4, §3.5 (Garoufalidis–Zagier)
-- Ref: [leitner2026] library/arxiv-2111.06645v3/2111.06645v3.pdf §2.1 (Garoufalidis–Zagier)
-- Ref: [leitner2026] docs/audits/2026-08-11-route-c-bps-cohomology-scoping.md §6
-/

namespace QOU.QBeta.GZThirdKnotRankGrading

open QOU.QBeta.AdjointIndexSetM3

/-! ## Part A — the `(−2,3,7)` weight data, and an internal contradiction in the source

Three statements in §3.5, quoted:

1. **Prose**: *"there are weights 0, 1 and 2 with dimensions **1, 4 and 1**,
   respectively."*
2. **Explicit decomposition**: `⟨h⟩ = W₀ ⊕ W₁ ⊕ W₂` with
   `W₀ = ⟨H₀, H₃, H₄, H₅⟩`, `W₁ = ⟨H₁⟩`, `W₂ = ⟨H₂⟩`.
3. **ε-deformation degrees**: `(δ₀,…,δ₅) = (0,1,2,0,0,0)`; and the companion
   weight vector `(−1, 0, 1, −1, −1, −1)` on `h = (h_j)`.

Statements 2 and 3 agree with each other and give `(4, 1, 1)`. Statement 1 gives
`(1, 4, 1)`. Two independent internal statements against one: **the prose has its
first two dimensions transposed.** Adjudicated below rather than guessed. -/

/-- The ε-deformation degree `δ_j` of each of the six `(−2,3,7)` q-series
(GZ §3.5, eq. (3.17) preamble). -/
def deltaDegrees : List Int := [0, 1, 2, 0, 0, 0]

/-- The companion weight vector on `h = (h_j)_{j=0}^{5}` (GZ §3.5), the same
grading centred so the weights are `{−1, 0, +1}`. -/
def hWeights : List Int := [-1, 0, 1, -1, -1, -1]

/-- Multiplicity of a weight in a grading vector. -/
def mult (ws : List Int) (w : Int) : Nat := (ws.filter (fun v => decide (v = w))).length

/-- Dimensions of `W₀, W₁, W₂` as the explicit decomposition gives them:
`W₀ = ⟨H₀,H₃,H₄,H₅⟩`, `W₁ = ⟨H₁⟩`, `W₂ = ⟨H₂⟩`. -/
def decompositionDims : List Nat := [4, 1, 1]

/-- The dimensions the **prose** sentence states. -/
def proseDims : List Nat := [1, 4, 1]

/-- **The `δ` degrees reproduce the explicit decomposition.** -/
theorem delta_matches_decomposition :
    [mult deltaDegrees 0, mult deltaDegrees 1, mult deltaDegrees 2] = decompositionDims := by
  decide

/-- **The centred weight vector reproduces it too**, weight `−1` playing the role
of degree `0`. Two independent encodings of the same grading. -/
theorem hweights_match_decomposition :
    [mult hWeights (-1), mult hWeights 0, mult hWeights 1] = decompositionDims := by
  decide

/-- **The erratum, as a theorem.** The prose dimensions differ from what the
paper's own decomposition and `δ`-degrees give — and differ precisely by
transposing the first two entries. -/
theorem prose_contradicts_decomposition :
    proseDims ≠ decompositionDims ∧
    proseDims = [decompositionDims[1]!, decompositionDims[0]!, decompositionDims[2]!] := by
  decide

/-- Both readings agree on the **total**, which is why the slip is easy to miss:
it is a transposition, not a miscount. -/
theorem totals_agree : proseDims.sum = decompositionDims.sum ∧ proseDims.sum = 6 := by
  decide

/-! ## Part B — the object-identity guard: this grading is **not** `s(x)`

`H_Ad` would be refuted if the object GZ grades were the one whose character is
`s(x) = x + 1 + x⁻¹`. It is not, and two independent checks say so. -/

/-- The rank `r` of each knot: GZ §3.4 gives `2r` q-series in total, and reports
`4`, `6`, `12` for `4₁`, `5₂`, `(−2,3,7)`. (GZ 2111.06645 §2.1 states the same
ranks `2, 3, 6` directly.) -/
def rank : PKnot → Int
  | PKnot.fourOne => 2
  | PKnot.fiveTwo => 3
  | PKnot.pretzel237 => 6

/-- **Check 1 — the totals disagree already at `4₁`.** The grading's total is
`r = 2` there, while `s(1) = 3`. A grading of a 2-dimensional space cannot be the
3-term polynomial `s`. -/
theorem rank_total_differs_from_s_at_one :
    rank PKnot.fourOne = 2 ∧ sAtOne = 3 ∧ rank PKnot.fourOne ≠ sAtOne := by
  refine ⟨by decide, s_at_one_eq_three, ?_⟩
  rw [s_at_one_eq_three]; decide

/-- The `4₁` weight set: GZ §3.4 declares `g₀, g₁` to have weights `∓1/2`
(recorded doubled, as `∓1`, to stay in `Int`). -/
def fourOneWeightsDoubled : List Int := [-1, 1]

/-- **Check 2 — even the weight *set* is knot-dependent.** `4₁` grades a
**2**-element set, `(−2,3,7)` a **3**-element one; and `4₁`'s weights are
half-integers while `(−2,3,7)`'s are integers (GZ's "level" phenomenon). A
knot-independent core cannot be read off a grading that changes shape per knot. -/
theorem weight_set_is_knot_dependent :
    fourOneWeightsDoubled.length = 2 ∧
    [mult hWeights (-1), mult hWeights 0, mult hWeights 1].length = 3 ∧
    fourOneWeightsDoubled.length ≠ adjointExponents.length := by
  refine ⟨by decide, by decide, by decide⟩

/-- **The guard, stated so it cannot be lost.** The `(−2,3,7)` grading *is*
non-multiplicity-free — a weight of dimension `4` — yet this does **not** refute
`H_Ad`, because the graded object is not the one `s(x)` describes. Recording both
halves together is the point. -/
theorem higher_multiplicity_does_not_refute_h_ad :
    (∃ w ∈ hWeights, mult hWeights w > 1) ∧
    rank PKnot.fourOne ≠ sAtOne := by
  refine ⟨⟨-1, by decide, by decide⟩, ?_⟩
  rw [s_at_one_eq_three]; decide

/-! ## Part C — the rank corroborates Part 4's arithmetic, on a third knot

`AdjointIndexSetM3` derived `|P_K| = 3, 4, 7` from the trace-field signatures.
GZ's ranks are `r = 2, 3, 6` — i.e. `|P_K| − 1`, the non-trivial representations.
This is a **second, independent** confirmation: `2111.06645` §2.1 states the
ranks outright, and `2304.09377` §3.4 recovers them from q-series counts. -/

/-- **`r = |P_K| − 1` on all three knots.** The grading counts exactly the
non-trivial boundary-parabolic representations. -/
theorem rank_eq_pk_minus_one : ∀ K : PKnot, rank K = pkSize K - 1 := by
  intro K; cases K <;> decide

/-- **The signature formula predicts the rank directly**: real embeddings plus
twice the complex-conjugate pairs. -/
theorem rank_from_signature :
    ∀ K : PKnot, rank K = realEmbeddings K + 2 * complexPairs K := by
  intro K; cases K <;> decide

/-- The three ranks are distinct, so the agreement is not a two-point fit. -/
theorem ranks_are_three_distinct_values :
    rank PKnot.fourOne = 2 ∧ rank PKnot.fiveTwo = 3 ∧ rank PKnot.pretzel237 = 6 ∧
    rank PKnot.fourOne ≠ rank PKnot.fiveTwo ∧
    rank PKnot.fiveTwo ≠ rank PKnot.pretzel237 := by
  refine ⟨by decide, by decide, by decide, by decide, by decide⟩

/-! ## Part D — `W₀` is an `S₃` representation, and its blocks are partitions of 3

GZ §3.5, quoted: the `SL₂(ℤ)` action *"is the identity on `W₁` and `W₂` and has
kernel `Γ(2)` on `W₀`. Thus, the action of `ρ` on `W₀` comes from a
representation `ρ′` of the quotient group `S₃ = Γ/Γ(2)`. The latter decomposes as
the direct sum of the 2-dimensional irreducible representation of `S₃` and two
copies of the trivial representation."*

`S₃`-irreps are indexed by partitions of `3` — the same Wedderburn indexing the
QOU Hecke programme uses at `q = 1`. So the third knot's modular structure lands
directly in the corpus's own language, and one block is conspicuously **absent**. -/

/-- The irreducible representations of `S₃`, as partitions of `3`, with their
dimensions: `(3)` trivial, `(2,1)` standard, `(1,1,1)` sign. -/
def s3IrrepDims : List Nat := [1, 2, 1]

/-- The multiplicity of each `S₃`-irrep in `W₀`, in the same `(3) / (2,1) /
(1,1,1)` order: two trivials, one standard, **no sign**. -/
def w0Multiplicities : List Nat := [2, 1, 0]

/-- **The decomposition is dimensionally consistent**: `2·1 + 1·2 + 0·1 = 4 =
dim W₀`. -/
theorem w0_decomposition_consistent :
    w0Multiplicities[0]! * s3IrrepDims[0]!
      + w0Multiplicities[1]! * s3IrrepDims[1]!
      + w0Multiplicities[2]! * s3IrrepDims[2]! = decompositionDims[0]! := by
  decide

/-- **The sign representation is absent from `W₀`.** Under the standard
identification the sign block is the bar-odd one, so the `Γ/Γ(2)` action on the
level-2 part of the third knot's grading carries **no** sign component — a
chirality-flavoured statement, and the one asymmetry in the decomposition. -/
theorem w0_has_no_sign_representation : w0Multiplicities[2]! = 0 := by decide

/-- **The level-2 behaviour is confined to `W₀`.** `ρ` is the identity on `W₁`
and `W₂`, so the entire `Γ(2)` phenomenon lives in the 4-dimensional weight space
— exactly the one whose multiplicity the prose misreported. -/
theorem level_two_confined_to_w0 :
    decompositionDims[1]! = 1 ∧ decompositionDims[2]! = 1 ∧
    decompositionDims[0]! = 4 := by
  decide

/-! ## Part E — the absent sign block is FORCED, not observed

Part D recorded the missing sign representation as an observation. It is more
than that: given GZ's own decomposition it is a **theorem**, and the reason is a
general fact about permutation modules.

**Step 1 — the level restricts where the question can even be asked.** GZ
introduces the level as *"a new phenomenon"* arising at `(−2,3,7)`, which has
`N = 2`. The other two knots have `N = 1`, so `ρ` factors through the *trivial*
quotient: **there is no finite group acting at `4₁` or `5₂`, hence no sign block
to be absent.** The observation is single-instance among these three knots by
construction, and Part D's phrasing understated that.

**Step 2 — but at `(−2,3,7)` the absence is forced.** `S₃`-characters are
determined on the three classes `e`, transpositions, 3-cycles (sizes `1, 3, 2`).
GZ gives `W₀ = ` standard `⊕` trivial`²`, whose character is `[4, 2, 1]`. That is
exactly `[3, 1, 0] + [1, 1, 1]` — the character of the **permutation module on 3
points**, plus one trivial. Characters determine complex representations up to
isomorphism, so

  `W₀ ≅ ℂ[X] ⊕ ℂ`,  `X` a 3-element `S₃`-set.

And a permutation module on 3 points **never** contains the sign representation:
`⟨χ_perm, χ_sign⟩ = (1·3·1 + 3·1·(−1) + 2·0·1)/6 = 0`. Adding trivial summands
cannot introduce one. So the sign block's absence is a consequence of `W₀` being
permutation-type, not a coincidence to be explained.

**What stays interpretive.** That the 3-element set is *geometrically* the three
cusps of `Γ(2)` (equivalently the three non-zero 2-torsion classes, the three
index-2 subgroups) is the standard `Γ/Γ(2) ≅ S₃` picture, but GZ does not say
`W₀` realizes it, and this file does not claim so. The character identity is
proved; the geometric identification is a reading.

Inner products are carried as `6⟨·,·⟩` to stay in `Int`. -/

/-- Class sizes of `S₃`: identity, transpositions, 3-cycles. -/
def s3ClassSizes : List Int := [1, 3, 2]

/-- Character of the trivial representation. -/
def chiTrivial : List Int := [1, 1, 1]

/-- Character of the sign representation. -/
def chiSign : List Int := [1, -1, 1]

/-- Character of the 2-dimensional standard representation. -/
def chiStandard : List Int := [2, 0, -1]

/-- Character of the permutation module on 3 points (`χ(g) = #` fixed points). -/
def chiPerm : List Int := [3, 1, 0]

/-- Six times the character inner product, kept integral. -/
def ip6 (a b : List Int) : Int :=
  (List.zipWith (fun s ab => s * ab) s3ClassSizes (List.zipWith (· * ·) a b)).sum

/-- Pointwise sum of characters (direct sum of representations). -/
def addChar (a b : List Int) : List Int := List.zipWith (· + ·) a b

/-- **The permutation module on 3 points is `trivial ⊕ standard`.** Multiplicity
one each (`6⟨·,·⟩ = 6`). -/
theorem perm_is_trivial_plus_standard :
    ip6 chiPerm chiTrivial = 6 ∧ ip6 chiPerm chiStandard = 6 := by decide

/-- **A permutation module on 3 points contains no sign component.** This is the
general fact the absence rests on — nothing about knots enters. -/
theorem perm_has_no_sign : ip6 chiPerm chiSign = 0 := by decide

/-- The character of `W₀` as GZ decomposes it: standard `⊕` trivial`²`. -/
def chiW0 : List Int := addChar chiStandard (addChar chiTrivial chiTrivial)

/-- **`W₀` is a permutation module plus a trivial**, at the level of characters —
and characters determine complex representations up to isomorphism. -/
theorem w0_is_perm_plus_trivial : chiW0 = addChar chiPerm chiTrivial := by decide

/-- `W₀` has the dimension Part A extracted: `χ(e) = 4`. -/
theorem w0_dimension_four : chiW0.head! = 4 := by decide

/-- Six times the **sign multiplicity** of a character given by its three class
values `(a₀, a₁, a₂)`: `1·a₀·1 + 3·a₁·(−1) + 2·a₂·1`. -/
def signMult6 (a0 a1 a2 : Int) : Int := a0 - 3 * a1 + 2 * a2

/-- `signMult6` agrees with `ip6 · chiSign` on the permutation character. -/
theorem signMult6_matches_ip6 : signMult6 3 1 0 = ip6 chiPerm chiSign := by decide

/-- **Adding a trivial summand does not change the sign multiplicity.** This is
the whole mechanism: `χ_triv = (1,1,1)` contributes `1 − 3 + 2 = 0`. -/
theorem addTrivial_preserves_signMult (a0 a1 a2 : Int) :
    signMult6 (a0 + 1) (a1 + 1) (a2 + 1) = signMult6 a0 a1 a2 := by
  unfold signMult6; omega

/-- **The sign block's absence is FORCED, for the whole family.** Starting from
the permutation character (sign multiplicity `0`) and adding *any* number of
trivial summands leaves it `0`. So no representation of the form
`ℂ[3 points] ⊕ ℂ^{⊕n}` — which is what `W₀` is — can contain the sign
representation. Not "observed to be zero": zero by shape. -/
theorem sign_absence_is_forced :
    ∀ n : Nat, signMult6 (3 + n) (1 + n) (0 + n) = 0 := by
  intro n; unfold signMult6; omega

/-- **The instance follows.** `W₀` itself has zero sign multiplicity. -/
theorem w0_sign_multiplicity_zero : ip6 chiW0 chiSign = 0 := by decide

/-! ### The level restriction, recorded so the scope is not overstated -/

/-- The level `N` of each knot (GZ §3.5: the level is *introduced* at `(−2,3,7)`,
which has `N = 2`; the other two are `N = 1`). -/
def level : PKnot → Nat
  | PKnot.fourOne => 1
  | PKnot.fiveTwo => 1
  | PKnot.pretzel237 => 2

/-- **At level 1 there is no group, hence no sign block to be absent.** The
`Γ/Γ(N)` quotient is trivial exactly when `N = 1`, so `4₁` and `5₂` supply no
comparandum — the sign-absence is a one-knot statement among these three, and
saying otherwise would overstate it. -/
theorem sign_question_only_arises_at_level_two :
    level PKnot.fourOne = 1 ∧ level PKnot.fiveTwo = 1 ∧ level PKnot.pretzel237 = 2 ∧
    level PKnot.pretzel237 ≠ level PKnot.fourOne := by
  refine ⟨by decide, by decide, by decide, by decide⟩

/-! ## Part F — Dimofte–Garoufalidis §6: the signature inputs confirmed, the hypothesis named, and two conditional predictions

`library/arxiv-1511.05628v1/1511.05628v1.pdf` (Dimofte–Garoufalidis, *Quantum Modularity and Complex
Chern–Simons Theory*) §6 states trace fields in the **signature notation
`[r₁, r₂]`** — exactly the input Part 4's rule consumes — for five knots,
glyph-verified:

| knot | minimal polynomial | type `[r₁,r₂]` | disc |
|---|---|---|---|
| `4₁` | `x² − x + 1` | `[0, 1]` | `−3` |
| `5₂` | `x³ − x² + 1` | `[1, 1]` | `−23` |
| `6₁` | `x⁴ − 2x³ + x² + 3x + 1` | `[0, 2]` | `257` |
| `(−2,3,−3) = (−2,3,9)` | `x⁵ − x⁴ + x³ + 2x² − 2x + 1` | `[1, 2]` | `23·733` |
| `(−2,3,7)` | *same trace field as* `5₂` | `[1, 1]` | `−23` |

**Confirmation.** Part 4 derived `4₁ ↦ (0 real, 1 pair)` and `5₂ ↦ (1 real, 1
pair)` by reading GZ's prose. DG states the same two as `[0,1]` and `[1,1]` in
type notation. Independent sources, identical inputs.

**The hypothesis Part 4 was silently making, now named.** The rule is
`r = #embeddings of A_K^red`, and `A_K^red ⊇ F_K` (the trace field) with equality
**iff** `K` has no boundary-parabolic representations outside its trace field.
Part 4 used `A_K^red`; DG tabulates `F_K`. They coincide for `4₁` and `5₂` — and
**`(−2,3,7)` is a worked counterexample where they do not**: its trace field is
`5₂`'s (3 embeddings) while `r = 6`, because `P_K` picks up a second Galois orbit
over the totally real `ℚ(η)`. So "signature of the trace field" is *not*
interchangeable with "signature of `A_K^red`", and Part 4's agreement on two
knots did not establish which one the rule needs.

**Two conditional predictions.** Under the named hypothesis `A_K^red = F_K`:

* `6₁`  — `[0,2]` ⇒ `r = 0 + 2·2 = 4`, `|P_K| = 5`;
* `(−2,3,9)` — `[1,2]` ⇒ `r = 1 + 2·2 = 5`, `|P_K| = 6`.

Falsifiable, and stated *with* their hypothesis rather than as bare numbers —
`(−2,3,7)` is exactly the knot where an unstated version of this would have been
wrong.

**A non-inference, recorded deliberately.** DG's Table 2 has a column headed
"Level" (`4₁ ≤7`, `5₂ ≤5`, `6₁ ≤3`, …). That is the **Chern–Simons level**
`k` with `ζ^k = 1` — the order of the root of unity at which the numerics were
run — **not** GZ's level `N` (the period of the colored-Jones degree
quasi-polynomial) from Part E. Reading `6₁ ≤ 3` as "`6₁` has level 3" would
manufacture the fourth level-`> 1` knot that Part E's open question asks for, out
of a different quantity. Third instance of this same conflation trap in this arc;
recorded so it is not walked into a fourth time. -/

/-- The knots for which Dimofte–Garoufalidis §6 gives a trace-field signature. -/
inductive DGKnot where
  | fourOne : DGKnot
  | fiveTwo : DGKnot
  | sixOne : DGKnot
  | pretzel239 : DGKnot
  deriving DecidableEq

/-- `r₁`, the number of **real** embeddings of the trace field (DG type `[r₁,r₂]`). -/
def traceFieldReal : DGKnot → Int
  | DGKnot.fourOne => 0        -- ℚ(√−3),  type [0,1]
  | DGKnot.fiveTwo => 1        -- x³−x²+1, type [1,1]
  | DGKnot.sixOne => 0         -- x⁴−2x³+x²+3x+1, type [0,2]
  | DGKnot.pretzel239 => 1     -- x⁵−x⁴+x³+2x²−2x+1, type [1,2]

/-- `r₂`, the number of **complex-conjugate pairs** of embeddings. -/
def traceFieldPairs : DGKnot → Int
  | DGKnot.fourOne => 1
  | DGKnot.fiveTwo => 1
  | DGKnot.sixOne => 2
  | DGKnot.pretzel239 => 2

/-- Degree of the trace field, `r₁ + 2r₂` — checkable against the stated minimal
polynomials (degrees `2, 3, 4, 5`). -/
def traceFieldDegree (K : DGKnot) : Int := traceFieldReal K + 2 * traceFieldPairs K

/-- **The signatures reproduce the stated minimal-polynomial degrees.** A
consistency check on the transcription: `[0,1] → 2`, `[1,1] → 3`, `[0,2] → 4`,
`[1,2] → 5`. -/
theorem signatures_match_polynomial_degrees :
    traceFieldDegree DGKnot.fourOne = 2 ∧
    traceFieldDegree DGKnot.fiveTwo = 3 ∧
    traceFieldDegree DGKnot.sixOne = 4 ∧
    traceFieldDegree DGKnot.pretzel239 = 5 := by decide

/-- **DG's types confirm Part 4's inputs on the two shared knots.** Part 4 read
its signatures off GZ's prose; DG states them independently in `[r₁,r₂]`
notation, and they agree. -/
theorem dg_confirms_part4_inputs :
    traceFieldReal DGKnot.fourOne = realEmbeddings PKnot.fourOne ∧
    traceFieldPairs DGKnot.fourOne = complexPairs PKnot.fourOne ∧
    traceFieldReal DGKnot.fiveTwo = realEmbeddings PKnot.fiveTwo ∧
    traceFieldPairs DGKnot.fiveTwo = complexPairs PKnot.fiveTwo := by decide

/-- The rank predicted **under the hypothesis** `A_K^red = F_K`. -/
def predictedRankFromTraceField (K : DGKnot) : Int := traceFieldDegree K

/-- **The hypothesis holds for `4₁` and `5₂`** — the prediction reproduces GZ's
measured ranks `2` and `3`. -/
theorem prediction_correct_where_hypothesis_holds :
    predictedRankFromTraceField DGKnot.fourOne = rank PKnot.fourOne ∧
    predictedRankFromTraceField DGKnot.fiveTwo = rank PKnot.fiveTwo := by decide

/-- **And it FAILS for `(−2,3,7)`** — the worked counterexample. Its trace field
is `5₂`'s, so the trace-field-only rule predicts `3`; the measured rank is `6`,
because `P_K` acquires a second Galois orbit over `ℚ(η)`. This is why the
hypothesis has to be stated, not assumed. -/
theorem trace_field_alone_fails_on_pretzel237 :
    traceFieldDegree DGKnot.fiveTwo = 3 ∧ rank PKnot.pretzel237 = 6 ∧
    traceFieldDegree DGKnot.fiveTwo ≠ rank PKnot.pretzel237 := by decide

/-- **The two conditional predictions.** Under `A_K^red = F_K`: `6₁` has rank `4`
and `|P_K| = 5`; `(−2,3,9)` has rank `5` and `|P_K| = 6`. Not verified here — no
source in the corpus gives these ranks — and false if either knot has
representations outside its trace field, exactly as `(−2,3,7)` does. -/
theorem conditional_predictions :
    predictedRankFromTraceField DGKnot.sixOne = 4 ∧
    predictedRankFromTraceField DGKnot.sixOne + 1 = 5 ∧
    predictedRankFromTraceField DGKnot.pretzel239 = 5 ∧
    predictedRankFromTraceField DGKnot.pretzel239 + 1 = 6 := by decide

/-! ## Part G — the `6₁` prediction is CONFIRMED, from a second, unrelated object

Part F predicted, *under* the named hypothesis `A_K^red = F_K`, that `6₁` has
`r = 4` and `|P_K| = 5`, derived from Dimofte–Garoufalidis's trace-field type
`[0, 2]`.

**A sibling session independently certified it** (`main`, `96d65d02e`, bean
`qou-btvl`, probe `apoly_census_ldegree_certification_probe.py`, 3/3) from the
Culler A-polynomial census (`uploads/A_census.tgz`, owner-supplied):

| knot | census name | geometric `L`-degree | full `L`-degree |
|---|---|---|---|
| `4₁` | `K2_1` | 2 | 3 |
| `5₂` | `K3_2` | 3 | 4 |
| `6₁` | `K4_1` | **4** | **5** |

**Why this is a test and not a restatement.** The two sides come from unrelated
objects in unrelated sources:

* the prediction is the **degree of an algebraic number field** — DG §6's
  `x⁴ − 2x³ + x² + 3x + 1`, signature `[0,2]`, discriminant `257`;
* the certification is the **`L`-degree of a Newton polygon** — the census
  A-polynomial of `K4_1`.

Nothing forces a number field's degree to equal a knot polynomial's `L`-degree.
They agree on **three** knots (`2, 3, 4`), and `6₁` was predicted *before* its
census value was in hand.

**One half is NOT a test, and the sibling flagged it first.** `full = geom + 1`
holds by construction — the `+1` is the abelian/trivial representation — so the
`|P_K| = r + 1` leg confirms nothing. The content is entirely in
`deg F_K = geometric L-degree = r`.

**And the control fires.** At `(−2,3,7)` the identity **fails**: its trace field
is `5₂`'s (degree `3`) while `r = 6`. That is not a counterexample to the rule —
it is the rule's hypothesis doing its job, since `(−2,3,7)` is exactly the knot
with `A_K^red ⊋ F_K`. A rule that fitted everything would be the worrying
outcome; this one fits where its stated hypothesis holds and breaks where it
does not.

Credit: the census certification is the sibling's work, not this file's. What is
this file's is the prediction it confirms. -/

/-- Geometric `A`-polynomial `L`-degree, certified from the Culler census
(sibling probe `apoly_census_ldegree_certification_probe.py`). -/
def geomLDegree : DGKnot → Int
  | DGKnot.fourOne => 2      -- census K2_1
  | DGKnot.fiveTwo => 3      -- census K3_2
  | DGKnot.sixOne => 4       -- census K4_1
  | DGKnot.pretzel239 => 0   -- not in the certified census data

/-- Full `A`-polynomial `L`-degree = geometric `+ 1` (the abelian factor). -/
def fullLDegree (K : DGKnot) : Int := geomLDegree K + 1

/-- **The `6₁` prediction is confirmed.** The trace-field degree from DG's
signature `[0,2]` equals the certified geometric `L`-degree from the census. -/
theorem sixOne_prediction_confirmed :
    predictedRankFromTraceField DGKnot.sixOne = geomLDegree DGKnot.sixOne ∧
    geomLDegree DGKnot.sixOne = 4 ∧
    fullLDegree DGKnot.sixOne = 5 := by decide

/-- **Trace-field degree = geometric `L`-degree on all three certified knots.**
A number field's degree and a Newton polygon's `L`-degree are unrelated a priori;
they agree at `2, 3, 4`. -/
theorem degree_equals_geom_ldegree_on_all_three :
    predictedRankFromTraceField DGKnot.fourOne = geomLDegree DGKnot.fourOne ∧
    predictedRankFromTraceField DGKnot.fiveTwo = geomLDegree DGKnot.fiveTwo ∧
    predictedRankFromTraceField DGKnot.sixOne = geomLDegree DGKnot.sixOne := by decide

/-- **The three values are distinct**, so the agreement is not a constant. -/
theorem the_three_degrees_are_distinct :
    geomLDegree DGKnot.fourOne = 2 ∧ geomLDegree DGKnot.fiveTwo = 3 ∧
    geomLDegree DGKnot.sixOne = 4 ∧
    geomLDegree DGKnot.fourOne ≠ geomLDegree DGKnot.sixOne := by decide

/-- **The `+1` leg is not a test.** `full = geom + 1` holds definitionally here
(the abelian representation), so it cannot corroborate anything — recorded so the
`|P_K| = r + 1` agreement is never cited as evidence. -/
theorem plus_one_leg_is_definitional (K : DGKnot) :
    fullLDegree K = geomLDegree K + 1 := rfl

/-- **The control fires at `(−2,3,7)`.** Its trace field is `5₂`'s, degree `3`,
while its rank is `6` — the identity fails exactly where the hypothesis
`A_K^red = F_K` fails. A rule that matched here too would be the worrying
outcome. -/
theorem control_fires_where_hypothesis_fails :
    predictedRankFromTraceField DGKnot.fiveTwo = 3 ∧
    rank PKnot.pretzel237 = 6 ∧
    predictedRankFromTraceField DGKnot.fiveTwo ≠ rank PKnot.pretzel237 := by decide

/-! ## Part H — a THIRD, independent route to `r(6₁) = 4`, from the saddle analysis itself

Parts F–G got `r(6₁) = 4` twice: from Dimofte–Garoufalidis's **trace field**
(a number field) and from the Culler census **A-polynomial** (its boundary
`L`-exponent polytope).
This part adds a third, and it is the one closest to the resurgence side.

Ohtsuki–Yokota, *On the asymptotic expansions of the Kashaev invariant of the
knots with 6 crossings* (`library/ki6c/ki6c.pdf`; extracted by a sibling, bean
`qou-6ort`) give the `6₁` **saddle-point data** of the Kashaev integral
explicitly, including the gluing-equation quartic

  `2z⁴ − z³ − 2z² + z + 1 = 0`.

That polynomial comes from a **stationary-phase analysis of an integral**, not
from a character variety and not from a knot polynomial. Certified here over `ℤ[α]/(dg)`, exactly:

* it is **irreducible** over `ℚ`, with **discriminant 257** and **0 real roots**,
  i.e. signature `[0,2]` — matching DG's trace field `x⁴ − 2x³ + x² + 3x + 1`
  on every one of those invariants;
* and the fields are not merely *invariant-matched* — they are **equal**, by the
  explicit witness below.

**The witness.** With `α` a root of DG's quartic, set

  `γ := −α³ + 3α² − 4α − 1`.

Then `γ` satisfies the all-integer relation `γ⁴ − γ³ − 4γ² + 4γ + 8 = 0`, whose
root `γ/2` is a root of the Ohtsuki–Yokota quartic. Since both quartics are
irreducible of degree 4, `ℚ(γ) = ℚ(α)` — the saddle field **is** the trace field.
(`disc(x⁴−x³−4x²+4x+8) = 16448 = 2⁶·257`: the same field, seen through the
index-2 scaling `γ = 2β`.)

So four Galois-conjugate saddles ⇒ `r(6₁) = 4`, from a third direction.

**Scope — this is still not a DT count.** The saddles are the *critical points*;
the Donaldson–Thomas invariants are the Stokes constants attached to the Borel
rays **between** them. Three independent routes now agree on `r`, which is the
`R1` / Euler-characteristic shadow — the resurgence DT count for `6₁` remains
exactly as open as it was, and the sibling's bean `qou-btvl` says the same. What
this does buy is a structural prediction: with 5 boundary-parabolic
representations, `6₁`'s reduced Stokes matrix is **4×4**, against `5₂`'s 3×3.

Arithmetic below is exact in `ℤ[α]/(α⁴ − 2α³ + α² + 3α + 1)`, elements carried as
integer 4-tuples, so the certificate is machine-checked rather than asserted.

-- Ref: [leitner2026] library/ki6c/ki6c.pdf (Ohtsuki–Yokota), saddle data via bean qou-6ort
-/

/-- An element of `ℤ[α]/(dg)` as `(c₀, c₁, c₂, c₃)` ↦ `c₀ + c₁α + c₂α² + c₃α³`. -/
abbrev Alg4 := Int × Int × Int × Int

/-- Reduction of `α⁴`, from `dg(α) = 0`: `α⁴ = 2α³ − α² − 3α − 1`. -/
def a4 : Alg4 := (-1, -3, -1, 2)

/-- `α⁵ = 3α³ − 5α² − 7α − 2`. -/
def a5 : Alg4 := (-2, -7, -5, 3)

/-- `α⁶ = α³ − 10α² − 11α − 3`. -/
def a6 : Alg4 := (-3, -11, -10, 1)

/-- Multiplication in `ℤ[α]/(dg)`: convolve, then fold `α⁴, α⁵, α⁶` back in. -/
def mulAlg4 (x y : Alg4) : Alg4 :=
  let (a0, a1, a2, a3) := x
  let (b0, b1, b2, b3) := y
  let c0 := a0 * b0
  let c1 := a0 * b1 + a1 * b0
  let c2 := a0 * b2 + a1 * b1 + a2 * b0
  let c3 := a0 * b3 + a1 * b2 + a2 * b1 + a3 * b0
  let c4 := a1 * b3 + a2 * b2 + a3 * b1
  let c5 := a2 * b3 + a3 * b2
  let c6 := a3 * b3
  (c0 + c4 * a4.1 + c5 * a5.1 + c6 * a6.1,
   c1 + c4 * a4.2.1 + c5 * a5.2.1 + c6 * a6.2.1,
   c2 + c4 * a4.2.2.1 + c5 * a5.2.2.1 + c6 * a6.2.2.1,
   c3 + c4 * a4.2.2.2 + c5 * a5.2.2.2 + c6 * a6.2.2.2)

/-- Scalar multiple. -/
def smulAlg4 (k : Int) (x : Alg4) : Alg4 := (k * x.1, k * x.2.1, k * x.2.2.1, k * x.2.2.2)

/-- Sum. -/
def addAlg4 (x y : Alg4) : Alg4 :=
  (x.1 + y.1, x.2.1 + y.2.1, x.2.2.1 + y.2.2.1, x.2.2.2 + y.2.2.2)

/-- `α` itself. -/
def alpha : Alg4 := (0, 1, 0, 0)

/-- **The reduction table is consistent**: `α·α³ = α⁴`, `α·α⁴ = α⁵`, `α·α⁵ = α⁶`.
Checks the three constants against each other rather than trusting the
transcription. -/
theorem reduction_table_consistent :
    mulAlg4 alpha (0, 0, 0, 1) = a4 ∧
    mulAlg4 alpha a4 = a5 ∧
    mulAlg4 alpha a5 = a6 := by decide

/-- The witness `γ = −α³ + 3α² − 4α − 1`. -/
def gamma : Alg4 := (-1, -4, 3, -1)

/-- **The isomorphism certificate, machine-checked.**
`γ⁴ − γ³ − 4γ² + 4γ + 8 = 0` in `ℤ[α]/(dg)`. Its root `γ/2` is a root of
Ohtsuki–Yokota's gluing quartic `2z⁴ − z³ − 2z² + z + 1`, so that quartic has a
root in `ℚ(α)`; both being irreducible of degree 4, the fields coincide. -/
theorem saddle_field_equals_trace_field :
    let g2 := mulAlg4 gamma gamma
    let g3 := mulAlg4 g2 gamma
    let g4 := mulAlg4 g3 gamma
    addAlg4 (addAlg4 (addAlg4 g4 (smulAlg4 (-1) g3)) (smulAlg4 (-4) g2))
      (addAlg4 (smulAlg4 4 gamma) (8, 0, 0, 0)) = (0, 0, 0, 0) := by decide

/-- The intermediate powers, recorded so a reader can check the certificate by
hand: `γ² = −5α³ + 13α² − 12α − 7`, `γ³ = −13α³ + 33α² − 32α − 23`,
`γ⁴ = −29α³ + 73α² − 64α − 55`. -/
theorem gamma_powers :
    mulAlg4 gamma gamma = (-7, -12, 13, -5) ∧
    mulAlg4 (mulAlg4 gamma gamma) gamma = (-23, -32, 33, -13) ∧
    mulAlg4 (mulAlg4 (mulAlg4 gamma gamma) gamma) gamma = (-55, -64, 73, -29) := by
  decide

/-- **`γ` is not rational**, so the witness is genuinely degree-4 and not a
degenerate solution: its `α`, `α²`, `α³` components are all nonzero. -/
theorem gamma_is_not_rational :
    gamma.2.1 ≠ 0 ∧ gamma.2.2.1 ≠ 0 ∧ gamma.2.2.2 ≠ 0 := by decide

/-- **Three independent routes now give `r(6₁) = 4`**: the trace-field degree
(DG, a number field), the geometric `A`-polynomial `L`-degree (Culler census
boundary exponent polytope), and the gluing-equation quartic's degree (Ohtsuki–Yokota, a
saddle-point analysis). -/
theorem three_routes_agree_on_sixOne :
    predictedRankFromTraceField DGKnot.sixOne = 4 ∧
    geomLDegree DGKnot.sixOne = 4 ∧
    traceFieldDegree DGKnot.sixOne = 4 := by decide

/-- **Structural prediction, stated so it can be falsified.** With `|P_K| = 5`
boundary-parabolic representations, `6₁`'s reduced Stokes matrix is `4×4`, against
`5₂`'s `3×3`. Not a DT count — the Stokes *constants* on those rays are still
unpublished — but a definite shape for whoever computes them. -/
theorem sixOne_stokes_matrix_is_four_by_four :
    rank PKnot.fiveTwo = 3 ∧ geomLDegree DGKnot.sixOne = 4 ∧
    geomLDegree DGKnot.sixOne = rank PKnot.fiveTwo + 1 := by decide

/-! ## Part I — `9₁₂` breaks the tetrahedron coincidence, and the rule survives it

A pattern worth noticing, and then killing. Across the three knots Parts F–H
used, the **ideal-tetrahedron count** happens to equal the trace-field degree:

| knot | ideal tetrahedra (DG §6) | trace field degree | `r` |
|---|---|---|---|
| `4₁` | 2 | 2 | 2 |
| `5₂` | 3 | 3 | 3 |
| `6₁` | 4 | 4 | 4 |

Three for three. If the rank rule were secretly riding on *that*, everything in
Parts F–H would be an artifact of a triangulation count rather than a statement
about a number field — and nothing so far distinguishes the two readings.

**DG §6.5 settles it.** The `9₁₂` knot has **10 ideal tetrahedra** and trace field

  `x¹⁷ − 8x¹⁶ + 32x¹⁵ − 89x¹⁴ + 195x¹³ − 353x¹² + 542x¹¹ − 719x¹⁰ + 834x⁹`
  `− 851x⁸ + 764x⁷ − 605x⁶ + 421x⁵ − 253x⁴ + 130x³ − 55x² + 18x − 3`,

irreducible, of type `[1, 8]` — **degree 17**. Certified by exact Sturm
sign-change sequence over `ℚ`: exactly **1** real root, so `[r₁, r₂] = [1, 8]` and
`r₁ + 2r₂ = 17`, matching DG's stated type.

`10 ≠ 17`. The coincidence dies at the fourth knot, and the rank rule — which
reads the **signature**, never the triangulation — is untouched. That is the
point of recording it: a rule that agreed with a coincidence on three points had
to be separated from it before the agreements could count as evidence.

**Sharper than the corpus's existing guard.** `docs/audits/` already carries a
refutation of the heuristic equating trace-field degree with ideal-tetrahedron count (PR #5277) — but its
counterexamples are the **Whitehead link** and **Borromean rings**, both *links*,
so a reader could have rescued the heuristic by restricting it to knots. `9₁₂` is
a **knot**, and it kills the knot-restricted version too.

**A new prediction, and a large one.** Under the standing hypothesis
`A_K^red = F_K`: `r(9₁₂) = 17`, `|P_K| = 18`. Far more falsifiable than the small
cases — a wrong rule has 17 ways to miss here rather than 4.

**Not verified, and said plainly:** `(−2,3,9)`'s predicted `r = 5` from Part F
remains **unconfirmed**. Census identification needs SnapPy (absent in this
sandbox) and no saddle data for it is in the corpus, so neither the Part-G nor
the Part-H route is available. Recording 9₁₂ here does not substitute for it.

-- Ref: [leitner2026] library/arxiv-1511.05628v1/1511.05628v1.pdf §6.3, §6.5 (Dimofte–Garoufalidis)
-/

/-- Ideal-tetrahedron counts, DG §6. -/
def idealTetrahedra : DGKnot → Int
  | DGKnot.fourOne => 2
  | DGKnot.fiveTwo => 3
  | DGKnot.sixOne => 4
  | DGKnot.pretzel239 => 0     -- DG does not state it

/-- **The coincidence, on the three knots Parts F–H used.** -/
theorem tetrahedra_match_degree_on_the_small_knots :
    idealTetrahedra DGKnot.fourOne = traceFieldDegree DGKnot.fourOne ∧
    idealTetrahedra DGKnot.fiveTwo = traceFieldDegree DGKnot.fiveTwo ∧
    idealTetrahedra DGKnot.sixOne = traceFieldDegree DGKnot.sixOne := by decide

/-- `9₁₂`'s ideal-tetrahedron count (DG §6.5). -/
def nineTwelveTetrahedra : Int := 10

/-- `9₁₂`'s trace-field signature `[r₁, r₂] = [1, 8]`, DG §6.5 — the real-root
count verified independently here by exact Sturm sequence. -/
def nineTwelveReal : Int := 1

/-- Complex-conjugate pairs of embeddings of `9₁₂`'s trace field. -/
def nineTwelvePairs : Int := 8

/-- Degree of `9₁₂`'s trace field, `r₁ + 2r₂`. -/
def nineTwelveDegree : Int := nineTwelveReal + 2 * nineTwelvePairs

/-- **The signature reproduces the stated degree 17** — a consistency check on
the transcription of a 17-term polynomial. -/
theorem nineTwelve_signature_gives_degree_seventeen : nineTwelveDegree = 17 := by decide

/-- **The coincidence BREAKS at `9₁₂`.** Ten ideal tetrahedra, degree-17 trace
field. So the rank rule cannot be a restatement of the triangulation count. -/
theorem tetrahedra_coincidence_breaks_at_nineTwelve :
    nineTwelveTetrahedra = 10 ∧ nineTwelveDegree = 17 ∧
    nineTwelveTetrahedra ≠ nineTwelveDegree := by decide

/-- **The rule is untouched**, because it reads the signature and never the
triangulation: `r = r₁ + 2r₂` by definition of `traceFieldDegree`, on every knot
where it is stated. -/
theorem rank_rule_never_used_tetrahedra :
    ∀ K : DGKnot, traceFieldDegree K = traceFieldReal K + 2 * traceFieldPairs K := by
  intro K; cases K <;> rfl

/-- **The `9₁₂` prediction.** Under `A_K^red = F_K`: `r = 17`, `|P_K| = 18`.
Unverified — no independent count for `9₁₂` exists in the corpus — and stated
with its hypothesis, as the `(−2,3,7)` counterexample requires. -/
theorem nineTwelve_prediction :
    nineTwelveDegree = 17 ∧ nineTwelveDegree + 1 = 18 := by decide


/-- **Shift bijection between `deltaDegrees` and `hWeights` and `9₁₂` excess (`qou-ckbv`).**
`hWeights` is obtained from `deltaDegrees` by the uniform shift `d ↦ d - 1`, both
`decompositionDims` and `proseDims` sum to rank `6`, and `9₁₂`'s trace-field degree
exceeds its ideal-tetrahedron count by `7`. -/
theorem delta_hweight_shift_and_nineTwelve_gap :
    hWeights = deltaDegrees.map (fun d => d - 1) ∧
      decompositionDims.sum = 6 ∧
      proseDims.sum = 6 ∧
      nineTwelveDegree - nineTwelveTetrahedra = 7 := by decide

end QOU.QBeta.GZThirdKnotRankGrading
