import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:categorical-dirac-operator",
  label: "rem:wavefront-propagation",
  title: "Wavefront propagation and the categorical Dirac equation",
  tags: ["wavefront", "dirac", "propagation", "photon", "instanton"],
  uses: [
    "def:categorical-lagrangian",
    "prop:variational-equations",
    "def:categorical-instanton",
  ],
  cites: ["huygens1673", "huygens1690", "abel1823"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Classical wavefront & tautochrone provenance: Huygens (1673, Horologium Oscillatorium, Parts II-III) establishes evolute/involute geometry and cycloidal isochrony; Huygens (1690, Traité de la Lumière, Ch. I) constructs propagating wavefronts as envelopes of secondary wavelets; Abel (1823, Mag. Naturvidensk. 1, 1-27; Crelle 1 (1826), 153-157) solves the inverse tautochrone arrival-time problem via fractional integral inversion.",
    },
  ],
});
