import { proof } from "../../schema/builders";

export default proof({
  label: "prf:unipotent-stokes-commutant-dichotomy",
  of: "prop:unipotent-stokes-commutant-dichotomy",
  title: "Proof of unimodularity of the Borromean-step and figure-eight companions and the unipotent Stokes commutant dichotomy",
  uses: ["prop:unipotent-stokes-commutant-dichotomy"],
  lean: {
    ref: "qou:QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.gluon_and_fig8_companion3_unimodular_and_stokes_dichotomy",
    validation: "not_checked",
  },
});
