import { proof } from "../../schema/builders";

export default proof({
  label: "prf:em-coupling-fixed-point",
  title:
    "Proof that $\\alpha_{EM}$ is a root of the self-consistent fixed-point cubic (conditional on the $B_3(\\mathbb{C})$ $\\mathcal{O}(\\alpha^2)$ normalization)",
  uses: [
    "prop:em-coupling-fixed-point",
    "meqou-standard-model:prop:em-coupling-projection",
    "conj:photon-ir-zero-mode-bring",
    "meqou-geometry-and-mass:prop:hyperbolic-surface-harmonic-area-ratio",
  ],
  lean: {
    ref: "qou:QOU.ArchimedeanUniverse.alpha_em_is_fixed_point_root",
    validation: "not_checked",
  },
});
