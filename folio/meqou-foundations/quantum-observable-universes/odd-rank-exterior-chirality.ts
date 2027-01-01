import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:odd-rank-exterior-chirality",
  renamedFrom: ["prop:odd-strands-force-chirality"],
  title: "Chiral even-exterior space forces an odd strand count",
  lean: {
    ref: "qou:QOU.StandardModel.OddStrands.odd_strands_force_chirality",
  },
  uses: [],
  tags: ["exterior-algebra", "chirality", "strand-bundle", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref names one theorem that states every item of the block: QOU.StandardModel.OddStrands.odd_strands_force_chirality. Axioms propext, Classical.choice, Quot.sound at most. Issue #21094." },
    { kind: "note", date: "2026-12-07", body: "evenPart_odd_moment_zero needs [NoZeroSMulDivisors N K], so 'over any commutative ring' covers items 1-3 and the f-symmetry (evenPart_vectorlike_of_even) only, and odd-moment vanishing is stated with its no-additive-torsion hypothesis." },
  ],
});
