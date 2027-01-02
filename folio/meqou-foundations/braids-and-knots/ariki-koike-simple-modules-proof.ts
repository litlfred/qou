import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ariki-koike-simple-modules",
  of: "prop:ariki-koike-simple-modules",
  title: "Proof: The simple modules of the Ariki–Koike algebra",
  uses: ["prop:ariki-koike-simple-modules", "prop:ariki-koike-algebra-basis"],
  lean: { ref: "qou:ArikiKoike.halverson_ram_theorem_2_4" },
});
