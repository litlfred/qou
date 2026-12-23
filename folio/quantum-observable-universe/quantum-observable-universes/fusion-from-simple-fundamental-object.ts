import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:fusion-from-simple-fundamental-object",
  title: "The endomorphisms of two fundamental strands have the full quantum symmetry",
  proofs: ["prf:fusion-from-simple-fundamental-object"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.fusion_from_simple_fundamental_object",
    validation: "not_checked",
  },
  uses: [
    "prop:fusion-rule-semisimple",
    "def:quantum-observable-universe",
  ],
  tags: ["fusion", "braiding", "temperley-lieb"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "Split from prop:fusion-rule-semisimple so the proposition claims no more than its Lean (owner card 2026-12-14, 'Split: proved prop + tracked conjecture'; owner 'fix 14406'). Bean qou-6amf: the algebraic lemma (owner card 'Algebraic lemma we need'). Podleś proves the compact case only. Progress: docs/audits/2026-12-14-algebraic-podles.md.",
    },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"of the [quantum gauge group](#def:quantum-gauge-group)\" replaced by \"of the transcription functor\" (forward link; def:quantum-gauge-group defines it as this coend.)" },
    {
      kind: "status",
      date: "2026-12-23",
      body: "Proved, from naturality of the braiding; simplicity of V₀ is not needed. Lean: MathlibExt/QuantumSL2/NaturalEnd.lean (matrices that slide past a third strand), BraidedFibre.lean (monoidal functor), FusionRule.lean (algebra R × R). The matrix of c_q is braiding_apply, and E is cupCap q⁻¹. The algebraic lemma for quotients without a braiding is thm:quantum-quotient-fusion.",
    },
  ],
});
