import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:modular-s-transform-q-q-tilde",
  renamedFrom: ["conj:modular-s-transform-q-q-tilde"],
  title: "The modular transform does not act on the Hecke parameter, and no nonconstant Hecke coefficient obeys a modular law",
  lean: {
    ref: "qou:QOU.Transcendental.QCalculus.ModularLaw.modular_transform_of_hecke_parameter",
    validation: "validated",
  },
  proofs: ["prf:modular-s-transform-q-q-tilde"],
  uses: [
    "meqou-foundations:def:bar-involution",
    "meqou-foundations:def:hecke-normal-form",
    "meqou-geometry-and-mass:prop:complexified-cartan-modular-double-hitchin",
    "meqou-geometry-and-mass:prop:descartes-elliptic-curve",
  ],
  cites: ["garoufalidis-kashaev2017", "garoufalidis-wheeler-modular"],
  tags: ["modular-s-transform", "duality-d14", "q-tilde", "hecke-algebra", "no-go"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-02",
      body:
        "Conjecture drain of 2027-01-02. The former conjecture said that tau -> -1/tau induces a map q -> q-tilde and gives a duality for every Hecke quantity. " +
        "Refuted: that the transform induces a map of q, and that nonconstant Hecke coefficients obey a modular law. The continuation of Hecke quantities is true and trivial, and the 'categorical duality' had no precise statement. For q-series the true statement is the bilinear pairing in the closing text. Lean: nome_S_not_function_of_nome, laurent_law, law_forces_zero_or_constant, weight_of_law, theta_law_and_not_function, " +
        "collected in modular_transform_of_hecke_parameter. The former Lean class ModularSTransformQQTilde is removed: Mathlib's theta function satisfied it, and by item 4 no function of q can. " +
        "The figure-eight statement in the closing text is QOU.QCalculus.FigureEightResurgence.state_analytic with state_zero_series; the module version is GaroufalidisWheelerFigureEight.gwTheorem17.",
    },
  ],
});
