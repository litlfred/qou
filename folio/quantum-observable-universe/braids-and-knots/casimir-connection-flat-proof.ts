import { proof } from "../../schema/builders";

export default proof({
  label: "prf:casimir-connection-flat",
  title: "Proof: The Casimir connection of a semisimple Lie algebra is flat",
  uses: ["thm:casimir-connection-flat"],
  lean: { ref: "qou:CasimirRoots.casimir_connection_flat" },
});
