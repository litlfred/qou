import { proof } from "../../schema/builders";

export default proof({
  label: "prf:u-spin-coleman-glashow-borromean-trace",
  of: "prop:u-spin-coleman-glashow-borromean-trace",
  title: "Proof of the Borromean Coleman–Glashow trace",
  uses: ["prop:u-spin-coleman-glashow-borromean-trace"],
  lean: { ref: "qou:QOU.Eightfold.USpinColemanGlashowLambdaSigma.borromeanV3_all_three_doublet_splittings_nonzero_at_two" },
});
