import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:charge-from-strand-labels",
  title: "The electric charge is read from the strand labels, not from the braid",
  lean: { ref: "qou:QOU.StandardModel.ChargeFromStrandLabels.nucleon_charges" },
  uses: ["prop:writhe-charge-leaves-no-hypercharge", "def:reeb-charge-circle"],
  tags: ["appendix", "standard-model", "charge", "braid-group", "nucleon-charge"],
  proofs: ["prf:charge-from-strand-labels"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers ChargeFromStrandLabels. Abelian target group, no division. Neutrality of udd is a hypothesis; the unit e stays free. That a crossing preserves the Reeb weight is an input, not proved. Sorry-free." },
  ],
});
