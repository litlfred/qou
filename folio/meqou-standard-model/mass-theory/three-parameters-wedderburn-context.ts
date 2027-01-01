import { remark } from "../../schema/builders";

export default remark({
  label: "rem:three-parameters-wedderburn-context",
  title:
    "Physical identification, sufficiency for all A, and leptonic cross-check for the three Wedderburn parameters",
  interprets: "meqou-foundations:prop:hecke-three-strand-wedderburn",
  tags: ["wedderburn", "calibration", "on-shell", "irreducible-representations"],
  uses: [
    "meqou-foundations:prop:hecke-three-strand-wedderburn",
    "meqou-foundations:prop:three-strand-vertex-character-markov",
  ],
});
