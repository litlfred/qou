import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:palatini-trace-reversal",
  title: "The four-dimensional contraction behind the trace reversal",
  lean: { ref: "qou:QOU.Gravity.PalatiniTraceReversal.palatini_contraction", validation: "validated" },
  uses: [],
  tags: ["gravity", "einstein-equation", "named-choice"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Owner ruling #10757 (algebra only, no physics claim); owner, relayed by the M_tower lead (~18:40Z): \"are we using it impleict? if so register and put in paper\". Lean `QOU/Gravity/PalatiniTraceReversal.lean` (PR #10767, merged): `epsEps_contract_one` (Σ_b ε_{abcd}ε_{fbmn} = δ^{fmn}_{acd}, decide over 4⁶ values), `palatini_contraction`, `palatini_trace_reversal`; lean-direct exit 0, axioms propext/Classical.choice/Quot.sound, no sorry. Item (ii) is an implication: the frame variation of the Palatini four-form is a hypothesis of it, not formalised. The choice of that four-form is register entry N27 (Choice.PalatiniAction4D). Parallel route to the −½: F14 #10781 (QOU/Gravity/EinsteinBianchiHalf.lean), Bianchi + metric term + conservation ⇒ c = −½ generically; for R_∫ conditional on a categorical contracted-Bianchi hypothesis the corpus does not supply. #10781 merged (550e397b66c): QOU/Gravity/EinsteinBianchiHalf.lean, brief computations/probes/mtower/briefs/f14j_einstein_bianchi_register.md; its docstring cites this block (#10786). No paper block carries the Bianchi route yet, so the cross-citation lives here rather than in the prose." },
  ],
});
