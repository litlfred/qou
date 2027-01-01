import { definition } from "../../schema/builders";

export default definition({
  label: "def:quark",
  title: "Quark",
  tags: ["quark", "borromean", "strand-weight", "generation"],
  defines: ["quark", "antiquark", "charm-quark", "bottom-quark", "top-quark"],
  lean: { ref: "qou:QOU.StandardModel.Particles.Quark", validation: "not_checked" },
  uses: ["def:nuclear-isospin", "def:up-quark", "def:down-quark", "def:strange-quark", "def:antiparticle"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card tap 14:54:08Z 2026-12-29 (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMDrDaBBfx86uSHyo8Kgi2W6), verbatim \"Dual, mirror word as its picture\". The antiquark is the dual strand; reversed crossings belong to its mirror picture. Record: docs/audits/2026-12-29-antiparticle-is-the-dual.md." },
  ],
});
