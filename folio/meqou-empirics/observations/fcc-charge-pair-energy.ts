import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fcc-charge-pair-energy",
  title: "The energy of two charges on the face-centred cubic lattice",
  lean: { ref: "qou:QOU.Transcendental.Nuclear.FccPairEnergy.fcc_pair_energy" },
  proofs: ["prf:fcc-charge-pair-energy"],
  cites: ["watson1939-triple", "inoue1974", "mano1974", "joyce1998"],
  tags: ["coulomb", "fcc-lattice", "lattice-green-function"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Beans qou-jzsq and qou-nkm8: the proved part of two former conjectures, `conj:watson-fcc-thomson-blob-coulomb` and `conj:fcc-discrete-poisson-coulomb`. Lean, sorry-free: `FccPairEnergy.fcc_pair_energy` bundles (a) `fccG_zero` and the symmetry of the twelve neighbours, (b) `tendsto_fccG`, (c) `QOU.Nuclear.FccPairGroundState.exists_lt_of_poisson`, which holds over any ordered commutative ring. That `fccG` solves the equation is `poisson`, that it tends to zero is `LatticeGreen.tendsto_green`, and that it is the only such function is `Walk.eq_green_iff` through `fccG_fccPos`. The direct argument at the nearest neighbour is `QOU.Nuclear.FccPairGroundState.exists_lt_nearest`. Watson's integral is proved in `MathlibExt.WatsonFCC.watsonFCC`; the decay is `LatticeWalk.Decay.tendsto_green_fcc`." },
  ],
});
