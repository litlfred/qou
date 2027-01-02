import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mtower-nucleon-colour-symbolic-data",
  title: "Computed nucleon colour data: colour-one polynomials, extreme degrees and recurrence-order bounds",
  interprets: "prop:mtower-nucleon-colour-recurrence-and-jtp",
  uses: ["prop:mtower-nucleon-colour-recurrence-and-jtp", "thm:mtower-jacobi-triple-product-rothe"],
  cites: ["garoufalidis-le-2005"],
  computation: {
    engine: "mpmath",
    script: "computations/probes/nucleon_colour_tower_symbolic_recurrence_probe.py",
    witness: "computations/probes/nucleon-colour-tower-symbolic-recurrence.witness.json",
    status: "verified",
  },
  tags: ["mass-tower", "coloured-jones", "q-holonomic", "computation"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Bean qou-faxu: the colour-one polynomials are now proved as Ocneanu traces of the closures in item (3) of prop:mtower-nucleon-colour-recurrence-and-jtp; the first paragraph says so. The higher-colour data and degree laws remain computed." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): recorded output of the probe: `computations/probes/nucleon-colour-tower-symbolic-recurrence.witness.json`" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal-check names: \"(Lean: `symbolic_j1_nucleon_identities_and_link_separation`)\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"the arithmetic of the order bounds is checked in Lean (`garoufalidis_le_and_annihilator_bounds`), but\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"They come from the exact symbolic probe `computations/probes/nucleon_colour_tower_symbolic_recurrence_probe.py` (witness `computations/probes/nucleon-colour-tower-symbolic-recurrence.witness.json`); they are not derived\"" },
    { kind: "status", date: "2026-12-11", body: "Moved here from `prop:mtower-nucleon-colour-recurrence-and-jtp` (its former item 2 and closing paragraph) by the result-completeness drain (owner standing rule 2026-12-11, rule 3). The Lean `clearedJ1Word*` are the polynomials of the probe written as definitions; nothing in Lean derives them from the 3-braid closures, so they are computed data, not a proved result." },
  ],
});
