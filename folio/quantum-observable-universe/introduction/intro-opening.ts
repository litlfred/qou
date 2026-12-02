import { introduction } from "../../schema/builders";

// Chapter 0 unheaded opening lead (owner card 2026-12-01, A2 + A3): concrete
// geometric picture, three-calibration anti-fit discipline, and introduction
// roadmap in approachable Milnor prose before the titled Key results section.
export default introduction({
  label: "prose:intro-opening",
  uses: [
    "sec:introduction-key-results",
    "sec:authors-note-accuracy-dashboard",
    "sec:introduction-philosophical-ramblings",
    "sec:introduction-physics",
    "sec:introduction-for-physicists",
    "sec:introduction-mathematics",
    "sec:chapter-overview",
  ],
});
