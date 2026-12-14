import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-resolvent-unique",
  title: "Uniqueness of the $q$-resolvent",
  lean: { ref: "qou:QOU.QResolventUnique.q_resolvent_existsUnique",
    validation: "not_checked",
  },
  uses: ["prop:q-resolvent-exists"],
  proofs: ["prf:q-resolvent-unique"],
  tags: ["uniqueness", "resolvent"],
});
