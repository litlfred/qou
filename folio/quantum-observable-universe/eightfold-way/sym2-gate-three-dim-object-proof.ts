import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sym2-gate-three-dim-object",
  of: "prop:sym2-gate-three-dim-object",
  title: "Proof that no three-dimensional object passes the symmetric-square gate",
  uses: ["prop:sym2-gate-three-dim-object"],
  lean: { ref: "qou:QOU.Eightfold.Sym2GateParity.gate_fails_iff_odd_dim" },
});
