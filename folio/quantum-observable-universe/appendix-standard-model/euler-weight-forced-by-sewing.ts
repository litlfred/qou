import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:euler-weight-forced-by-sewing",
  title: "A surface amplitude that is one on the cylinder and D on the pair of pants is D to the minus Euler characteristic on every surface",
  lean: { ref: "qou:QOU.StandardModel.EulerWeightSewing.amp_eq" },
  uses: ["conj:wz-carrier-fibre-surface-mass"],
  tags: ["euler-characteristic", "fibre-surface", "sewing", "carrier-mass"],
  proofs: ["prf:euler-weight-forced-by-sewing"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 1). Covers EulerWeightSewing. Any commutative group, for example the units of a commutative ring. . Sorry-free, no measured value." },
  ],
});
