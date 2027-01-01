import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torsions-of-figure-eight-exterior",
  of: "prop:torsions-of-figure-eight-exterior",
  title: "Proof: Six exact torsions of the figure-eight knot",
  uses: ["prop:torsions-of-figure-eight-exterior"],
  lean: { ref: "qou:QOU.MassTheory.MuonConditional.Fig8ExactTorsion.torsion_plus_two" },
});
