import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:nonabelian-koszul-and-generic-strand-pullback",
  title:
    "Parametric coupled-strand Koszul mapping-cone divisibility, cover-rank uniqueness, non-Abelian Casimir--Koszul screening, and universal asymptotic-freedom thresholds",
  lean: {
    ref: "qou:QOU.Core.NonAbelianKoszulAsymptoticFreedomAndDarkBaryonBridge.nonabelian_koszul_and_generic_strand_pullback_package",
    validation: "leanok",
  },
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/nonabelian_koszul_af_and_wdark_adm_probe.py",
    witness: [
      "computations/standard_model/generic-strand-pullback-bsm.witness.json",
      "computations/standard_model/nonabelian-koszul-af-and-wdark-adm.witness.json",
    ],
  },
  uses: [
    "def:standard-model",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "yang-mills1954",
    "gross-wilczek1973",
    "politzer1973",
    "georgi-quinn-weinberg1974",
  ],
  proofs: ["prf:nonabelian-koszul-and-generic-strand-pullback"],
  tags: [
    "koszul-duality",
    "asymptotic-freedom",
    "weinberg-angle",
    "casimir-operator",
    "confinement",
    "dark-baryon",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Machine-checked over arbitrary additive commutative groups, commutative rings, associative algebras, and strict linearly ordered commutative rings in `QOU/Core/NonAbelianKoszulAsymptoticFreedomAndDarkBaryonBridge.lean` (`nonabelian_koszul_and_generic_strand_pullback_package`, importing `QOU.Core.GenericStrandPullbackFoundations`; `0` `sorry`, `0` custom axioms, `0` `[Field]` binders, `0` `ℝ`/`ℂ`/`ℚ`, `0` global premise instances). Certified to 85 decimal places (`q0Anchor = 'proton'`, `selected = 'none'`, `0` float64) in `computations/standard_model/generic-strand-pullback-bsm.witness.json` and `computations/standard_model/nonabelian-koszul-af-and-wdark-adm.witness.json`.",
    },
  ],
});
