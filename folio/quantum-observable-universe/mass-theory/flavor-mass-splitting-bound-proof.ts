import { proof } from "../../schema/builders";

export default proof({
  label: "prf:flavor-mass-splitting-bound",
  title: "Proof of Two-sided aether bound on the dressed-quark splitting",
  uses: ["thm:flavor-mass-splitting-bound", "prop:flavor-dressed-mass-from-aether-split", "lem:pair-skein-mass-formula", "ident:flavor-split-aether-mass", "prop:terminal-resolution"],
});
