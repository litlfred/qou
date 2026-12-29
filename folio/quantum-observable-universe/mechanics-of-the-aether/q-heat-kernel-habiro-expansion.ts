import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-heat-kernel-habiro-expansion",
  title: "The $q$-heat kernel has a unique expansion in the cyclotomic basis $(q;q)_n$",
  lean: {
    ref: "qou:QOU.QBeta.HabiroDigitExpansion.laurent_weight_pow_expansion",
    validation: "leanok",
  },
  proofs: ["prf:q-heat-kernel-habiro-expansion"],
  uses: [
    "prop:q-heat-kernel-spectral-decomposition",
    "prop:q-heat-kernel-peter-weyl",
  ],
  cites: ["habiro2004cyclotomic"],
  tags: ["q-heat-equation", "heat-kernel", "habiro-ring", "cyclotomic", "fibre"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Bean qou-8ex3. Lean `QOU/QBeta/HabiroDigitExpansion.lean` (`eq_digit_sum`, `digits_unique`, `digit_eq_of_dvd_sub`, `completion_expansion_unique`, `habiro_expansion_unique`, `compatible_mul`, `compatible_pow`, `qInv_spec`, `compatible_qInv`, `laurent_weight_pow_expansion`, `one_sub_X_pow_habiro`, `heatKernel_truncation_expansion`), sorry-free, axioms propext, Classical.choice, Quot.sound. It supersedes the order-3, rational-coefficient expansion of `QCalculus/QHeatKernelHabiroExpansion.lean`, whose weight exp(-α(q-1)) is the special case of item 3.",
    },
  ],
});
