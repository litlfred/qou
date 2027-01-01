import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-property-forces-strand-weight",
  title: "The Markov condition on the last strand fixes the ratio of the two strand weights to $q^2$",
  lean: { ref: "qou:QOU.Nuclear.NucleonSplitFullTower.markov_forces_K" },
  proofs: ["prf:markov-property-forces-strand-weight"],
  uses: ["def:down-quark", "meqou-foundations:thm:markov-trace-ring-level"],
  tags: ["markov-trace", "strand-weight", "nucleon"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, neutron-proton cluster). Lean, sorry-free: `NucleonSplitFullTower.markov_forces_K`, `markov_forces_z_cleared`, `markov_K_exists` (a), `left_markov_forces_K`, `no_two_sided_markov` (b), `strandWeight_flip` (c). `markov_K_exists` also assumes that q - 1 is a unit; the proof here does not need this. The module comments still name the first line u; the paper puts d there (owner ruling of 2026-12-05)." },
  ],
});
