import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:torus-links-of-small-genus",
  title: "The torus links of genus below four, listed exactly",
  lean: { ref: "qou:QOU.StandardModel.N12N18N32TorusLinkAndVermaClosureBridge.sub_bring_complete_exhaustive_census" },
  uses: ["prop:torus-knot-genus-four-unique"],
  tags: ["torus-links", "seifert-genus", "classification"],
  proofs: ["prf:torus-links-of-small-genus"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r, F-M bridge bundles mined by owner tap). Covers N12N18N32TorusLinkAndVermaClosureBridge and N12P2TorusLinkUniquenessAndN5N26Lock (only the statement cited; the module's other readings are not part of this block). Natural numbers with truncated subtraction. The genus formula is taken as the definition, as in prop:torus-knot-genus-four-unique. Sorry-free, no measured value." },
  ],
});
