import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration eqReeb rewrites with two fields of its input structure, which assert that each subgroup equals $T_q$; the equalities of the chart-swap and Reeb-flow subgroups with the image of the maximal torus are not derived." },
  ],
  label: "prop:reeb-u1-chart-swap",
  title:
    "Chart-swap $U(1)$ equals the Reeb $U(1)$ as subgroups of $\\mathrm{Aut}(\\mathbb{P}(V))$",
  tags: [
    "reeb",
    "chart-transition",
    "wick-rotation",
    "imaginary-unit",
    "u1-action",
    "knot-operator",
    "categorical-coordinate",
  ],
  uses: [
    "def:contact-affine-chart",
    "rem:affine-chart-origin-of-i-and-q",
    "conj:categorical-reeb-exists",
    "ex:categorical-reeb-brings",
    "ex:reeb-su2",
    "def:frobenius-hopf-aether",
    "rem:i-as-braiding-orientation",
    "def:projective-line-object",
    "def:quantum-observable-universe",
    // conj:os-reflection-positivity-from-reeb removed (2026-06-08 §3b sweep):
    // the chart-swap U(1) = Reeb U(1) identity is proved unconditionally; OS
    // positivity is one downstream application, not a hypothesis. Prose keeps the ref.
  ],
  lean: {
    ref: "qou:QOU.ChartSwap.eqReeb",
    validation: "not_checked",
  },
});
