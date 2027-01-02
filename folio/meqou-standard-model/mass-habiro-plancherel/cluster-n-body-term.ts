import { definition } from "../../schema/builders";

export default definition({
  label: "def:cluster-n-body-term",
  defines: ["cluster-n-body-term"],
  title: "The $n$-body term of a nucleus, by cluster (Möbius) expansion",
  uses: ["meqou-foundations:thm:jones-markov-trace"],
  foreshadows: ["meqou-foundations:def:cell-term", "meqou-foundations:thm:cell-expansion-exhaustive", "meqou-foundations:thm:cell-expansion-connected"],
  lean: { ref: "qou:QOU.Core.CellExpansion.cellTerm", validation: "not_checked" },
  tags: ["cluster-expansion", "body-order", "mobius-inversion", "nuclear-core"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Adopted by owner card tap 17:28:14Z 2026-12-15, option \"Cluster (Mobius) definition\" (thread \"Define and report the T3 braid conjectures\", issue #14939). The expansion is of the logarithm of the trace by owner card taps 21:40:53Z and 23:20:26Z 2026-12-26 (thread \"Derive the lightest nuclei energies\")." },
    { kind: "status", date: "2026-12-26", body: "Open: which bonds a nucleus has, which strands and sides carry them, and the energy scale. The Lean reference is the cell term of any observable with values in an abelian group; the trace and its logarithm are not formalised as an instance." },
  ],
});
