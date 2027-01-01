import { definition } from "../../schema/builders";

export default definition({
  label: "def:quark",
  title: "Quark",
  tags: ["quark", "borromean", "strand-weight", "generation"],
  defines: ["quark", "antiquark", "charm-quark", "bottom-quark", "top-quark"],
  lean: { ref: "qou:QOU.StandardModel.Particles.Quark", validation: "not_checked" },
  uses: ["def:nuclear-isospin", "def:up-quark", "def:down-quark", "def:strange-quark", "def:antiparticle", "def:labelled-mass-trace", "def:borromean-baryon"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 ~14:00Z (relayed by swarm manager #2), verbatim \"A Approve (Recommended)\" (\"Lands on a green check, with the text shown in the chat. No number moves.\"), bean qou-brv4: a quark is a strand labelled W ⊠ F, so the quark strand of a meson is covered. First sentence before: \"A quark is a strand of the Borromean braid $\\mathcal{B}_3 = (\\sigma_0\\sigma_1^{-1})^3$ carrying three data:\". Generation sentence before: \"No crossing or strand datum of $\\mathcal{B}_3$ carries the generation index; it is recorded on the strand.\" def:categorical-meson is linked but not in uses, because it uses this definition." },
    { kind: "status", date: "2026-12-29", body: "Owner card tap 14:54:08Z 2026-12-29 (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMDrDaBBfx86uSHyo8Kgi2W6), verbatim \"Dual, mirror word as its picture\". The antiquark is the dual strand; reversed crossings belong to its mirror picture. Record: docs/audits/2026-12-29-antiparticle-is-the-dual.md." },
  ],
});
