import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-q-connection-unique",
  title: "Uniqueness of the categorical $q$-connection",
  lean: { ref: "qou:QOU.CategoricalQConnection.unique",
    validation: "not_checked",
  },
  uses: [
    "def:aether-parameter",
    "def:categorical-q-connection",
    "prop:categorical-q-connection-exists",
  ],
  proofs: ["prf:categorical-q-connection-unique"],
  tags: ["uniqueness", "q-connection"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"; it is the subject of the [gauge-inheritance conjecture](#conj:categorical-q-connection-gauge-inheritance)\" (forward link; the conjecture links back to the connection.)" },
  ],
});
