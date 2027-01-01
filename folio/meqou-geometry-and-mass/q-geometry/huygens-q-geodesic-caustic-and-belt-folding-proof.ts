import { proof } from "../../schema/builders";

export default proof({
  label: "prf:huygens-q-geodesic-caustic-and-belt-folding",
  of: "prop:huygens-q-geodesic-caustic-and-belt-folding",
  title:
    "Proof of the Huygens $q$-geodesic, focal caustic, and tetrahedral belt-folding proposition",
  uses: [
    "prop:huygens-q-geodesic-caustic-and-belt-folding",
    "meqou-foundations:def:categorical-reeb",
    "meqou-foundations:prop:jet-prolongation",
    "prop:electrical-network-constructive-strata",
  ],
  lean: {
    ref: "qou:QOU.Core.HuygensQGeodesicAndTetrahedralReggeBridge.bring_shell_binding_and_tet_belt_magic_bridge",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free by item in `QOU/Core/HuygensQGeodesicAndTetrahedralReggeBridge.lean`: Item 1 (`bernoulli_cycloid_snell_geodesic_law`, `bernoulli_snell_implies_cleared_cycloid_ode`), Item 2 (`fermat_kite_tail_first_variation_zero`, `jacobi_nonconjugate_unique_min`, `jacobi_caustic_morse_nullity_pos`), Item 3 (`qReeb_geodesic_dressing_split`), Item 4 (`chebT_chebU_step_identities`, `rotPow_eq_cheb`, `five_tet_regge_gap_ordered_field`), Item 5 (`three_mul_hoCumulative_eq`, `derivedNuclearMajorShellCap_eq_of_four_le`, `derivedNuclearMagicClosure_eq_hoCumulative_add_intruder`, `bring_shell_binding_and_tet_belt_magic_bridge`).",
    },
  ],
});
