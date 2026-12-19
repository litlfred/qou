import QOU.Transcendental.MassTheory.FiveTwoBoundaryStrange.Identities

/-!
# 5₂ boundary lemma, reduced to two strange-sum growth statements

The horn law for the inner sum `F(y) = Σ_j y^j/(ζ;ζ)_j²` (`horn_law_const_loss`,
`horn_law_mirror_const_loss`) bounds `F` on the circle from `F(1)` and `F(ζ)`. By
`innerF_boundary_strange` these are strange sums divided by `N²`:

* `F(ζ) = K_N/N²` with `K_N = Σ_{n<N} (ζ;ζ)_n`, Kontsevich's strange function. Its
  polynomial growth (`KontsevichZagierPolyGrowth`) is a **cited** result: Zagier,
  *Vassiliev invariants and a strange identity related to the Dedekind eta-function*,
  Topology 40 (2001), gives `K_N ~ e^{πi/4} N^{3/2}`.
* `|F(1)| = |S_N|/N²` with `S_N = Σ_{n<N} (ζ;ζ)_n²`. Its polynomial growth
  (`SquareStrangePolyGrowth`) is a **conjecture**, tracked by bean `qou-sq52`. Measured:
  `S_N = K_N²/N + ½·conj K_N + O(√N)`, `|S_N| ≈ N²`. The finite identity
  `S_N = Σ_n Ψ_n (ζ⁻¹;ζ⁻¹)_n` (`fine_root_of_unity`) is proved; its growth is open.

Both are named hypotheses here, never assumed silently.

Archimedean step: T1 innerF_boundary_poly
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-- **Cited (Zagier 2001).** Kontsevich's strange function at `e^{2πi/N}` grows polynomially. -/
def KontsevichZagierPolyGrowth : Prop :=
  ∃ C : ℝ, ∃ k : ℕ, ∀ N : ℕ, 1 ≤ N → ‖∑ n ∈ Finset.range N, qPochZ N n‖ ≤ C * (N : ℝ) ^ k

/-- **Conjecture (bean `qou-sq52`).** The square strange sum `Σ_{n<N} (ζ;ζ)_n²` at
`e^{2πi/N}` grows polynomially. -/
def SquareStrangePolyGrowth : Prop :=
  ∃ C : ℝ, ∃ k : ℕ, ∀ N : ℕ, 1 ≤ N → ‖∑ n ∈ Finset.range N, qPochZ N n ^ 2‖ ≤ C * (N : ℝ) ^ k

/-- **Boundary lemma, conditional.** Under the cited Zagier growth and the square-sum
conjecture, both boundary values of the 5₂ inner sum grow at most polynomially; in
particular `|F(1)|, |F(ζ)| ≤ e^{o(N)}`. -/
theorem innerF_boundary_poly (hK : KontsevichZagierPolyGrowth) (hS : SquareStrangePolyGrowth) :
    ∃ C : ℝ, ∃ k : ℕ, ∀ N : ℕ, 1 ≤ N →
      ‖innerF N 1‖ ≤ C * (N : ℝ) ^ k ∧ ‖innerF N (zetaN N)‖ ≤ C * (N : ℝ) ^ k := by
  obtain ⟨C₁, k₁, h₁⟩ := hK
  obtain ⟨C₂, k₂, h₂⟩ := hS
  refine ⟨max C₁ C₂, k₁ + k₂, fun N hN => ?_⟩
  have hN0 : N ≠ 0 := by omega
  obtain ⟨hz, h1⟩ := innerF_boundary_strange hN0
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hN2 : (1 : ℝ) ≤ (N : ℝ) ^ 2 := one_le_pow₀ hNr
  have hpk : ∀ a b : ℕ, (N : ℝ) ^ a ≤ (N : ℝ) ^ (a + b) := fun a b =>
    pow_le_pow_right₀ hNr (Nat.le_add_right a b)
  have hpk' : ∀ a b : ℕ, (N : ℝ) ^ b ≤ (N : ℝ) ^ (a + b) := fun a b =>
    pow_le_pow_right₀ hNr (Nat.le_add_left b a)
  have hdiv : ∀ x : ℝ, 0 ≤ x → x / (N : ℝ) ^ 2 ≤ x := fun x hx =>
    div_le_self hx hN2
  have hC₁ : 0 ≤ C₁ := by
    have := h₁ 1 le_rfl
    have hn : (0 : ℝ) ≤ ‖∑ n ∈ Finset.range 1, qPochZ 1 n‖ := norm_nonneg _
    simp only [Nat.cast_one, one_pow, mul_one] at this; linarith
  have hC₂ : 0 ≤ C₂ := by
    have := h₂ 1 le_rfl
    have hn : (0 : ℝ) ≤ ‖∑ n ∈ Finset.range 1, qPochZ 1 n ^ 2‖ := norm_nonneg _
    simp only [Nat.cast_one, one_pow, mul_one] at this; linarith
  constructor
  · rw [h1]
    calc ‖∑ n ∈ Finset.range N, qPochZ N n ^ 2‖ / (N : ℝ) ^ 2
        ≤ ‖∑ n ∈ Finset.range N, qPochZ N n ^ 2‖ := hdiv _ (norm_nonneg _)
      _ ≤ C₂ * (N : ℝ) ^ k₂ := h₂ N hN
      _ ≤ max C₁ C₂ * (N : ℝ) ^ (k₁ + k₂) :=
          mul_le_mul (le_max_right _ _) (hpk' k₁ k₂) (by positivity) (le_max_of_le_right hC₂)
  · rw [hz, norm_div, norm_pow, Complex.norm_natCast]
    calc ‖∑ n ∈ Finset.range N, qPochZ N n‖ / (N : ℝ) ^ 2
        ≤ ‖∑ n ∈ Finset.range N, qPochZ N n‖ := hdiv _ (norm_nonneg _)
      _ ≤ C₁ * (N : ℝ) ^ k₁ := h₁ N hN
      _ ≤ max C₁ C₂ * (N : ℝ) ^ (k₁ + k₂) :=
          mul_le_mul (le_max_left _ _) (hpk k₁ k₂) (by positivity) (le_max_of_le_left hC₁)

end QOU.Knot.FiveTwoHorn
