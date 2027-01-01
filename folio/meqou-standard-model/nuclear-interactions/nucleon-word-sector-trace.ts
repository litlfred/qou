import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nucleon-word-sector-trace",
  title: "The trace of the nucleon word on each nucleon sector is $3 - (q - q^{-1})^4\\,[3]_q$",
  lean: { ref: "qou:QOU.Nuclear.NucleonSectorCount.three_sub_trace" },
  proofs: ["prf:nucleon-word-sector-trace"],
  uses: ["def:sector-labelled-mass", "prop:hecke-weight-trace-charge-symmetric"],
  tags: ["nucleon", "borromean-word", "weight-space", "trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, neutron-proton cluster). Lean, sorry-free, multiplied by $q^6$: `NucleonSectorCount.three_sub_trace`, `trace_le_three` (`QOU/Nuclear/NucleonSectorCountRigidity.lean`), with the trace itself from `NucleonWeightSpaceTwoTerm.trace_borromeanV3A` and `trace_borromeanV3B`; positivity `NPSplittingSign.trace_pos_of_polyP`." },
  ],
});
