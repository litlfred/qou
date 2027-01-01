import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:star-homogenized-one-cell-kinetic-binding",
  title:
    "Radial-star valence homogenization of the one-cell edge share complex with pion-sphere Fermi kinetic symmetry and Kramers singlet pairing",
  uses: [
    "thm:equatorial-polar-kinetic-and-simplicial-hodge",
    "conj:one-cell-edge-share-rule",
    "conj:three-strand-port-cap",
    "conj:linear-spectral-measure",
  ],
  cites: ["wigner1937", "danielewicz-lee2009"],
  tags: [
    "nuclear-binding",
    "beta-decay",
    "edge-share",
    "symmetry-energy",
    "pauli-exclusion",
    "pairing",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "Explicit `[Conditional]` hypothesis carrier for the self-consistent `2,542`-nuclide binding and `1,009`-transition composite $Q_{\\beta^-}$ functional; on the production mass table (site-sum Coulomb) it reads `13.30%` mean binding on $O_h$ vertex-centred stars and `13.25%` on $T_d$ central-$K_4$ barycentre stars against `15.92%` for the production baseline, with $Q_{\\beta^-}$ medians `75.4%` / `75.8%` against `189.6%` (`668` / `658` of `1,009` exothermic against `254`); on the 15 December 2026 ball-Coulomb table, kept as a labelled comparison arm (owner card 2026-12-27, issue #20862), the same arms read `3.34%` / `3.26%` binding and `38.0%` / `26.7%` $Q_{\\beta^-}$ median (`979` / `1,009` exothermic). The functional is evaluated in `computations/probes/simplicial_hodge_binding_and_composite_qbeta_probe.py` (bean `qou-5p1k`). Zero fitted parameters.",
    },
  ],
});
