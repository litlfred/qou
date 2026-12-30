import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:helicity-conservation",
  label: "rem:helicity-physical",
  title: "Helicity as quantised topological charge",
  uses: ["conj:helicity-conservation", "rem:trefoil-vortex-chirality-flip", "thm:helicity-asymptotic-linking"],
  cites: [
    "enciso2017",
    "khesin2003",
    "deturck-gluck2008",
    "deturck-gluck-electrodynamics2008",
    "komendarczyk2008",
  ],
  tags: ["helicity", "topological-charge", "quantisation"],
});
