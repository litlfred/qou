import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jones-markov-weights-unique",
  proofs: ["prf:jones-markov-weights-unique"],
  lean: { ref: "qou:QOU.SchurWeyl.markov_eq_sum_iff" },
  title: "The Jones--Markov weights $y_\\lambda$ are unique at generic $q$",
  uses: ["thm:jones-markov-trace", "prop:hoefsmit-seminormal-form", "prop:hecke-semisimple-criterion"],
  cites: ["geckpfeiffer2000", "ram1991"],
  tags: ["jones-markov", "character-table", "linear-system", "wedderburn", "hecke"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Proved for every n in Lean: `HeckeTemperleyLieb/HeckeCocenterCycleTypes.lean` (a trace is determined by one block word per cycle type, any commutative ring with q a unit) and `BraidKnotOctonion/HeckeCharacterTableInvertible.lean` (`heckeCharTable_bijective`, `jones_markov_weights_unique`, `markov_eq_sum_iff`). The characters are the traces of the seminormal representations, not tabulated data. The explicit inverses for n = 4, 5 stay in QOU.BraidsAndKnots.HeckeCharacterTableDet. The Lean words use descending runs with the last block lowest; `trace_rev_blockWord` gives the ascending form. Bean qou-w8cg." },
    { kind: "status", date: "2026-12-15", body: "Split off conj:alpha-k-derivation-procedure. Owner card tap 2026-12-15T17:59:29Z, verbatim option \"Split: proposition plus conjecture\" on \"Choose how to record the proved part of the alpha-k procedure\" (thread \"Prove shared-spin-isospin and alpha-k\"). Lean: n = 3 in QOU.BraidKnot.alpha_k_derivation_procedure_h3, n = 4, 5 in QOU.BraidsAndKnots.HeckeCharacterTableDet (ring-first in Q = q^2, sorry-free). General n is cited (Geck-Pfeiffer; Ram). The table entries in the Lean are data computed from the seminormal form in exact arithmetic over Q(q) and recomputed independently by the reviewer; that they are the Hecke characters is not itself formalised." },
  ],
});
