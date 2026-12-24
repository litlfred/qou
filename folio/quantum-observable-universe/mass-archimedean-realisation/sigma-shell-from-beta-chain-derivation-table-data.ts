import { table } from "../../schema/builders";
export default table({
  label: "tbl:sigma-shell-from-beta-chain-derivation-table-data",
  title: "Evaluation of staircase-partition $(3,2,1)$ shell-coupling factors on the deuteron braid at $q_0$",
  uses: ["conj:sigma-shell-from-beta-chain-derivation"],
  tags: ["extracted-table"],
  computation: { engine: "mpmath", script: "computations/sigma_shell_from_beta_chain.py", witness: "computations/sigma-shell-from-beta-chain.witness.json", status: "experimental" },
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "computation.status verified -> experimental: the witness records no check that could fail (work item qou-vfy1). Owner card tap 07:11:21Z 2026-12-23, verbatim option \"Relabel both as experimental\" on \"Relabel two 'verified' compute results whose witness checks nothing?\"." },
  ],
});
