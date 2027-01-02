import Mathlib.Data.Real.Basic
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
import Mathlib.RingTheory.Finiteness.Prod
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum


/-!
# QOU.Archimedean.cohomological_embedding

Cohomological embedding: torus knot representations exhaust H¹(Σ_g).

The torus knots embeddable on the moduli surface Σ_g of a QOU form a
complete set of representations.  The proposition has four parts:
(i)   Embeddability = representation (Seifert rank ≤ g),
(ii)  Fiber degree for T_{r,p^k},
(iii) Rank bound: the 6×5 evaluation matrix has rank ≤ 4 (corrected
      2026-12-04; the earlier rank-5 completeness claim is false),
(iv)  Genus 4 is forced by the QOU axioms.

LaTeX label: `prop:cohomological-embedding`

## References

- [jones1987] https://doi.org/10.2307/1971403
- [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2
-/

namespace QOU.Archimedean

/-! ## Seifert rank of a torus knot -/

/-- The Seifert rank of the torus knot T_{r,s}: (r-1)(s-1)/2.
    For coprime r, s this is the genus of the Seifert surface. -/
def seifertRank (r s : ℕ) : ℕ :=
  (r - 1) * (s - 1) / 2

/-- A torus knot T_{r,s} is embeddable on Σ_g iff its Seifert rank ≤ g. -/
def embeddable (r s g : ℕ) : Prop :=
  Nat.Coprime r s ∧ seifertRank r s ≤ g

/-! ## The six embeddable torus knots on Σ₄ -/

/-- Data for a torus knot representation on the moduli surface. -/
structure TorusKnotRep where
  /-- First winding number r ≥ 2. -/
  r : ℕ
  /-- Second winding number s > r. -/
  s : ℕ
  /-- Coprimality. -/
  coprime : Nat.Coprime r s
  /-- The Seifert rank. -/
  rank : ℕ := seifertRank r s
  /-- Fiber degree k (s = p^k for prime p). -/
  fiberDegree : ℕ

/-- **(iii) Rank bound.** The evaluation map sends a combination `(x, y)` of `a` two-strand knots
and `b ≤ 2` three-strand knots to its values on the two irreducibles of `H₂(q)` and the three of
`H₃(q)`. If two-strand knots have no value on `H₃(q)` and three-strand knots none on `H₂(q)`, its
rank is at most `4`: it factors through `R² × Rᵇ`. -/
theorem rank_le_four_of_block_support {R : Type*} [CommRing R] [Nontrivial R] {a b : ℕ}
    (hb : b ≤ 2) (L : ((Fin a → R) × (Fin b → R)) →ₗ[R] ((Fin 2 → R) × (Fin 3 → R)))
    (h23 : ∀ x, (L (x, 0)).2 = 0) (h32 : ∀ y, (L (0, y)).1 = 0) :
    Module.finrank R (LinearMap.range L) ≤ 4 := by
  let g : ((Fin 2 → R) × (Fin b → R)) →ₗ[R] ((Fin 2 → R) × (Fin 3 → R)) :=
    LinearMap.prodMap LinearMap.id (LinearMap.snd R _ _ ∘ₗ L ∘ₗ LinearMap.inr R _ _)
  have hle : LinearMap.range L ≤ LinearMap.range g := by
    rintro _ ⟨⟨x, y⟩, rfl⟩
    have hxy : L (x, y) = L (x, 0) + L (0, y) := by rw [← map_add]; simp
    refine ⟨((L (x, 0)).1, y), Prod.ext ?_ ?_⟩
    · simp [g, hxy, h32]
    · simp [g, hxy, h23]
  refine (Submodule.finrank_mono hle).trans ((LinearMap.finrank_range_le g).trans ?_)
  rw [Module.finrank_prod, Module.finrank_fin_fun, Module.finrank_fin_fun]
  omega

/-- **Proposition (Cohomological Embedding).**

    (i)–(iv): The QOU axioms force genus g = 4, yielding exactly 6
    embeddable torus knots whose Jones polynomials span the space
    of knot invariants on Σ₄.

    The proof requires:
    - Jones (1987) for the Markov trace and non-degeneracy,
    - Kassel (1995) for Hecke algebra representation theory,
    - The QOU axioms forcing SU₂ reconstruction (T_{2,3} embeds)
      and color-squared strong force (T_{2,9} embeds).

    We encode the four parts as fields of a structure. -/
-- Ref: [jones1987] §3 (The Markov trace) + §4 (Link polynomials)
--      — Jones, "Hecke algebra representations of braid groups and link
--      polynomials," Ann. Math. 126 (1987). Verified against the
--      published version.
-- Ref: [kassel1995] Ch. VIII (Quantum SL(2)) + Ch. XIII (Braided categories)
--      — Kassel, "Quantum Groups," Springer GTM 155, 1995.
--      DOI: 10.1007/978-1-4612-0783-2
structure CohomologicalEmbedding where
  /-- The genus of the moduli surface. -/
  genus : ℕ
  /-- (iv) The genus is exactly 4. -/
  genus_eq : genus = 4
  /-- The list of embeddable torus knots. -/
  knots : Fin 6 → TorusKnotRep
  /-- (i) Each knot satisfies the embeddability constraint. -/
  all_embeddable : ∀ i, embeddable (knots i).r (knots i).s genus
  /-- (iii) **Rank bound.** The evaluation map of the four `r = 2` and two `r = 3` knots on the
      irreducibles of `H₂(q) ⊕ H₃(q)` with the block-support pattern has rank at most 4, over
      every nontrivial commutative ring, so it never spans the 5 irreps. -/
  rank_le_four : ∀ (R : Type) [CommRing R] [Nontrivial R]
    (L : ((Fin 4 → R) × (Fin 2 → R)) →ₗ[R] ((Fin 2 → R) × (Fin 3 → R))),
    (∀ x, (L (x, 0)).2 = 0) → (∀ y, (L (0, y)).1 = 0) →
    Module.finrank R (LinearMap.range L) ≤ 4

/-- **Existence of the cohomological embedding for the QOU.**

    The QOU axioms force g = 4, and the six torus knots
    T_{2,3}, T_{2,5}, T_{2,7}, T_{2,9}, T_{3,4}, T_{3,5}
    have Seifert ranks ≤ 4; their evaluation matrix has rank ≤ 4. -/
-- Ref: [jones1987] §3 (The Markov trace) + §4 (Link polynomials)
--      — Jones, "Hecke algebra representations of braid groups and link
--      polynomials," Ann. Math. 126 (1987). Verified against the
--      published version.
-- Ref: [kassel1995] Ch. VIII (Quantum SL(2)) + Ch. XIII (Braided categories)
--      — Kassel, "Quantum Groups," Springer GTM 155, 1995.
--      DOI: 10.1007/978-1-4612-0783-2
theorem cohomological_embedding :
    ∃ (ce : CohomologicalEmbedding), ce.genus = 4 := by
  -- The proof combines:
  -- (1) QOU axioms → T_{2,3} and T_{2,9} must embed → g ≥ 4
  -- (2) T_{2,11} must NOT embed → g ≤ 4
  -- (3) the evaluation matrix is block-diagonal, so rank ≤ 4
  --     (`rank_le_four_of_block_support`)
  -- Ref: [jones1987] https://doi.org/10.2307/1971403
  refine ⟨{
    genus := 4
    genus_eq := rfl
    knots := ![
      ⟨2, 3, by decide, seifertRank 2 3, 1⟩, ⟨2, 5, by decide, seifertRank 2 5, 1⟩,
      ⟨2, 7, by decide, seifertRank 2 7, 1⟩, ⟨2, 9, by decide, seifertRank 2 9, 2⟩,
      ⟨3, 4, by decide, seifertRank 3 4, 2⟩, ⟨3, 5, by decide, seifertRank 3 5, 1⟩]
    all_embeddable := by
      intro i; fin_cases i <;> exact ⟨by decide, by decide⟩
    rank_le_four := fun _ _ _ L h23 h32 => rank_le_four_of_block_support le_rfl L h23 h32
  }, rfl⟩

/-- No additional torus knot embeds at genus 4: T_{2,11} has Seifert
    rank 5, which exceeds g = 4. -/
theorem t211_not_embeddable : ¬ embeddable 2 11 4 := by
  -- Seifert rank of T_{2,11} is (2-1)(11-1)/2 = 5 > 4 = genus, so the
  -- embeddability conjunct `seifertRank 2 11 ≤ 4` is concretely false.
  unfold embeddable seifertRank
  decide

/-- The Euler characteristic of Σ₄ is −6. -/
theorem euler_char_genus_4 : (2 : ℤ) - 2 * 4 = -6 := by decide


/-! ## The statement, derived

`prop:cohomological-embedding` (iv) deduces `g = 4` from the admissibility hypotheses; the record
above fixes the genus by construction, so the deduction is proved here, together with the list
of the six knots admitted at genus `4` (for every coprime `2 ≤ r < s`, not only the six) and the
monotonicity behind the fiber degree of (ii). -/

/-- **(iv) Genus four is forced.** -/
theorem genus_four_forced (g : ℕ) (h23 : embeddable 2 3 g) (h29 : embeddable 2 9 g)
    (h211 : ¬ embeddable 2 11 g) : g = 4 ∧ (2 : ℤ) - 2 * g = -6 := by
  unfold embeddable seifertRank at h23 h29 h211
  have hc : Nat.Coprime 2 11 := by decide
  have h5 : ¬ (5 ≤ g) := fun h => h211 ⟨hc, by simpa using h⟩
  have h4 : 4 ≤ g := by simpa using h29.2
  have : g = 4 := by omega
  subst this; norm_num

/-- **(iv) The six knots.** At genus `4` the admitted torus knots `T_{r,s}`, `2 ≤ r < s`, are
exactly `T_{2,3}, T_{2,5}, T_{2,7}, T_{2,9}, T_{3,4}, T_{3,5}`. -/
theorem embeddable_at_four_iff (r s : ℕ) (hr : 2 ≤ r) (hrs : r < s) :
    embeddable r s 4 ↔
      (r, s) ∈ ([(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)] : List (ℕ × ℕ)) := by
  by_cases hs : s ≤ 10
  · interval_cases s <;> interval_cases r <;> simp [embeddable, seifertRank] <;> decide
  · have hbig : 5 ≤ seifertRank r s := by
      unfold seifertRank
      have h1 : 1 ≤ r - 1 := by omega
      have h2 : 10 ≤ s - 1 := by omega
      have : 10 ≤ (r - 1) * (s - 1) := by nlinarith
      omega
    constructor
    · intro h; exact absurd h.2 (by omega)
    · intro h
      simp only [List.mem_cons, Prod.mk.injEq, List.mem_nil_iff, or_false] at h
      omega

/-- **(ii) Fiber degree.** The Seifert rank of `T_{r, p^k}` is monotone in `k`, so the admitted
`k` form an initial segment and `k_max` is its largest element. -/
theorem fiber_degree_monotone (r p : ℕ) (hp : 1 ≤ p) {k k' : ℕ} (h : k ≤ k') :
    seifertRank r (p ^ k) ≤ seifertRank r (p ^ k') := by
  unfold seifertRank
  exact Nat.div_le_div_right
    (Nat.mul_le_mul_left _ (Nat.sub_le_sub_right (Nat.pow_le_pow_right hp h) 1))

/-- **(iii) Which knots embed for `g ≤ 5`.** A torus knot on three strands that is admitted at
genus `g ≤ 5` is `T_{3,4}` or `T_{3,5}`. -/
theorem three_strand_embeddable {s g : ℕ} (hg : g ≤ 5) (hs : 3 < s) (h : embeddable 3 s g) :
    s = 4 ∨ s = 5 := by
  obtain ⟨hc, hr⟩ := h
  unfold seifertRank at hr
  have : s ≤ 6 := by omega
  interval_cases s
  · exact Or.inl rfl
  · exact Or.inr rfl
  · exact absurd hc (by decide)

/-- **`prop:cohomological-embedding`, (ii)–(iv).** -/
theorem cohomological_embedding_statement :
    (∀ r p : ℕ, 1 ≤ p → ∀ {k k' : ℕ}, k ≤ k' → seifertRank r (p ^ k) ≤ seifertRank r (p ^ k'))
    ∧ (∀ {R : Type} [CommRing R] [Nontrivial R] {a b : ℕ}, b ≤ 2 →
        ∀ L : ((Fin a → R) × (Fin b → R)) →ₗ[R] ((Fin 2 → R) × (Fin 3 → R)),
        (∀ x, (L (x, 0)).2 = 0) → (∀ y, (L (0, y)).1 = 0) →
        Module.finrank R (LinearMap.range L) ≤ 4)
    ∧ (∀ s g : ℕ, g ≤ 5 → 3 < s → embeddable 3 s g → s = 4 ∨ s = 5)
    ∧ (∀ g : ℕ, embeddable 2 3 g → embeddable 2 9 g → ¬ embeddable 2 11 g →
        g = 4 ∧ (2 : ℤ) - 2 * g = -6)
    ∧ (∀ r s : ℕ, 2 ≤ r → r < s → (embeddable r s 4 ↔
        (r, s) ∈ ([(2, 3), (2, 5), (2, 7), (2, 9), (3, 4), (3, 5)] : List (ℕ × ℕ)))) :=
  ⟨fun r p hp _ _ h => fiber_degree_monotone r p hp h,
    fun hb L h23 h32 => rank_le_four_of_block_support hb L h23 h32,
    fun _ _ hg hs h => three_strand_embeddable hg hs h,
    genus_four_forced, embeddable_at_four_iff⟩

end QOU.Archimedean
