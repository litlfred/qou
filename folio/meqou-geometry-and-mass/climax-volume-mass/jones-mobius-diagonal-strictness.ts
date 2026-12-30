import { remark } from "../../schema/builders";

export default remark({
  label: "rem:jones-mobius-diagonal-strictness",
  title: "The converse of the Jones–Möbius diagonal map",
  interprets: "lem:jones-mobius-diagonal",
  tags: ["jones-polynomial", "mobius-energy", "fusion", "contact-term"],
  uses: ["lem:jones-mobius-diagonal"],
  authorNotes: [
    { kind: "note", date: "2026-12-26", body: "Moved out of lem:jones-mobius-diagonal and its proof (owner standing rule 2026-12-11, case 3: an unproved trailing claim goes to a remark), after the agreement review restale-review-r3 (2026-12-26) found the strictness clause in neither the Lean (markov_eq_mobius_contact proves only the rearrangement) nor the proof. Original statement sentence: 'The fundamental Jones data embeds into the Möbius two-point data as its contact / diagonal term; the converse map loses the off-diagonal fusion content Δ(e_λ) = Σ N^λ_{μν} e_μ ⊗ e_ν.' Original proof paragraph (*Strictness.*): 'The map from the two-point data to its diagonal coefficient keeps one number and forgets the off-diagonal part of the kernel. That part carries the comultiplication's fusion coefficients, ..., which the single trace tr_M(ρ(β_K)) does not determine. So the Jones data sits inside the Möbius two-point data as its contact term, and the converse map loses information.'" },
  ],
});
