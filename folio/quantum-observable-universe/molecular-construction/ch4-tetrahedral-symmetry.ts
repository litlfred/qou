import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ch4-tetrahedral-symmetry",
  title: "Tetrahedral geometry as $S_4$ symmetry of the LP dual",
  interprets: "conj:ch4-lp-dual-binding",
  uses: ["def:ch4-molecular-braid", "conj:ch4-lp-dual-binding"],
  tags: ["CH4", "tetrahedral", "VSEPR", "symmetry", "geometry"],
});
