import { remark } from "../../schema/builders";

export default remark({
  label: "rem:qou-obstruction-millennium-specializations",
  computation: {
    engine: "mpmath",
    script: "computations/q_pinning_50_digit.py",
    witness: "computations/q-pinning-50-digit.witness.json",
    status: "verified",
  },
  title: "Why a one-dimensional source $HH^2 \\cong k$ does not link verdicts across open problems",
  interprets: "conj:qou-p-neq-np",
  lean: {
    ref: "qou:QOU.InformationTheory.ObstructionVerdictCap.single_verdict_refuted_by_counter_model",
    validation: "leanok",
  },
  uses: [
    "conj:qou-p-neq-np",
    "rem:collatz-substrate-and-kummer-clearance",
    "quantum-observable-universe:conj:qou-obstruction-reduction",
  ],
  tags: ["obstruction", "hochschild", "kummer", "millennium-problem"],
});
