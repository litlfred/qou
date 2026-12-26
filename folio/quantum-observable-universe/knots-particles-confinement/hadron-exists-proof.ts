import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hadron-exists",
  title: "Proof that a hadron-form composite with negative crossing energy exists",
  uses: ["prop:hadron-exists", "prop:positive-braid-genus"],
  lean: { ref: "qou:QOU.HadronExists.hadron_exists_stable" },
});
