import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chiral-mass-laws-content",
  of: "prop:chiral-mass-laws-content",
  title: "Proof of the content of the chiral mass laws",
  uses: ["prop:chiral-mass-laws-content"],
  lean: { ref: "qou:QOU.EightfoldWay.PionKaonMassLaws.chiral_mass_laws_every_item" },
});
