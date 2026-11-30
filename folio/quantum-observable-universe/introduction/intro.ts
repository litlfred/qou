import { prose } from "../../schema/builders";

// §0.1 Philosophical Ramblings (owner, 2026-11-30): the observations and the
// motivation (Einstein, Heisenberg, Wigner, Noether) that the axiomatic
// definitions answer. The paragraphs are the opening of the former Overview
// (sec:introduction-overview), moved unchanged; its mathematical paragraphs
// are now prose:intro-mathematical-language in §0.3.
export default prose({
  label: "sec:introduction-philosophical-ramblings",
  renamedFrom: ["sec:introduction-overview"],
  meta: { position: "opening" },
  cites: [
    "wigner1960",
    "heisenberg1958",
  ],
});
