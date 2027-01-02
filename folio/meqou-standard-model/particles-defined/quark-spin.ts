import { definition } from "../../schema/builders";

export default definition({
  label: "def:quark-spin",
  title: "The spin of a quark",
  tags: ["quark", "spin", "aether", "named-choice"],
  defines: ["quark-spin"],
  uses: ["def:nuclear-isospin", "def:labelled-mass-trace", "meqou-foundations:prop:aether-second-label", "meqou-foundations:sec:introduction-named-choices"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Draft, not approved for a PR. The owner asked 2027-01-02 16:52:42Z: \"why not spin in the q-ILP? if it is in the categorical action least principle it should be represneted.. not a sperate choice a conseuqnce\", and tapped 17:19:36Z \"Yes, draft the pages\" on \"Draft spin in the q-ILP as the second label of the aether?\". Named choice N77. Audit: docs/audits/2027-01-02-spin-from-the-action.md. Bean qou-6ldx." },
    { kind: "caveat", date: "2027-01-02", body: "Lean NucleonCovariantAxial (weak-axial-cabibbo-cayley) inverts isospin and not spin. The relative direction is the same and its value is the same for both; the two should be aligned." },
  ],
});
