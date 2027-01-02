import { proof } from "../../schema/builders";

export default proof({
  label: "prf:reversal-forces-bar-invariant-factor",
  of: "prop:reversal-forces-bar-invariant-factor",
  title: "Proof: A factor that respects decay reversal must be invariant under $q \\mapsto q^{-1}$",
  uses: ["prop:reversal-forces-bar-invariant-factor"],
  lean: { ref: "qou:QOU.Nuclear.NeutronStaticReading.static_factor_bar_invariant" },
});
