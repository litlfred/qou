import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:palatini-trace-reversal",
  title: "The four-dimensional contraction behind the trace reversal",
  lean: { ref: "qou:QOU.Gravity.PalatiniFrameVariation.palatini_trace_reversal_statement", validation: "validated" },
  uses: [],
  tags: ["gravity", "einstein-equation", "named-choice"],
  authorNotes: [
    { kind: "note", date: "2026-12-08", body: "The Lean reference palatini_trace_reversal_statement bundles both items: palatini_contraction and palatini_trace_reversal for item 1; palatini_expand, quadratic_homogeneous and palatini_first_variation for item 2." },
    { kind: "status", date: "2026-12-01", body: "Owner ruling #10757 (algebra only, no physics claim); owner, relayed by the M_tower lead (~18:40Z): \"are we using it impleict? if so register and put in paper\". Lean `QOU/Gravity/PalatiniTraceReversal.lean` (PR #10767, merged): `epsEps_contract_one` (Σ_b ε_{abcd}ε_{fbmn} = δ^{fmn}_{acd}, decide over 4⁶ values), `palatini_contraction`, `palatini_trace_reversal`; lean-direct exit 0, axioms propext/Classical.choice/Quot.sound, no sorry. Item (ii) is now proved (owner via lead: \"Lean the variation\"): QOU/Gravity/PalatiniFrameVariation.lean, palatini_expand (P(e+δθ) = P + D + Q), quadratic_homogeneous, first_variation_slots_equal, palatini_first_variation; the exterior algebra is modelled by the vol-coefficient in the frame basis (wedge4 = the determinant form, wedge4_basis: e^i∧e^j∧e^k∧e^l = ε^{ijkl} vol). lean-direct exit 0, standard axioms only. Normalisation ¼ (any overall constant leaves the −½ unchanged). The choice of that four-form is register entry N27 (Choice.PalatiniAction4D). Parallel route to the −½: F14 #10781 (QOU/Gravity/EinsteinBianchiHalf.lean), Bianchi + metric term + conservation ⇒ c = −½ generically; for R_∫ conditional on a categorical contracted-Bianchi hypothesis the corpus does not supply. #10781 merged (550e397b66c): QOU/Gravity/EinsteinBianchiHalf.lean, brief computations/probes/mtower/briefs/f14j_einstein_bianchi_register.md; its docstring cites this block (#10786). No paper block carries the Bianchi route yet, so the cross-citation lives here rather than in the prose." },
  ],
});
