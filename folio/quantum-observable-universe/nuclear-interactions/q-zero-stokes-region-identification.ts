import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-zero-stokes-region-identification",
  title:
    "Aether $q_0$ identification via Stokes region of the generating function (over $\\mathbb{Z}[q, q^{-1}]$)",
  lean: {
    ref: "qou:QOU.BraidKnot.QZeroStokesRegionIdentification.QZeroStokesIdentification",
    validation: "not_checked",
  },
  uses: ["conj:phi-q-aj-machinery-identification", "rem:dilog-saddle-regime"],
  cites: [
    "mostow1968",
    "prasad1973",
    "reid1990",
    "garoufalidis2004",
    "faddeev1995",
    "kashaev1997",
    "murakami-murakami2001",
    "champanerkar2003",
  ],
  tags: [
    "tier:S",
    "q-zero-identification",
    "stokes-region",
    "generating-function",
    "z-q-q-inverse-universal",
    "minimal-archimedean",
    "100-percent-proved-track",
    "conditional-class-3b-cond",
  ],
  authorNotes: [
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: VACUOUS-LEAN + selection risk. Fields `q_0` and `traceInvariant` are free, so `traceInvariant := fun _ => q_0` instantiates it. q₀ is fixed by the proton pin, so matching it to some invariant of ρ_DF afterwards would be selection against a target. \"Stokes region transition\" is not defined.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
