import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:no-volume-mass-element",
  title: "No Hecke element completes the mass to a vacuum volume scale",
  tags: ["mass", "hecke-algebra", "markov-trace", "hyperbolic-volume"],
  uses: [
    "def:hecke-mass-element",
    "meqou-geometry-and-mass:def:mass-identity",
    "def:vacuum-volume-scale",
    "prop:vacuum-volume-scale-not-mass",
    "meqou-geometry-and-mass:prop:braid-trace-never-zero",
  ],
  lean: { ref: "qou:QOU.Torsion.NoVolumeMassElement.no_volume_mass_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Torsion.NoVolumeMassElement.no_volume_mass_every_item (BraidKnotOctonion/NoVolumeMassEveryItem.lean); before, it named mass_add_trace_ne only. The Lean mass carries one more unit factor [2] per component than the mass of the text; neither part depends on it. Axioms propext, Classical.choice, Quot.sound at most. Issue #21324." },
    {
      kind: "note",
      date: "2026-12-27",
      body: "(Superseded 2026-12-28.) Refutes the former conj:mass-endomorphism (owner card 2026-12-27, \"Replace it, merge when checks pass\"). BraidKnotOctonion/NoVolumeMassElement.lean: mass_add_trace_ne (part 1), trace_eq_neg_mass and trace_ne_zero_of_volume_zero (part 2). The Lean mass carries one more unit factor [2] per component than the mass of the text; part 1 does not depend on it. Literature: the argument is elementary (evaluation at q = 1) and needed no source.",
    },
  ],
});
