import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cemetery-group-emergence",
  title: "Proof that the cemetery group is closed under induction",
  uses: [
    "prop:cemetery-group-emergence",
    "def:cemetery-group",
  ],
  cites: [
    "khovanovlauda2009",
  ],
  citedSteps: [{ cite: "khovanovlauda2009" }],
  lean: { ref: "qou:QOU.BraidsAndKnots.CemeteryGroupInduction.cemetery_group_every_item" },
});
