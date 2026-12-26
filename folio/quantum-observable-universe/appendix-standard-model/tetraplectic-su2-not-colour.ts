import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tetraplectic-su2-not-colour",
  title: "Three obstructions to reading the tetraplectic SU(2) as colour: a real triplet is self-conjugate, the block SU(2) is not normal, and S5 has trivial centre",
  lean: { ref: "qou:QOU.StandardModel.ColourObstruction.real_rep_selfConjugate" },
  uses: ["conj:sm-colour-stabilizer-action"],
  tags: ["colour", "tetraplectic", "obstruction", "bring"],
  proofs: ["prf:tetraplectic-su2-not-colour"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D part 3). Covers ColourObstruction (bean qou-ko4g). The centre of the binary icosahedral group is not computed in Lean (it is not in Mathlib); part 3 takes a nontrivial central element as a hypothesis. The arithmetic 8 + 6 = 14 and the abstract exact-sequence lemma in the module are not stated here. Sorry-free, no measured value." },
  ],
});
