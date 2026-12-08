import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", body: "The proved statement assumes a finite isotypic decomposition by orthogonal idempotents (`q_resolvent_exists`). The Laplace-transform construction and infinite decompositions are in the Remark and are not formalised." },
  ],
  label: "prop:q-resolvent-exists",
  title: "Existence of the $q$-resolvent",
  lean: { ref: "qou:QOU.QResolventExists.q_resolvent_exists",
    validation: "not_checked",
  },
  uses: [
    "def:q-resolvent",
    "prop:categorical-laplace-exists",
  ],
  proofs: ["prf:q-resolvent-exists"],
  tags: ["existence", "resolvent"],
});
