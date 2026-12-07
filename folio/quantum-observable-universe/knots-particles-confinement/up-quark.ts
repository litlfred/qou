import { definition } from "../../schema/builders";

export default definition({
  label: "def:up-quark",
  defines: ["up-quark"],
  title: "Up quark",
  tags: ["quark", "up", "unknot", "borromean", "fermion", "color-tube"],
  lean: { ref: "qou:QOU.Archimedean.UpQuark",
    validation: "not_checked",
  },
  uses: ["conj:borromean-quark", "def:antiparticle"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Provenance relocated from the block prose by the voice-leak drain (qou-d4kh, 2026-12-07); see docs/coordination/owner-rulings.md for each ruling: (owner ruling 2026-12-05)" },
    { kind: "status", date: "2026-12-05", body: "Owner card answer 08:41Z 2026-12-05 (msg via thread 'Close and group the N1–N29 items'), verbatim \"Route A: weights flip\": the antiparticle is the dual-weight map (T3 ↦ −T3, word unchanged); crossing reversal is time reversal. Record: docs/audits/2026-12-05-borromean-vs-positive-quark-crossings.md." },
  ],
});
