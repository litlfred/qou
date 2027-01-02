import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cauchy-decomposition",
  title: "Cauchy decomposition of symmetric tensors, and three quarks",
  uses: ["meqou-foundations:prop:weyl-module-dimension"],
  cites: ["fulton-harris1991"],
  lean: { ref: "qou:QOU.SchurWeyl.CauchyPairing.cauchy_decomposition", validation: "leanok" },
  proofs: ["prf:cauchy-decomposition"],
  tags: ["schur-weyl", "symmetric-group", "representation-theory", "baryon", "classical"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Proved in Lean for every n and all modules over a commutative ring in which n! is a unit, in `BraidKnotOctonion/TensorPowerCauchy.lean`: (i) and the freeness in (ii) are `cauchy_decomposition`, with the explicit formula of the isomorphism in `cauchy`; the rank in (ii) is `finrank_mult`; (iii) is `cauchy_three`. The pairing of invariants for a split algebra with an anti-involution is `BraidKnotOctonion/HeckeCauchyPairing.lean`, over `MathlibExt/SplitAlgebraPairing.lean` and `MathlibExt/SplitAlgebraInvolution.lean`. Axioms propext, Classical.choice, Quot.sound only. Issue #18512, bean qou-cauc." },
  ],
});
