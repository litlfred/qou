import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:quantum-observable-universe",
  label: "rem:adjoint-trace",
  title: "Adjoint trace and the categorical inner product",
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Owner card 2026-12-07, option A (\"Use tr_M, and repair tr_Ad\"): tr_Ad is the quantum trace on V_1, the spin-1 channel of tr_M; the quantum pressure uses tr_M. The superseded text (an ill-typed composite and a false Killing-form sentence) is in fsh-guts under retired-blocks/quantum-observable-universes/2026-12-07-adjoint-trace/." },
  ],
  lean: { ref: "qou:QOU.Information.AdjointTraceSpinOne.trM_split",
    validation: "not_checked",
  },
  uses: [
    "prop:fiber-adjoint-involution",
    "prop:spin-labels",
    "prop:quantum-schur-weyl-duality",
    "meqou-standard-model:prop:wedderburn-bratteli-recursion",
  ],
  tags: ["adjoint", "trace", "inner-product", "frobenius"],
});
