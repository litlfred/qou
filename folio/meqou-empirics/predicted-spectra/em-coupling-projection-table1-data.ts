import { table } from "../../schema/builders";
export default table({ label: "tbl:em-coupling-projection-table1-data", title: "Bare $q[9]_q[10]_q$ inverse coupling and Chern–Simons invariants of the genus-four pair at $q_0$", uses: ["meqou-standard-model:prop:em-coupling-projection", "meqou-standard-model:prop:local-aether-q"], tags: ["extracted-table"],
  authorNotes: [
    { kind: "note", date: "2026-12-03", body: "Moved from the prose by the old-language sweep (#11104): *Superseded values, recorded so the change is legible.* This table previously\nread $\\alpha^{-1}_{\\mathrm{CS}} = 137.035944$, CODATA 2018 \\cite{codata2018}, residual\n$399$ ppb. Those figures are the order-$\\delta_{\\mathrm{CS}}^2$ truncation\nevaluated at the **muon** pin against the superseded adjustment. Both moves\nare small and they act in the same direction:\n\n| change | effect on the residual |\n| ------ | ---------------------- |\n| order-$\\delta_{\\mathrm{CS}}^2$ $\\to$ all orders | $11.06$ ppb (at either pin) |\n| muon pin $\\to$ proton pin | $79.17$ ppb (for either form) |" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Reproduce with\n[`alpha_em_form_comparison_probe.py`](../../../computations/alpha/alpha_em_form_comparison_probe.py)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([`local-substrate-q`](#prop:local-aether-q))" },
  ],
});
