import MathlibExt.BorelAssembly

/-!
# The indecomposable part of a graded family with Borel's ranks

* `KTheory.Indecomposable`: the quotient of `V i` by all products that have a factor of positive even
  degree. A product of two classes of positive degrees with odd total degree has such a factor, so for
  `i` odd this is the indecomposable part, whatever the products are.
* `KTheory.finrank_indecomposable`: it has the same rank as `V i` when `V` vanishes in positive even
  degrees.
* `KTheory.BorelRanks.hasIndecomposableRank`: the rank in degree `2 n - 1` for a family with Borel's
  ranks.
-/

open Module

namespace KTheory

section CommRing

variable {k : Type*} [CommRing k] (V : ℕ → Type*) [∀ i, AddCommGroup (V i)] [∀ i, Module k (V i)]

/-- The quotient of `V i` by the values of given products `μ m` of `V (2 m + 2)` with modules `W m`. -/
abbrev Indecomposable (i : ℕ) {W : ℕ → Type*} [∀ m, AddCommGroup (W m)] [∀ m, Module k (W m)]
    (μ : ∀ m, V (2 * (m + 1)) →ₗ[k] W m →ₗ[k] V i) : Type _ :=
  V i ⧸ Submodule.span k {z | ∃ m x y, μ m x y = z}

/-- Products with a factor of positive even degree vanish when `V` does in those degrees, so the
indecomposable part has the full rank. -/
theorem finrank_indecomposable (h : ∀ n, 1 ≤ n → Subsingleton (V (2 * n))) (i : ℕ) {W : ℕ → Type*}
    [∀ m, AddCommGroup (W m)] [∀ m, Module k (W m)]
    (μ : ∀ m, V (2 * (m + 1)) →ₗ[k] W m →ₗ[k] V i) :
    finrank k (Indecomposable V i μ) = finrank k (V i) := by
  have h₀ : Submodule.span k {z | ∃ m x y, μ m x y = z} = ⊥ := by
    rw [Submodule.span_eq_bot]
    rintro z ⟨m, x, y, rfl⟩
    have := h (m + 1) (Nat.le_add_left _ _)
    rw [Subsingleton.elim x 0, map_zero, LinearMap.zero_apply]
  exact (Submodule.quotEquivOfEqBot _ h₀).finrank_eq

end CommRing

variable (V : ℕ → Type) [∀ i, AddCommGroup (V i)] [∀ i, Module ℚ (V i)]

/-- For all products, the indecomposable part of `V i` has dimension `d`. -/
def HasIndecomposableRank (i d : ℕ) : Prop :=
  ∀ (W : ℕ → Type) [∀ m, AddCommGroup (W m)] [∀ m, Module ℚ (W m)]
    (μ : ∀ m, V (2 * (m + 1)) →ₗ[ℚ] W m →ₗ[ℚ] V i), finrank ℚ (Indecomposable V i μ) = d

/-- `V 3` and `V 5` have dimensions `a` and `b`, and so have their indecomposable parts. -/
def HasRanks (a b : ℕ) : Prop :=
  (finrank ℚ (V 3) = a ∧ finrank ℚ (V 5) = b) ∧
    HasIndecomposableRank V 3 a ∧ HasIndecomposableRank V 5 b

variable {V} {r₁ r₂ : ℕ}

theorem BorelRanks.hasIndecomposableRank (h : BorelRanks V r₁ r₂) {n : ℕ} (hn : 2 ≤ n) :
    HasIndecomposableRank V (2 * n - 1) (BorelRank.borelRankPredicted n r₁ r₂) :=
  fun _ _ _ μ => (finrank_indecomposable V h.1 _ μ).trans (h.2 n hn).2

theorem BorelRanks.hasRanks (h : BorelRanks V r₁ r₂) : HasRanks V r₂ (r₁ + r₂) :=
  ⟨⟨(h.2 2 le_rfl).2, (h.2 3 (by omega)).2⟩, h.hasIndecomposableRank le_rfl,
    h.hasIndecomposableRank (n := 3) (by omega)⟩

end KTheory
