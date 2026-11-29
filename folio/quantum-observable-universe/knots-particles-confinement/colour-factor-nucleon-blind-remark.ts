import { remark } from "../../schema/builders";

export default remark({
  label: "rem:colour-factor-nucleon-blind",
  title: "What a separating invariant of the nucleons would need",
  interprets: "prop:colour-factor-nucleon-blind",
  uses: [
    "prop:colour-factor-nucleon-blind",
    "def:typed-crossing-operator",
    "def:borromean-baryon",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body:
        "Measurements behind the last two paragraphs: `computations/probes/np_coloured_invariant/` " +
        "(`typed_crossing_np_probe.py`, exact sympy over Q(q), 22/22; " +
        "`borromean_orientation_symmetry_probe.py`, SnapPy). Survey and the exact difference polynomials: " +
        "`docs/audits/2026-11-28-np-coloured-invariant-survey.md` §2–§3.",
      see: "docs/audits/2026-11-28-np-coloured-invariant-survey.md",
    },
  ],
});
