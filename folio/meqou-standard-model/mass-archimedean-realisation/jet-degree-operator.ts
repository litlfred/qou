import { definition } from "../../schema/builders";

export default definition({
  label: "def:jet-degree-operator",
  defines: ["jet-degree-operator", "jet-grading-lifts"],
  title: "The jet-degree operator and the jet-grading lifts of the traced volumes",
  lean: {
    ref: "qou:MathlibExt.GradedQuantumTorus.qScale",
    validation: "leanok",
  },
  uses: ["meqou-foundations:def:recursive-brane-tower", "meqou-foundations:def:descent-involution", "meqou-geometry-and-mass:def:algebraic-quantum-volume"],
  tags: ["jet-tower", "brane-tower", "quantum-torus", "grading"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean qou-g30z. Lean: `lean/MathlibExt/GradedQuantumTorus.lean` (`qScale`, `mulLeft`, `P`, `compress`), for any ℕ-graded algebra over a commutative ring. Owner card 2026-12-27: \"Open it, merge when checks pass\".",
    },
  ],
});
