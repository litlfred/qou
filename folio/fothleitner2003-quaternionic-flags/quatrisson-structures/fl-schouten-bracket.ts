import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fl-schouten-bracket",
  title: "Proposition 3.2 (The Schouten bracket)",
  proofs: ["prf:fl-schouten-bracket"],
  lean: { ref: "fothleitner2003:FothLeitner2003.Multivector.schouten_bracket", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Proved in full, so provedIn (vaisman1994) is removed. lean.ref points at Multivector.schouten_bracket (lean/FothLeitner2003/SchoutenRinehart.lean), for an arbitrary Lie-Rinehart algebra (A, L) over a commutative ring K, with no basis and no finiteness of L; the existence of twisted derivations of the exterior algebra is tder_exists (GradedDerivation.lean). derivationLieRinehart is the instance L = Der_K(A), and schoutenLR_eq_schouten identifies the bracket with SchoutenLie.schouten on the exterior algebra of a Lie algebra with a finite basis, which is the bracket the Bruhat quatrisson files use. The uniqueness clause without [x, f] = x(f) needs that A acts faithfully on L. Said in the text and not formalised: that vector fields and smooth functions of a manifold form a Lie-Rinehart algebra, that the exterior power of the module of vector fields over the smooth functions is the module of multivector fields (sections of the exterior power of the tangent bundle), and that the action is faithful in positive dimension. Axioms: propext, Classical.choice, Quot.sound." },
  ],
  uses: [],
  cites: ["fothleitner2003", "vaisman1994"],
});
