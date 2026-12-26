import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dirac-sommerfeld-levels-from-radial-pair",
  title: "The Dirac–Sommerfeld levels from the radial Dirac pair",
  lean: { ref: "qou:QOU.Observations.DiracCoulombStates.dirac_level",
    validation: "not_checked",
  },
  uses: ["prop:coulomb-ladder-from-radial-equation", "prop:dirac-coulomb-first-order"],
  cites: ["dirac1928", "bethesalpeter1957"],
  proofs: ["prf:dirac-sommerfeld-levels-from-radial-pair"],
  tags: ["hydrogen", "dirac", "fine-structure", "radial-equation", "laguerre-polynomial", "quantisation", "classical-recovery"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Observations Lean module with no block (bean qou-qzlg, epic qou-qm2d). Module: lean/QOU/Observations/DiracCoulombStates.lean, no sorry and no axiom; part 4 is lean/QOU/Observations/DiracCoulombExpansion.lean, no sorry and no axiom. Part 1 is dirac_level, built from indicial, rate_sq, next_order and dirac_ladder; part 2 is diracPair_states and states_ne_zero; part 3 is ground_kappa and ground_kappa_neg; part 4 is DiracCoulombExpansion.level4_eq with level4_sq and nu_sq. The classical-recovery remark on the averaged fine-structure terms is lean/QOU/Observations/CoulombFineStructure.lean: shift_upper (j + ½ = ℓ + 1), shift_lower (j + ½ = ℓ), shift_S (ℓ = 0, contact term), namespace QOU.Observations.CoulombRadialLadder, each proving (j + ½)·shift8 = (3(j + ½) − 4N)p⁴⟨1⟩ with N = n + ℓ + 1; and DiracCoulombExpansion.shift_is_alpha_four (pM = α turns it into M⁴κ·8δE = α⁴(3κ − 4M)). In the Lean the three averaged operators are inputs (the module docstring says they come from the reduction of the Dirac operator); they are not derived there from prop:dirac-coulomb-first-order. Not part of the statement." },
  ],
});
