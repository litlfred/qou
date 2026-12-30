import { remark } from "../../schema/builders";

/**
 * Comparison of the constituent magnetic ratio and g_A for the undeformed
 * one-body operator. Measured values enter only here (comparison boundary).
 */
export default remark({
  label: "rem:magnetic-axial-g-tension",
  title: "The magnetic ratio and the axial coupling ask for different elements",
  interprets: "prop:magnetic-axial-joint-closure",
  uses: ["def:constituent-magnetic-moment"],
  cites: ["codata2022", "pdg2024"],
  computation: {
    engine: "mpmath",
    script: "computations/probes/magnetic_moment_definition/magnetic_moment_definition_probe.py",
    witness:
      "computations/probes/magnetic_moment_definition/magnetic-moment-definition.witness.json",
    status: "verified",
  },
  tags: ["magnetic-moment", "axial-coupling", "comparison"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "The ratio inversion here uses the q^2 = 1 neutron formula. Under the restated conj:shared-spin-isospin-element (owner card 2026-12-15, \"Add proposition, fix mu_n\") the neutron reads -q^2 G, and G from the ratio is (r - 1)/(3(1 + q^2 r)) (Lean: NucleonMagneticMoment.G_of_ratioQ). The numbers in this block are not yet recomputed with that form." },
    { kind: "status", date: "2026-12-23", body: "Citation corrected (owner, 2026-12-23): the numbers here use the undeformed one-body operator of def:constituent-magnetic-moment, whose neutron element is -G (Lean: NucleonTwoSectorState.twoSector_reads_one_G), not conj:shared-spin-isospin-element, whose neutron element is -q^2 G. No number changes." },
  ],
});
