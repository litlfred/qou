import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-24", body: "`2026-08-30-context-classes-hand-adjudicated.lean` inhabits `DecayChannelContext` by setting `on_boundary := fun _ => True` and `[q_1, q_2] = [0, 0]`.", see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean" },
    { kind: "caveat", date: "2026-11-21", body: "The `lean.ref` theorem `decay_channel` proves less than existence and uniqueness of λ*(K, q). (1) Existence of λ* is not formalised. (2) Uniqueness is taken from the hypothesis `hsel` (off the boundary variety every minimiser equals `lamStar`), which is the LP-duality input of `conj:mass-coefficient-shadow-price` assumed, not derived. (3) The second conjunct is the intermediate value theorem for an arbitrary continuous `E : ℝ → ℝ`; `IsMinimiser`, `OnBoundary` and `E` are free parameters, not built from the atom. The Lean module docstring lists these gaps." },
  ],
  label: "prop:unstable-atom-decay-channel",
  title: "Uniqueness of the decay channel off the boundary variety",
  lean: { ref: "qou:BraidKnotOctonion.UnstableAtom.decay_channel",
    validation: "not_checked",
  },
  uses: ["def:unstable-atom", "conj:mass-coefficient-shadow-price", "def:knot-operator-energy"],
  tags: ["decay", "instability", "ilp", "phase-boundary"],
});
