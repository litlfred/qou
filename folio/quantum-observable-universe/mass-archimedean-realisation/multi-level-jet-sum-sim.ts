import { simulator } from "../../schema/builders";

// Stub simulator block: multi-level jet-sum visualisation on the
// atomic mass formula. Used by mass-tower-syt-cells.md to display
// the converged tower for D, T, ³He, ⁴He at q_0. HTML implementation
// deferred.
export default simulator({
  label: "sim:multi-level-jet-sum",
  title: "Multi-level jet-sum visualiser",
  html: "simulators/multi_level_jet_sum.html",
  uses: ["rem:mass-tower-syt-cells"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The producer computations/multi_level_jet_sum.py printed nan for every atom because Phi_q returned inf for |z| >= q0 and the deuteron volume input is 1.2824. Phi_q is now evaluated for every z off its poles z = q^k (owner card 2026-12-23 07:12:00Z, \"Extend to all z off the poles\"; work item qou-mece). B_pred is finite for all ten atoms and negative (for example -0.79 MeV for the deuteron, AME 2.22 MeV), so this route does not bind; the witness is refreshed." },
  ],
  tags: ["jet-sum", "atomic-mass", "tower", "todo-html", "interactive"],
  defaultView: {
    name: "default",
    title: "Jet-sum levels for light atoms",
    params: { atom: "deuteron", levels: 6 },
  },
});
