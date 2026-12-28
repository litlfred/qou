import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-casimir-classical-limit",
  of: "prop:q-casimir-classical-limit",
  title: "Proof of the classical limit of the q-Casimir eigenvalue",
  uses: ["prop:q-casimir-classical-limit"],
  lean: { ref: "qou:QOU.q_casimir_classical_every_item" },
});
