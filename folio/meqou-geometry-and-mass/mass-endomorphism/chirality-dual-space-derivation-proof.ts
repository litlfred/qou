import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chirality-dual-space-derivation",
  title: "Proof of the per-crossing factorisation of the chirality factor $a_K$",
  uses: [
    "prop:chirality-dual-space-derivation",
    "def:frobenius-self-pairing-chirality",
    "prop:chirality-writhe-ribbon-derivation",
  ],
});
