import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jones-trace-from-link-states",
  title: "Jones's trace on the Temperley–Lieb tower from link states",
  lean: { ref: "qou:QOU.FluidDynamics.AetherTLCell.jones_trace_from_link_states" },
  proofs: ["prf:jones-trace-from-link-states"],
  uses: ["prop:aether-shunt-forced"],
  cites: ["jones1983", "goodman-delaharpe-jones1989", "wenzl1988"],
  tags: ["temperley-lieb", "markov-trace", "cell-module", "fusion-graph"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-evtw. lean.ref now names one theorem that states every item, in lean/QOU/FluidDynamics/JonesTraceLinkStates.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free, over any CommRing: `AetherTLCellStates` (`act_isLS`), `AetherTLCellModule` (`rep`, `cellRep`, `cellChar`), `AetherTLCellBranching` (`res_act`, `extD_isLS`, `extP_isLS`), `AetherTLCellTower` (`cellChar_incl`, `tl_trace_incl`, `tlTower_chi_one`), `AetherTLCellMarkov` (`markovTr_comm`, `markovTr_incl`, `tl_markov`), `AetherTLCellMarkovJW` (`jw_cellChar`, `tl_weights_unique'`), `AetherJonesTrace` (`markov_weights_unique`, the abstract branching tower). Lean indexes TLFin by the number n of generators, so M = n + 1." },
  ],
});
