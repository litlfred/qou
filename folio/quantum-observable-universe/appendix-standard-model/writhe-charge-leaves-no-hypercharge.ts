import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:writhe-charge-leaves-no-hypercharge",
  title: "A writhe charge and a writhe isospin leave no room for a hypercharge",
  lean: { ref: "qou:QOU.StandardModel.WritheChargeHypercharge.hypercharge_factors_of_charge_and_isospin_factor" },
  uses: ["def:coulomb-charge", "rem:flavor-charge-assignments", "conj:sm-hypercharge-invariant"],
  tags: ["appendix", "standard-model", "hypercharge", "writhe", "no-go"],
  proofs: ["prf:writhe-charge-leaves-no-hypercharge"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers WritheChargeLeavesNoHypercharge and NucleonWritheCharge. The nucleon charges 1, 0 enter only as hypotheses (comparison data). Charges valued in Q. Sorry-free." },
  ],
});
