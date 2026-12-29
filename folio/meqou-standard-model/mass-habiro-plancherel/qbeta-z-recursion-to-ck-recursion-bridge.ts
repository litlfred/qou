import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:qbeta-z-recursion-to-ck-recursion-bridge",
  title:
    "Bridge: $z$-Taylor recursion vs $c_k$ ladder recursion — structural correspondence",
  uses: [
    "meqou-geometry-and-mass:conj:qbeta-per-block-chi-closed-forms"
  ],
  cites: ["habiro2004cyclotomic", "wenzl1988"],
  tags: [
    "qbeta",
    "z-recursion",
    "ck-recursion",
    "bridge",
    "pre-archimedean",
    "structural",
  ],
  lean: {
    ref: "qou:QOU.BraidKnot.z_recursion_forward_form",
  },
});
