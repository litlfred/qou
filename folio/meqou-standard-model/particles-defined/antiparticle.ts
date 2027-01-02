import { definition } from "../../schema/builders";

export default definition({
  label: "def:antiparticle",
  title: "Antiparticle",
  tags: ["antiparticle", "crossing-reversal", "chirality"],
  defines: ["antiparticle"],
  lean: { ref: "qou:QOU.StandardModel.Particles.antiparticleDual", validation: "not_checked" },
  uses: ["meqou-geometry-and-mass:def:mass-identity", "meqou-foundations:def:quantum-observable-universe", "def:nuclear-isospin", "def:positron-knot", "def:categorical-proton", "meqou-foundations:sec:introduction-named-choices"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/standard_model/ntable_n32_n24_n44_f3_probe.py",
    witness:
      "computations/standard_model/ntable-n32-n24-n44-f3.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card tap 14:54:08Z 2026-12-29 (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMDrDaBBfx86uSHyo8Kgi2W6), verbatim \"Dual, mirror word as its picture\": the antiparticle is the dual process of axiom W0 (word turned by half a turn, dual strands, same crossing signs, same q); the CP image is its mirror picture, read at q^-1. Equal masses are proved (QOU.StandardModel.AntiparticleDual.massDual_eq); the general statement is CategoryTheory.DualTrace.loop_dualMap. Supersedes the 2026-12-07 note below. Record: docs/audits/2026-12-29-antiparticle-is-the-dual.md." },
    { kind: "status", date: "2026-12-05", body: "Owner card answer 08:41Z 2026-12-05 (msg via thread 'Close and group the N1–N29 items'), verbatim \"Route A: weights flip\": the antiparticle is the dual-weight map (T3 ↦ −T3, word unchanged); crossing reversal is time reversal. Record: docs/audits/2026-12-05-borromean-vs-positive-quark-crossings.md." },
    { kind: "status", date: "2026-12-07", body: "Restated as the CP image (owner rulings 2026-12-07, approved on cards): the antiparticle is the mirror word (P) with the dual weights (C); the antineutrino is σ₁⁻¹, framing −1. Equal masses are not derived: m(CP β)(q) = m(β)(q⁻¹) (QOU.StandardModel.AntiparticleCPImageMass.massCP_eq_bar); they come from the readout rule N32. Supersedes the 2026-12-05 Route A note above. Record: docs/audits/2026-12-07-antiparticle-cp-image.md, Q3 option (A)." },
  ],
});
