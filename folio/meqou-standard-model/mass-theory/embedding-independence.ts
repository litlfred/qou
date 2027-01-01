import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:embedding-independence",
  title: "The trace of a hadron does not depend on the embeddings of its constituents",
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.ColouredHeckeTrace.embedding_independence",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:def:fundamental-object",
    "def:categorical-transfer-matrix",
    "meqou-geometry-and-mass:prop:markov-trace-hecke-functional",
    "prop:transfer-matrix-level-independence",
  ],
  proofs: ["prf:embedding-independence"],
  tags: ["transfer-matrix", "hadron", "markov-trace", "pawlei", "embedding", "coloured-braid"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Proved in Lean with standard axioms (bean qou-dwya): `MathlibExt/ColouredBraidRetract.lean` for any braided monoidal category and `HeckeTemperleyLieb/ColouredHeckeTrace.lean` for the Hecke algebras over a commutative ring. It settles the claim that prf:transfer-matrix-level-independence dropped, that two PawLei embeddings differ by an element of the Hecke centraliser which leaves the trace unchanged. The conclusion holds when each component of the closed braid keeps one embedding (item 1) and fails otherwise (item 3). The reason given was wrong (item 4): the difference is an endomorphism of the tensor power, not an element that commutes with the Hecke algebra.",
    },
  ],
});
