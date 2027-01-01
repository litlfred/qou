import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-linking-operation",
  title:
    "Categorical linking operation $\\mathrm{Lk}_R$: ribbon-category dual of topological linking number",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.linking_operation_properties",
  },
  proofs: ["prf:categorical-linking-operation"],
  uses: ["meqou-foundations:prop:hecke-standard-basis", "meqou-geometry-and-mass:prop:markov-trace-hecke-functional"],
  tags: [
    "ribbon-category",
    "linking-number",
    "categorical-physics",
    "braided-monoidal",
    "trace-cut",
    "knot-vs-link",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-uuqg. Was `conj:categorical-linking-operation`; now a proposition. The two open points are settled in Lean: property 3 after the trace holds exactly for a scalar braiding (`postTraceMultiplicative_iff`), and property 4 forces the algebra to be cyclic as a module (`traceCutSymmetric_cyclic`), so it fails on every Hecke algebra with two or more strands (`traceCutSymmetric_fails_hecke`). The assumed class `CategoricalLinkingOperation` is retired." },
    { kind: "status", date: "2026-12-15", body: "Bar-compatible traces defined (owner card tap 17:28:37Z 2026-12-15, option \"Bar-compatible spherical trace\", thread \"Define and report the T3 braid conjectures\", issue #14939). Under that definition, property 5 is proved (Lean `lk_barCompatible`). Property 4 is false: `traceCutSymmetric_fails` gives bar-compatible data over Z where it fails. The post-trace half of property 3 stays open (`postTraceMultiplicative_fails` shows it is a real condition)." },
    { kind: "note", date: "2026-12-07", body: "Tracking: bean qou-cj01 holds the open work on this conjecture (result-completeness case (b), issue #13032)." },
  ],
});
