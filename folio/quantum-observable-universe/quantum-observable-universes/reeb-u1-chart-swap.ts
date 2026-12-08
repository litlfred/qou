import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-12-08", body: "The statement is conditional on (H1) and (H2), which the Lean takes as the fields `chartSwap_eq_torus` and `reebFlow_eq_torus` of `ChartSwapReebData`. Deriving them for $\\mathrm{SU}_q(2)$ needs the quantum group, its projective quotient and the automorphism group, none of which is formalised; the argument for them is in the remark." },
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
  ],
  lean: {
    ref: "qou:QOU.ChartSwap.eqReeb",
    validation: "not_checked",
  },
});
