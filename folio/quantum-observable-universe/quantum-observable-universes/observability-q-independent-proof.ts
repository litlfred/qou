import { proof } from "../../schema/builders";

export default proof({
  label: "prf:observability-q-independent",
  sketch: false,
  of: "prop:observability-q-independent",
  renamedFrom: ["prf:observability-q-independent-sketch", "rem:observability-q-independent-sketch"],
  lean: { ref: "qou:QOU.ObservabilitySection.observable_section_independent" },
  title: "Section-independence of observability",
  uses: ["prop:observability-q-independent", "def:aether-line-bundle", "def:quantum-observable-universe"],
});
