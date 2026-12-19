import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:incoherent-transmission-composition",
  lean: { ref: "qou:MathlibExt.Electrical.Transmission.incoherent_transmission_composition" },
  title: "Incoherent composition of transmissions",
  uses: ["prop:kron-reduction"],
  proofs: ["prf:incoherent-transmission-composition"],
  tags: ["transmission", "series-conductance", "ordered-ring", "classical-recovery"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward pointer (reading order; the remark links back): \"; that premise is recorded separately in [the incoherence remark](#rem:incoherent-transmission-premise)\"" },
    {
      kind: "status",
      date: "2026-12-13",
      body:
        "Owner tap 2026-12-13 15:40Z on the card \"Add the proved transmission algebra as a paper proposition?\": \"Add a proposition block (draft PR)\". Lean: MathlibExt/Electrical/IncoherentTransmission.lean, sorry-free, axioms propext/Classical.choice/Quot.sound. Algebra only: the incoherence premise is cited physics in rem:incoherent-transmission-premise. Review: docs/audits/2026-12-13-metallic-conductance-draft-review.md; issue litlfred/qou#14134.",
    },
  ],
});
