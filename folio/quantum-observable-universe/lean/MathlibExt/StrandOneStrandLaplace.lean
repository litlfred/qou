import MathlibExt.StrandRightRecursion

/-!
# The one-strand expansion of the antisymmetriser, from the right

`laplaceR n` is the combination `Σⱼ (-1)ʲ a^(n-j) sₙ₋ⱼ₊₁ ⋯ sₙ` of crossings that carries one strand
to the end of `n + 1` copies, defined by `laplaceR (n + 1) = a^(n+1) - wr (laplaceR n) ≫ sₙ₊₁`.

* `candR_eq_laplaceR`: the candidate from the right is `laplaceR n ≫ wr p`, with the antisymmetriser
  `p` on the first `n` copies.
* `laplaceR_top`: if `Y` has degree `k` (every antisymmetric map out of `k + 1` copies is zero),
  then `laplaceR k ≫ wr (antisymmetriser a b Y k) = 0`. This is the braided form of the relation
  `Σⱼ ± vⱼ ⊗ det(v₀, …, v̂ⱼ, …, vₖ) = 0` among `k + 1` vectors in dimension `k`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MugerCentre

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]
variable {a b : R} {Y : C}

/-- Carry one strand to the end, with the signs of the antisymmetriser. -/
def laplaceR (a : R) (Y : C) : ∀ n, copies Y (n + 1) ⟶ copies Y (n + 1)
  | 0 => 𝟙 _
  | n + 1 => a ^ (n + 1) • 𝟙 _ - wr (laplaceR a Y n) ≫ lastCrossing Y n

theorem candR_eq_laplaceR (h : TwoEigenvalues a b Y) : ∀ {n : ℕ},
    (∀ i, 0 < i → i ≤ n → IsUnit (qnum a b i)) →
      candR a b (antisymmetriser a b Y n) = laplaceR a Y n ≫ wr (antisymmetriser a b Y n)
  | 0, _ => by simp only [candR, laplaceR, antisymmetriser, Category.id_comp]; exact wr_id.symm
  | n + 1, hu => by
    have hu' : ∀ i, 0 < i → i ≤ n → IsUnit (qnum a b i) :=
      fun i h0 hi => hu i h0 (hi.trans (Nat.le_succ _))
    set p := antisymmetriser a b Y (n + 1) with hp
    set p' := antisymmetriser a b Y n with hp'
    have N : qnum a b (n + 1) • p = laplaceR a Y n ≫ wr p' := by
      rw [← antisymmetriser_right h hu, candR_eq_laplaceR h hu']
    have P := isAntisymmetriser h hu
    have Pa := antisymmetriser_acts (a := a) (b := b) Y hu'
    have A : wr (wr p') ≫ wr p = wr p := by rw [← wr_comp, Pa.wr.comp_antisymm P.left, one_smul]
    have key : qnum a b (n + 1) • (wr p ≫ lastCrossing Y n ≫ wr p)
        = wr (laplaceR a Y n) ≫ lastCrossing Y n ≫ wr p := by
      rw [← Linear.smul_comp, ← wr_smul, N, wr_comp, Category.assoc,
        ← Category.assoc (wr (wr p')), lastCrossing_comm, Category.assoc, A]
    simp only [candR, laplaceR, Preadditive.sub_comp, Linear.smul_comp, Category.id_comp, key,
      Category.assoc]

/-- **The one-strand relation at the top degree.** -/
theorem laplaceR_top (h : TwoEigenvalues a b Y) {k : ℕ}
    (hu : ∀ i, 0 < i → i ≤ k → IsUnit (qnum a b i))
    (top : ∀ {Z : C} (f : copies Y (k + 1) ⟶ Z), Antisymm (-b) f → f = 0) :
    laplaceR a Y k ≫ wr (antisymmetriser a b Y k) = 0 := by
  rw [← candR_eq_laplaceR h hu]
  exact top _ (candR_antisymm h hu)

end MathlibExt.ForceOfAStrand
