import { prose } from "../../schema/builders";

export default prose({
  label: "fl-leaves-as-orbits",
  title: "Leaves as $\\mathcal{V}_w$-orbits (§5)",
  uses: ["conj:fl-leaves-in-cells", "thm:fl-leaves-are-cells-corrected", "rem:fl-leaves-in-cells-known"],
  cites: ["fothleitner2003", "lu1999", "semenov-tian-shansky1985"],
  // status 2026-12-25: no leaf through P_w for n>=3 and 0<len w<len w0
});
