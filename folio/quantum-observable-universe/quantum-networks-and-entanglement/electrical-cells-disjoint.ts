import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electrical-cells-disjoint",
  title: "The cells of the electrical group are disjoint",
  lean: { ref: "qou:MathlibExt.Electrical.Cells.eq_of_evalWord_eq",
    validation: "not_checked",
  },
  uses: ["prop:electrical-braid-relation"],
  cites: ["lam-pylyavskyy2015"],
  proofs: ["prf:electrical-cells-disjoint"],
  tags: ["electrical-network", "electrical-group", "reduced-word", "bruhat-cell", "relative-position"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/Electrical/ElectricalCells.lean, no sorry and no axiom. Item 1 is MathlibExt.Electrical.Cells.eq_of_evalWord_eq; item 2 is MathlibExt.Electrical.Cells.evalWord_injective; the closing sentence on positive parameters is Cells.proposition_4_2 (same file). Not stated here, same cluster: ElectricalCellRegular.lean (exists_isRegular_param: the parameters are regular functions of the product), ElectricalEfficient.lean with EfficientPerm.lean (eq_of_map_evalWord_eq, map_evalWord_injective: the algebraic part of Lam–Pylyavskyy Theorem 4.5 for efficient permutations). The topological half of Proposition 4.2 is QOU.Transcendental.MathlibExt.ElectricalCellHomeo." },
  ],
});
