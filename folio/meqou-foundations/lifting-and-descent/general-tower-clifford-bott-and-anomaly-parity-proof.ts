import { proof } from "../../schema/builders";

export default proof({
  label: "prf:general-tower-clifford-bott-and-anomaly-parity",
  proves: "thm:general-tower-clifford-bott-and-anomaly-parity",
  uses: ["thm:general-tower-clifford-bott-and-anomaly-parity"],
  tags: ["clifford-algebra", "bott-periodicity", "anomaly-parity", "proof"],
});
