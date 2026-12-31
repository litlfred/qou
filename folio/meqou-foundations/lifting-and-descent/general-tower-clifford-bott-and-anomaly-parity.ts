import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:general-tower-clifford-bott-and-anomaly-parity",
  title:
    "General-tower Clifford spinor dimensions, Bott mod-$8$ reality--chirality exhaustion, and characteristic-polygon parity across $d = 1 \\dots 9$",
  lean: {
    ref: "qou:QOU.Foundations.GeneralTowerCliffordBottSpinor.general_tower_clifford_bott_and_anomaly_parity_package",
    validation: "leanok",
  },
  uses: [
    "prop:brane-boundary",
    "def:aether-parameter",
  ],
  cites: [
    "atiyah1971",
    "witten1984",
    "alvarez-gaume-moore-vafa1986",
  ],
  proofs: ["prf:general-tower-clifford-bott-and-anomaly-parity"],
  tags: [
    "clifford-algebra",
    "bott-periodicity",
    "spinor",
    "chirality",
    "anomaly-parity",
    "brane-tower",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Machine-checked over `ℕ` and any strict linearly ordered commutative ring `R` (`0 sorry`, `0` `[Field]` or `Matrix` binders, zero global instances, standard axioms `[propext, Classical.choice, Quot.sound]`) in `QOU/Foundations/GeneralTowerCliffordBottSpinorAndAnomalyParityBridge.lean` (`general_tower_clifford_bott_and_anomaly_parity_package`). Kept strictly particle-free in Volume IA (`lifting-and-descent`); the 130-dps numerical census and Tier-2 continuum index comparison live in Volume IV (`rem:general-tower-clifford-bott-and-anomaly-parity-comparison`).",
    },
  ],
});
