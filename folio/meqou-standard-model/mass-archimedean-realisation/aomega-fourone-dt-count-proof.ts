import { proof } from "../../schema/builders";

export default proof({
  label: "prf:aomega-fourone-dt-count",
  title: "Proof that $A_\\omega(4_1) = 3$ is a BPS/DT count, conditional on the Stokes--DT--BPS bridge",
  uses: ["thm:aomega-fourone-dt-count", "conj:stokes-dt-bps-bridge"],
  cites: ["garoufalidis-gu-marino2023peacock", "dimofte-gaiotto-gukov2013"],
  citedSteps: [{ cite: "garoufalidis-gu-marino2023peacock", locator: "§3.1, eqs. (51), (59a), (60)" }],
});
