import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:blockwise-functional-calculus",
  proofs: ["prf:blockwise-functional-calculus"],
  title: "A truncated heat series acts block by block",
  lean: { ref: "qou:QOU.IdempotentFunctionalCalculus.blockwise_functional_calculus" },
  uses: [],
  tags: ["q-heat-equation", "functional-calculus", "idempotents", "wedderburn", "divided-powers"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "The finite, purely algebraic part of conj:q-heat-kernel-spectral-decomposition, proved over any commutative ring (owner card tap 17:52:07Z 2026-12-22, option \"Proofs and their statements\"; bean qou-zljf)." },
  ],
});
