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
      body: "Explicit `[Conditional]` hypothesis carrier for the self-consistent `2,542`-nuclide binding (`3.34%` mean / `2.93%` median / `2.51%` weighted on $O_h$ vertex-centred stars; `3.26%` mean / `2.82%` median / `2.36%` weighted on $T_d$ central-$K_4$ barycentre stars) and `1,009`-transition composite $Q_{\\beta^-}$ (`38.0%` median with `979 / 1,009` exothermic on $O_h$ stars; `26.7%` median with `1,009 / 1,009` exothermic on $T_d$ stars) functional evaluated in `computations/probes/simplicial_hodge_binding_and_composite_qbeta_probe.py` (bean `qou-5p1k`). Zero fitted parameters.",
    },
  ],
});
