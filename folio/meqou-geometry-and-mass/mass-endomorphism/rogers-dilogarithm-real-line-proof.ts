import { proof } from "../../schema/builders";

export default proof({
  label: "prf:rogers-dilogarithm-real-line",
  title: "Proof that the extended Rogers dilogarithm is a real part",
  uses: ["prop:rogers-dilogarithm-real-line"],
  cites: ["lewin1981"],
  citedSteps: [{ cite: "lewin1981" }],
});
