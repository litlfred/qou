import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:twisted-deformation-gluing",
  title: "Twisted deformations over an adic parameter ring glue, uniquely up to gauge",
  lean: { ref: "qou:QOU.LiftingDescent.gluing_every_item",
    validation: "not_checked",
  },
  uses: ["def:twisted-associative-deformation"],
  proofs: ["prf:twisted-deformation-gluing"],
  tags: ["yekutieli", "twisted-deformation", "global-gluing", "gauge", "cech-cohomology"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.LiftingDescent.gluing_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21257." },
    { kind: "status", date: "2026-12-25", body: "New block for the Lean modules QOU/LiftingDescent/TwistedDeformation.lean (exists_untwisted, exists_intertwiner), GluedDeformation.lean (OverlapMaps.glued, TwistedGaugeEquiv.exists_localIso, global_gluing) and TwistedEquivalence.lean (symm, trans, restrict); the layer-by-layer argument is QOU.Core.Cech.TwistedGluing (yekutieli2015-twisted-dq Thm 7.2 and Cor 7.5 on a fixed cover, beans qou-dm62, qou-glgn). prop:global-gluing is the smooth case, global_gluing_smooth (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
  ],
});
