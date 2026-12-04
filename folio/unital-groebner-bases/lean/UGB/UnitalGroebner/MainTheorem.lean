import UGB.GrobnerShirshov.NormalFormBasisProof
import Mathlib.LinearAlgebra.Projection

/-!
# Theorem 2 of *Unital Gröbner bases*, free-algebra case

Leitner–Pawloski, Theorem 2: for an ideal `I` of `A` with a unital Gröbner basis `𝒢`,
(1) `A/I ≅ Õ(𝒢)` as free `R`-modules and (2) `A = I ⊕ Õ(𝒢)`, where `Õ(𝒢)` is spanned by the
monomials not divisible by any leading monomial of `𝒢` (the reading of Theorem 2, note (c),
and of thesis erratum E3.3).

Proved here for `A = k⟨G⟩` the free algebra over a commutative ring `k`, with `𝒢` a rewriting
system whose leading coefficients are units and whose compositions (S-polynomials) reduce to
zero (`IsGrobnerShirshovBasis`). That hypothesis is the condition of Theorem 8 (Buchberger), not
Definition 5.1, so this is Theorem 2 composed with the "if" half of Theorem 8, on a free algebra.
An arbitrary `A` with an admissible system is not covered.

* `isCompl_span_of_basis_quotient`: if the classes of `v i` form a basis of `M ⧸ p`, then the
  span of the `v i` is a complement of `p` (pure linear algebra).
* `theorem2_free`: parts (1) and (2), with `Õ(𝒢)` free on the normal-form monomials.

-- Ref: [leitnerpawloski2004] F. Leitner, R. Pawloski, arXiv:math/0409565v2, Theorem 2.
-- Ref: [bergman1978] G. M. Bergman, The diamond lemma for ring theory, Theorem 1.2.
-/

namespace UGB.UnitalGroebner.MainTheorem

open UGB.GrobnerShirshov

/-- If the classes of a family `v` in `M ⧸ p` form a basis, the span of `v` is a complement
of `p`. -/
theorem isCompl_span_of_basis_quotient {k M ι : Type*} [CommRing k] [AddCommGroup M]
    [Module k M] (p : Submodule k M) (v : ι → M) (B : Module.Basis ι k (M ⧸ p))
    (hB : ∀ i, B i = p.mkQ (v i)) : IsCompl p (Submodule.span k (Set.range v)) := by
  have hmk : ∀ c : ι →₀ k, p.mkQ (c.sum fun i a => a • v i) = c.sum fun i a => a • B i := by
    intro c; simp [Finsupp.sum, map_sum, hB]
  constructor
  · rw [Submodule.disjoint_def]
    intro x hxp hxs
    obtain ⟨c, rfl⟩ := (Finsupp.mem_span_range_iff_exists_finsupp).mp hxs
    have h0 : (c.sum fun i a => a • B i) = 0 := by
      rw [← hmk]; exact (Submodule.Quotient.mk_eq_zero p).mpr hxp
    have hc : c = 0 := by
      have := B.linearIndependent
      rw [linearIndependent_iff] at this
      exact this c (by simpa [Finsupp.linearCombination_apply] using h0)
    simp [hc]
  · rw [codisjoint_iff, eq_top_iff]
    intro x _
    set c := B.repr (p.mkQ x)
    set y : M := c.sum fun i a => a • v i
    have hy : y ∈ Submodule.span k (Set.range v) :=
      (Finsupp.mem_span_range_iff_exists_finsupp).mpr ⟨c, rfl⟩
    have hxy : x - y ∈ p := by
      rw [← Submodule.Quotient.mk_eq_zero, Submodule.Quotient.mk_sub, sub_eq_zero]
      have h1 : p.mkQ y = p.mkQ x := by
        rw [hmk, ← Finsupp.linearCombination_apply]
        exact B.linearCombination_repr (p.mkQ x)
      exact h1.symm
    have : x = (x - y) + y := by abel
    rw [this]
    exact Submodule.add_mem_sup hxy hy

variable {G : Type*} [DecidableEq G] {k : Type*} [CommRing k] [DecidableEq k]

/-- The normal-form monomial `m`, as an element of `k⟨G⟩`. -/
noncomputable def nfVec (ord : AdmissibleOrder G) (sys : RewritingSystem G k)
    (m : {m : Monomial G // NormalFormMonomial ord sys m}) : FreeAlg G k :=
  FreeAlg.mk (AlgElement.single m.val (1 : k))

/-- `Õ(𝒢)`: the `k`-span of the monomials divisible by no leading monomial of `𝒢`. -/
def remainderModule (ord : AdmissibleOrder G) (sys : RewritingSystem G k) :
    Submodule k (FreeAlg G k) :=
  Submodule.span k (Set.range (nfVec ord sys))

/-- **Theorem 2, free-algebra case.** For `A = k⟨G⟩` and a rewriting system `𝒢` with unit
leading coefficients whose compositions reduce to zero:
(0) the normal-form monomials are linearly independent in `A`, so `Õ(𝒢)` is free on them;
(1) `A/I ≅ Õ(𝒢)` as `k`-modules; (2) `A = I ⊕ Õ(𝒢)`. -/
theorem theorem2_free {ord : AdmissibleOrder G} {sys : RewritingSystem G k}
    (hgs : IsGrobnerShirshovBasis G k ord sys)
    (hlc : ∀ r ∈ sys.rules, IsUnit (r.lc ord)) :
    LinearIndependent k (nfVec ord sys) ∧
      Nonempty (QuotAlg sys ≃ₗ[k] remainderModule ord sys) ∧
      IsCompl (systemIdeal sys) (remainderModule ord sys) := by
  obtain ⟨B, hB⟩ := NFBasis.normalFormBasis_of_isGrobnerShirshovBasis hgs hlc
  have hB' : ∀ i, B i = (systemIdeal sys).mkQ (nfVec ord sys i) := fun i => hB i
  have hcompl := isCompl_span_of_basis_quotient (systemIdeal sys) (nfVec ord sys) B hB'
  refine ⟨?_, ⟨Submodule.quotientEquivOfIsCompl _ _ hcompl⟩, hcompl⟩
  have : (systemIdeal sys).mkQ ∘ nfVec ord sys = ⇑B := funext fun i => (hB' i).symm
  exact LinearIndependent.of_comp (systemIdeal sys).mkQ (this ▸ B.linearIndependent)

end UGB.UnitalGroebner.MainTheorem
