import { prose } from "../../schema/builders";

export default prose({
  label: "fl-dressing-remarks",
  title: "Another proof, and the orbit picture (§7)",
  uses: ["thm:fl-leaves-are-dressing-orbits", "thm:fl-leaves-are-cells", "thm:fl-leaves-are-cells-corrected"],
  cites: ["fothleitner2003", "luweinstein1990", "semenov-tian-shansky1985"],
  // status 2026-12-25: coincidence rests on Theorem 7.2, false (E7.1)
});
