import { definition } from "../../schema/builders";

export default definition({
  label: "def:antiparticle",
  title: "Antiparticle",
  tags: ["antiparticle", "crossing-reversal", "chirality"],
  defines: ["antiparticle"],
  lean: { ref: "qou:QOU.StandardModel.Particles.antiparticle", validation: "not_checked" },
  uses: ["def:positron-knot", "def:categorical-proton", "sec:introduction-named-choices"],
  authorNotes: [
    { kind: "status", date: "2026-12-05", body: "Owner card answer 08:41Z 2026-12-05 (msg via thread 'Close and group the N1–N29 items'), verbatim \"Route A: weights flip\": the antiparticle is the dual-weight map (T3 ↦ −T3, word unchanged); crossing reversal is time reversal. Record: docs/audits/2026-12-05-borromean-vs-positive-quark-crossings.md." },
  ],
});
