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
  lean: { ref: "qou:QOU.Confinement.nucleon_block_spectral_coordinates",
    validation: "not_checked",
  },
  uses: ["def:nucleon-hecke-element"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "The remark after the proof is now proved in Lean (PR 18616, issue #18615): `character_nucleus_pow` in `QOU/Nuclear/NucleonBlockSpecht.lean`, over every commutative ring in which $q$ and the $1 - q^m$, $m \\neq 0$, are units, from Ram's character formula (`character_twoRow`). This replaces the words \"Not formalised\" in the caveat of 2026-12-08. Text changed on the owner's card of 2026-12-24." },
    { kind: "caveat", date: "2026-12-08", body: "Lean: QOU.Confinement.nucleon_block_spectral_coordinates states all five items, with the block trace nucleonBlockTrace defined with the coupling counts $M(j, r)$ (not an arbitrary weight): item 2 through p3_word and p21_word_det on the explicit $p_{21}$ matrices, item 5 for the block traces through nucleonBlockTrace_eq_sum and nucleonBlockTrace_jet_relation. Not formalised: that the block trace is the trace of $x^k$ on the Specht module $S^\\lambda$ (Gelfand-Tsetlin splitting and the Schur-Weyl identification of the two nucleon types with spins 3/2 and 1/2), a remark after the proof. Sorry-free; axioms propext, Classical.choice, Quot.sound." },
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
