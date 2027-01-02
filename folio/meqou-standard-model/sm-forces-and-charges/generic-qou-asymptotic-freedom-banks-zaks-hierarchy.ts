import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:generic-qou-asymptotic-freedom-banks-zaks-hierarchy",
  title:
    "Generic $(r_V, N_g)$ Caswell--Jones two-loop beta coefficients, Banks--Zaks conformal phase boundaries, and $\\mathrm{SU}(7)_{\\mathrm{dark}}$ confinement-scale obstruction",
  lean: {
    ref: "qou:QOU.StandardModel.GenericQOUAsymptoticFreedomBanksZaksAndHierarchyBridge.generic_qou_asymptotic_freedom_banks_zaks_and_hierarchy_package",
  },
  uses: [
    "thm:nonabelian-koszul-and-generic-strand-pullback",
    "def:standard-model",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "gross-wilczek1973",
    "politzer1973",
    "caswell1974",
    "jones1974",
    "yang-mills1954",
  ],
  proofs: ["prf:generic-qou-asymptotic-freedom-banks-zaks-hierarchy"],
  tags: [
    "asymptotic-freedom",
    "banks-zaks",
    "conformal-window",
    "dimensional-transmutation",
    "beyond-standard-model",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Machine-checked over any strictly ordered commutative ring `R` (`0 sorry`, standard Lean axioms `[propext, Classical.choice, Quot.sound]`, zero `[Field]` or `Matrix` binders) in `QOU/StandardModel/GenericQOUAsymptoticFreedomBanksZaksAndHierarchyBridge.lean` (`generic_qou_asymptotic_freedom_banks_zaks_and_hierarchy_package`). Companion 130/90-dps phase-diagram, two-loop hierarchy, and non-fitted `SU(7)_dark` UV-coupling census live in Volume III (`rem:generic-qou-asymptotic-freedom-banks-zaks-hierarchy-comparison`).",
    },
  ],
});
