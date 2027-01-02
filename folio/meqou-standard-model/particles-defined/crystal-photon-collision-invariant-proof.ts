import { proof } from "../../schema/builders";

export default proof({
  label: "prf:crystal-photon-collision-invariant",
  title: "Proof of the hidden collision invariant of a photon on a three-site crystal",
  uses: ["prop:crystal-photon-collision-invariant", "def:photon", "meqou-foundations:def:probe-increment"],
  lean: { ref: "qou:QOU.Observations.CrystalPhotonCollision.crystal_photon_collision_invariant" },
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): QOU.Observations.CrystalPhotonCollision" },
  ],
});
