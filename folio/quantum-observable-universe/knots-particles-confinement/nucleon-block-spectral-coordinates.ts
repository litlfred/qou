import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nucleon-block-spectral-coordinates",
  title: "Spectral coordinates of nucleon blocks and their linear relations",
  defines: ["nucleon-spectral-coordinate"],
  tags: [
    "nucleon",
    "hecke-algebra",
    "two-row",
    "schur-weyl-duality",
    "characteristic-polynomial",
    "chebyshev",
  ],
  lean: { ref: "qou:QOU.Nuclear.NucleonSpectralVariety.blockTrace_eq_chebP",
    validation: "not_checked",
  },
  uses: ["def:nucleon-hecke-element"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-05",
      body:
        "Sorry-free (lean-direct exit 0, `#print axioms` shows only propext, Classical.choice, Quot.sound). " +
        "Lean: `QOU.Nuclear.NucleonSpectralVariety` — `trace_pow_eq_chebP` (part 1), " +
        "`det_list_prod_of_det_eq_neg_one` (part 2), `trace_kronecker_pow` and `blockTrace_eq_chebP` " +
        "(part 3), `blockTrace_perm` (part 4), `linear_relation_A2` … `linear_relation_A5` and " +
        "`nucleon_character_jet_vanishes`, `charB_coup` and `trace_jet_relation` (part 5, every A; " +
        "`coup_eq_M` matches the Clebsch–Gordan multiplicities with the path counts M for every A, via " +
        "`coupleStep_one`, `coupleStep_three` and `coup_eq_couple`; `spectral_variety.py` (V2) also checks them to A = 10). The Clebsch–Gordan rule for characters " +
        "`U_mul_U` and the fusion identity `charB_mul_charB` are the theorems behind `cluster_fusion.py`. Owner request 2026-12-04 " +
        "(thread \"Extract nucleon blocks for fast compute\").",
      see: "computations/probes/nucleon_blocks/README.md",
    },
  ],
});
