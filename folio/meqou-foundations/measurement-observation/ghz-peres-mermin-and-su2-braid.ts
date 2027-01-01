import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:ghz-peres-mermin-and-su2-braid",
  title:
    "GHZ three-party deterministic nonlocality, Peres--Mermin $3 \\times 3$ state-independent contextuality, and $\\mathrm{SU}(2)$ entanglement-braid Yang--Baxter gates",
  lean: {
    ref: "qou:QOU.StandardModel.GHZMerminPeresContextualityAndEntanglementBraidBridge.ghz_peres_mermin_and_su2_braid_package",
    validation: "leanok",
  },
  uses: [
    "rem:observation-braid",
    "meqou-standard-model:prop:crystal-photon-collision-invariant",
  ],
  cites: [
    "kauffman-lomonaco-2007",
    "kauffman-lomonaco-2016",
  ],
  proofs: ["prf:ghz-peres-mermin-and-su2-braid"],
  tags: [
    "ghz",
    "peres-mermin",
    "contextuality",
    "yang-baxter",
    "entanglement-braid",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Machine-checked over any strictly ordered commutative ring `R` and any non-commutative ring `A` (`0 sorry`, `0` `[Field]` or `Matrix` binders, zero global premise instances, standard axioms `[propext, Classical.choice, Quot.sound]`) in `QOU/StandardModel/GHZMerminPeresContextualityAndEntanglementBraidBridge.lean` (`ghz_peres_mermin_and_su2_braid_package`). The 128/120/85-dps dual-engine witness and Pan (2000) / Kirchmair (2009) experimental comparisons live in `rem:ghz-peres-mermin-and-su2-braid-comparison`.",
    },
  ],
});
