import HeckeTemperleyLieb.BlockEnergyLevel
import Mathlib.Order.WithBot
import Mathlib.Algebra.Algebra.Hom

/-!
# The curvature rank: the cup-cap depth of the Hecke defect, read from the trace

The Hecke curvature `σ_i² − z σ_i − 1` is zero in the Hecke algebra `H`, so any trace that
factors through `H` reads every curvature as zero. It is nonzero in an algebra `B` that maps
onto `H` before the Hecke relation holds; in the Birman–Murakami–Wenzl algebra it is a multiple
of the cup-cap `e_i` (`QOU.KohnoBCD.BMW.heckeDefect_eq`), and `B` modulo the ideal of the
cup-caps is `H`.

Fix an algebra map `p : B → H` and a linear section `s` (`p ∘ s = id`), for instance the lift of
the standard basis `T_w` of `H` by reduced words. The **curvature** of `x ∈ B` is
`C(x) = x − s(p x)`; it lies in the kernel of `p` (`map_curvature`) and vanishes on the image of
`s` (`curvature_section`).

Write the trace of `B` in block form, `tr = ∑_μ y_μ χ^μ`, and give each block `μ` its number of
cup-caps `cap μ` (for BMW on `n` strands, `μ = (k, λ)` with `λ ⊢ n − 2k` and `cap μ = k`). The
**cup-cap depth** of `x` is the least `cap μ` over the blocks on which the trace of `x` has a
nonzero term, and `⊤` when there is none. The **curvature rank** of `x` is the cup-cap depth of
its curvature.

Everything is over any commutative ring `R`.

## Main results

* `depth_le`, `term_eq_zero_of_lt_depth`, `le_depth_iff`: the depth is the least cup-cap number
  of a block with a nonzero term; the trace has no term on a block with fewer cup-caps;
* `depth_eq_top_iff`: the depth is `⊤` exactly when every term vanishes;
* `curvatureRank_section`: an element in the image of the section has curvature rank `⊤`;
* `one_le_curvatureRank`: when the characters of the blocks without cup-caps factor through
  `p`, every curvature rank is at least `1`;
* `curvatureRank_one`, `curvatureRank_one_ne`: when the section sends `1` to `1`, the trivial
  braid has curvature rank `⊤`, so no level in `ℕ` equals it.
-/

set_option autoImplicit false

namespace QOU.HeckeTL.CupCapDepth

open Finset QOU.HeckeTL.BlockEnergyLevel

variable {R B H Λ : Type*} [CommRing R] [Ring B] [Algebra R B] [Ring H] [Algebra R H]
  [Fintype Λ]

/-! ### The curvature -/

/-- The curvature `C(x) = x − s(p x)` of `x`, relative to the section `s` of `p`. -/
def curvature (p : B →ₐ[R] H) (s : H →ₗ[R] B) (x : B) : B := x - s (p x)

theorem map_curvature (p : B →ₐ[R] H) (s : H →ₗ[R] B) (hs : ∀ h, p (s h) = h) (x : B) :
    p (curvature p s x) = 0 := by
  simp [curvature, hs]

theorem curvature_section (p : B →ₐ[R] H) (s : H →ₗ[R] B) (hs : ∀ h, p (s h) = h) (h : H) :
    curvature p s (s h) = 0 := by
  simp [curvature, hs]

/-! ### The cup-cap depth -/

variable [DecidableEq R]

/-- The least cup-cap number `cap μ` of a block on which the family `t` of terms is nonzero,
and `⊤` when there is none. -/
def depthOf (cap : Λ → ℕ) (t : Λ → R) : WithTop ℕ :=
  (univ.filter fun l => t l ≠ 0).inf fun l => (cap l : WithTop ℕ)

/-- **The cup-cap depth** of `x`: the least cup-cap number of a block on which the trace of `x`
has a nonzero term. -/
def depth (cap : Λ → ℕ) (y : Λ → R) (χ : Λ → B →ₗ[R] R) (x : B) : WithTop ℕ :=
  depthOf cap (term y χ x)

/-- **The curvature rank** of `x`: the cup-cap depth of its curvature. -/
def curvatureRank (p : B →ₐ[R] H) (s : H →ₗ[R] B) (cap : Λ → ℕ) (y : Λ → R)
    (χ : Λ → B →ₗ[R] R) (x : B) : WithTop ℕ :=
  depth cap y χ (curvature p s x)

variable (cap : Λ → ℕ) (y : Λ → R) (χ : Λ → B →ₗ[R] R)

/-- Every block with a nonzero term has at least as many cup-caps as the depth. -/
theorem depth_le {x : B} {l : Λ} (h : term y χ x l ≠ 0) : depth cap y χ x ≤ cap l :=
  Finset.inf_le (mem_filter.2 ⟨mem_univ _, h⟩)

/-- **No term below the depth.** -/
theorem term_eq_zero_of_lt_depth {x : B} {l : Λ} (h : (cap l : WithTop ℕ) < depth cap y χ x) :
    term y χ x l = 0 := by
  by_contra h'
  exact absurd (depth_le cap y χ h') (not_le.2 h)

/-- The depth is at least `ℓ` exactly when the trace has no term on a block with fewer than `ℓ`
cup-caps. -/
theorem le_depth_iff {x : B} {ℓ : ℕ} :
    (ℓ : WithTop ℕ) ≤ depth cap y χ x ↔ ∀ l, cap l < ℓ → term y χ x l = 0 := by
  constructor
  · intro h l hl
    exact term_eq_zero_of_lt_depth cap y χ (lt_of_lt_of_le (by exact_mod_cast hl) h)
  · intro h
    refine Finset.le_inf fun l hl => ?_
    by_contra hlt
    exact (mem_filter.1 hl).2 (h l (by exact_mod_cast not_le.1 hlt))

/-- The depth is `⊤` exactly when every term of the trace vanishes. -/
theorem depth_eq_top_iff {x : B} : depth cap y χ x = ⊤ ↔ ∀ l, term y χ x l = 0 := by
  constructor
  · intro h l
    by_contra h'
    have := depth_le cap y χ h'
    rw [h] at this
    exact absurd this (by simp)
  · intro h
    refine (Finset.inf_eq_top_iff _ _).2 fun l hl => ?_
    exact absurd (h l) (mem_filter.1 hl).2

/-! ### The curvature rank -/

/-- An element in the image of the section has no curvature, so its rank is `⊤`. -/
theorem curvatureRank_section (p : B →ₐ[R] H) (s : H →ₗ[R] B) (hs : ∀ h, p (s h) = h)
    (h : H) : curvatureRank p s cap y χ (s h) = ⊤ := by
  rw [curvatureRank, curvature_section p s hs, depth_eq_top_iff]
  intro l
  simp [term]

/-- **The curvature has no term on a block without cup-caps** when the characters of those
blocks factor through `p`: every curvature rank is at least `1`. -/
theorem one_le_curvatureRank (p : B →ₐ[R] H) (s : H →ₗ[R] B) (hs : ∀ h, p (s h) = h)
    (hχ : ∀ l, cap l = 0 → ∃ ψ : H →ₗ[R] R, ∀ b, χ l b = ψ (p b)) (x : B) :
    ((1 : ℕ) : WithTop ℕ) ≤ curvatureRank p s cap y χ x := by
  rw [curvatureRank, le_depth_iff]
  intro l hl
  obtain ⟨ψ, hψ⟩ := hχ l (by omega)
  simp [term, hψ, map_curvature p s hs]

/-- No element in the image of the section has finite curvature rank: the
strata `{h | curvatureRank (s h) = ℓ}`, `ℓ` finite, are empty. -/
theorem curvatureRank_section_ne (p : B →ₐ[R] H) (s : H →ₗ[R] B)
    (hs : ∀ h, p (s h) = h) (h : H) (ℓ : ℕ) :
    curvatureRank p s cap y χ (s h) ≠ (ℓ : WithTop ℕ) := by
  rw [curvatureRank_section cap y χ p s hs]
  exact (WithTop.coe_ne_top).symm

/-- **A word in normal form has no curvature.** If the section sends `1` to `1` (the empty
word lifts to the empty word), the curvature rank of `1` is `⊤`, so it equals no natural
number: in particular it differs from any level read in `ℕ`. -/
theorem curvatureRank_one (p : B →ₐ[R] H) (s : H →ₗ[R] B) (hs : ∀ h, p (s h) = h)
    (h1 : s 1 = 1) : curvatureRank p s cap y χ 1 = ⊤ := by
  rw [← h1]
  exact curvatureRank_section cap y χ p s hs 1

/-- **Level and curvature rank differ on the trivial braid**: for any `ℓ : ℕ`, such as the
block-energy level of `1` in `H`, `ℓ ≠ curvatureRank p s cap y χ 1`. -/
theorem curvatureRank_one_ne (p : B →ₐ[R] H) (s : H →ₗ[R] B) (hs : ∀ h, p (s h) = h)
    (h1 : s 1 = 1) (ℓ : ℕ) : (ℓ : WithTop ℕ) ≠ curvatureRank p s cap y χ 1 := by
  rw [curvatureRank_one cap y χ p s hs h1]
  exact WithTop.coe_ne_top


end QOU.HeckeTL.CupCapDepth
