import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fusion-rule-semisimple",
  title: "Fusion rule with semisimplicity: the two-strand centraliser is R × R",
  proofs: ["prf:fusion-rule-semisimple"],
  lean: {
    ref: "qou:QOU.HeckeTemperleyLieb.TLRectFibre.fusion_of_monoidal_fibre",
    validation: "leanok",
  },
  uses: [
    "def:quantum-observable-universe",
    "def:fundamental-object",
    "conj:fundamental-object-simple",
  ],
  tags: ["fusion", "temperley-lieb", "semisimple", "conditional"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-14",
      body: "Lean: fusion_of_monoidal_fibre (HeckeTemperleyLieb/TLRectFibreFusion.lean) with the algebra part in QOU/MassTheory/BridgeAFusionSemisimple.lean and BridgeAFusionFreeness.lean; sorry-free, axioms propext/Classical.choice/Quot.sound. The Lean takes as hypothesis that the transcribed endomorphisms are comodule maps for the coend Hopf algebra; the step from N68 to that hypothesis is the cited Podleś classification and is not formalised. The statement mentions neither q nor a quantum group (owner ruling 2026-12-14).",
    },
  ],
});
