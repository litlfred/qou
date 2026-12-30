import { proof } from "../../schema/builders";

export default proof({
  label: "prf:no-volume-mass-element",
  title: "Proof that no Hecke element completes the mass to a vacuum volume scale",
  uses: [
    "prop:no-volume-mass-element",
    "prop:vacuum-volume-scale-not-mass",
    "meqou-geometry-and-mass:prop:braid-trace-never-zero",
  ],
  lean: { ref: "qou:QOU.Torsion.NoVolumeMassElement.no_volume_mass_every_item" },
});
