import { remark } from "../../schema/builders";

export default remark({
  label: "rem:tl-bratteli-walk-three-strands",
  interprets: "prop:tl-bratteli-walk",
  title: "The three-strand Temperley–Lieb blocks",
  uses: ["prop:tl-bratteli-walk"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Split from prop:tl-bratteli-walk (old item 5) by the result-completeness drain (standing rule 2026-12-11, item 3): Lean checks only 1^2 + 2^2 = catalan 3 (tl3_dim); the block dimensions and dim TL_3 = C_3 are not derived." },
  ],
  tags: ["temperley-lieb", "bratteli"],
});
