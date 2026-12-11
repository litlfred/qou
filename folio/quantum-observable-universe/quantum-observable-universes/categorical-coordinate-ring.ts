import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-coordinate-ring",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration categorical_coordinate_ring_universal proves the universal property of $R[i,q^{\\pm1}]$ (a unique $R$-algebra map to any $S$ with a unit and a square root of $-1$); the factorisation of the chart-transition automorphism group as $\\langle q \\rangle \\rtimes \\langle \\iota \\rangle$ is not formalised." },
  ],
  lean: {
    ref: "qou:QOU.QuantumObservableUniverse.categorical_coordinate_ring_universal",
    validation: "not_checked",
  },
  title:
    "The categorical-coordinate ring $R[i, q^{\\pm 1}]$ of " +
    "chart-transition data on $\\mathbb{P}_q(V)$",
  tags: [
    "categorical-coordinate",
    "chart-transition",
    "projective-line",
    "imaginary-unit",
    "substrate-parameter",
    "ring-extension",
    "universal-property",
  ],
  uses: ["rem:affine-chart-origin-of-i-and-q"],
});
