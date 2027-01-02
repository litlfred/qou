import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Owner card answer 2027-01-02, verbatim option \"Yes, one sentence (Recommended)\", with its assumption: the nucleon strands keep their charge. Which pages on the electron are affected is listed in docs/audits/2027-01-02-electron-two-plus-one.md." },
    { kind: "note", date: "2026-12-27", body: "Owner 2026-12-27 12:18Z (\"Count the antineutrino as one strand would fix the parity\") and card tap 12:30Z (\"Yes, both changes\"): the strand-creation sentence of 2026-12-22 is replaced by inactive pairs that are present from the start." },
    { kind: "status", date: "2026-12-24", body: "Dual-role Sector-2 coevaluation synthesis added under owner ruling 2026-12-24 (Option 4): distinguishes the amphichiral 3-strand Borromean nucleon state V^3 = (sigma_1 sigma_2^-1)^3 (hyperbolic volume 2 V_oct, zero writhe) from the chiral Sector-2 weak vertex operator T_{3,5} = (sigma_1 sigma_2)^5 factoring through e^- = sigma_0 sigma_1 sigma_0 (QOU.BraidKnot.WeakVertexElectronFactor). Non-conjugacy up to any central full twist is proved in BraidKnotOctonion/WeakVertexNotBorromean.lean (PR #18846, division-free SL2 over CommRing), and I = 1/2 trace/kernel separation is proved in QOU/StandardModel/BetaWordTraceSeparation.lean (Wave 4). Lepton emission therefore requires Sector-2 coevaluation coev_V : 1 -> V tensor V* coupled with the linking-3 electron-around-nucleon morphism (rem:np-bound-electron-linking, r_loop in NPBoundElectronMarkovRatios.loop_ratio). Zero scored ACCURACY.md or WeakVertexElectronFactor changes." },
    { kind: "status", date: "2026-12-22", body: "One sentence added on owner card 2026-12-22 (card cmsg_01H9cBvdoT3vcjHkS7QAyTqgY4wsWpvMFLGMEw638LPCBX), verbatim option \"Draft PR with the sentence\": the reduction arrow is not an equality of links (a closed three-strand braid has at most three components), so the emitted lepton needs strand creation (coevaluation). No claim changes. Bean qou-0whz." },
    { kind: "note", date: "2026-11-21", body: "Electron ruling (owner, 2026-11-21; owner chose 'rebuild on sigma_0 sigma_1 sigma_0'): the electron in the beta-decay products is the word e^- = sigma_0 sigma_1 sigma_0 (closure: Hopf link), the positron sigma_0^-1 sigma_1^-1 sigma_0^-1. The 3 + 0 + 7 crossing split is now a braid identity, (sigma_0 sigma_1)^5 = e^- (e^- (sigma_0 sigma_1)^2) in B_3, proved in QOU.BraidKnot.WeakVertexElectronFactor. Issue #8822." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "def:beta-decay-skein",
  defines: ["beta-decay-skein"],
  title:
    "Beta decay as a Skein crossing change on the Gröbner normal form",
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
  lean: { ref: "qou:QOU.Archimedean.BetaDecaySkein",
    validation: "not_checked",
  },
  uses: ["def:positron-knot", "meqou-foundations:def:fixed-strand-q-ilp"],
});
