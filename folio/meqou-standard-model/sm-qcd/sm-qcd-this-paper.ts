import { prose } from "../../schema/builders";

/** Volume II Standard Model tutorial (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD"); outline summary of free courseware with deep links. */
export default prose({
  label: "prose:sm-qcd-this-paper",
  title: "In this paper",
  cites: [],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Vol 2/3 Koszul consolidation (#21842 blueprint): added Koszul-corollary reading linking quark/baryon confinement [3]_q <= 2 + sqrt(3) and self-dual meson splitting [3]_q(m_rho^2 - m_pi^2) = [2]_q m_p^2 (#21804) to QOU.GrobnerShirshov.GSConfinementKoszulUnification (#21842) and QOU.GrobnerShirshov.Vol23KoszulApplicationCorollaries.",
    },
  ],
});
