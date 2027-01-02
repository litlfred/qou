import { definition } from "../../schema/builders";

export default definition({
  label: "def:tau-decay-q-value",
  title: "$\\mathcal{Q}_q$-value of $\\tau$ decay, with $W^{*}$ as a virtual subword",
  tags: ["q-value", "tau", "lepton-decay", "virtual-subword", "groebner-shirshov"],
  lean: { ref: "qou:QOU.TauDecay.qValue", validation: "not_checked" },
  defines: ["tau-decay-q-value"],
  uses: ["def:Q-value-transition", "meqou-foundations:def:virtual-subword", "meqou-foundations:def:categorical-action"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-29",
      body: "Owner ruling 2026-11-29, decision card \"How should QOU treat W* and the vertex energy at tau decay?\", option \"A + B: also re-scope old remark\": W* is a virtual subword with no propagator, Q_q for tau decay is defined here, and conservation stays the open q-anomaly. The owner added (13:01Z): *\"can we also fomalize in GS bases caliclaiton - vritual is \\\"adding zero\\\" in a clever way... to postiive and negative be absorbed into two different terms\"*; that is `virtualPair_reduction` / `virtualPair_normalForm`. The factorisation test the owner kept (option A, 12:58Z) is negative: no conjugate of the tau word lies in B1 x B2, because its closure is not split; report `/mnt/project-files/lepton-ratio-2026-11-29/tau-derivation/report-2.md`.",
    },
  ],
});
