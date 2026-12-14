import { remark } from "../../schema/builders";

export default remark({
  label: "rem:quantum-gap-collapse-serre-duality",
  title: "The classical limit of the aether algebra is expected to be the canonical ring of Bring's curve, with Gorenstein duality",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.bring_canonical_ring_hilbert_function" },
  uses: ["thm:quantum-gap-collapse"],
  cites: ["edge1978", "hartshorne-1977", "goto-watanabe-1978"],
  tags: ["classical-limit", "serre-duality", "bring-curve", "canonical-ring", "gorenstein", "pending"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): bring_canonical_ring_hilbert_function, bring_canonical_ring_riemann_roch, bring_canonical_ring_h_vector" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean statement pending. | Lean statement pending." },
    { kind: "status", date: "2026-12-07", body: "Added on the owner's ruling (card \"Approve and add a remark\", thread \"Back knots, observation and fluid proofs with Lean\"). Tracks bean qou-3fxj." },
    { kind: "status", date: "2026-12-07", body: "Owner card tap \"Canonical ring, Gorenstein duality\" (2026-12-07T21:48Z, same thread): the classical target is the canonical ring of Bring's curve, the self-duality descends to ω_R ≅ R(1), and the Hopf reading is dropped. The superseded wording is in fsh-guts at retired-author-notes/bring-canonical-ring/. Lean checks the Hilbert function of the (2,3) complete intersection; the descent of ω^•_{A_q} at q = 1 stays pending." },
  ],
});
