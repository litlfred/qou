import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hadron-exists",
  title: "Proof of existence of hadrons",
  uses: ["prop:hadron-exists", "prop:positive-braid-genus"],
  lean: { ref: "qou:QOU.HadronExists.hadron_exists_stable" },
});
