import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mass-tower-colour-fidelity-vs-endomorphism",
  title: "The colour--fidelity mass tower versus the two-term mass endomorphism tower",
  interprets: "def:mass-tower-colour-fidelity",
  uses: ["def:mass-tower-colour-fidelity", "conj:mass-endomorphism-tower", "prop:mtower-markov-moves", "prop:mtower-framed-colour-tower"],
  tags: ["mass-tower", "comparison"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "Item 1: Lean `QOU.SchurWeyl.MTowerF2.markovWeights_two_slot_factor` (QOU/MassTheory/MTower/CumulantH3.lean). The pair coefficient 1 is `QOU.MTower.F2Exact.ursell_pair_coefficient_one` (QOU/MassTheory/MTower/MassTowerExact.lean). Magnitude: F10h (PR #10529, `f10h_fidelity_chart_probe.out.txt`): at K = 4, cell G, B(⁴He) = 0.70 MeV against AME 28.3 MeV, using the Q_β(n) multiplier (a diagnostic, not a prediction). Provisional adoption: owner 2026-11-30 (\"keep researcing even though adopted... it is provisiional\"); accuracy row \"Derived colour-fidelity tower (provisional)\". Fusion: front F10j (PR #10537, unmerged) shows the full trace factorises under fusion (zero binding)." },
    { kind: "note", date: "2026-11-30", body: "Open flags (owner directive 2026-11-30: \"acknowledge inconsistencies or open questions where appropriate in the text. And make sure they are also work items.\"): binding paused with negatives, F10j fusion PR #10537 (full trace factorises; channel selectors) and F10j(b) cable couplers PR #10540 (T2 adjacent chain 2.00/3.01, T1 complete exchange caps ⁴He/²H near 6; AME 3.81/12.72), audit Q1, bean qou-splp; ratios fixed by the bond count, bean qou-nyo9." },
  ],
});
