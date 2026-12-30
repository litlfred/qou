import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:huygens-q-geodesic-caustic-and-belt-folding",
  lean: { ref: "qou:QOU.QuantumNetworks.huygens_q_geodesic_caustic_and_belt_folding" },
  title:
    "Huygens $q$-geodesic stationarity, focal caustic nullity, and the Chebyshev--Regge bridge from single-hinge folds to tetrahedral belt closures",
  uses: [
    "meqou-foundations:def:categorical-reeb",
    "meqou-foundations:def:categorical-dirac-operator",
    "meqou-foundations:def:categorical-q-reeb-flow",
    "meqou-foundations:prop:jet-prolongation",
    "meqou-foundations:prop:electrical-collision-rewrite-bridge",
    "prop:electrical-network-constructive-strata",
  ],
  cites: [
    "huygens1673",
    "arnold-gusein-zade-varchenko1988",
    "regge1961",
    "mayer1949",
    "haxel-jensen-suess1949",
    "arnold-gusein-zade-varchenko1985",
  ],
  proofs: ["prf:huygens-q-geodesic-caustic-and-belt-folding"],
  tags: [
    "huygens-principle",
    "q-geodesic",
    "focal-caustic",
    "reeb-flow",
    "chebyshev",
    "regge-calculus",
    "magic-numbers",
    "torus-knot",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free, standard axioms (`0` `ℝ`/`ℂ` imports): `QOU/Core/HuygensQGeodesicAndTetrahedralReggeBridge.lean` (`bernoulli_cycloid_snell_geodesic_law`, `bernoulli_snell_implies_cleared_cycloid_ode`, `fermat_kite_tail_first_variation_zero`, `jacobi_nonconjugate_unique_min`, `jacobi_caustic_morse_nullity_pos`, `qReeb_geodesic_dressing_split`, `rotPow_eq_cheb`, `five_tet_regge_gap_and_six_tet_buckling_rat`, `five_tet_regge_gap_ordered_field`, `three_mul_hoCumulative_eq`, `derivedNuclearMajorShellCap_eq_of_four_le`, `derivedNuclearMagicClosure_eq_hoCumulative_add_intruder`, `bring_shell_binding_and_tet_belt_magic_bridge`) and sibling `huygens-q-geodesic-caustic-and-belt-folding.lean` (`QOU.QuantumNetworks.huygens_q_geodesic_caustic_and_belt_folding`). Downstream chapter links kept in metadata per strict reading order: ex:photon-wavefront (brings-surface), thm:huygens-abel-catalan-period-bridge (mass-theory), rem:torus-knot-shell-binding (predicted-spectra).",
    },
  ],
});
