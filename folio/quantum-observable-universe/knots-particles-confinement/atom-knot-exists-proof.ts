import { proof } from "../../schema/builders";

export default proof({
  label: "prf:atom-knot-exists",
  title: "Proof of Existence of the atom-knot for any (Z, N)",
  uses: ["prop:atom-knot-exists"],
  lean: { ref: "qou:QOU.BraidKnot.AtomKnotExists.atom_knot_exists_borromean" },
});
