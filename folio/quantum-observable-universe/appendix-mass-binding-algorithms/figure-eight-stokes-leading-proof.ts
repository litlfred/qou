import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-stokes-leading",
  title: "Proof of the leading $4_1$ Stokes matrices and $\\det W_{-1}(0) = 2$",
  uses: ["prop:figure-eight-stokes-leading"],
  cites: ["garoufalidis-gu-marino2023peacock"],
  tags: ["figure-eight", "stokes-matrix", "q-series", "constant-term"],
});
