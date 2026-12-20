import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Data.Real.Archimedean
import QOU.Core.LawvereCut
import QOU.FluidDynamics.KestenFusionGap

/-!
# Where the Kesten norm comes from: a located cut, then its real point

Owner, 2026-12-13: "formalize all. some will want the norm so we need to show where it
comes from even if we dont use now".

`prop:kesten-fusion-gap` is stated on finitely supported vectors, over an ordered
commutative ring (`QOU.FluidDynamics.KestenFusionGap`). The `ℓ²` norm of a fusion operator
is a supremum, so it only exists at the real place. This file builds it in two steps, the
way the coev ruling of 2026-11-30 routes every such value (route (a), an explicit rate):

1. **The cut.** Over any Archimedean ordered field `K`, the Rayleigh quotients
   `|⟨x, A x⟩| / ‖x‖²` of the half-line `A_∞` (finitely supported `x`) define a cut
   `halfLineCut`: a lower probe is a value some vector reaches, an upper probe bounds every
   vector. It is **located with the rate `2/(n+1)`** (`halfLineCut_located`): the all-ones
   vector on `n + 1` vertices reaches `2 - 2/(n+1)` and `2` bounds everything. Its only
   point is `2` (`halfLineCut_contains_two`, `halfLineCut_eq_two`). No limit is taken.
2. **The real point.** Over `ℝ`, `halfLineNorm` is the supremum of those quotients. It lies
   in the cut (`halfLineNorm_located_contains`), so it equals `2` (`halfLineNorm_eq_two`).

For a general fusion graph, the cut `fusionCut s N` of a finite set of simples carries the
Schur bound as an upper probe (`fusionCut_upper_dX`): every point of it, and the real
supremum, is at most `d X` (`fusionNorm_le`). Locatedness there is Perron–Frobenius on a
finite matrix and is not needed for the bound.

What stays cited, not formalised: the supremum of `|⟨x, A x⟩| / ‖x‖²` over finitely
supported `x` is the operator norm on `ℓ²` (for a bounded self-adjoint operator the
numerical radius is the norm, and finitely supported vectors are dense); and Kesten's
equivalence "amenable iff equality" (Kesten 1959, Popa 1994, Banica 1998 Thm 6.1).
The general fibre-functor principle stays open in `conj:fibre-preserves-fpdim`.

Archimedean step: T2 halfLineNorm_eq_two

No `sorry`, no axiom, no measured value.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Realisation.KestenNormRealisation

open Finset QOU.Core.LawvereCut QOU.FluidDynamics.KestenFusionGap

section Cut

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The half-line Rayleigh cut: lower probes are values `a` that some finitely supported
vector reaches (`a ‖x‖² ≤ |⟨x, A x⟩|`, `‖x‖² > 0`); upper probes bound every vector. -/
def halfLineCut : Cut K where
  lower a := ∃ (n : ℕ) (x : ℕ → K), 0 < normSq x n ∧ a * normSq x n ≤ |pathForm x n|
  upper b := ∀ (n : ℕ) (x : ℕ → K), |pathForm x n| ≤ b * normSq x n
  lower_down _ _ h := fun ⟨n, x, hp, hl⟩ =>
    ⟨n, x, hp, le_trans (mul_le_mul_of_nonneg_right h hp.le) hl⟩
  upper_up _ _ h hb n x :=
    le_trans (hb n x) (mul_le_mul_of_nonneg_right h (normSq_nonneg x n))
  ev _ _ := fun ⟨n, x, hp, hl⟩ hb => le_of_mul_le_mul_right (le_trans hl (hb n x)) hp

/-- `2` is an upper probe: the numerical radius of the half-line is at most `2`. -/
theorem halfLineCut_upper_two : (halfLineCut : Cut K).upper 2 :=
  fun n x => path_abs_rayleigh_le_two x n

/-- `2 - 2/(n+1)` is a lower probe, reached by the all-ones vector on `n + 1` vertices. -/
theorem halfLineCut_lower (n : ℕ) :
    (halfLineCut : Cut K).lower (2 - 2 / ((n : K) + 1)) := by
  have hn : (0 : K) < (n : K) + 1 := by positivity
  refine ⟨n, fun _ => 1, by rw [normSq_one]; exact hn, ?_⟩
  rw [normSq_one, pathForm_one, abs_of_nonneg (by positivity)]
  have : (2 - 2 / ((n : K) + 1)) * ((n : K) + 1) = 2 * (n : K) := by
    field_simp; ring
  rw [this]

/-- **Located, with the rate `2/(n+1)`.** -/
theorem halfLineCut_located [Archimedean K] : (halfLineCut : Cut K).Located := by
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_gt (2 / ε)
  refine ⟨2 - 2 / ((n : K) + 1), 2, halfLineCut_lower n, halfLineCut_upper_two, ?_⟩
  have hn1 : (0 : K) < (n : K) + 1 := by positivity
  have h2 : 2 / ε < (n : K) + 1 := by linarith
  rw [div_lt_iff₀ hε] at h2
  rw [sub_sub_cancel, div_le_iff₀ hn1]
  linarith

/-- `2` lies in the cut. Every upper probe `b` has `2n ≤ b (n + 1)` for all `n`, hence
`b ≥ 2` (the Archimedean property). -/
theorem halfLineCut_contains_two [Archimedean K] : (halfLineCut : Cut K).Contains 2 := by
  refine ⟨fun _ ⟨n, x, hp, hl⟩ => ?_, fun b hb => ?_⟩
  · exact le_of_mul_le_mul_right (le_trans hl (path_abs_rayleigh_le_two x n)) hp
  · by_contra hlt
    push_neg at hlt
    have hpos : 0 < 2 - b := by linarith
    obtain ⟨n, hn⟩ := exists_nat_gt (2 / (2 - b))
    have h := hb n (fun _ => 1)
    rw [pathForm_one, normSq_one, abs_of_nonneg (by positivity)] at h
    rw [div_lt_iff₀ hpos] at hn
    nlinarith

/-- **The half-line norm is `2`**, as a located cut: every point of the cut is `2`. -/
theorem halfLineCut_eq_two [Archimedean K] {y : K} (hy : (halfLineCut : Cut K).Contains y) :
    y = 2 :=
  Cut.Located.eq_of_contains halfLineCut_located hy halfLineCut_contains_two

/-- The fusion Rayleigh cut of a finite set `s` of simples with multiplicities `N`. -/
def fusionCut {ι : Type*} (s : Finset ι) (N : ι → ι → K) : Cut K where
  lower a := ∃ x : ι → K, 0 < ∑ i ∈ s, x i ^ 2 ∧
    a * ∑ i ∈ s, x i ^ 2 ≤ |∑ i ∈ s, ∑ j ∈ s, N i j * (x i * x j)|
  upper b := ∀ x : ι → K, |∑ i ∈ s, ∑ j ∈ s, N i j * (x i * x j)| ≤ b * ∑ i ∈ s, x i ^ 2
  lower_down _ _ h := fun ⟨x, hp, hl⟩ =>
    ⟨x, hp, le_trans (mul_le_mul_of_nonneg_right h hp.le) hl⟩
  upper_up _ _ h hb x :=
    le_trans (hb x) (mul_le_mul_of_nonneg_right h (Finset.sum_nonneg fun _ _ => sq_nonneg _))
  ev _ _ := fun ⟨x, hp, hl⟩ hb => le_of_mul_le_mul_right (le_trans hl (hb x)) hp

/-- **Kesten's inequality half, as a cut.** With a positive dimension function `d`
(`∑ b, N a b * d b ≤ d X * d a`), `d X` is an upper probe of the fusion cut, so every point of
it is at most `d X`. -/
theorem fusionCut_upper_dX {ι : Type*} (s : Finset ι) (N : ι → ι → K) (d : ι → K) (dX : K)
    (hN : ∀ a b, 0 ≤ N a b) (hsym : ∀ a b, N a b = N b a) (hd : ∀ a, 0 < d a)
    (hsup : ∀ a ∈ s, ∑ b ∈ s, N a b * d b ≤ dX * d a) : (fusionCut s N).upper dX :=
  fun x => schur_abs_rayleigh s N d (fun a => (d a)⁻¹) x dX hN hsym (fun a => (hd a).le)
    (fun a => mul_inv_cancel₀ (hd a).ne') hsup

end Cut

section Real

/-- The Rayleigh quotients `|⟨x, A x⟩| / ‖x‖²` of the half-line, finitely supported `x`. -/
def halfLineQuotients : Set ℝ :=
  {r | ∃ (n : ℕ) (x : ℕ → ℝ), 0 < normSq x n ∧ r = |pathForm x n| / normSq x n}

/-- **The half-line norm at the real place**: the supremum of the Rayleigh quotients. -/
noncomputable def halfLineNorm : ℝ := sSup halfLineQuotients

theorem halfLineQuotients_nonempty : halfLineQuotients.Nonempty :=
  ⟨_, 0, fun _ => 1, by rw [normSq_one]; norm_num, rfl⟩

theorem halfLineQuotients_bdd : BddAbove halfLineQuotients := by
  refine ⟨2, fun r ⟨n, x, hp, hr⟩ => ?_⟩
  rw [hr, div_le_iff₀ hp]
  exact path_abs_rayleigh_le_two x n

/-- The real supremum is a point of the located cut. -/
theorem halfLineNorm_located_contains :
    (halfLineCut : Cut ℝ).Located ∧ (halfLineCut : Cut ℝ).Contains halfLineNorm := by
  refine ⟨halfLineCut_located, fun a ⟨n, x, hp, hl⟩ => ?_, fun b hb => ?_⟩
  · refine le_trans ?_ (le_csSup halfLineQuotients_bdd ⟨n, x, hp, rfl⟩)
    rw [le_div_iff₀ hp]; exact hl
  · refine csSup_le halfLineQuotients_nonempty fun r ⟨n, x, hp, hr⟩ => ?_
    rw [hr, div_le_iff₀ hp]; exact hb n x

/-- **The `ℓ²` norm of the half-line `A_∞` is `2`** (as the supremum of the Rayleigh
quotients). -/
theorem halfLineNorm_eq_two : halfLineNorm = 2 :=
  halfLineCut_eq_two halfLineNorm_located_contains.2

/-- **Kesten's inequality half at the real place**: the supremum of the fusion Rayleigh
quotients over a finite set of simples is at most `d X`. -/
theorem fusionNorm_le {ι : Type*} (s : Finset ι) (N : ι → ι → ℝ) (d : ι → ℝ) (dX : ℝ)
    (hN : ∀ a b, 0 ≤ N a b) (hsym : ∀ a b, N a b = N b a) (hd : ∀ a, 0 < d a)
    (hsup : ∀ a ∈ s, ∑ b ∈ s, N a b * d b ≤ dX * d a)
    (hs : ∃ x : ι → ℝ, 0 < ∑ i ∈ s, x i ^ 2) :
    sSup {r | ∃ x : ι → ℝ, 0 < ∑ i ∈ s, x i ^ 2 ∧
        r = |∑ i ∈ s, ∑ j ∈ s, N i j * (x i * x j)| / ∑ i ∈ s, x i ^ 2} ≤ dX := by
  obtain ⟨x₀, hx₀⟩ := hs
  refine csSup_le ⟨_, x₀, hx₀, rfl⟩ fun r ⟨x, hp, hr⟩ => ?_
  rw [hr, div_le_iff₀ hp]
  exact fusionCut_upper_dX s N d dX hN hsym hd hsup x

end Real

end QOU.Transcendental.Realisation.KestenNormRealisation
