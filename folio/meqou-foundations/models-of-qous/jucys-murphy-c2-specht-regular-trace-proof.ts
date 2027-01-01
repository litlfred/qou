import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jucys-murphy-c2-specht-regular-trace",
  title: "Proof of lem:jucys-murphy-c2-specht-regular-trace",
  proves: "lem:jucys-murphy-c2-specht-regular-trace",
  uses: ["lem:jucys-murphy-c2-specht-regular-trace"],
  cites: ["serre1977", "sagan2001"],
  citedSteps: [{ cite: "serre1977" }, { cite: "sagan2001" }],
  tags: ["jucys-murphy", "central-element", "specht-module", "regular-representation", "cell-content"],
});
