import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:jones-markov-trace",
  proofs: ["prf:jones-markov-trace"],
  lean: { ref: "qou:QOU.SchurWeyl.JonesMarkovCommRing.jones_markov_trace_commRing",
    validation: "leanok",
  },
  title: "Uniqueness and Schur–Weyl blocks of the Markov trace over a commutative ring (after Jones, 1987)",
  tags: ["hecke-algebra", "markov-trace", "jones-polynomial", "external-proof", "key-result"],
  cites: [
    "jones1987",
    "kimlee2018",
    "wenzl1988",
    "orellana1998",
    "geck-lambropoulou-2004",
    "jimbo1986",
    "temperley-lieb1971",
  ],
  uses: [
    "thm:markov-moves-trace-identities",
    "thm:markov-trace-ring-level",
    "prop:braid-action-tensor",
    "prop:braiding-eigenvalue-extraction",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body:
        "Restated over a commutative ring instead of $\\mathbb{C}$ (owner, 2026-12-23: \"If a proof is over a field, reprove COMMRING r\"). `lean.ref` is `jones_markov_trace_commRing` (`lean/BraidKnotOctonion/JonesMarkovCommRing.lean`). Each part has its own hypothesis: the block weights need $s_2, \\dots, s_n$ units (`markov_trace_blocks`, `MarkovBlockWeights.lean`), the quotient $\\mathrm{TL}_n(q)$ needs $s_3, \\dots, s_{n+1}$ no zero divisors (`rad_iff_toTL`, `MarkovRadicalTL.lean`), and the Jones polynomial needs $q - q^{-1}$ no zero divisor (`jones_eq_trace`). The last one is needed: at $q = q^{-1}$ the skein relation does not fix the value on a split union. Axioms `propext`, `Classical.choice`, `Quot.sound` only. This supersedes the hypotheses in the notes below.",
    },
    {
      kind: "status",
      date: "2026-12-22",
      body:
        "`provedIn` removed. `lean.ref` is `jones_markov_trace_closure` (`lean/BraidKnotOctonion/JonesPolynomialClosure.lean`), which adds the last sentence of the statement to `jones_markov_trace`: a function of link diagrams that is invariant under the Reidemeister moves, is $1$ on the unknot and has the skein relation $q^2 V_+ - q^{-2} V_- = (q - q^{-1}) V_0$ exists (the quantum $\\mathfrak{sl}_2$ state sum, `isJones_stateSum`; `stateSum_skein` is its skein relation at a crossing of any diagram), and every such function equals $[2]_q^{n-1} q^{-2w} \\mathrm{tr}_M$ on closed braids (`jones_eq_trace`). Markov's theorem is not used. Diagrams are the combinatorial codes of `MathlibExt/LinkDiagramCode.lean`, whose moves include the turn of a crossing; that isotopic links have diagrams related by Reidemeister moves is Reidemeister's theorem and is not formalised. No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only. This supersedes the last two sentences of the scope in the next note.",
    },
    {
      kind: "status",
      date: "2026-12-22",
      body:
        "`lean.ref` now points at `jones_markov_trace` (`lean/BraidKnotOctonion/JonesMarkovTraceAllStrands.lean`), for every number of strands: existence and uniqueness of the trace at $z = q^3/(q^2+1)$; the weight $s_\\lambda(q, q^{-1})/[2]_q^n$ on the block of shape $\\lambda$, zero for three or more rows and a unit otherwise; the radical as the elements acting as zero on every block with at most two rows; the quotient $\\mathrm{TL}_n(q)$ through $\\sigma_i \\mapsto q - e_i$; and its rank, the Catalan number. It holds over any commutative ring in which $q$ and every $1 - q^m$, $m \\neq 0$, are units, the radical and quotient parts also needing the content power sums of different partitions to differ by a unit; over $\\mathbb{C}$ with $q$ not a root of unity all of this holds (`notRootOfUnity_iff_genericUnits`, `contentPowSum_separates`). `tr_loop`, `tr_stabilise`, `tr_stabilise_neg` and `tr_skein` give the loop value, the two stabilisation factors $q^{\\pm 2}/[2]_q$ and the skein relation. No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only. Not formalised: Markov's theorem, so the passage from braids to links, and that $V(t)$ is determined by its skein relation. The proof had said that stabilisation multiplies the trace by $z$ or $z^{-1}$; the negative factor is $q^{-2}/[2]_q$, in agreement with rem:markov-axioms-primitive. Bean qou-rvi0. This supersedes the scope in the notes below.",
    },
    {
      kind: "note",
      date: "2026-12-10",
      body:
        "Split (owner card 2026-12-10 \"Split Jones–Markov (Recommended)\"): existence of the Markov trace for every n over any commutative ring is thm:markov-trace-ring-level (Lean HeckeTemperleyLieb.MarkovTraceRingLevel.markov_trace_ring_level, all n). This block keeps the transcribed statement over C (uniqueness, weights, Schur–Weyl vanishing, TL quotient), proved in jones1987; its n = 3 Lean check is unchanged.",
    },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-hand-adjudicated.lean` constructs `rankOneMarkov` (`q = 1` over `ℚ`) inhabiting `QOU.Hecke.MarkovTrace` and `QOU.Shared.MarkovTraceContext`.",
      see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean",
    },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Repointed `lean.ref` from the `JonesMarkovTrace` carrier structure to the sorry-free three-strand theorem `QOU.Braiding.jonesMarkov_H3_conventionD` (paired with `trM_tlE0_conventionD` and `trM_mulNF_c3Anti_eq_zero` for the canonical Temperley–Lieb loop weight $z = q^3/(q^2+1)$). General-$n$ existence and uniqueness of the Markov trace remain external to Jones (1987).",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Loop-reciprocal identity tr_M(e_i) = 1/δ: (`loop_reciprocal`, [`TemperleyLiebTower.lean`](../../quantum-observable-universe/lean/QOU/QBeta/TemperleyLiebTower.lean)).\n\nCatalan count of the Temperley–Lieb quotient: ([`TemperleyLiebTower.lean`](../../quantum-observable-universe/lean/QOU/QBeta/TemperleyLiebTower.lean))." },
  ],
});
