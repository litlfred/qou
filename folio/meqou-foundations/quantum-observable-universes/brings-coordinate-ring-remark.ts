import { remark } from "../../schema/builders";

export default remark({
  label: "rem:brings-coordinate-ring-remark",
  title: "Genus, $S_5$-symmetry and its Hecke deformation on Bring's curve",
  interprets: "def:brings-coordinate-ring",
  uses: ["def:brings-coordinate-ring", "prop:brings-coordinate-ring-collapse", "prop:hecke-action-bring-cone"],
  cites: ["lusztig1989-affine-hecke-graded"],
  tags: ["brings-curve", "coordinate-ring", "genus-4", "S5-symmetry", "hecke-algebra"],
});
