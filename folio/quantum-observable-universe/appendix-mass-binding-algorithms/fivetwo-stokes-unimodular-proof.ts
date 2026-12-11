import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fivetwo-stokes-unimodular",
  title: "Proof that the leading $5_2$ Stokes matrices are unimodular and mutually inverse under transposition",
  uses: ["prop:fivetwo-stokes-unimodular", "prop:fivetwo-dt-spectrum-split"],
  cites: ["garoufalidis-gu-marino2023peacock"],
  tags: ["five-two", "stokes-matrix", "unimodular", "determinant"],
});
