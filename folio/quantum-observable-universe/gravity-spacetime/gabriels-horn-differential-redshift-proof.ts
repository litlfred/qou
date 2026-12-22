import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gabriels-horn-differential-redshift-proof",
  title:
    "Proof of differential q-redshift, conformal lapse cancellation, and Gabriel's-horn throat conservation",
  of: "thm:gabriels-horn-differential-redshift",
  lean: {
    ref: "qou:QOU.Observations.GabrielsHornDifferentialRedshift.gabriels_horn_differential_redshift_package",
  },
  uses: ["thm:gabriels-horn-differential-redshift"],
});
