import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mu-tau-plaquettes-opposite",
  title: "If two columns of a three-by-three complex matrix are orthogonal, swapping the mu and tau rows flips the sign of the Jarlskog plaquette",
  lean: { ref: "qou:QOU.StandardModel.F10OctantLeptogenesisSymmetryBridge.pmns_mu_tau_exchange_flips_octant_and_jarlskog" },
  uses: ["prop:mu-tau-reflection-from-conjugation"],
  tags: ["pmns", "jarlskog", "mu-tau", "unitarity"],
  proofs: ["prf:mu-tau-plaquettes-opposite"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r, F-M bridge bundles mined by owner tap). Covers F10OctantLeptogenesisSymmetryBridge (only the statement cited; the module's other readings are not part of this block). Commutative ring; complex numbers as pairs (real part, imaginary part). Only orthogonality of columns 2 and 3 is assumed. Sorry-free, no measured value." },
  ],
});
