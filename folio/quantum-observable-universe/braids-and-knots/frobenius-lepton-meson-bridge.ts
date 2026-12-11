import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:frobenius-lepton-meson-bridge",
  title:
    "Frobenius restriction: $V_{(2,1)} \\!\\downarrow_{H_2} = V_{(2)} \\oplus V_{(1,1)}$",
  lean: { ref: "qou:QOU.BraidsAndKnots.frobenius_lepton_meson_bridge" },
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Fail-drain 2026-12-11: lean.ref is now `frobenius_lepton_meson_bridge` (sibling .lean), which bundles `mesonStandard_restrict_equiv` (the $H_2$-isomorphism), `leptonSym_to_anti_hom_eq_zero` (Schur), `sigma2_preserves_H2_summands_iff_b_eq_zero` (decoupling iff $b = 0$, for the Hoefsmit entries of `HoefsmitStandardParams`) and `finrank_frobenius_lepton_meson_eq_one` (rank one on both sides of the restriction-coinduction adjunction). The earlier ref `standard_restricts_to_both_leptons` read multiplicities off the lookup table `branchingH3H2`; it is kept." },
  ],
  uses: ["prop:c-equals-bar-iff-all-1dim"],
  cites: [
    "wenzl1988c",
    "jones1987",
  ],
  tags: [
    "frobenius-reciprocity",
    "branching",
    "lepton",
    "meson",
    "standard-representation",
    "entanglement",
    "hoefsmit",
  ],
});
