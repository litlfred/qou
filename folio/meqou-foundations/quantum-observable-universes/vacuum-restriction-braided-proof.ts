import { proof } from "../../schema/builders";

export default proof({
  of: "prop:vacuum-restriction-braided",
  label: "prf:vacuum-restriction-braided",
  lean: {
    ref: "qou:MathlibExt.MugerCentre.vacuum_restriction",
    validation: "leanok",
  },
  uses: ["prop:vacuum-restriction-braided"],
});
