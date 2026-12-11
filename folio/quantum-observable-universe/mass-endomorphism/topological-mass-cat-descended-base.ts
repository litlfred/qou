import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:topological-mass-cat-descended-base",
  title: "The descended mass integrand is the base-level mass integrand",
  tracking: ["qou-tmdb"],
  uses: ["lem:topological-mass-cat-descended", "def:mass-identity", "def:descent-involution"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from lem:topological-mass-cat-descended (owner standing rule 2026-12-11: partly broken → narrow + conjecture the rest). Its proof sketch said this identification is not proved; it needs a definition of the base-level descent ϱ₀ for which compression by rₙ, ℓₙ commutes with (∫_A ⊗ id) ∘ Δ. Tracking bean qou-tmdb.",
    },
  ],
  tags: ["descent", "categorical-trace", "mass"],
});
