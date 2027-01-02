import { remark } from "../../schema/builders";

export default remark({
  label: "rem:waist-pairing-bridge",
  title: "Pairing across the waist and the block-wise positivity cone",
  lean: { ref: "qou:QOU.Brings.TraceRelaxation.paired_sum_nonneg", validation: "not_checked" },
  tags: ["ilp", "positivity", "hecke", "waist", "relaxation"],
  uses: ["meqou-geometry-and-mass:prop:operator-selection-lp", "meqou-foundations:prop:hecke-wedderburn-trace-normalisation"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-29",
      body:
        "Bean `qou-g2ph`; owner cards 2026-11-29 (\"Bridge subsection before ILP\", \"Beside it, say they differ\"). " +
        "Lean: `QOU/BringsSurface/HermitianSquarePositivity.lean`, `SeminormalHermitian.lean`, `TraceRelaxation.lean`, " +
        "`GramConeMismatch.lean`, `BlockConeIdempotents.lean`, `PatchLocality.lean`, `PachnerInvariantCounts.lean`, `GluedKnotModels.lean`. " +
        "Probe `computations/probes/icosahedral_volume/gram_vs_block_cone.py` (selection under both cones at q0); " +
        "`seminormal_symmetrizer.py` (symmetrizer for all shapes n <= 7). The global symmetrizer is proved in `GlobalSymmetrizer.lean` (`gsym_symmetrizes`, `gsym_pos`, `seminormal_word_pos'`). " +
        "Constraint comparison: `atoms_block_cone.py` (nucleons and Z = 1..20 under the three cones; stability counts 8, 16, 10 of 20). " +
        "Owner criterion 2026-11-29: switch only if the low hadrons stay stable or the calculations improve; otherwise investigate why. The nucleons fail (ii), so (i) stays.",
    },
  ],
});
