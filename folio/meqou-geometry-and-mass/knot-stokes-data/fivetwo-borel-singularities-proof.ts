import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fivetwo-borel-singularities",
  renamedFrom: ["meqou-annexes:prf:fivetwo-borel-singularities"],
  title: "Proof that the Borel transforms of the $5_2$ state integrals are sums of translates of four functions",
  uses: [
    "thm:fivetwo-borel-singularities",
    "thm:fivetwo-stokes-connection",
    "prop:fivetwo-stokes-unimodular",
    "thm:figure-eight-borel-all-singularities",
  ],
  tags: ["five-two", "state-integral", "resurgence", "stokes-constant", "laplace-integral", "saddle-point", "q-series"],
});
