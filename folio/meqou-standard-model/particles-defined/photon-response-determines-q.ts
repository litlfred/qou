import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-response-determines-q",
  title: "The one-photon two-row Markov-trace response determines $q$ up to $[4]_q$",
  lean: { ref: "qou:QOU.PhotonResponseDeterminesQ.photon_response_determines_q" },
  uses: ["def:photon", "meqou-foundations:prop:q-integers-over-vacuum-ring"],
  cites: ["kassel2008"],
  tags: ["photon", "markov-trace", "two-row-markov-trace", "spectral-rigidity", "isospectral", "vacuum-ring", "ring-first"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-14",
      body: "Restated ring-first over the vacuum ring (owner card 2026-12-14, \"All four, in order\"; issue #14296): q a root of x² − δx + 1, convention D as zδ = q², conclusion (p − q)[4]_q = 0, the field exception q⁴ = −1 being [4]_q = 0. Lean: the sibling `photon_response_determines_q` over any commutative ring, via `QOU.PhotonAudibilityRing.response_determines_q_qInt4`; no field, no division. The field-level sibling is in fsh-guts at retired-blocks/brings-surface/2026-12-14/.",
    },
    {
      kind: "note",
      date: "2026-12-09",
      body: "Added co-located photon-response-determines-q.lean proving both the one-photon Markov-trace formula photon_markov_trace_eq (from QOU.Mass.PhotonTraceLemmas.photon_eq_straight) and the full response-function inversion photon_response_determines_q (via QOU.PhotonJet.audible_q).",
    },
    {
      kind: "status",
      date: "2026-11-25",
      body: "Promoted on owner ruling 2026-11-25 (\"1y\"). Lean: `QOU.PhotonJet.audible_q` (sorry-free) proves the inversion step. The trace formula itself is computed from the Markov rules in the proof paragraph and checked exactly over $\\mathbb{Q}(q)$ (`computations/probes/photon_jet_spectral/photon_jet_probe.py`); it is not in Lean. Context (the 'can you hear the shape of a QOU' question, and why states are not audible): `docs/audits/2026-11-25-photon-jet-and-hearing-the-shape.md` §3.",
    },
  ],
});
