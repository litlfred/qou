import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kirillov-ostrik-ade-bring",
  title: "Proof of the Kirillov–Ostrik statements at the icosahedral level",
  uses: ["prop:kirillov-ostrik-ade-bring"],
  citedSteps: [{ cite: "mckay1980graphs" }],
});
