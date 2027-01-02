import { definition } from "../../schema/builders";

export default definition({
  label: "def:down-quark",
  defines: ["down-quark"],
  title: "Down quark",
  tags: ["quark", "down", "unknot", "borromean", "fermion", "color-tube"],
  lean: { ref: "qou:QOU.StandardModel.Particles.downQuark",
    validation: "not_checked",
  },
  uses: ["def:nuclear-isospin", "def:up-quark", "meqou-foundations:def:writhe-character", "def:beta-decay-skein"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Lean now points at `QOU.StandardModel.Particles.downQuark` (owner card 2026-12-14, verbatim \"StandardModel.Particles only\"). The former target `QOU.Archimedean.DownQuark` and this block's sibling `.lean` are in fsh-guts at `retired-lean/particle-knots/2026-12-14/`." },
    { kind: "note", date: "2026-12-07", body: "Provenance relocated from the block prose by the voice-leak drain (qou-d4kh, 2026-12-07); see docs/coordination/owner-rulings.md for each ruling: (owner ruling 2026-12-05)" },
    { kind: "status", date: "2026-12-05", body: "Owner card answer 08:41Z 2026-12-05 (msg via thread 'Close and group the N1–N29 items'), verbatim \"Route A: weights flip\": the antiparticle is the dual-weight map (T3 ↦ −T3, word unchanged); crossing reversal is time reversal. Record: docs/audits/2026-12-05-borromean-vs-positive-quark-crossings.md." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The reversal is an exact mirror, and `QOU.Archimedean.quark_crossing_asymmetry` formalizes it: the two orientations differ by a sign." },
    { kind: "refined-framing", date: "2026-12-03", body: "Owner ruling (issue #11023, option A, two markers): up and down share a positive crossing and differ in the strand weight T3. Crossing reversal is the antiparticle map. The Lean theorem `quark_crossing_asymmetry` is replaced by `quark_same_orientation` and `quark_isospin_asymmetry`." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): See `QOU.Braiding.mirror_odd_neutral_neutron_forces_zero`." },
  ],
});
