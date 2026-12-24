import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-heat-kernel-spectral-decomposition",
  title: "Peter--Weyl spectral decomposition of the $q$-heat kernel",
  tags: ["q-heat-equation", "peter-weyl", "heat-kernel", "hecke", "wedderburn", "archimedean"],
  uses: [
    "prop:q-heat-kernel-peter-weyl",
    "def:categorical-fourier",
    "prop:q-gaussian-solves-q-heat",
    "prop:blockwise-functional-calculus",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Tracked by bean `qou-zljf`." },
  ],
});
