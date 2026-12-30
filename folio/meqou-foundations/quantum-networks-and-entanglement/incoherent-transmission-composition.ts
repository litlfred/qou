import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:incoherent-transmission-composition",
  lean: { ref: "qou:MathlibExt.Electrical.Transmission.incoherent_transmission_composition", validation: "trivial" },
  title: "Incoherent composition of transmissions",
  uses: ["prop:kron-reduction"],
  proofs: ["prf:incoherent-transmission-composition"],
  tags: ["transmission", "series-conductance", "ordered-ring", "classical-recovery"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean `incoherent_transmission_composition` collects elementary identities and inequalities in an ordered commutative ring (cleared fractions discharged by `ring`, `linarith` and `nlinarith`); the physical premise of incoherence is recorded separately and is not part of it. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward pointer (reading order; the remark links back): \"; that premise is recorded separately in [the incoherence remark](#rem:incoherent-transmission-premise)\"" },
    {
      kind: "status",
      date: "2026-12-13",
      body:
        "Owner tap 2026-12-13 15:40Z on the card \"Add the proved transmission algebra as a paper proposition?\": \"Add a proposition block (draft PR)\". Lean: MathlibExt/Electrical/IncoherentTransmission.lean, sorry-free, axioms propext/Classical.choice/Quot.sound. Algebra only: the incoherence premise is cited physics in rem:incoherent-transmission-premise. Review: docs/audits/2026-12-13-metallic-conductance-draft-review.md; issue litlfred/qou#14134.",
    },
  ],
});
