import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:chirality-from-frobenius-self-pairing",
  label: "rem:chirality-from-frobenius-self-pairing-scope",
  title:
    "Scope, structural value, and open ribbon-closure derivation of the chirality factor",
  uses: [
    "conj:chirality-from-frobenius-self-pairing",
    "thm:frobenius-codim-universal",
  ],
  tags: ["chirality", "frobenius", "scope", "ribbon-category", "open-problem"],
});
