import { definition } from "../../schema/builders";

export default definition({
  label: "def:antiparticle-mass-readout",
  defines: ["antiparticle-mass-readout"],
  lean: { ref: "qou:QOU.StandardModel.AntiparticleDual.massDual_eq_mirror_at_inverse", validation: "not_checked" },
  title: "Antiparticle mass readout (mirror picture at $q^{-1}$)",
  tags: ["mass", "antiparticle", "cpt", "mirror"],
  uses: [
    "meqou-geometry-and-mass:def:mass-identity",
    "def:antiparticle",
    "def:positron-knot",
    "meqou-foundations:sec:introduction-named-choices",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card tap 14:54:08Z 2026-12-29 (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMDrDaBBfx86uSHyo8Kgi2W6), verbatim \"Dual, mirror word as its picture\". The readout is no longer a choice: the mirror picture read at q^-1 has the antiparticle's mass, which is the particle's (QOU.StandardModel.AntiparticleDual.massDual_eq, massDual_eq_mirror_at_inverse). At the same q the electron's picture gives q^6 times the mass (AntiparticleCPImageMass.electron_cp_ratio). N32 keeps only the name of the root. Record: docs/audits/2026-12-29-antiparticle-is-the-dual.md." },
    { kind: "status", date: "2026-12-04", body: "Owner card answer (21:54Z 2026-12-04), verbatim \"Yes, antiparticles read at 1/q\" on \"Read antiparticle masses at 1/q so they equal the particle's?\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMBvg83yorMkVPNqzvpefgi8, thread \"Find invariants beyond mass as trace\"). Named choice N32; Lean conjecture class AntiparticleReadout (no instance); L10 mass3_mirror proves m(mirror w)(q) = m(w)(q^-1) for every 3-strand word. def:mass-identity and q0 unchanged. Survey: docs/audits/2026-12-04-invariants-beyond-mass-trace.md §10." },
    { kind: "status", date: "2026-12-07", body: "N32 reinstated as a named choice (owner ruling 2026-12-07): with def:antiparticle restated as the CP image, the readout is not derived. The CP image acts on the mass as q ↦ q⁻¹ (QOU.StandardModel.AntiparticleCPImageMass.massCP_eq_bar) and the dual weights are inert on it. Record: docs/audits/2026-12-07-antiparticle-cp-image.md." },
  ],
});
