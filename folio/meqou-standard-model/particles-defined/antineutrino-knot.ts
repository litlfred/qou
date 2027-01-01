import { definition } from "../../schema/builders";

export default definition({
  label: "def:antineutrino-knot",
  defines: ["antineutrino-knot"],
  title: "Antineutrino as mirror unknot $T_{1,0}^{\\sigma}$",
  tags: [
    "antineutrino",
    "unknot",
    "mirror",
    "antiparticle",
    "lepton",
    "fermion",
    "beta-decay",
  ],
  lean: { ref: "qou:QOU.StandardModel.Particles.antineutrinoWord",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:conj:helicity-conservation"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card tap 14:54:08Z 2026-12-29 (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMDrDaBBfx86uSHyo8Kgi2W6), verbatim \"Dual, mirror word as its picture\". The antineutrino is the dual strand with one full twist (framing +1, W0); antineutrinoWord, framing -1, is its mirror picture. Refines the 2026-12-07 08:41Z framing ruling, whose words stay as the pictures. Record: docs/audits/2026-12-29-antiparticle-is-the-dual.md." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): after \"Călugăreanu–White–Fuller\": \", as in [helicity conservation](#conj:helicity-conservation)\" (link to a later chapter)." },
    { kind: "note", date: "2026-12-14", body: "Lean now points at `QOU.StandardModel.Particles.antineutrinoWord` (owner card 2026-12-14, verbatim \"StandardModel.Particles only\"). The former target `QOU.Archimedean.Antineutrino` and this block's sibling `.lean` are in fsh-guts at `retired-lean/particle-knots/2026-12-14/`." },
    { kind: "note", date: "2026-11-21", body: "Electron ruling (owner, 2026-11-21; owner chose 'rebuild on sigma_0 sigma_1 sigma_0'): the electron in the beta-decay products is the word e^- = sigma_0 sigma_1 sigma_0 (closure: Hopf link), the positron sigma_0^-1 sigma_1^-1 sigma_0^-1. The 3 + 0 + 7 crossing split is now a braid identity, (sigma_0 sigma_1)^5 = e^- (e^- (sigma_0 sigma_1)^2) in B_3, proved in QOU.BraidKnot.WeakVertexElectronFactor. Issue #8822." },
    { kind: "note", date: "2026-12-07", body: "Owner ruling 2026-12-07 (card: 'A: unknot, framing \u00b11 (\u03c3\u2081^\u00b11)'): framing, not orientation alone, distinguishes nu and nu-bar; nu-bar is the closure of sigma_1^-1 in B_2 (Wr = -1, Tw = 0). Replaces the identity-braid-in-B_1 reading of this block." },
  ],
});
