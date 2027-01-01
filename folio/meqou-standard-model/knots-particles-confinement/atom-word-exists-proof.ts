import { proof } from "../../schema/builders";

export default proof({
  label: "prf:atom-word-exists",
  title: "Proof of existence of a braid realising each branch of the atom word",
  uses: ["prop:atom-word-exists"],
  lean: { ref: "qou:QOU.BraidKnot.AtomWordExists.atom_word_exists_borromean" },
});
