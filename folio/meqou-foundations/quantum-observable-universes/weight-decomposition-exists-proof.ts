import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weight-decomposition-exists",
  title: "Proof of existence of the weight decomposition",
  uses: ["thm:weight-decomposition-exists"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean theorem `weight_decomposition_exists` proves these four identities for any $\\mathbb{Z}$-graded direct sum of modules over a ring, through `wt0_idem`, `wt_sum`, `wtNe0_idem` and `wt0_wtNe0`." },
  ],
});
