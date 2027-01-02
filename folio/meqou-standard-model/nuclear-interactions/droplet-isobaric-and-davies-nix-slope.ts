import { definition } from "../../schema/builders";

export default definition({
  label: "def:droplet-isobaric-and-davies-nix-slope",
  renamedFrom: ["conj:droplet-isobaric-and-davies-nix-slope"],
  title:
    "Diffuse-charge Coulomb energy, droplet symmetry energy and damped prolate shape in the binding energy of heavy nuclei",
  lean: { ref: "qou:QOU.Nuclear.DropletIsobaricAndSlopeLaws.DropletIsobaricAndDaviesNixSlopeClass" },
  uses: [
    "prop:droplet-skin-ratio-free",
    "thm:droplet-isobaric-and-davies-nix-slope-laws",
    "def:prolate-fcc-quadrupole-wkb",
    "meqou-foundations:prop:quadrupole-axisymmetric-jet-shape-factors",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: ["davies-nix1976", "myers-swiatecki1969", "danielewicz2003", "bohr-wheeler1939"],
  tags: [
    "nuclear-binding",
    "alpha-decay",
    "coulomb-energy",
    "droplet-model",
    "symmetry-energy",
    "quadrupole-deformation",
    "model-choice",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 14:29Z (\"Yes, with spherical floor, open PR\"): item 3 takes the proved deformation cost -(5/4 pi) C_2 beta_2^2 in place of the gain (1/2) C_2 beta_2^2, so the sign and size of the deformation term are no longer a choice, and three choices remain." },
    { kind: "status", date: "2027-01-02", body: "Restated under the owner's rule of 2027-01-01 (a choice of the model becomes a definition; the accuracy rows that rest on it are Selected). Kind conjecture -> definition; no computed number changed. Bean qou-9gk7. The Lean class holds the positive scales and q > 1 only: it does not hold the surface ratio's origin, the charge width, the damping or the sign of the deformation term; it has no instance. The previous text said that the (111) broken-bond count fixes the surface ratio; the count is 3 of 12, and no argument takes it to 9/(4 q_0). The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/nuclear-two-conjectures-2027-01-02/`. Witness: computations/nuclear/davies-nix-droplet-qalpha-slope.witness.json." },
  ],
});
