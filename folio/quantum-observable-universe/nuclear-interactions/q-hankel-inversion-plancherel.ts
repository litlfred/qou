import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-hankel-inversion-plancherel",
  title: "Inversion and Plancherel formula of the q-Hankel transform",
  lean: { ref: "qou:QOU.Core.QHankelInversionCut.q_hankel_inversion_plancherel_every_item" },
  proofs: ["prf:q-hankel-inversion-plancherel"],
  uses: ["prop:q-hankel-kernel-orthogonality"],
  cites: ["koornwinderswarttouw1992"],
  tags: ["q-bessel", "q-hankel-transform", "plancherel"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Core.QHankelInversionCut.q_hankel_inversion_plancherel_every_item. Axioms propext, Classical.choice, Quot.sound at most. The paragraph on the real numbers is `QOU.Transcendental.Nuclear.QHankelUnitary.q_hankel_unitary`: the limits, the value (Q;Q)_∞ of the limit of E_n, the convergent series for every square-summable sequence, and the unitary self-inverse operator. The sentence on the classical Hankel transform is cited. Issue #21300." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, q-Hankel cluster). Lean, sorry-free: `QHankelInversionCut.winSmall_inversion` (first formula) and `winSmall_plancherel` (second), with `transform` for the sequence with the hat and `kernel_symm`. The extension to square-summable sequences is a remark and is not in Lean." },
  ],
});
