import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hbar-slope-limit",
  title: "The slope in $\\hbar$ of Kashaev's sequence tends to the volume, and is not exact",
  lean: { ref: "qou:QOU.Observations.HbarSlope.hbar_slope_statement", validation: "leanok" },
  proofs: ["prf:hbar-slope-limit"],
  cites: ["kashaev1997"],
  tags: ["mass-theory", "kashaev"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 09:58:00Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMJp6JHeuBVshZ4dqPV1qFFy), option \"Yes, all nine pages\". New proposition, split off from conj:hbar-derivative-reading. The exact law in the former conjecture is refuted and the limit law is proved. Bean qou-ifhs." },
  ],
});
