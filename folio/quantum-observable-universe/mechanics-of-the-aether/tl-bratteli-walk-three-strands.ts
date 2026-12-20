import { remark } from "../../schema/builders";

export default remark({
  label: "rem:tl-bratteli-walk-three-strands",
  interprets: "prop:tl-bratteli-walk",
  title: "The three-strand Temperley–Lieb blocks",
  uses: ["prop:tl-bratteli-walk"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): Only the arithmetic $1^2 + 2^2 = C_3$ is checked in Lean (`tl3_dim`), and far commutation is formalised separately (`e_farCommute`, `genMat_far_comm`); the dimensions of the two blocks and $\\dim \\mathrm{TL}_3 = C_3$ are pending." },
    { kind: "status", date: "2026-12-11", body: "Split from prop:tl-bratteli-walk (old item 5) by the result-completeness drain (standing rule 2026-12-11, item 3): Lean checks only 1^2 + 2^2 = catalan 3 (tl3_dim); the block dimensions and dim TL_3 = C_3 are not derived." },
  ],
  tags: ["temperley-lieb", "bratteli"],
});
