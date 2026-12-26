import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-two-strand-faithful",
  title: "The Hecke quotient of the two-strand braid group is faithful exactly when q is not a root of unity",
  lean: { ref: "qou:QOU.StandardModel.GaugeHeckeCanonical.braidTwo_hecke_injective_iff" },
  uses: ["conj:gauge-hecke-realization"],
  tags: ["braid-group", "hecke-algebra", "faithfulness"],
  proofs: ["prf:hecke-two-strand-faithful"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers GaugeHeckeCanonicalFaithfulness (namespace QOU.StandardModel.GaugeHeckeCanonical). Commutative ring, q a unit. Sorry-free, no measured value." },
  ],
});
