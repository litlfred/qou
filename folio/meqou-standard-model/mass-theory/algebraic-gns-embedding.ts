import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:algebraic-gns-embedding",
  title:
    "Markov-trace GNS embedding $H_\\infty(q)/\\mathcal{N} \\hookrightarrow L(\\mathcal{H})$ — operator-algebra route to the Archimedean side",
  lean: {
    ref: "qou:QOU.SchurWeyl.HeckeMarkovGns.markovLim_gns",
    validation: "not_checked",
  },
  uses: ["prop:wedderburn-weight-canonical"],
  cites: ["jones1985", "wenzl1988"],
  tags: [
    "causal-fermion-systems",
    "gns",
    "markov-trace",
    "operator-algebra",
    "subfactor",
    "pre-archimedean",
    "established-not-conjectural",
  ],
  proofs: ["prf:algebraic-gns-embedding"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Owner card 2026-12-24 01:31 UTC, \"Yes, state it as proved\": (P) is now part of the conclusion. Lean: `QOU.SchurWeyl.HeckeMarkovGns.isPositiveTrace_markovLim` (positivity) and `markovLim_gns` (positivity, ideal, form, action), over any linearly ordered commutative ring in which `q` and `q + q⁻¹` are units. The general construction is `PositiveTraceGns`." },
    { kind: "status", date: "2026-12-11", body: "Statement narrowed to what `algebraic_gns_construction` proves (result-completeness standing rules 2 and 4): positivity and hermitian symmetry of the Markov trace are the named hypothesis (P), and the claims are the ideal, the well-defined definite form, the *-action and its faithfulness on the trace-quotient. The positivity source (Jones, Wenzl), the Temperley-Lieb radical and the Hilbert completion are in `rem:algebraic-gns-completion`." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration markov_gns_null_ideal proves that the null set $\\mathcal{N}$ of a positive cyclic trace is closed under addition and under left and right multiplication; the GNS Hilbert space, the representation and its faithfulness on $H_\\infty(q)/\\mathcal{N}$ are not formalised." },
    {
      kind: "status",
      body: "**Established, not conjectural.** This is the Jones–Wenzl subfactor construction (`jones1985`, `wenzl1988`): the Markov trace's positivity for every real $q > 0$ (under convention D it factors through Temperley–Lieb with loop value $[2]_q \\geq 2$, which is Jones's positivity range), consistency under the inductive system $H_n(q) \\subset H_{n+1}(q)$ (Markov property), and the GNS construction are all standard. The four-step derivation lives in the proof block `prf:algebraic-gns-embedding`.",
    },
    {
      kind: "caveat",
      date: "2026-08-26",
      body: "**Qualified to the trace-quotient (bean `qou-phlk`).** The statement previously asserted a faithful representation of $H_\\infty(q)$ itself. That was correct under the excised convention C, where the trace ideal collapses to $0$, and became false when convention D was made canonical on 2026-08-15: under D the ideal is the Temperley–Lieb radical and the representation is faithful only on the quotient. The proof block `prf:algebraic-gns-embedding` already carried the qualification (\"$a = 0$ in the trace-quotient\"), as does the Lean class `QOU.Observations.AlgebraicGnsEmbedding.HasMarkovGnsEmbedding`, whose `trM_faithful` and `repr_faithful` fields land in `traceIdeal` rather than at $0$ — so no Lean change was needed. A convention-migration casualty, not an original error.",
    },
  ],
});
