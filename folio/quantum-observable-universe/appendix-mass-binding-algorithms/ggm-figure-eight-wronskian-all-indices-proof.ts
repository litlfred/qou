import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ggm-figure-eight-wronskian-all-indices",
  title:
    "Proof: the $4_1$ Wronskian for every integer index",
  uses: [
    "prop:ggm-figure-eight-wronskian-all-indices",
    "prop:figure-eight-stokes-leading",
  ],
});
