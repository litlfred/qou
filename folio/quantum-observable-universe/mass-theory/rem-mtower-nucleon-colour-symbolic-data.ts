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
    { kind: "status", date: "2026-12-11", body: "First paragraph updated (owner card tap 2026-12-11, \"All 9 (Recommended)\"): the colour-one polynomials are now derived from the braid closures and proved in item (3) of prop:mtower-nucleon-colour-recurrence-and-jtp (Lean `nucleon_colour_recurrence_with_braid_closures`); the sentence that they are not derived from the braid closures is withdrawn. The higher-colour data and the order bounds stay computed." },
    { kind: "status", date: "2026-12-11", body: "Moved here from `prop:mtower-nucleon-colour-recurrence-and-jtp` (its former item 2 and closing paragraph) by the result-completeness drain (owner standing rule 2026-12-11, rule 3). The Lean `clearedJ1Word*` are the polynomials of the probe written as definitions; nothing in Lean derives them from the 3-braid closures, so they are computed data, not a proved result." },
  ],
});
