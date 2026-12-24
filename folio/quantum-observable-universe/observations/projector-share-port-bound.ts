import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:projector-share-port-bound",
  title: "The projector share is a partition of unity within the port bound",
  lean: { ref: "qou:QOU.Nuclear.ProjectorBondShare.projector_share_port_bound_package" },
  uses: ["conj:bond-share-is-projector-trace"],
  tags: ["nuclear-binding", "edge-share"],
  authorNotes: [
    { kind: "note", date: "2026-12-18", body: "Lean QOU.Nuclear.ProjectorBondShare: projector_shares_sum_one, projector_share_port_bound, projector_share_port_eq_iff, cupcap_share_breaks_port_bound. Bean qou-h1e0." },
  ],
});
