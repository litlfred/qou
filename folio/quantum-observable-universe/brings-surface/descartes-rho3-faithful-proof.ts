import { proof } from "../../schema/builders";

export default proof({
  label: "prf:descartes-rho3-faithful",
  of: "prop:descartes-rho3-faithful",
  title: "The Burau subrepresentation and the writhe character",
  uses: [
    "prop:descartes-rho3-faithful",
    "rem:r-matrix-braiding",
    "prop:braid-action-tensor"
  ],
  lean: {
    "ref": "qou:QOU.Archimedean.descartes_rho3_faithful_statement"
  },
});
