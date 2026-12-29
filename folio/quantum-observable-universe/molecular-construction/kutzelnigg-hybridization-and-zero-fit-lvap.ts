import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kutzelnigg-hybridization-and-zero-fit-lvap",
  title:
    "Cleared $H_3(q)$ Wedderburn covalent baseline, Kutzelnigg inner-$p$-core hybridization switch, and weight-$3$ Bloch-$B_3$ nilpotent jet",
  lean: {
    ref: "qou:QOU.PreTranscription.MolecularHybridizationAndBlochB3Jet.kutzelnigg_sp3_crossover_dichotomy",
    validation: "trivial",
  },
  computation: {
    engine: "python",
    status: "verified",
    script: "computations/probes/molecular_lvap_h2s_and_bloch_b3_probe.py",
    witness: [
      "computations/probes/molecular-lvap-h2s-and-bloch-b3-probe.witness.json",
    ],
  },
  uses: [
    "prop:shell-capacity-self-square",
    "def:h2o-molecular-braid",
    "prop:h2o-bond-angle-shift",
    "prop:symmetric-block-domain-weight",
  ],
  cites: [
    "kutzelnigg1984",
    "pauling1931",
    "pauling1932",
    "suslin1991",
    "goncharov1995",
  ],
  proofs: ["prf:kutzelnigg-hybridization-and-zero-fit-lvap"],
  tags: [
    "hybridization",
    "kutzelnigg",
    "water-latent-heat",
    "H2S",
    "bond-angle",
    "bloch-group",
    "trilogarithm",
    "pre-transcription",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean `kutzelnigg_sp3_crossover_dichotomy` is elementary order arithmetic: the inner-core term is `(n − 2)[3]_q`, which is `0` at `n = 2` and at least `3` for `n ≥ 3` because `[3]_q ≥ 3` when `q q⁻¹ = 1`; the hybridisation reading is not derived. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d." },
    {
      kind: "status",
      date: "2026-12-08",
      body: "Machine-checked at Stage T2 (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `⅟n`, `0` `classical`, `0` `Matrix`/`ModuleCat` in `QOU/PreTranscription/MolecularHybridizationAndBlochB3Jet.lean`). Verified to 85 dps (`0` float64, `0` non-exact compute tokens) in `computations/probes/molecular-lvap-h2s-and-bloch-b3-probe.witness.json` (bean `qou-ac4d`).",
    },
  ],
});
