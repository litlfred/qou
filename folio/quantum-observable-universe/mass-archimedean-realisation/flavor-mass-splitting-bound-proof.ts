import { proof } from "../../schema/builders";

export default proof({
  label: "prf:flavor-mass-splitting-bound",
  title: "Proof of Two-sided aether bound on the dressed-quark splitting",
  uses: ["thm:flavor-mass-splitting-bound", "prop:flavor-dressed-mass-from-aether-split", "lem:pair-skein-mass-formula", "ident:flavor-split-aether-mass", "prop:terminal-resolution"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: **Lean.** `QOU.FlavorDressing.flavor_mass_splitting_bound_of_split` proves Steps 3 to 5 from the closed form of Step 1 (hypothesis `h_derive`) and $M_N>0$. `flavor_mass_splitting_bound` is the conditional statement: the identification is the instance `FlavorSplitSubstrateMass`, Step 1 is `dressed_mass_from_substrate_split`, and $M_N>0$ is taken from the instance field `M_N_pos` rather than derived as in Step 2." },
  ],
});
