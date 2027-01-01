import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quark-charge-pairs-isobaric-line",
  of: "prop:quark-charge-pairs-isobaric-line",
  title: "Proof: The Coulomb sum over quark charges is quadratic in the isospin projection",
  uses: ["prop:quark-charge-pairs-isobaric-line"],
  lean: { ref: "qou:QOU.Nuclear.CoulombIsospinChannel.chargePairs_imme" },
});
