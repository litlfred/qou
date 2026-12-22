import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:wigner-coefficient-from-channel-split",
  lean: {
    ref: "qou:QOU.Nuclear.NucleonPairSums.contact_energy_of_state",
  },
  title:
    "The isospin coefficient of the contact energy from the spin--isospin channel split",
  uses: [
    "prop:spin-isospin-edge-channel-split",
  ],
  cites: [
    "wigner1937",
  ],
  proofs: ["prf:wigner-coefficient-from-channel-split"],
  tags: [
    "wigner-su4",
    "spin-isospin",
    "symmetry-energy",
    "bond-network",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Owner cards 2026-12-11: \"Yes, derive κ_W then 3 arms (Recommended)\"; \"derive.  not fit\"; edge-weight reading \"Yes, that reading (Recommended)\". Bean qou-8d6i. Proved over a commutative ring in `QOU/Nuclear/WignerCoefficientFromChannelSplit.lean` (`even_projector_split`, `contact_energy`, `kappa_W_from_edge_weights`; 0 `sorry`, standard axioms, no division). The pair-sum identities (Dirac exchange identity; transposition class sum acts by content) are proved for every nucleon state in `QOU/Nuclear/NucleonPairSums.lean`. Contact counting is the owner's edge-weight reading applied to a whole nucleus. Results resting on it are Conditional on that reading.",
    },
  ],
});
