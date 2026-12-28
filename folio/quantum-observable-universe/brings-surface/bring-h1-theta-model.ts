import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-h1-theta-model",
  title: "The mod-two cohomology of the Bring map is the theta-characteristic model",
  lean: { ref: "qou:QOU.BringsSurface.BringH1ThetaModel.theta_model_every_item" },
  uses: ["prop:bring-h1-mod-two", "prop:bring-h1-cup-form"],
  cites: ["braden-disney-hogg-2022"],
  tags: ["brings-surface", "theta-characteristics", "symplectic-form", "characteristic-two", "symmetric-group"],
  proofs: ["prf:bring-h1-theta-model"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BringsSurface.BringH1ThetaModel.theta_model_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21249." },
    {
      kind: "status",
      date: "2026-12-26",
      body: "KG backfill, bean `qou-6hun`. Lean, sorry-free, no axiom beyond Lean's standard three: `QOU/BringsSurface/BringH1ThetaModel.lean` (`thetaEquiv`, `thetaEquiv_equivariant`, `cup_eq_omega`, `toModel_tgt`, `omega_toModel`, `jm_jm`). The model $(V_4 \\times V_4, \\omega, \\Phi)$, with its classification of quadratic refinements and their $S_5$-orbits, is `BraidKnotOctonion/BringThetaCharacteristicsSymplectic.lean`. Quoted in [the tree-cotree remark](#rem:bring-tree-cotree).",
    },
  ],
});
