import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "note", body: "Pure [CommRing R] algebraic exceptional divisor invariants proved in `QOU.Foundations.AlgebraicExceptionalDivisor` (Veronese/Killing null conic, Segre quadric cone, diagonal R^x-invariance and Podles relations of O_q(P^1_R)). Sibling `exceptional-divisor.lean` retains the Archimedean R/C spherical-coordinate specialization S^2 = P^1(C)." },
  ],
  label: "def:exceptional-divisor",
  defines: ["exceptional-divisor"],
  lean: {
    ref: "qou:QOU.Foundations.AlgebraicExceptionalDivisor.algebraic_exceptional_divisor_invariants",
    validation: "leanok",
  },
  title: "Exceptional divisor $\\mathcal{S}_V \\cong \\mathbb{P}^1_R$",
  tags: ["exceptional-divisor", "blow-up", "quantum-projective-line", "killing-conic"],
  uses: [],
});
