import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:droplet-isobaric-and-davies-nix-slope",
  title:
    "Unscreened Davies--Nix Yukawa-folded Maxwell $1/r$ Coulomb, $(111)$ broken-bond $\\Lambda_{\\mathrm{FCC}}$ droplet neutron-skin stiffening, and Myers--\\'Swi\\k{a}tecki damped prolate heavy-$A$ binding slope",
  uses: [
    "thm:droplet-isobaric-and-davies-nix-slope-laws",
    "thm:radial-star-self-consistent-qalpha-and-prolate-wkb",
    "conj:prolate-fcc-quadrupole-wkb",
  ],
  cites: [
    "davies-nix1976",
    "myers-swiatecki1969",
    "danielewicz2003",
    "bohr-wheeler1939",
  ],
  tags: [
    "nuclear-binding",
    "alpha-decay",
    "coulomb-energy",
    "droplet-model",
    "symmetry-energy",
    "quadrupole-deformation",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Explicit `[Conditional]` hypothesis carrier (`DropletIsobaricAndDaviesNixSlopeClass` in `QOU/Nuclear/DropletIsobaricAndSlopeLaws.lean`, `0` global instances, bean `qou-w5n1`) packaging the zero-fit Davies--Nix (1976, Eq. 2.16) double-Yukawa-folded massless Maxwell $1/|r - r'|$ electrostatic energy ($a = \\bar\\lambda_\\pi / 2$), the $(111)$ broken-bond $\\Lambda_{\\mathrm{FCC}}$ droplet surface-to-volume symmetry ratio $\\kappa_{SS}(q_0) = \\tfrac{9}{4} q_0^{-1}$ with $\\mathrm{SU}(2)$ Wigner--Casimir $4 T(T + 1) = (N - Z)^2 + 2|N - Z|$, and Myers--Świątecki $\\exp(-\\theta^2)$ shell damping plus Bohr--Wheeler prolate relaxation $+\\tfrac{1}{2} C_2(Z, A)[\\beta_2^{\\mathrm{FCC}}(Z, N)]^2$ (witness `computations/nuclear/davies-nix-droplet-qalpha-slope.witness.json`).",
    },
  ],
});
