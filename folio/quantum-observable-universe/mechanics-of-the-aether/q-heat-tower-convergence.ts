import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-heat-tower-convergence",
  title: "The $q$-heat series over all partitions converges for $t > 0$",
  lean: { ref: "qou:QOU.Core.HeckeTowerRates.heat_series_every_item" },
  proofs: ["prf:q-heat-tower-convergence"],
  uses: ["prop:q-heat-kernel-peter-weyl", "prop:q-heat-kernel-spectral-decomposition"],
  tags: ["q-heat-equation", "heat-kernel", "hecke", "convergence", "archimedean"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Core.HeckeTowerRates.heat_series_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21258." },
    { kind: "status", date: "2026-12-27", body: "New (bean qou-zljf): the convergence that `conj:q-heat-kernel-spectral-decomposition` listed as missing. Audit: docs/audits/2026-12-27-q-heat-kernel-tower.md." },
  ],
});
