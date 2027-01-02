import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nucleon-q-tensor-element",
  proofs: ["prf:nucleon-q-tensor-element"],
  lean: { ref: "qou:QOU.StandardModel.NucleonQTensorElement.nucleon_q_tensor_element" },
  title: "The rank-(1,1) $q$-tensor element on the nucleon is one number",
  uses: ["def:constituent-magnetic-moment"],
  tags: ["magnetic-moment", "axial-coupling", "nucleon", "q-tensor-operator", "wigner-eckart"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_charge_radius_shape_rprocess_probe.py",
    witness:
      "computations/eightfold_way/eightfold-charge-radius-shape-rprocess.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.NucleonQTensorElement.nucleon_q_tensor_element. Axioms propext, Classical.choice, Quot.sound at most. Issue #21176." },
    { kind: "status", date: "2026-12-15", body: "New proved proposition, the braid side of conj:shared-spin-isospin-element. Owner card tap 2026-12-15T17:32:41Z, verbatim option \"Add proposition, fix mu_n\" on \"Choose how to restate the shared spin-isospin conjecture\" (thread \"Prove shared-spin-isospin and alpha-k\"). Lean: QOU.StandardModel.NucleonQTensorElement, ring-first, sorry-free; independent review recorded in the PR." },
  ],
});
