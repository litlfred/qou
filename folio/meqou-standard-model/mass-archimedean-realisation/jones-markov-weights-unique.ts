import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jones-markov-weights-unique",
  proofs: ["prf:jones-markov-weights-unique"],
  lean: { ref: "qou:QOU.SchurWeyl.CharTableRing.markov_weights_unique_ring" },
  title: "The Jones--Markov weights $y_\\lambda$ are unique where the quantum integers are units",
  uses: ["meqou-foundations:thm:jones-markov-trace", "meqou-foundations:prop:hecke-separable-quantum-integers", "meqou-foundations:prop:hecke-semisimple-criterion"],
  cites: ["geckpfeiffer2000", "ram1991"],
  tags: ["jones-markov", "character-table", "linear-system", "wedderburn", "hecke"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Restated over a commutative ring in which q and [1]_q, ..., [n]_q are units (it was over a field of characteristic 0, with q not a root of unity). Lean: `markov_weights_unique_ring` in `BraidKnotOctonion/HeckeCharacterTableQuantumIntegers.lean`; the invertibility of the table (`isUnit_charTable`) holds for every splitting of the algebra over the partitions. The field statement `markov_eq_sum_iff`, for the characters of the seminormal representations, stays in `HeckeCharacterTableInvertible.lean`. Bean qou-aq30." },
    { kind: "status", date: "2026-12-22", body: "Proved for every n in Lean: `HeckeTemperleyLieb/HeckeCocenterCycleTypes.lean` (a trace is determined by one block word per cycle type, any commutative ring with q a unit) and `BraidKnotOctonion/HeckeCharacterTableInvertible.lean` (`heckeCharTable_bijective`, `jones_markov_weights_unique`, `markov_eq_sum_iff`). The characters are the traces of the seminormal representations, not tabulated data. The explicit inverses for n = 4, 5 stay in QOU.BraidsAndKnots.HeckeCharacterTableDet. The Lean words use descending runs with the last block lowest; `trace_rev_blockWord` gives the ascending form. Bean qou-w8cg." },
    { kind: "status", date: "2026-12-15", body: "Split off conj:alpha-k-derivation-procedure. Owner card tap 2026-12-15T17:59:29Z, verbatim option \"Split: proposition plus conjecture\" on \"Choose how to record the proved part of the alpha-k procedure\" (thread \"Prove shared-spin-isospin and alpha-k\"). Lean: n = 3 in QOU.BraidKnot.alpha_k_derivation_procedure_h3, n = 4, 5 in QOU.BraidsAndKnots.HeckeCharacterTableDet (ring-first in Q = q^2, sorry-free). General n is cited (Geck-Pfeiffer; Ram). The table entries in the Lean are data computed from the seminormal form in exact arithmetic over Q(q) and recomputed independently by the reviewer; that they are the Hecke characters is not itself formalised." },
  ],
});
