import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tangent-tower-evaluation",
  lean: { ref: "qou:TangentTower.contribution_const", validation: "leanok" },
  title: "Natural evaluations of the constant lift are concentrated at level zero",
  tags: ["brane-tower", "tangent-group", "chern-simons", "hyperbolic-volume"],
  uses: ["meqou-foundations:def:recursive-brane-tower"],
  proofs: ["prf:tangent-tower-evaluation"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Owner card 2026-12-27, \"Replace with the theorem\" (bean qou-s4xp). It replaces `conj:volume-tower-decomposition` and `conj:cs-evaluation-faithfulness`, which never defined the level terms $\\Phi_n$; both are in fsh-guts. The Lean statement is for any functor from $R$-algebras to sets, of which flat connections are the case used here, and any natural transformation to the underlying set." },
  ],
});
