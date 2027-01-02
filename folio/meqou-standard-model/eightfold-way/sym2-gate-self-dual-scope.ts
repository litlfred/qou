import { remark } from "../../schema/builders";

export default remark({
  label: "rem:sym2-gate-self-dual-scope",
  title: "The parity bound holds only in the self-dual sector",
  lean: { ref: "qou:QOU.Eightfold.Sym2GateComplexType.parity_invariant_fails_in_complex_sector" },
  uses: ["prop:sym2-gate-three-dim-object"],
  tags: ["eightfold-way", "sym2-gate", "scope"],
});
