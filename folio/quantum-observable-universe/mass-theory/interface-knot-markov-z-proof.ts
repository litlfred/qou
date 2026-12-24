import { proof } from "../../schema/builders";

export default proof({
  label: "prf:interface-knot-markov-z",
  title: "Proof of Interface-knot contribution to canonical-atom Markov trace equals the Markov parameter z exactly",
  uses: ["prop:interface-knot-markov-z"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "The bar-structure identities are checked exactly in `computations/probes/pn_interface_bar_structure_probe.py` (17 assertions). The four field-theoretic ones ($\\overline{z} = z - h$, the bar-symmetriser form, the bar defect $-(\\overline{\\varepsilon} + \\varepsilon)h$, and the bar-even-iff-offset-bar-odd equivalence) are formalised over an arbitrary characteristic-zero field in `QOU/MassTheory/PnInterfaceBarStructure.lean` (axioms `propext`, `Classical.choice`, `Quot.sound`); the bar-symmetric form is `interface_knot_markov_z_bar_symmetric` over a generic commutative ring, with the $\\tfrac12$ normalisation left to the archimedean realisation." },
    { kind: "note", date: "2026-12-07", body: "Producer of the verification table: `computations/probes/interface_knot_markov_z_convention_d_probe.py`." },
  ],
});
