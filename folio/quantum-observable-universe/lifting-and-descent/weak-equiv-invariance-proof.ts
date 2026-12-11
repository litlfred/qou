import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weak-equiv-invariance",
  title: "Proof of Weak equivalence invariance of physical states",
  uses: ["prop:weak-equiv-invariance", "prop:vacuum-state", "lem:descent", "prop:cosimplicial-crossed-groupoid", "def:direct-limit-algebra"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration `QOU.Torsion.WeakEquiv.weak_equiv_invariance_of_descent` checks the one-step and zigzag arguments for any family of level functionals and maps, taking the two conditional inputs named in the proof as hypotheses." },
  ],
});
