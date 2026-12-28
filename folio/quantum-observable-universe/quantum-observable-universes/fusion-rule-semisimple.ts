import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fusion-rule-semisimple",
  title: "Fusion rule with semisimplicity: the two-strand centraliser is R × R",
  proofs: ["prf:fusion-rule-semisimple"],
  lean: {
    ref: "qou:QOU.HeckeTemperleyLieb.TLRectFibre.fusion_every_item",
    validation: "leanok",
  },
  uses: [
    "def:quantum-observable-universe",
    "def:fundamental-object",
    "def:quantum-gauge-group",
  ],
  tags: ["fusion", "temperley-lieb", "semisimple", "conditional"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.HeckeTemperleyLieb.TLRectFibre.fusion_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21255." },
    {
      kind: "status",
      date: "2026-12-23",
      body: "Now over every commutative ring, where it was over an integral domain (owner 2026-12-23: 'If a proof is over a field, reprove COMMRING r'). The faithfulness of the Temperley–Lieb action on tensor powers (RTL.Inj.rho_linearIndependent, TLRectFibre.rhoM_injective, rhoF_faithful) needs only q to be a unit; the converse (BridgeAFusionSemisimple.isUnit_of_fusion) needs no hypothesis on the ring; 'the cup-cap is not a scalar' is replaced by 'no nonzero idempotent multiple of it is a scalar' (cupCap_not_scalar), which the monoidal fibre gives. The hypotheses that δ² − 1 and δ³ − 2δ are units are gone: they were used only for fullness, which prop:temperley-lieb-comodule-maps now gives for every unit q.",
    },
    {
      kind: "note",
      date: "2026-12-14",
      body: "Lean: fusion_of_monoidal_fibre (HeckeTemperleyLieb/TLRectFibreFusion.lean) with the algebra part in QOU/MassTheory/BridgeAFusionSemisimple.lean and BridgeAFusionFreeness.lean; sorry-free, axioms propext/Classical.choice/Quot.sound. The statement assumes, as the Lean does, that the transcribed endomorphisms are comodule maps for the coend Hopf algebra (owner card 2026-12-14, 'Split: proved prop + tracked conjecture'; owner 'fix 14406'). The step from N68 to that hypothesis is conj:fusion-from-simple-fundamental-object, bean qou-6amf.",
    },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"of the [quantum gauge group](#def:quantum-gauge-group)\" replaced by \"of the transcription $\\tau$\" (forward link; def:quantum-gauge-group defines it as this coend.)" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"Whether simplicity of $V_0$ ([named choice N68](#conj:fundamental-object-simple)) supplies the hypothesis on the coaction is the [fusion conjecture](#conj:fusion-from-simple-fundamental-object).\" (forward link; the fusion conjecture already links back to this proposition.)" },
  ],
});
