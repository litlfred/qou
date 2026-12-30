import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:torus-link-t2n-genus",
  title: "The torus links $T(2,n)$: components, Conway polynomial and Seifert genus",
  uses: ["meqou-foundations:def:braid-closure", "meqou-foundations:prop:positive-braid-genus"],
  proofs: ["prf:torus-link-t2n-genus"],
  lean: { ref: "qou:QOU.MathlibExt.PL.GeomBraid.two_strand_torus_every_item", validation: "leanok" },
  tags: ["torus-link", "genus-3", "conway-polynomial", "seifert-surface", "braid-closure"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.MathlibExt.PL.GeomBraid.two_strand_torus_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21262." },
    { kind: "status", date: "2026-12-23", body: "Lean (bean qou-t0no): `QOU.MathlibExt.PL.GeomBraid.two_strand_torus` (`QOU/BraidsAndKnots/GenBraid/GenusFormula.lean`) proves the statement for every $n \\ge 1$, for polygonal links in $\\mathbb{R}^3$ up to Δ-equivalence: the components, the Conway polynomial (`hasConway_two_strand`; it is the only one) and the genus. The recursion with its degree is `QOU.Observations.TorusLinkT2nConway.conway` and `conway_monic_natDegree`, and $\\nabla_8$ is `conway_eight`. Axioms: propext, Classical.choice, Quot.sound." },
  ],
});
