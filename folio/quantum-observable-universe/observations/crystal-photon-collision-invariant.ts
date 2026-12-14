import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:crystal-photon-collision-invariant",
  title:
    "A photon collision on a three-site crystal preserves a hidden $q$-tower invariant",
  lean: {
    ref: "qou:QOU.Observations.CrystalPhotonCollision.crystal_photon_collision_invariant",
    validation: "not_checked",
  },
  uses: [
    "def:observation",
    "def:photon",
    "rem:lattice-layout",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body:
        "Owner question (project thread 2026-11-28): is a coherent structure on the $q$ tower, " +
        "not in the observable, an invariant of particle collisions up to some energy, " +
        "and is this where resonance sits at $q^1$ and higher? Proved in the Lean module " +
        "`QOU/Observations/CrystalPhotonCollision.lean` (sorry-free, standard axioms). " +
        "The resonance rule for $N > 3$ sites (zero mode $q^2$ above the band, resonance at " +
        "$q^2$ a nontrivial $N$-th root of unity) was checked by exact symbolic computation " +
        "for $N \\le 5$ only and is not proved. Definitions agreed with the threads on " +
        "exceptional-divisor collisions and on $\\gamma\\gamma$ endpoint confinement: elastic " +
        "collisions preserve every block character, so they never change confinement.",
    },
  ],
  tags: ["crystal", "photon", "collision", "observation", "resonance", "intent"],
});
