import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-rogers-pentagon-archimedean",
  title: "Proof: Post-τ pentagon = pre-τ pentagon + q-log² Rogers correction",
  uses: ["prop:q-rogers-pentagon-archimedean"],
  citedSteps: [{ cite: "rogers1907" }, { cite: "abel1881-oeuvres" }, { cite: "lewin1981" }],
});
