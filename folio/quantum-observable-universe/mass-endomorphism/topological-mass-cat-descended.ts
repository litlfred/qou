import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:topological-mass-cat-descended",
  lean: { ref: "qou:QOU.TopologicalMass.CatDescended.cat_descended_trace_eq",
    validation: "not_checked",
  },
  title: "Trace of the descended term",
  tags: ["descent", "categorical-trace", "ascent-embedding", "mass"],
  uses: ["lem:topological-mass-cat-eigenspace", "def:descent-involution", "def:mass-identity"],
  proofs: ["prf:topological-mass-cat-descended"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Narrowed (owner standing rule 2026-12-11: partly broken → keep the proved part, the rest → conjecture). The old statement ‖tr(τ̂ₙ(α))‖ = 𝔪(ϱ₀) was ill-typed: by def:mass-identity the mass is ∫_A ∘ Ψ ∘ ϱ₀ ∈ R with no norm and no trace. The result is now the R-valued trace identity tr(τ̂ₙ(α)) = trₙ(𝔡_{n+1}(α)), proved in cat_descended_trace_eq (and cat_descended_trace_eq_of_descent). The identification 𝔡_{n+1}(α) = α₀ with the base-level integrand is conj:topological-mass-cat-descended-base.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (updated 2026-12-11).** The result is now the trace identity of `cat_descended_trace_eq`, over a generic commutative ring R with finite free modules; the ℝ-valued opaque carriers of `cat_descended_is_base_mass` in the same module are not used by it.",
    },
  ],

});
