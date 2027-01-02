import { definition } from "../../schema/builders";

export default definition({
  label: "def:q-beta-transfer-eigenphase",
  renamedFrom: ["conj:q-beta-transfer-eigenphase", "meqou-standard-model:conj:q-beta-transfer-eigenphase"],
  title: "The $\\beta$-decay turn $M_\\beta$, with eigenvalues $e^{\\pm i(z-1)h/2}$ on $V_{(2,1)}$",
  lean: { ref: "qou:QOU.Transcendental.EigenphaseEveryAngle.exists_turn_trace_eq" },
  uses: ["prop:three-strands-turn-by-every-angle"],
  tags: ["q-beta", "eigenphase", "transfer-matrix", "model-choice"],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Sentence added: a reversal-odd generator with rational coefficients turns only by rational multiples of sqrt [3] (prop:reversal-odd-generator-angle). The choice is unchanged; bean qou-pdix stays open. Audit docs/audits/2027-01-02-eigenphase-angle-hund-port-budget.md." },
    { kind: "status", date: "2027-01-02", body: "Restated under the owner's rule of 2027-01-01 (a choice of the model becomes a definition). Kind conjecture -> definition; no computed number changed and no accuracy row rests on it. The former conjecture asked for an operator with these eigenvalues 'defined without reference to alpha'. Operators with these eigenvalues exist in H_3(q) for every angle (`prop:three-strands-turn-by-every-angle`), so existence says nothing about alpha, and 'without reference to alpha' is not a mathematical condition. What stays open is a derivation of the angle; bean qou-pdix stays open for it. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/nuclear-two-conjectures-2027-01-02/`." },
  ],
});
