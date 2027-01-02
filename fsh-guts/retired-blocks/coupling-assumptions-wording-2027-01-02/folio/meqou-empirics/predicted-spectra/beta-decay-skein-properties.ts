import { remark } from "../../schema/builders";

export default remark({
  label: "rem:beta-decay-skein-properties",
  interprets: "meqou-standard-model:def:beta-decay-skein",
  title:
    "Weak vertex, $10$-crossing budget, and $Q$-value of the $\\beta$-decay Skein operation",
  tags: [
    "beta-decay",
    "skein-relation",
    "groebner-basis",
    "hecke-algebra",
    "weak-force",
    "crossing-change",
    "lepton",
    "normal-form",
  ],
  uses: [
    "meqou-standard-model:def:beta-decay-skein",
    "meqou-standard-model:def:stable-nucleus",
    "meqou-standard-model:prop:nuclear-groebner-reduction",
    "meqou-standard-model:def:categorical-proton",
    "meqou-standard-model:def:categorical-neutron",
    "meqou-standard-model:rem:force-knot-identification",
    "meqou-standard-model:def:Q-value-transition",
    "rem:hadron-half-life-fermi",
    "meqou-standard-model:lem:pair-skein-mass-formula",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Corrected the stale Convention-C membership claim W(q) in Z[q^{+-1/2}] to the exact Convention-D rational form factor z_D(T_{3,5}) = q^2(q^{12} + q^8 - 1)/(q^2 + 1)^2 in Z[q^{+-1}, (q^2 + 1)^{-1}], formally proved in QOU/Confinement/T35WeakVertexTrace.lean (QOU.QuarkState.T35WeakVertexTrace.trace_T35_Wm, zD_T35; bean qou-99qc). Part of owner ruling 2026-12-24 (Option 4)." },
    { kind: "note", date: "2026-11-21", body: "Two-term ruling (owner card, 2026-11-21 13:30Z; ledger docs/coordination/owner-rulings.md): the two-term Lagrangian trace covers the beta-decay half-life rate. The open-computation paragraph now states the one-term closed form and that the connected part depends on the undecided strand charges." },
    { kind: "note", date: "2026-11-21", body: "Electron ruling (owner, 2026-11-21; owner chose 'rebuild on sigma_0 sigma_1 sigma_0'): the electron in the beta-decay products is the word e^- = sigma_0 sigma_1 sigma_0 (closure: Hopf link), the positron sigma_0^-1 sigma_1^-1 sigma_0^-1. The 3 + 0 + 7 crossing split is now a braid identity, (sigma_0 sigma_1)^5 = e^- (e^- (sigma_0 sigma_1)^2) in B_3, proved in QOU.BraidKnot.WeakVertexElectronFactor. Issue #8822." },
  ],
});
