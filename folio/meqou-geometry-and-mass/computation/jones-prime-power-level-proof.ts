import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jones-prime-power-level",
  title: "Proof that the Jones polynomial is not zero at odd prime power levels",
  of: "prop:jones-prime-power-level",
  uses: ["prop:jones-prime-power-level"],
  cites: ["jones1985", "mroczkowski2021"],
  lean: { ref: "qou:QOU.LinkCarrier.jones_prime_power_level" },
});
