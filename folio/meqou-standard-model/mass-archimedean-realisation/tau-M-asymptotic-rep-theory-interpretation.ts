import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:tau-M-asymptotic-rep-theory",
  label: "rem:tau-M-asymptotic-rep-theory-interpretation",
  title:
    "Four complementary rep-theory anchors for the rung coefficients and their synthesis",
  tags: [
    "hecke-algebra",
    "kashiwara-crystal",
    "jucys-murphy",
    "macdonald-polynomial",
    "habiro-residue",
    "rep-theory-prediction",
  ],
  uses: [
    "conj:tau-M-asymptotic-rep-theory",
    "prop:habiro-residue-sum-equivalence",
    "conj:q-beta-c-k-recursion-from-habiro-q-difference",
    "meqou-geometry-and-mass:thm:explicit-central-idempotent-cross-checks",
  ],
  cites: ["kashiwara1990", "macdonald1995", "habiro2002"],
  authorNotes: [],
});
