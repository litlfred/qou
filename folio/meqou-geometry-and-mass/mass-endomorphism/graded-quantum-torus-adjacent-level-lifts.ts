import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:graded-quantum-torus-adjacent-level-lifts",
  renamedFrom: ["prop:pentagon-uv-commutation"],
  title: "Graded quantum-torus commutation of adjacent jet-level lifts",
  lean: {
    ref: "qou:MathlibExt.GradedQuantumTorus.volume_lifts",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:graded-quantum-torus-adjacent-level-lifts"],
  cites: ["kassel1995", "faddeev1994", "kashaev1997"],
  tags: ["quantum-torus", "quantum-dilogarithm", "jet-grading"],
});
