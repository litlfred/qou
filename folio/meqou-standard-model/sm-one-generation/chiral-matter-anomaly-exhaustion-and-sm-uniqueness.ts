import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:chiral-matter-anomaly-exhaustion-and-sm-uniqueness",
  title:
    "Generic-$r_V$ chiral matter anomaly exhaustion, sterile right-handed neutrino neutrality, unique $\\mathrm{U}(1)_{(B-L)_{r_V}}$, 4D selection, and three-generation bounds",
  lean: {
    ref: "qou:QOU.StandardModel.ChiralMatterAnomalyExhaustion.chiral_matter_anomaly_exhaustion_package",
    validation: "leanok",
  },
  uses: [
    "prop:sm-constituents-complete",
    "cor:sm-completeness-from-generic-qou",
    "meqou-foundations:thm:generic-qou-completeness",
  ],
  cites: [
    "geng-marshak1989",
    "minahan-ramond-warner1990",
    "witten1982",
    "bring1786",
  ],
  proofs: ["prf:chiral-matter-anomaly-exhaustion-and-sm-uniqueness"],
  tags: [
    "anomaly-exhaustion",
    "hypercharge",
    "b-minus-l",
    "witten-anomaly",
    "three-generations",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Machine-checked over any strictly ordered commutative ring `R`, `ℕ`, and `ℤ` (`0 sorry`, `0` `[Field]` or `Matrix` binders, zero global premise instances, standard axioms `[propext, Classical.choice, Quot.sound]`) in `QOU/StandardModel/ChiralMatterAnomalyExhaustionAndSMUniquenessBridge.lean` (`chiral_matter_anomaly_exhaustion_package`). The 128/120-dps numerical witness and LEP/LHC collider comparisons live in `rem:chiral-matter-anomaly-exhaustion-and-sm-uniqueness-comparison`.",
    },
  ],
});
