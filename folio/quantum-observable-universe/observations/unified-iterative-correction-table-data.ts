import { table } from "../../schema/builders";
export default table({
  label: "tbl:unified-iterative-correction-table-data",
  title: "Archived comparison of dedicated knot-factor and iterative Wedderburn accumulator binding routes",
  uses: ["rem:unified-iterative-correction"],
  tags: ["extracted-table"],
  authorNotes: [
    { kind: "status", date: "2026-09-19", body: "**No producer for these seven rows.** A six-path corpus-grep sweep finds nothing in this repository that emits them, and no `computation` field is wired: choosing settings that reproduce the published numbers would be fitting. **The table was assembled by hand.** Three of seven `B_AME` cells do not round to the vendored AME2020 table (`computations/data/ame2020.json`): C-14 reads 105.7 against 105.2845, Ne-20 reads 160.7 against 160.6448, H-2 reads 2.224 against 2.2246. The identity `B_unif = B_dedi + Sum_lambda B_lambda` closes exactly at Ca-40, within display rounding at Ne-20 and Si-28, and fails at the other four rows, by 163 MeV at Pb-208. **None of the three `unified`-named binding objects is this table's `B_unif`:** `hecke_core_legacy.unified_iterative_correction`; `computations/probes/strong_unified_binding_probe.py`, whose `B_unified` is anchor-inverted from AME (2.2246 at A=2 against this table's -16.45, four atoms not seven); and `fsh-guts/deprecated/computations/unified_binding.py`, a magic / nucleon-shorthand dispatch in the gitignored fsh-guts store. The two model columns name routes excluded as consolidated binding routes (`docs/audits/2026-09-05-binding-route-consolidation-no-knot-selection.md`). The block's `.qa.json` sidecar (criterion `trap-superlative`) reaches the same conclusion by a different route." },
  ],
});
