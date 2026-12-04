import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: PROVED (carrier still a class). The .md records the 2026-11-27 proof: reversal is the anti-involution fixing generators and every trace is ι-invariant. \"Reversed word gives the mirror-orientation link\" mislabels orientation reversal as mirror.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `conj:cpt-d6-d7-d8-closure` and `conj:cpt-orbit-closure-density` from uses: word-reversal invariance is proved unconditionally from trace cyclicity (Lean `markovTrace_timeReversal`); the CPT closure conjectures are downstream context (owner: propagation runs both ways)." },
    {
      kind: "status",
      date: "2026-11-29",
      body:
        "**Promoted to `proposition` (2026-11-29, bean `qou-cj01`).** " +
        "Proved unconditionally (`0 sorry`) for every strand count $n$ and " +
        "representation dimension $d$ over any commutative ring in " +
        "`QOU/BraidsAndKnots/TFromTraceCyclicityAll.lean` " +
        "(`markovTrace_timeReversal`) via " +
        "`QOU.IwahoriHecke.HeckeTraceReversal.cyclic_reverse`: every cyclic " +
        "linear functional on an algebra carrying a type-$A$ Hecke family is " +
        "invariant under word reversal by induction on the double-coset " +
        "decomposition $H_{k+1} = H_k + H_k \\sigma_k H_k$ along the " +
        "generator-fixing anti-involution $\\iota$.",
    },
    {
      kind: "caveat",
      date: "2026-08-09",
      body:
        "Historical note prior to `HeckeTraceReversal.lean`: cyclicity alone " +
        "gives invariance under cyclic rotation ($\\mathrm{tr}(vw) = \\mathrm{tr}(wv)$), " +
        "whereas word reversal requires combining trace cyclicity with the " +
        "generator-fixing anti-automorphism $\\iota$ of $H_n(q)$ across the " +
        "double-coset filtration $H_{k+1} = H_k + H_k \\sigma_k H_k$, now " +
        "formalised in `HeckeTemperleyLieb/HeckeTraceReversal.lean` and " +
        "`QOU/BraidsAndKnots/TFromTraceCyclicityAll.lean`.",
    },
  ],
  label: "prop:t-from-trace-cyclicity",
  title:
    "Time-reversal $T$ as Markov-trace word reversal (trace cyclicity dual)",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.TFromTraceCyclicityAll.markovTrace_timeReversal",
    validation: "leanok",
  },
  uses: [
    "def:bar-involution",
    "thm:jones-markov-trace",
  ],
  cites: [
    "jones1987",
    "kassel1995",
    "wenzl1988",
  ],
  tags: [
    "tier:S",
    "time-reversal",
    "duality-d8",
    "markov-trace-cyclicity",
    "word-reversal",
    "cpt-decomposition",
  ],
});
