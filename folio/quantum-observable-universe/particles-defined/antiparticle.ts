import { definition } from "../../schema/builders";

export default definition({
  label: "def:antiparticle",
  title: "Antiparticle",
  tags: ["antiparticle", "crossing-reversal", "chirality"],
  defines: ["antiparticle"],
  lean: { ref: "qou:QOU.StandardModel.Particles.antiparticleCP", validation: "not_checked" },
  uses: ["def:positron-knot", "def:categorical-proton", "sec:introduction-named-choices"],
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
    { kind: "status", date: "2026-12-05", body: "Owner card answer 08:41Z 2026-12-05 (msg via thread 'Close and group the N1–N29 items'), verbatim \"Route A: weights flip\": the antiparticle is the dual-weight map (T3 ↦ −T3, word unchanged); crossing reversal is time reversal. Record: docs/audits/2026-12-05-borromean-vs-positive-quark-crossings.md." },
    { kind: "status", date: "2026-12-07", body: "Restated as the CP image (owner rulings 2026-12-07, approved on cards): the antiparticle is the mirror word (P) with the dual weights (C); the antineutrino is σ₁⁻¹, framing −1. Equal masses are not derived: m(CP β)(q) = m(β)(q⁻¹) (QOU.StandardModel.AntiparticleCPImageMass.massCP_eq_bar); they come from the readout rule N32. Supersedes the 2026-12-05 Route A note above. Record: docs/audits/2026-12-07-antiparticle-cp-image.md, Q3 option (A)." },
  ],
});
