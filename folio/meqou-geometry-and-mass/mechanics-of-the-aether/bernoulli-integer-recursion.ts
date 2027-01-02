import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bernoulli-integer-recursion",
  renamedFrom: ["prop:bernoulli-numbers-integer-recursion"],
  title: "Division-free integer recursion for the Bernoulli numbers $2^n(2^n - 1) B'_n$",
  lean: { ref: "qou:QOU.QBeta.ToddDilogExpansion.bernoulli_integer_recursion_every_item", validation: "not_checked" },
  proofs: ["prf:bernoulli-integer-recursion"],
  uses: [],
  cites: ["arakawa-ibukiyama-kaneko2014", "lovelace1843"],
  tags: ["bernoulli-numbers", "todd-series", "integrality"],
});
