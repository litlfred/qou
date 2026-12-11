import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-satisfies-blitvic-hypothesis",
  title:
    "The Hecke generators under the Markov trace do not satisfy the hypotheses of Blitvić's two-parameter CLT",
  lean: { ref: "qou:QOU.Observations.centred_sq_pos_conventionD", validation: "not_checked" },
  uses: [
    "rem:non-commutative-probability-dictionary",
    "thm:jones-markov-trace",
  ],
  cites: ["blitvic2012-clt", "wenzl1988"],
  tags: [
    "q-clt",
    "blitvic",
    "pair-partition",
    "hecke-quadratic-relation",
    "established",
    "negative-result",
  ],
  proofs: ["prf:hecke-satisfies-blitvic-hypothesis"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Owner ruling 2026-12-11 (\"Fix errors + stale (Recommended)\"), after the tie-break review (agent:tiebreak-2026-12-11). lean.ref repointed to `QOU.Observations.centred_sq_pos_conventionD` (HeckeTemperleyLieb/hecke_satisfies_blitvic_hypothesis.lean): tr(σ̃σ̃) > 0 under convention D, which is the failure of Condition 2(1), the headline. The bundled `hecke_satisfies_blitvic_hypothesis` (moment formulas, third moment, q = 2 value) stays in the same file. The .md now says that obstruction (10) of arXiv:1205.4003, no scalar commutation relation between adjacent generators, is not proved here." },
    {
      kind: "status",
      date: "2026-11-18",
      body:
        "**Rewritten as a negative result.** The earlier statement claimed that odd centred moments vanish. That claim is false: the third centred moment is $-357/250$ at $q = 2$ under convention D. Lean: `markovTrace_centred_cube_ne_zero`, sorry-free, for every Markov trace family on the Hecke tower. The earlier Lean derived odd vanishing from a Markov axiom stated for all $x$, which no Markov trace satisfies.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note.** *(Superseded 2026-08-09 — this note argues from " +
        "the excised **convention C**; see the correction immediately below. " +
        "The argument is kept intact as the record of what was claimed, with " +
        "the convention labelled inline where it is used.)* The carrier `A` of " +
        "`HeckeSatisfiesBlitvicHypothesisContext` is already a generic " +
        "`Type u` with its own `ringA` — only the *trace codomain* is `ℝ` " +
        "(`tr_M : A → ℝ`, `z_real : ℝ`, `pairWeight : ℕ → List ℕ → ℕ → ℝ`, " +
        "`centredMoment : List ℕ → ℝ`). That codomain is `ℝ` because of what " +
        "`z_real` is: the class docstring defines the Markov parameter as " +
        "`z = 1 / (q^{1/2} + q^{-1/2})` — the excised **convention C** — i.e. " +
        "it requires a **square root of " +
        "`q`**, which a generic commutative ring need not admit (§7c puts " +
        "radicals on the `ℝ` side). The odd-length vanishing itself would " +
        "generalise to any `AddCommMonoid` codomain, so this is a " +
        "specialisation of the *scalar field*, not of the algebra — and it is " +
        "the square root, not the ordering, that forces it.",
    },
    {
      kind: "note",
      date: "2026-08-09",
      body:
        "**The note above is obsolete, and its conclusion no longer follows.** " +
        "It justifies the `ℝ` codomain by *one* fact and one only: that " +
        "$z = 1/(q^{1/2} + q^{-1/2})$ needs a square root of $q$. That is the " +
        "**excised convention C**. Production is **convention D**, " +
        "$z = q^{3}/(q^{2}+1)$ — a rational function of $q$, no radical, never " +
        "leaving $\\mathbb{Q}(q)$. " +
        "[`markov-trace-frobenius-selection-proof`](#prf:markov-trace-frobenius-selection) " +
        "already retired the matching $\\mathbb{Q}(q^{1/2})$ hypothesis for the " +
        "same reason (\"an artefact of convention C … convention D's " +
        "$z = q^{3}/(q^{2}+1)$ does not\"); this block was missed when that " +
        "correction was propagated. " +
        "By the old note's own reasoning — \"the odd-length vanishing itself " +
        "would generalise to any `AddCommMonoid` codomain … it is the square " +
        "root, not the ordering, that forces it\" — removing the square root " +
        "removes the stated obstruction, so under convention D the `ℝ` " +
        "specialisation has no argument behind it. " +
        "**This is deliberately NOT asserted as a licence to generalise the Lean " +
        "class.** Losing the *stated* reason for `ℝ` is not the same as proving " +
        "no reason exists; `pairWeight` and `centredMoment` have not been " +
        "audited for a hidden order or completeness dependence. The claim here " +
        "is only that the justification on record is a convention-C artefact. " +
        "Whether `HeckeSatisfiesBlitvicHypothesisContext` can actually be " +
        "restated over a generic `CommRing` is an open Lean question — bean " +
        "`qou-emyt`.",
    },
    {
      kind: "status",
      date: "2026-11-29",
      body:
        "**Obstruction restated from the hypotheses; Lean generalised to every $q > 0$.** The block now argues from Condition 2(1) ($\\varphi(b_i b_i) = 0$ fails, since `centred_sq` gives $hz + 1 - z^2 > 0$) and the scalar commutation relation (10) of arXiv:1205.4003, not from the third moment, which eqs. (12)–(13) make a conclusion of Theorem 2. The 2026-11-18 note's \"for every Markov trace family\" covered only families at $q = 2$ over $\\mathbb{Q}$; `centred_cube_conventionD` and `markovTrace_centred_cube_ne_zero_of_pos` now prove the closed form $-(q^4+1)(q^4+q^2+1)/(q(q^2+1)^3) \\neq 0$ for every $q > 0$ in an ordered field (lean-direct exit 0, axioms propext / Classical.choice / Quot.sound). The label is kept because other blocks reference it; only the title changed. Refs #10321.",
    },
    {
      kind: "note",
      date: "2026-11-29",
      body:
        "**The 2026-08-08 and 2026-08-09 notes above are superseded.** They discuss `HeckeSatisfiesBlitvicHypothesisContext`, `pairWeight` and `centredMoment`, a conditional class that no longer exists in the Lean file, and bean `qou-emyt`, which was scrapped. They are kept as the record of what was claimed.",
    },
    {
      kind: "note",
      date: "2026-12-11",
      body:
        "Result-completeness drain (owner standing rule 2026-12-11, rules 2-4). The old lean.ref `markovTrace_centred_cube_ne_zero_of_pos` covered the third-moment remark, not the headline. New lean.ref `QOU.Observations.hecke_satisfies_blitvic_hypothesis` (HeckeTemperleyLieb/hecke_satisfies_blitvic_hypothesis.lean), ring-first over an ordered commutative ring with q·qi = 1 and z(q²+1) = q³: both moment formulas, (q²+1)² tr(σ̃²) = q⁴+q²+1 > 0 (so Condition 2(1) fails), q(q²+1)³ tr(σ̃³) = −(q⁴+1)(q⁴+q²+1) < 0 (new, cleared form), 250 tr(σ̃³) = −357 at q = 2, for every generator trace and for every Markov trace family via the new `ofMarkovTraceUnit`. Axioms: propext, Classical.choice, Quot.sound. Statement restated to this form (hidden hypothesis made explicit: the convention-D parameter). The second reason (commutation relation (10)) and the odd-moment remark moved to rem:hecke-satisfies-blitvic-commutation-and-odd-moments (bean qou-dhn4).",
    },
  ],
});
