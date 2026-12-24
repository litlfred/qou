import { identification } from "../../schema/builders";

export default identification({
  label: "ident:ym-categorical-dictionary",
  title: "Categorical quantum-pressure objects versus four-dimensional Wightman Yang--Mills data",
  uses: [
    "rem:ym-quantum-pressure-and-bogomolny",
    "quantum-observable-universe:prop:vacuum-state",
    "quantum-observable-universe:prop:crossing-energy-gap",
  ],
  cites: ["jaffe2006", "leitner2026"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Explicit kind: 'identification' block (per 2026-12-15 ruling) separating the interpretive dictionary aligning QOU's local q(x) > 1 objects with Jaffe--Witten 4D Wightman gauge-theory data from both the proved n >= 2 quantum-pressure theorem and the continuum transfer-operator conjecture.",
    },
  ],
  tags: ["yang-mills", "identification", "wightman-axioms", "quantum-pressure", "rung-3a"],
});
