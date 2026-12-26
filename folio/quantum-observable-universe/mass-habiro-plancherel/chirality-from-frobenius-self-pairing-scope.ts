import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:chirality-self-pairing-values",
  label: "rem:chirality-from-frobenius-self-pairing-scope",
  title:
    "Scope, structural value, and open ribbon-closure derivation of the chirality factor",
  uses: [
    "prop:chirality-self-pairing-values",
    "thm:frobenius-codim-universal",
  ],
  tags: ["chirality", "frobenius", "scope", "ribbon-category", "open-problem"],
});
