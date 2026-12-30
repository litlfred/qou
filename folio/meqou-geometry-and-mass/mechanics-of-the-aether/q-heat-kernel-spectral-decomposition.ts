import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-heat-kernel-spectral-decomposition",
  renamedFrom: ["conj:q-heat-kernel-spectral-decomposition"],
  title: "Spectral decomposition of the $q$-heat flow on $H_n(q)$",
  lean: { ref: "qou:QOU.Core.HeckeTowerRates.HeckeBlocks.hecke_heat_every_item" },
  proofs: ["prf:q-heat-kernel-spectral-decomposition"],
  uses: ["prop:q-heat-kernel-peter-weyl", "prop:blockwise-functional-calculus"],
  tags: ["q-heat-equation", "heat-kernel", "hecke", "wedderburn", "archimedean"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Core.HeckeTowerRates.HeckeBlocks.hecke_heat_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21289." },
    { kind: "status", date: "2026-12-27", body: "Was the conjecture `conj:q-heat-kernel-spectral-decomposition` (bean qou-zljf). The factors d_λ(q) in front of the projections are removed: at t = 0 they contradict the initial datum (Lean `weights_are_one`). Audit: docs/audits/2026-12-27-q-heat-kernel-tower.md." },
  ],
});
