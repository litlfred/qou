import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:photon-response-hears-chirality",
  title: "The one-photon response tells $q$ from $q^{-1}$",
  lean: { ref: "qou:QOU.PhotonAudibilityRing.response_hears_bar" },
  uses: ["prop:photon-response-determines-q", "meqou-foundations:def:bar-involution", "meqou-foundations:prop:q-integers-over-vacuum-ring"],
  tags: ["photon", "markov-trace", "two-row-markov-trace", "bar-invariance", "chirality", "vacuum-ring", "ring-first"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-14",
      body: "Added on owner card 2026-12-14 (\"All four, in order\", step 1 of the drum restatement; issue #14296). Lean `QOU.PhotonAudibilityRing.response_hears_bar`, over any commutative ring, no division.",
    },
  ],
});
