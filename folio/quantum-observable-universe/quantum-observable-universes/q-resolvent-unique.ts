import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-resolvent-unique",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration QResolvent.unique proves that two resolvents for the same $q$-Laplacian agree when the $q$-Laplacian is surjective; uniqueness without the surjectivity hypothesis is not formalised." },
  ],
  title: "Uniqueness of the $q$-resolvent",
  lean: { ref: "qou:QOU.QResolvent.unique",
    validation: "not_checked",
  },
  uses: ["prop:q-resolvent-exists"],
  proofs: ["prf:q-resolvent-unique"],
  tags: ["uniqueness", "resolvent"],
});
