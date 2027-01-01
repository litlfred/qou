import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:topological-mass-upper-bound",
  title: "Upper bound for the topological decomposition of mass",
  tags: ["mass", "topological-decomposition", "descent-involution", "upper-bound"],
  lean: {
    ref: "qou:QOU.Torsion.TopologicalMassBoundData.mass_le",
    validation: "not_checked",
  },
  uses: [
    "def:mass-identity",
    "meqou-foundations:def:brane-boundary",
    "meqou-foundations:prop:descent-eigenspaces",
    "meqou-foundations:def:descent-involution",
    "lem:topological-mass-cat-transient",
  ],
  proofs: ["prf:topological-mass-categorical"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-11",
      body: "Hypotheses stated (result-completeness drain, owner standing rule 2026-12-11, rule 2: a hidden hypothesis is stated in the statement). The old statement wrote `m(ϱ) ≤ ‖tr_desc‖ + Σ‖tr_trans‖`, but the mass lies in the ground ring R, which has no order or norm, and the proof used two further unstated facts: the transient split over the centres (K) and `m(ϱ) = tr(α)` (T). The statement now names (K), (T) and the archimedean transcription (N) `φ : R → K` into a normed ring. Lean: `QOU.Torsion.TopologicalMassBoundData` bundles (N), (T), (K); `mass_split` proves the trace split in R by linearity, and `mass_le` is the bound (axioms propext, Classical.choice, Quot.sound; compiled 2026-12-11).",
    },
    {
      kind: "note",
      date: "2026-11-20",
      body: "Scope of the Lean. `QOU.Torsion.mass_upper_bound_localised` formalises only the norm step: given the trace value split as descended part plus a finite sum of transient parts, the norm is at most the sum of the norms. It holds over any seminormed additive commutative group and is sorry-free (lean-direct exit 0; axioms propext, Classical.choice, Quot.sound). The same file proves `transient_trace_eq_zero_of_global_compat` (sorry-free; axiom propext only). If the trace is compatible with descent on the whole algebra, every transient trace is zero. The equality of `conj:topological-mass` would then hold with no transient contribution, so a nonzero transient term needs compatibility on the descended subalgebra only, which is the form `lem:topological-mass-cat-descended` uses. The equality's common-ray characterisation is `mass_decomposition_eq_iff` (PR #8581). Since 2026-12-11 the split is proved in R from (K) and (T) by `TopologicalMassBoundData.mass_split`; (K) is the hypothesis of [lem:topological-mass-cat-transient](#lem:topological-mass-cat-transient).",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): Equality for trace values is prop:topological-mass-jet-level and item 3 of prop:topological-mass." },
  ],
});
