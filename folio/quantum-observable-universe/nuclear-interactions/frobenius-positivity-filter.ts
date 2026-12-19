import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:frobenius-positivity-filter",
  proofs: ["prf:frobenius-positivity-filter"],
  title:
    "Frobenius positivity filter for even-$A$ decays",
  tags: [
    "frobenius",
    "positivity",
    "filter",
    "even-A",
    "config-exclusion",
  ],
  lean: { ref: "qou:QOU.Nuclear.FrobeniusPositivityFilter.frobenius_positivity_filter_package",
    validation: "not_checked",
  },
  uses: ["thm:parity-regime-selection"],
});
