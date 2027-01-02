import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vertex-algebra-braid-action",
  title: "Proof that the braid part acts on tensor powers with kernel the trace radical",
  uses: ["prop:vertex-algebra-braid-action"],
  lean: {
    ref: "qou:QOU.SchurWeyl.JimboActionKernel.ker_jimbo_eq_traceRadicalIdeal",
    validation: "not_checked",
  },
});
