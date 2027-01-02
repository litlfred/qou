import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fivetwo-stokes-connection",
  renamedFrom: ["meqou-annexes:prf:fivetwo-stokes-connection"],
  title: "Proof that $S^{+}$ connects the state integrals of $5_2$ and of its mirror image",
  uses: ["thm:fivetwo-stokes-connection", "prop:fivetwo-stokes-unimodular"],
  cites: ["garoufalidis-gu-marino2023peacock"],
  tags: ["five-two", "state-integral", "stokes-matrix", "residue", "eisenstein-series", "q-series"],
});
