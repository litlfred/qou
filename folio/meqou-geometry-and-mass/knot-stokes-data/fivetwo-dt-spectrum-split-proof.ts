import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fivetwo-dt-spectrum-split",
  renamedFrom: ["meqou-annexes:prf:fivetwo-dt-spectrum-split"],
  title: "Proof that no $\\tau$-symmetric scalar recovers the ordered $5_2$ DT pair",
  uses: ["prop:fivetwo-dt-spectrum-split", "rem:fivetwo-bar-odd-arithmetic-home"],
  cites: ["garoufalidis-gu-marino2023peacock"],
  tags: ["five-two", "stokes-matrix", "dt-spectrum", "chirality", "bar-grading"],
  citedSteps: [{ cite: "garoufalidis-gu-marino2023peacock" }],
});
