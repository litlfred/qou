import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-stokes-leading",
  renamedFrom: ["meqou-annexes:prf:figure-eight-stokes-leading"],
  title: "Proof that the $4_1$ Stokes matrices are integral and unimodular, and $\\det W_m(q) = 2$",
  uses: ["prop:figure-eight-stokes-leading"],
  cites: ["garoufalidis-gu-marino2023peacock"],
  tags: ["figure-eight", "stokes-matrix", "q-series", "constant-term"],
});
