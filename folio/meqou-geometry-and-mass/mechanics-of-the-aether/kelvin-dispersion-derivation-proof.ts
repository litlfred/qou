import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kelvin-dispersion-derivation",
  title: "Proof of the $q$-Laplacian eigenvalues and the large-$k$ estimate",
  lean: { ref: "qou:QOU.Transcendental.FluidDynamics.KelvinModes.kelvin_every_item" },
  uses: ["prop:kelvin-dispersion-derivation", "def:q-navier-stokes"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): zDq_monomial, zDq_monomial_twice, kelvin_dispersion_derivation, KelvinDispersionContext" },
  ],
});
