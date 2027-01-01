import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vol-through-tau",
  title: "Proof of the factorisation of the knot volume through the fibre functor",
  uses: [
    "thm:volume-conjecture-well-posed",
    "prop:vol-through-tau",
    "conj:kashaev-volume-conjecture",
    "def:archimedean-realization-functor",
    "meqou-geometry-and-mass:def:algebraic-quantum-volume",
    "rem:kashaev-as-archimedean-realization",
  ],
  cites: ["kashaev1997", "murakami-murakami2001"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"In Lean the conjecture is the class `QOU.Kashaev.VolumeConjecture`, which has no instance, and (C) is the hypothesis `hcomp` of `vol_through_tau_of_volumeConjecture`; the proof is their composition.\"" },
  ],
});
