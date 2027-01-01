import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chirality-residue-mass-term",
  renamedFrom: ["conj:chirality-residue-mass-term"],
  proofs: ["prf:chirality-residue-mass-term"],
  title: "The chirality part of the curvature-rank mass",
  lean: {
    ref: "qou:QOU.MassTheory.ContentSplit.content_split",
    validation: "leanok",
  },
  uses: ["meqou-foundations:prop:partition-content-zero-stratified-split", "prop:unified-curvature-rank-mass-formula"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Proved (bean qou-skf0). The split holds for the curvature-rank mass as defined, for any depth and coefficients, so it no longer rests on a conjecture. The text used to identify the partitions with content sum 0 with the self-conjugate ones; item 3 shows that this fails from n = 15 on." },
    { kind: "status", date: "2026-12-01", body: "Demoted from proposition to conjecture: uses `conj:unified-curvature-rank-mass-formula`, which the first line of its argument invokes and which is now listed in uses (owner: propagation runs both ways; owner card 2026-12-01, \"fix remainign\"). Flip back when `conj:unified-curvature-rank-mass-formula` is proved." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration chirality_residue_mass_term rewrites the mass as a sum of achiral and chiral stratum terms using fields of the context class ChiralityResidueMassTermContext, so the split is assumed; the definition of the chiral branch as the $c_\\lambda = 0$ Wedderburn blocks is not formalised." },
  ],
});
