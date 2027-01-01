import { proof } from "../../schema/builders";

export default proof({
  label: "prf:flavor-dressed-mass-from-aether-split",
  title: "Proof of the aether-pure dressed-quark mass splitting",
  uses: [
    "prop:flavor-dressed-mass-from-aether-split",
    "ident:flavor-split-aether-mass",
    "lem:pair-skein-mass-formula",
    "prop:terminal-resolution",
    "def:flavor-dressing-functor",
  ],
});
