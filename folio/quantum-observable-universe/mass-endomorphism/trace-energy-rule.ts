import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:trace-energy-rule",
  title: "Which functions of the mass can be an additive energy",
  lean: { ref: "qou:QOU.PreTranscription.TraceEnergyRule.trace_energy_rule" },
  uses: ["def:mass-identity", "def:electron-knot", "def:quantum-observable-universe", "def:flavoured-quantum-observable-universe"],
  proofs: ["prf:trace-energy-rule"],
  tags: ["mass", "energy", "markov-trace", "extensivity", "provable"],
});
