import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ariki-koike-murnaghan-nakayama-rule",
  of: "prop:ariki-koike-murnaghan-nakayama-rule",
  title: "Proof: The Murnaghan–Nakayama rule for the Ariki–Koike algebra",
  uses: ["prop:ariki-koike-murnaghan-nakayama-rule"],
  lean: { ref: "qou:ArikiKoike.halverson_ram_theorem_2_15" },
});
