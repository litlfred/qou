import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frakD-energy-decomposition",
  of: "prop:frakD-energy-decomposition",
  title: "Proof of the bar-parity energy decomposition",
  uses: ["prop:frakD-energy-decomposition", "meqou-foundations:def:bar-involution"],
  lean: { ref: "qou:QOU.MassTheory.FrakD.bar_parity_decomposition" },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"In Lean the four steps are `even_add_odd`, `evenPart_barEven`, `oddPart_barOdd` and `oddPart_eq_zero_iff_barEven` in `QOU.MassTheory.FrakD`, proved over a commutative ring with `Invertible 2` and bundled as `bar_parity_decomposition`; the uniqueness in Step 4 is the short computation shown and has no separate Lean lemma. The reinterpretation of $E_{\\text{unit}}$ in the statement's second section is a reading of the decomposition, not part of what is proved here: whether the physical unit is bar-odd is an input, and `frakD_is_pure_emitted` records only its consequence.\"" },
  ],
});
