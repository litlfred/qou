import { proof } from "../../schema/builders";

export default proof({
  label: "prf:surface-symmetry-skin-and-alpha-quartet",
  title:
    "Proof of the two-channel symmetry-skin, Fock--Slater neutron-skin, $k \\in \\{1, 2\\}$ orthogonality, and four-body $K_4$ quartet peel laws",
  of: "thm:surface-symmetry-skin-and-alpha-quartet",
  uses: [
    "thm:surface-symmetry-skin-and-alpha-quartet",
    "meqou-foundations:def:aether-parameter",
    "def:borromean-baryon",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.SurfaceSymmetrySkinAndAlphaQuartet.surface_symmetry_skin_and_alpha_quartet_package",
    validation: "leanok",
  },
});
