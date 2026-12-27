import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-content-sum-shifted-rows",
  of: "prop:q-content-sum-shifted-rows",
  title: "Proof: The sum of the $q$-contents of a shape is, up to a factor and a constant, a symmetric function of its shifted rows",
  uses: ["prop:q-content-sum-shifted-rows"],
  lean: { ref: "qou:QOU.Nuclear.QContentPowerSum.jmContent_powerSum" },
});
