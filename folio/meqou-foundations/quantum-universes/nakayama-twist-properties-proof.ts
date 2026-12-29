import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nakayama-twist-properties",
  lean: { ref: "qou:QOU.QuantumObservableUniverse.Nakayama.nakayama_twist_properties" },
  title: "Proof: the Nakayama twist preserves the form and intertwines a bar map with its inverse",
  uses: ["lem:nakayama-twist-properties"],
});
