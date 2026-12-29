import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ursell-pair-regrouping",
  of: "lem:ursell-pair-regrouping",
  title: "Proof of the Ursell regrouping",
  lean: {
    "ref": "qou:QOU.MassTheory.Backing.MtowerMarkovMoves.ursell_regrouping"
  },
  uses: [
    "lem:ursell-pair-regrouping"
  ],
  tags: [
    "mass-tower",
    "ursell-expansion"
  ],
});
