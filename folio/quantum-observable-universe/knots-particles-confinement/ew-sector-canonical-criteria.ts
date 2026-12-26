import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ew-sector-canonical-criteria",
  title: "Canonical tests of the electroweak sector assignment: traces are blind to slot position, and only Riemann–Hurwitz singles out the top carrier",
  lean: { ref: "qou:QOU.StandardModel.ElectroweakSectorCanonicalCriteriaN12.trace_slot_symmetric_13" },
  uses: ["ident:electroweak-higgs-torus-link-triplet", "prop:ew-carrier-bar-parts"],
  tags: ["electroweak", "named-choice", "n12", "riemann-hurwitz", "braid-group"],
  proofs: ["prf:ew-sector-canonical-criteria"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C). Covers ElectroweakSectorCanonicalCriteriaN12 (named choice N12, sub-problem C_sector). InvolutionQuotientSectorBridge is a modelling premise; bridge_satisfiable only shows it is consistent. Sorry-free." },
  ],
});
