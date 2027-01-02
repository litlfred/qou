import { remark } from "../../schema/builders";

export default remark({
  label: "rem:markov-trace-inductive-limit",
  interprets: "rem:markov-axioms-primitive",
  title: "The Markov trace on the inductive limit $H_\\infty(q) = \\bigcup_n H_n(q)$ exists and is unique",
  lean: { ref: "qou:QOU.BraidKnot.markov_trace_inductive_limit" },
  uses: ["rem:braid-group-n-strand"],
  cites: [
    "jones1985",
    "wenzl1988",
    "kassel1995",
  ],
  tags: [
    "lean-infrastructure",
    "markov-trace",
    "inductive-limit",
  ],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`): `2026-09-05-markov-disjoint-stabilisation-probe.lean` shows `MarkovTraceAxioms_implies_disjoint_stabilisation` in `MarkovAxiomsPrimitive` proves an unconstrained existential (`∃ y, y = τ_x * markovZax u`) without using `[MarkovTraceAxioms u]`.",
      see: "docs/audits/2026-09-05-markov-disjoint-stabilisation-probe.lean",
    },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`): `2026-09-05-markov-trace-axioms-triviality-probe.lean` inhabits `QOU.BraidKnot.MarkovTraceAxioms u` for arbitrary `u` via `⟨1, rfl, markovZax u, rfl⟩`.",
      see: "docs/audits/2026-09-05-markov-trace-axioms-triviality-probe.lean",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): In Lean, the `MarkovTraceInductiveLimit` class provides a single global hypothesis. This bridge automatically derives every per-$n$ trace, eliminating repetitive per-$n$ axiomatization. This formalization resides on the archimedean side of the substrate wall, substituting the substrate parameter $q_0$ and verifying real-analytic bounds, while the generic categorical identities remain valid over an abstract coefficient ring." },
    { kind: "status", date: "2026-12-22", body: "Existence and uniqueness are proved in Lean over a commutative ring with $q$ and the $1 - q^m$ units (`BraidKnotOctonion/HeckeLimitTraceUnique.lean`). This replaces the scaffold class `MarkovTraceInductiveLimit` and the opaque `tauM_n`. The von Neumann algebra of the trace is not part of the statement." },
  ],
});
