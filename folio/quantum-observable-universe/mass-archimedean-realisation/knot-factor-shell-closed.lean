import BraidKnotOctonion.KnotFactorSpectralDerivation


/-!
# QOU.BraidKnot.knot_factor_shell_closed

Under the equilibrium hypothesis (E), every non-trivial block of the
spectral form of the knot factor that carries weight has a vanishing
character product `χ_λ(β) χ_λ(β*)`, so the Wedderburn-weighted sum
collapses to the trivial block and `a_K = w_{(n)}`.

The trivial-block product is derived, not assumed: on the
one-dimensional trivial representation each `T_i^{±1}` acts by `q^{±1}`,
so a braid word of exponent sum `e` acts by `q^e`, its mirror by
`q^{-e}`, and the product is `1 = d_{(n)}^2`.

LaTeX label: `cor:knot-factor-shell-closed`

## References

- [leitner2026] Ch. Braids and Knots, §Knot factor / shell-closed
- [jones1987] §4 (one-dimensional representations of `H_n(q)`)
-/

namespace QOU.BraidKnot

/-- A braid word: a list of letters `σ_i^{ε}`, each a generator index with
    its exponent `ε` (the words of interest use `ε = ±1`). -/
abbrev SignedBraidWord := List (ℕ × ℤ)

/-- Exponent sum of a braid word. -/
def SignedBraidWord.expSum (w : SignedBraidWord) : ℤ := (w.map Prod.snd).sum

/-- Mirror image of a braid word: `σ_i^{ε} ↦ σ_i^{-ε}`. -/
def SignedBraidWord.mirror (w : SignedBraidWord) : SignedBraidWord := w.map fun g => (g.1, -g.2)

theorem SignedBraidWord.expSum_mirror (w : SignedBraidWord) : w.mirror.expSum = - w.expSum := by
  induction w with
  | nil => simp [SignedBraidWord.mirror, SignedBraidWord.expSum]
  | cons g t ih =>
      simp only [SignedBraidWord.mirror, SignedBraidWord.expSum, List.map_cons, List.sum_cons] at ih ⊢
      rw [ih]; ring

/-- Character of a braid word on the one-dimensional trivial representation
    of `H_n(q)`, where each `T_i` acts by `q`: the scalar `q^{expSum}`. -/
def trivialChar {R : Type*} [CommRing R] (q : Rˣ) (w : SignedBraidWord) : R :=
  ((q ^ w.expSum : Rˣ) : R)

/-- A braid word and its mirror act on the trivial representation by inverse
    scalars. -/
theorem trivialChar_mul_mirror {R : Type*} [CommRing R] (q : Rˣ)
    (w : SignedBraidWord) : trivialChar q w * trivialChar q w.mirror = 1 := by
  unfold trivialChar
  rw [SignedBraidWord.expSum_mirror, ← Units.val_mul, ← zpow_add, add_neg_cancel, zpow_zero,
    Units.val_one]

/-- **Equilibrium hypothesis (E).**  The trivial partition occurs in the
    expansion, and every other partition that carries nonzero weight has a
    vanishing character product `χ_λ(β) χ_λ(β*)`.  Blocks of weight zero are
    unconstrained. -/
structure MarkovEquilibrium {R : Type*} [CommRing R] {n : ℕ}
    (β β_mirror : HeckeExpansion R n)
    (trivialPartition : List ℕ) : Prop where
  trivial_in : trivialPartition ∈ β.partitions
  vanish_weighted : ∀ μ ∈ β.partitions, μ ≠ trivialPartition →
    β.weight μ ≠ 0 → β.c μ * β_mirror.c μ = 0

/-- **Corollary (shell-closed knot factor).**

    Let `β` be a braid word with mirror `β*`, and let the trivial block `(n)`
    of the expansions carry the trivial-representation data: dimension
    `d_{(n)} = 1`, characters `q^{e}` and `q^{-e}`.  Under (E), the knot factor
    equals the trivial-block weight `w_{(n)}`. -/
-- Ref: [leitner2026] Ch. Braids and Knots, §Knot factor / shell-closed
theorem knot_factor_shell_closed
    {R : Type*} [CommRing R] {n : ℕ} (β β_mirror : HeckeExpansion R n)
    (w : SignedBraidWord) (q : Rˣ)
    (eq : MarkovEquilibrium β β_mirror [n])
    (hc : β.c [n] = trivialChar q w)
    (hc_mirror : β_mirror.c [n] = trivialChar q w.mirror)
    (hdim : β.trivial [n] = 1) :
    knotFactor n β β_mirror = β.weight [n] := by
  unfold knotFactor
  rw [Finset.sum_eq_single [n]]
  · rw [hc, hc_mirror, trivialChar_mul_mirror q, hdim]
    simp
  · intro μ hμ_in hμ_ne
    by_cases hw : β.weight μ = 0
    · rw [hw]; simp
    · rw [eq.vanish_weighted μ hμ_in hμ_ne hw]; simp
  · intro h_not_in
    exact absurd eq.trivial_in h_not_in

end QOU.BraidKnot
