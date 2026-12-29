import { definition } from "../../schema/builders";

export default definition({
  label: "def:positron-knot",
  defines: ["positron-knot"],
  title: "Positron",
  tags: ["positron", "antiparticle", "hopf-link", "braid-word", "lepton"],
  lean: { ref: "qou:QOU.StandardModel.Particles.positronWord",
    validation: "not_checked",
  },
  uses: ["def:antiparticle", "def:up-quark", "def:antiparticle-mass-readout"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card tap 14:54:08Z 2026-12-29 (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMDrDaBBfx86uSHyo8Kgi2W6), verbatim \"Dual, mirror word as its picture\". The positron is the electron's word on dual strands; positronWord is the word of its mirror picture. Record: docs/audits/2026-12-29-antiparticle-is-the-dual.md." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): Mass at $q^{-1}$: `QOU.StandardModel.AntiparticleCPImageMass.massCP_eq_bar`; ratio $q^6$: `electron_cp_ratio`." },
    { kind: "note", date: "2026-12-14", body: "Lean now points at `QOU.StandardModel.Particles.positronWord` (owner card 2026-12-14, verbatim \"StandardModel.Particles only\"). The former target `QOU.Archimedean.Positron` and this block's sibling `.lean` are in fsh-guts at `retired-lean/particle-knots/2026-12-14/`." },
    { kind: "status", date: "2026-12-07", body: "Owner card 18:18:57Z 2026-12-07 (thread 'Finish the N-table named choices'), verbatim \"Flip to −1\": QOU.Archimedean.Positron now has orientation −1 (every crossing of the electron word reversed). positron_opposite_orientation added; the Route A form is kept as PositronRouteA with positronRouteA_same_orientation (old name a deprecated alias). Lean sibling compiles lean-direct." },
    { kind: "status", date: "2026-12-07", body: "Restated under the CP image (owner rulings 2026-12-07, approved on cards): the positron is the mirror word σ₀⁻¹σ₁⁻¹σ₀⁻¹ with dual weights, closure the negative Hopf link; its mass equals the electron's only through the readout rule N32. Supersedes the 2026-12-05 Route A note. The Lean sibling (positron-knot.lean, QOU.MassTheory.ParticleKnots.Positron) still records the Route A reading and is listed for follow-up. Record: docs/audits/2026-12-07-antiparticle-cp-image.md, Q2 row 34." },
    { kind: "status", date: "2026-12-05", body: "Owner card answer 08:41Z 2026-12-05 (msg via thread 'Close and group the N1–N29 items'), verbatim \"Route A: weights flip\": the antiparticle is the dual-weight map (T3 ↦ −T3, word unchanged); crossing reversal is time reversal. Record: docs/audits/2026-12-05-borromean-vs-positive-quark-crossings.md." },
    {
      kind: "note",
      date: "2026-11-21",
      body: "Follows the owner ruling of 2026-11-21 on the electron (`def:electron-knot`): the positron is the conjugate word $\\sigma_0^{-1}\\sigma_1^{-1}\\sigma_0^{-1}$ (closure: the negative Hopf link). This block previously identified it with the mirror trefoil $T_{2,3}^{\\sigma}$. The interpreting remark `rem:chirality-trefoil-electron-positron` still argues from trefoil chirality and is listed for the owner.",
    },
  ],
});
