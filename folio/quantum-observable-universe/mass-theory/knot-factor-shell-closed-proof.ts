import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-factor-shell-closed",
  title: "Proof that the knot factor is the trivial-block weight under the shell-closure equilibrium hypothesis",
  uses: ["cor:knot-factor-shell-closed", "prop:knot-factor-spectral-form"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Rewritten against the restated corollary (owner-approved statement fix). The former open gap (the projection claim failed on the sign block) is closed by the restatement: the statement now assumes hypothesis (E) on the weighted non-trivial blocks, and the trivial block's contribution is computed from the one-dimensional trivial representation. The closing paragraph records why (E) needs w_(1^n) = 0. The appeal to the Wigner pairing is gone; it computed no block." },
  ],
});
