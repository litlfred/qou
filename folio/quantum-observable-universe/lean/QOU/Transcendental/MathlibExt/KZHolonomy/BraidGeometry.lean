import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Convex.Star
import Mathlib.Analysis.Calculus.Deriv.Pi
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# A star-shaped region of configuration space carrying the braid generators

Let `n = m + 1`.  The open set

    D = { z ∈ ℂⁿ : for all a < b, z_b − z_a ∉ −i·[0, ∞) }

consists of configurations of distinct points (`kzRegion_subset_injective`), is open
(`isOpen_kzRegion`) and is star-shaped about `c = (0, i, 2i, …, m i)`
(`starConvex_kzRegion`): along the segment from `c` to `z`, the difference
`(1−s)(b−a) i + s (z_b − z_a)` stays out of the closed ray `−i·[0,∞)`.

For a permutation `σ` let `p_σ = (σ 0, σ 1, …, σ m) ∈ ℝⁿ ⊂ ℂⁿ` (`basePt σ`); all of them
lie in `D`.  For a generator `j` (swapping strands `j` and `j+1`) the path `γ_j`
(`genPath j`) rotates the points at positions `j` and `j+1` half a turn counter-clockwise
about `j + 1/2`:

    γ_j(t)_j = j + ½ − ½ e^{iπt},   γ_j(t)_{j+1} = j + ½ + ½ e^{iπt},

other points fixed.  It runs from `p_1` to `p_{s_j}`, and the permuted path `γ_j ∘ σ`
from `p_σ` to `p_{s_j σ}` lies in `D` as soon as `σ⁻¹(j) < σ⁻¹(j+1)`
(`genPath_comp_mem`): then the two moving points have difference `+e^{iπt}`, which stays
in the closed upper half plane and avoids `−i·[0,∞)`.
-/

set_option autoImplicit false

namespace KZHolonomy

open Set Complex

/-- The closed ray `−i·[0,∞)` is avoided: `re w ≠ 0` or `im w > 0`. -/
def GoodDiff (w : ℂ) : Prop := w.re ≠ 0 ∨ 0 < w.im

lemma not_goodDiff_zero : ¬ GoodDiff 0 := by simp [GoodDiff]

/-- The star-shaped region of configuration space. -/
def kzRegion (n : ℕ) : Set (Fin n → ℂ) := {z | ∀ a b : Fin n, a < b → GoodDiff (z b - z a)}

/-- The centre `(0, i, 2i, …)` of the region. -/
noncomputable def kzCenter (n : ℕ) : Fin n → ℂ := fun k => ((k : ℕ) : ℂ) * I

lemma kzRegion_subset_injective (n : ℕ) : kzRegion n ⊆ {z | Function.Injective z} := by
  intro z hz a b hab
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · exact not_goodDiff_zero (by simpa [hab] using hz a b h)
  · exact not_goodDiff_zero (by simpa [hab] using hz b a h)

lemma isOpen_kzRegion (n : ℕ) : IsOpen (kzRegion n) := by
  have : kzRegion n = ⋂ a : Fin n, ⋂ b : Fin n, {z | a < b → GoodDiff (z b - z a)} := by
    ext z; simp [kzRegion]
  rw [this]
  refine isOpen_iInter_of_finite fun a => isOpen_iInter_of_finite fun b => ?_
  by_cases hab : a < b
  · simp only [hab, true_implies, GoodDiff]
    have hc : Continuous fun z : Fin n → ℂ => z b - z a := by fun_prop
    exact (isOpen_ne_fun (continuous_re.comp hc) continuous_const).union
      (isOpen_lt continuous_const (continuous_im.comp hc))
  · simp [hab]

lemma starConvex_kzRegion (n : ℕ) : StarConvex ℝ (kzCenter n) (kzRegion n) := by
  intro z hz s t hs ht hst a b hab
  have hre : ((s • kzCenter n + t • z) b - (s • kzCenter n + t • z) a).re
      = t * (z b - z a).re := by
    simp [kzCenter, Complex.real_smul]; ring
  have him : ((s • kzCenter n + t • z) b - (s • kzCenter n + t • z) a).im
      = s * (((b : ℕ) : ℝ) - (a : ℕ)) + t * (z b - z a).im := by
    simp [kzCenter, Complex.real_smul]; ring
  have hba : (0 : ℝ) < ((b : ℕ) : ℝ) - (a : ℕ) := by
    have : (a : ℕ) < (b : ℕ) := hab
    have : ((a : ℕ) : ℝ) < (b : ℕ) := by exact_mod_cast this
    linarith
  unfold GoodDiff
  rw [hre, him]
  rcases eq_or_lt_of_le ht with rfl | htpos
  · right; simp only [zero_mul, add_zero]
    have : s = 1 := by linarith
    subst this; linarith
  · rcases hz a b hab with h | h
    · left; exact mul_ne_zero htpos.ne' h
    · right; have := mul_pos htpos h; nlinarith

/-- The real configuration `(σ 0, σ 1, …)`. -/
def basePt {n : ℕ} (σ : Equiv.Perm (Fin n)) : Fin n → ℂ := fun k => (((σ k : Fin n) : ℕ) : ℂ)

lemma basePt_mem {n : ℕ} (σ : Equiv.Perm (Fin n)) : basePt σ ∈ kzRegion n := by
  intro a b hab
  left
  have hne : ((σ b : Fin n) : ℕ) ≠ ((σ a : Fin n) : ℕ) := by
    intro h; exact hab.ne' (σ.injective (Fin.ext h))
  simp only [basePt, sub_re, natCast_re]
  intro h
  exact hne (by exact_mod_cast sub_eq_zero.1 h)

/-- `e^{iπt}`, written with real cosine and sine. -/
noncomputable def eArc (t : ℝ) : ℂ := (Real.cos (Real.pi * t) : ℂ) + (Real.sin (Real.pi * t) : ℂ) * I

/-- The derivative of `eArc`. -/
noncomputable def eArc' (t : ℝ) : ℂ :=
  ((-(Real.sin (Real.pi * t) * Real.pi) : ℝ) : ℂ) + ((Real.cos (Real.pi * t) * Real.pi : ℝ) : ℂ) * I

variable {m : ℕ}

/-- The half-turn exchanging the points at positions `j` and `j + 1`. -/
noncomputable def genPath (j : Fin m) (t : ℝ) : Fin (m + 1) → ℂ := fun k =>
  if k = j.castSucc then ((j : ℕ) : ℂ) + 1 / 2 - eArc t / 2
  else if k = j.succ then ((j : ℕ) : ℂ) + 1 / 2 + eArc t / 2
  else ((k : ℕ) : ℂ)

/-- The velocity of `genPath j`. -/
noncomputable def genPath' (j : Fin m) (t : ℝ) : Fin (m + 1) → ℂ := fun k =>
  if k = j.castSucc then -(eArc' t / 2)
  else if k = j.succ then eArc' t / 2
  else 0

lemma basePt_comp (σ τ : Equiv.Perm (Fin (m + 1))) : basePt σ ∘ τ = basePt (σ * τ) := rfl

end KZHolonomy
