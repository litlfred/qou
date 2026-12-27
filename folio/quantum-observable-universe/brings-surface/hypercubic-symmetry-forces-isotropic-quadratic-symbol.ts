import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hypercubic-symmetry-forces-isotropic-quadratic-symbol",
  title: "A quadratic momentum symbol invariant under the four-dimensional hypercubic group is isotropic, while permutations alone allow an anisotropic term and anisotropy first appears at quartic order",
  lean: { ref: "qou:QOU.StandardModel.NilssonThomasChamberAndIsotropicTotality.b4_forces_isotropic_euclidean_symbol" },
  uses: ["thm:bring-s5-isotropy-and-lattice-greens-pole"],
  tags: ["isotropy", "hypercubic-group", "lattice-symbol", "long-wavelength"],
  proofs: ["prf:hypercubic-symmetry-forces-isotropic-quadratic-symbol"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster M part 3). Covers NilssonThomasChamberAndIsotropicTotality. Any commutative ring in which 2 is cancellable. Sorry-free, no measured value." },
  ],
});
