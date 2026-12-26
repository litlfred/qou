import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:figure-eight-kashaev-asymptotic-constant",
  title: "The constant in the asymptotics of the figure-eight Kashaev invariant",
  lean: {
    ref: "qou:QOU.Knot.FigureEightVolume.tendsto_kashaev_constant",
    validation: "not_checked",
  },
  uses: [
    "prop:figure-eight-kashaev-habiro-reading",
    "thm:volume-conjecture-figure-eight-borromean",
  ],
  cites: ["andersen-hansen2006"],
  proofs: ["prf:figure-eight-kashaev-asymptotic-constant"],
  tags: [
    "kashaev",
    "figure-eight",
    "volume-conjecture",
    "asymptotics",
    "saddle-point",
    "clausen",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "New block for a Lean theorem with no block whose support modules are in QOU.Core (bean qou-whlc, epic qou-qm2d); the lean.ref itself is in QOU/Transcendental. Core modules: lean/QOU/Core/KashaevSaddleFloor.lean (|6⌊5N/6⌋ − 5N| ≤ 6, so the saddle index is within 1/N of 5/6), lean/QOU/Core/KashaevWindow.lean (the window W as the largest W ≤ N with W⁸ ≤ N⁵, and N⁵ < (W+1)⁸), lean/QOU/Core/WhiteheadWindowAlgebra.lean (window telescoping and quadratic-form bounds, shared with van der Veen's Whitehead asymptotics); all three are in the import tree of the lean.ref, which has no sorry and no axiom. The main limit is QOU.Knot.FigureEightVolume.tendsto_kashaev_constant (lean/QOU/Transcendental/BraidKnotOctonion/KashaevConstant/TendstoKashaevConstant.lean); the log form is tendsto_log_kashaev_constant (KashaevConstant.lean). Proof steps: tendsto_kashaev_div_model, tendsto_peak_ratio, tendsto_tilt_sq_div_gaussCoeff, tendsto_sqrt_pi_div_gaussCoeff (via tendsto_N_mul_gaussCoeff), eventually_abs_kashaev_sub_model (KashaevFullSum.abs_kashaev_sub_model_le at the chosen split points). The fourth-power form in the statement is an immediate equivalent of the Lean's form, stated so that no fractional power is needed; the Lean states the ratio with N·√N and the limit 3^(−1/4).",
    },
    {
      kind: "note",
      date: "2026-12-26",
      body: "Left out on purpose (triage owner call 4): the 1/N refinement QOU.Knot.FigureEightVolume.abs_kashaev_sub_oneOverN_log, which bounds the relative error of the model with the first correction (11√3/108)·π/N for very large N by an explicit multiple of (log N)^(5/2)/N^(3/2). It remains with conj:kashaev-surreal. The triage notes that conj:kashaev-surreal says in prose that this constant is proved and that prop:one-loop-prefactor-provenance derives 3^(−1/4) heuristically; both could now point here (not edited in this change).",
    },
  ],
});
