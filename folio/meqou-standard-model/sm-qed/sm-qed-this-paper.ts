import { prose } from "../../schema/builders";

/** Volume II Standard Model tutorial (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD"); outline summary of free courseware with deep links. */
export default prose({
  label: "prose:sm-qed-this-paper",
  title: "In this paper",
  cites: [],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Vol 2/3 Koszul consolidation (#21842 blueprint): added Koszul-corollary reading citing det_{(2,1)}(I - V_gamma) = [3]_q, m_gamma = 0, +h^4 LbL (#21806/#21814), chiral (1 - q^-1)^2, and Dedekind S-duality E_eta (#21830) via QOU.GrobnerShirshov.GSConfinementKoszulUnification (#21842).",
    },
  ],
});
