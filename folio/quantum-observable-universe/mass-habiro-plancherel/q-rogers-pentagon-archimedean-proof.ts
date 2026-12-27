import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-rogers-pentagon-archimedean",
  title: "Proof: Post-τ pentagon = pre-τ pentagon + q-log² Rogers correction",
  uses: ["prop:q-rogers-pentagon-archimedean"],
  citedSteps: [{ cite: "rogers1907" }, { cite: "abel1826" }, { cite: "lewin1981" }],
});
