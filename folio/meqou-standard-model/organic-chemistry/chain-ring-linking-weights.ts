import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chain-ring-linking-weights",
  title: "Linking weights of the Hopf chain and the threaded ring",
  lean: {
    ref: "qou:QOU.Organic.ring_opening_exceeds_closure",
    validation: "not_checked",
  },
  proofs: ["prf:chain-ring-linking-weights"],
  uses: ["def:molecular-hopf-chain", "def:threading-link", "def:molecular-hopf-ring"],
  tags: ["ring-closure", "benzene", "linking-number", "organic"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split out of the former conj:chain-ring-comparison and conj:ring-closure-barrier under the one-rule relabelling (owner card tap 2027-01-01 19:56:04Z, \"Apply the sort\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMRBYdvXgKc4DVv3vNXYFeHu). Both conjectures rested on the same weight facts, so one proposition carries them. The arithmetic is in Lean (`benzene_weights`, `threading_efficiency_half` in the block-local file of rem:chain-ring-comparison; `alexander_weight_diff_six`, `weight_diff_monotone`, `ring_opening_exceeds_closure` in that of rem:ring-closure-barrier). The energy readings stay in those two remarks." },
  ],
});
