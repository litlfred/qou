import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:ideal-tetrahedron-volume",
  title: "The volume of an ideal tetrahedron is the Bloch–Wigner function of its shape, and the regular one has the largest volume",
  lean: { ref: "qou:QOU.HyperbolicVolume.ideal_tetrahedron_volume", validation: "not_checked" },
  proofs: ["prf:ideal-tetrahedron-volume"],
  uses: ["thm:kummer-bloch-wigner-identity"],
  cites: ["milnor1982"],
  tags: ["hyperbolic-volume", "ideal-tetrahedron", "lobachevsky", "bloch-wigner"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean `qou-vidt`. Lean, sorry-free, no axiom beyond Lean's standard three. `ideal_tetrahedron_volume` (module `QOU.Transcendental.HyperbolicVolume.IdealTetrahedronVolume`) puts the four items and the properties of $\\Lambda$ and $D$ into one statement. The steps of the proof: `Lob_eq_neg_integral`, `Lob_add_pi`, `Lob_duplication`; `idealTet_infty_eq`; `vol_above`, `lintegral_fanTri`, `lintegral_triangle`, `vol_idealTetrahedron`; `vol_idealTetrahedron_eq_blochD`, `vol_idealTet_infty`; `vol_idealTet_map_add`, `vol_idealTet_bInv`, `vol_idealTet`; `vol_idealTet_eq_zero_of_det`; `abs_blochD_eq_iff`, `vol_idealTet_le`, `injective_of_vol_idealTet_eq`, `vol_idealTet_eq_iff`. The set is `idealTet`, the function $D$ is `blochD`, defined by the dilogarithm formula; the form with angles is `blochD_eq_lob`.",
    },
  ],
});
