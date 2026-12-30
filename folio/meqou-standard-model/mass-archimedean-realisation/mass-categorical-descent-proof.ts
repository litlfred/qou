import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mass-categorical-descent",
  of: "prop:mass-categorical-descent",
  title: "Proof that trace readouts descend to the cocentre",
  uses: ["prop:mass-categorical-descent", "thm:centre-cocentre-descent", "thm:wedderburn-mass-formula", "meqou-foundations:prop:hecke-semisimple-criterion"],
  cites: [],
  lean: { ref: "qou:QOU.MassTheory.DescentReadout.mass_categorical_descent_every_item" },
  authorNotes: [
    { kind: "note", date: "2026-12-15", body: "Lean, items 1-3: QOU/MassTheory/MassDescentReadout.lean (isTrace_iff_commSpan_le_ker, IsTrace.liftCocentre_unique, isTrace_comp_mk, traceReadout_add_commSpan, traceReadout_conj, binding_additive, transient_vanishes_iff_isTrace, traceReadout_descends; non-vacuity splitOfComm). Item 4: QOU/MassTheory/MassDescentAtomReadout.lean (isTrace_markov, isTrace_ringHom, crossingUnit, markovReadout_crossing_conj, atomReadout_cocentre, via tr_atomWord). Ring-first, stated additively over any ring; axioms propext, Classical.choice, Quot.sound." },
  ],
});
