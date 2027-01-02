import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-zero-stokes-region-identification",
  renamedFrom: ["meqou-standard-model:rem:q-zero-stokes-region-identification", "meqou-standard-model:conj:q-zero-stokes-region-identification"],
  title:
    "A proposed route to identifying the aether $q_0$ through the Stokes region of the generating function (over $\\mathbb{Z}[q, q^{-1}]$)",
  uses: ["meqou-standard-model:rem:phi-q-aj-machinery-identification", "meqou-standard-model:rem:dilog-saddle-regime"],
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
    "conditional-class-3b-cond",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> remark on the owner's card tap of 2027-01-01 18:04Z, \"Apply all 12, open one PR\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMFbRowKhrbJ7FRYK9pY4ogd): the block describes a proposed route, and \"Stokes region transition\" is not defined, so it is a reading. Its Lean class was vacuous (audit of 2026-11-28) and went to the Recycle Bin with the old text at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-interactions/`." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: VACUOUS-LEAN + selection risk. Fields `q_0` and `traceInvariant` are free, so `traceInvariant := fun _ => q_0` instantiates it. q₀ is fixed by the proton pin, so matching it to some invariant of ρ_DF afterwards would be selection against a target. \"Stokes region transition\" is not defined.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
