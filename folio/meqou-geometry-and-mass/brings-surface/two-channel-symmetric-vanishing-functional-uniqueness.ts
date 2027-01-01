import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:two-channel-symmetric-vanishing-functional-uniqueness",
  renamedFrom: ["cor:gauge-coupling-uniqueness"],
  title: "Uniqueness of linear functionals vanishing on the symmetric channel of a two-idempotent split algebra",
  lean: {
    ref: "qou:QOU.Archimedean.gauge_coupling_uniqueness",
    validation: "leanok",
  },
  uses: ["rem:two-strand-singlet-unit-trace"],
  proofs: ["prf:two-channel-symmetric-vanishing-functional-uniqueness"],
  tags: ["two-strand", "symmetric-channel", "exclusion-channel", "functional-uniqueness"],
  computation: {
    engine: "sympy",
    script: "computations/probes/gauge_coupling_uniqueness_probe.py",
    witness: "computations/probes/gauge-coupling-uniqueness-probe.witness.json",
    status: "verified",
  },
});
