import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bar-even-ladder-variable",
  title: "A kernel is bar-even exactly when its ladder is clean in $q\\,u$, not in $u$",
  uses: ["prop:q-beta-bar-even-kernel-invariant"],
  lean: { ref: "qou:QOU.MassTheory.BarEvenLadderVariable.bar_even_ladder_variable" },
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New proposition (bean qou-zm9b). It settles the criterion that prop:q-beta-bar-even-kernel-invariant once asserted, that a clean ladder in u exists if and only if the kernel is bar-even: false for u, true for q u. Lean works over a commutative ring without additive torsion in which b(1) is a unit.", see: "docs/audits/2026-12-27-bar-even-ladder-variable.md" },
  ],
  tags: ["q-beta", "precision-ladder", "bar-involution", "kernel-invariant"],
});
