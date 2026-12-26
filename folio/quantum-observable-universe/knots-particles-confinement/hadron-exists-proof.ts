import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hadron-exists",
  title: "Proof that a crossing-stable hadron exists",
  uses: ["prop:hadron-exists", "prop:positive-braid-genus", "def:hadron"],
  lean: { ref: "qou:QOU.HadronExists.hadron_exists_stable" },
});
