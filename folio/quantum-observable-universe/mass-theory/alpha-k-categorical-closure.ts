import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated without the measured comparison (owner card 2026-12-11, \"Apply all\"); the comparison with the calibrated energy scale is rem:alpha-k-categorical-closure-measured. The former Lean class asserted the opposite of the text (selection of the geometric form and agreement with a CODATA value) and was retired to fsh-guts. Re-encoded ring-first as the named proposition `AlphaKCategoricalClosure qInt α` (coefficientwise, cleared denominators) with `closures_exclusive`; the prefactors α_k themselves are not yet constructed (bean qou-e6r0).",
    },
  ],
  label: "conj:alpha-k-categorical-closure",
  title:
    "Closed-form resummation of the categorical stratum prefactors $\\alpha_k$ — geometric vs symmetric q-dilogarithm candidates",
  lean: {
    ref: "qou:QOU.BraidKnot.AlphaKClosure.AlphaKCategoricalClosure",
    validation: "not_checked",
  },
  uses: [
    "conj:alpha-k-derivation-procedure",
    "rem:beta-decay-energy-scale",
  ],
  cites: [
    "wenzl1988",
    "jones1985",
    "kassel1995",
  ],
  tags: [
    "tier:E",
    "alpha-k",
    "categorical-closure",
    "geometric-series",
    "q-dilogarithm",
    "li2q",
    "brane-tower",
    "open-conjecture",
    "open-rd-item-6",
  ],
});
