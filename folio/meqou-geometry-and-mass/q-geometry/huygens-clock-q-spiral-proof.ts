import { proof } from "../../schema/builders";

export default proof({
  label: "prf:huygens-clock-q-spiral",
  of: "prop:huygens-clock-q-spiral",
  title: "Proof that the $q$-spiral is its own evolute up to a similarity",
  uses: ["prop:huygens-clock-q-spiral"],
  lean: { ref: "qou:QOU.QuantumNetworks.huygens_clock_q_spiral" },
});
