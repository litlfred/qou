import { prose } from "../../schema/builders";

/** Opening narrative (owner 2026-12-18: every chapter and section opens with an intro giving the thread of results). */
export default prose({
  label: "prose:fluid-dynamics-chapter-thread",
  title: "The thread of this chapter",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "Vol 2/3 Koszul consolidation (#21842 blueprint): paired single-sector nu_q -> 0 Euler collapse with 4D A4* Voronoi 3*S_1 + S_2 4th-rank isotropy (c_s^2 = 1/6) and Chapman-Enskog ensemble viscosity from QOU.StandardModel.A4StarFluidIsotropyAndEnsembleNSViscosityBridge (#21836), keeping classical 3D NS smoothness explicitly open (fake_retirements = 0).",
    },
  ],
});
