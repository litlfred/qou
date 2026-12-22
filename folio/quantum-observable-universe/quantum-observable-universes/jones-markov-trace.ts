import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:jones-markov-trace",
  proofs: ["prf:jones-markov-trace"],
  lean: { ref: "qou:QOU.SchurWeyl.JonesMarkovTrace.jones_markov_trace",
    validation: "leanok",
  },
  title: "Uniqueness and Schur–Weyl blocks of the Markov trace over C (Jones, 1987)",
  provedIn: { cite: "jones1987", locator: "Thm 5.1 (Ocneanu trace: existence and uniqueness); (5.4) (weights on irreducibles); §11 (Temperley–Lieb quotient and the V polynomial)" },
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
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Loop-reciprocal identity tr_M(e_i) = 1/δ: (`loop_reciprocal`, [`TemperleyLiebTower.lean`](../lean/QOU/QBeta/TemperleyLiebTower.lean)).\n\nCatalan count of the Temperley–Lieb quotient: ([`TemperleyLiebTower.lean`](../lean/QOU/QBeta/TemperleyLiebTower.lean))." },
  ],
});
