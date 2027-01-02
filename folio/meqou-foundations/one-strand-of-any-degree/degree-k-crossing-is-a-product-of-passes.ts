import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:degree-k-crossing-is-a-product-of-passes",
  title: "A crossing of degree $k$ is a product of $k(k-1)/2$ crossings of degree two",
  lean: { ref: "qou:MathlibExt.TileIntegral.Degree.crossing_eq_passes", validation: "leanok" },
  proofs: ["prf:degree-k-crossing-is-a-product-of-passes"],
  uses: ["thm:crossing-is-a-phase-times-five-tiles", "prop:one-quantum-gives-five-tiles"],
  cites: ["kirillov-reshetikhin1990", "levendorskii-soibelman1990", "gruen2022-symmetric-r-matrix"],
  tags: ["braiding", "r-matrix", "quantum-dilogarithm", "link-diagram"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, standard axioms: `crossing_eq_passes` in `MathlibExt/TileIntegral/Degree.lean`, for every k, from `exponent` (the phases), `raise_entry` (the tiles of one pair) and `two_mul_tri`. The states are counted from 0 there. In the text after the statement: `tiles_telescope`, `arcs`, `arcs_inverse`, `composite`, and `arcs_cancel` in `DegreeDiagram.lean`. Cited, not formalised: that the ordered product of the exchange sums is the R-matrix of U_q(sl_k). The formula of the statement was also compared by exact rational arithmetic with matrices that satisfy the braid relation, for k = 2, 3 and 4. Gruen's formula was read in the arXiv version; the form of the phase as a sum of products was not found there." },
  ],
});
