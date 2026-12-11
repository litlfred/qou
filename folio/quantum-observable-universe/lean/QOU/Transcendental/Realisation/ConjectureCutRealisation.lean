import QOU.Core.ConjectureCutForms
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.RingTheory.AlgebraicIndependent.Defs
import Mathlib.Topology.Algebra.MvPolynomial

/-!
# QOU.Transcendental.Realisation.ConjectureCutRealisation — cut forms mean what they say

Bean `qou-tnz2`. Each conjecture shape of `QOU.Core.ConjectureCutForms` is
equivalent to the usual statement about the real points of the cuts:

* `isIrrationalCut_iff`: `IsIrrationalCut c ↔ Irrational (realise c hc)`;
* `polyApart_iff`: `PolyApart P c ↔ P(realise c) ≠ 0`;
* `algIndepCuts_iff`: `AlgIndepCuts c ↔ AlgebraicIndependent ℚ (realise ∘ c)`;
* `linIndepCuts_iff`: `LinIndepCuts c ↔` no nonzero integer relation among the real points;
* `cutsConverge_iff`: `CutsConverge k v ↔ realise (k N) → realise v`.

So restating a conjecture on cuts changes nothing in its content; it only moves
the statement off `ℝ`. The one analytic fact used is the real place itself
(`exists_unique_real`, completeness) plus continuity of polynomials.

Archimedean step: T2 exists_unique_real

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Realisation.ConjectureCutRealisation

open QOU.Core.LawvereCut QOU.Core.ConjectureCutForms
open QOU.Transcendental.Realisation.CutRealisation Filter Topology

/-- The real point of a cut is `q` exactly when the cut contains `q`. -/
theorem realise_eq_iff_contains (c : Cut ℚ) (hc : c.Located) (q : ℚ) :
    realise c hc = q ↔ c.Contains q := by
  constructor
  · intro h
    have hs := realise_spec c hc
    rw [h] at hs
    exact ⟨fun a ha => by exact_mod_cast hs.1 a ha, fun b hb => by exact_mod_cast hs.2 b hb⟩
  · exact realise_eq_of_contains c hc

/-- **Irrationality on cuts is irrationality.** -/
theorem isIrrationalCut_iff (c : Cut ℚ) (hc : c.Located) :
    IsIrrationalCut c ↔ Irrational (realise c hc) := by
  unfold IsIrrationalCut Irrational
  constructor
  · rintro h ⟨q, hq⟩
    exact h q ((realise_eq_iff_contains c hc q).mp hq.symm)
  · intro h q hq
    exact h ⟨q, ((realise_eq_iff_contains c hc q).mpr hq).symm⟩

/-- The tuple of real points. -/
noncomputable def realiseTuple {n : ℕ} (c : Fin n → Cut ℚ) (hc : ∀ i, (c i).Located) :
    Fin n → ℝ := fun i => realise (c i) (hc i)

/-- Real evaluation of a rational polynomial. -/
noncomputable def evalR {n : ℕ} (P : MvPolynomial (Fin n) ℚ) (x : Fin n → ℝ) : ℝ :=
  MvPolynomial.eval x (MvPolynomial.map (algebraMap ℚ ℝ) P)

theorem evalR_cast {n : ℕ} (P : MvPolynomial (Fin n) ℚ) (y : Fin n → ℚ) :
    evalR P (fun i => (y i : ℝ)) = (MvPolynomial.eval y P : ℝ) := by
  unfold evalR
  rw [MvPolynomial.eval_map]
  have : (fun i => (y i : ℝ)) = (algebraMap ℚ ℝ) ∘ y := rfl
  rw [this]
  show _ = (algebraMap ℚ ℝ) (MvPolynomial.eval₂ (RingHom.id ℚ) y P)
  rw [MvPolynomial.eval₂_comp_left]
  rfl

theorem continuous_evalR {n : ℕ} (P : MvPolynomial (Fin n) ℚ) : Continuous (evalR P) :=
  MvPolynomial.continuous_eval _

/-- A real point lies in every probe box. -/
theorem realise_mem_box {n : ℕ} {c : Fin n → Cut ℚ} (hc : ∀ i, (c i).Located)
    {a b : Fin n → ℚ} (hab : ProbeBox c a b) (i : Fin n) :
    (a i : ℝ) ≤ realiseTuple c hc i ∧ realiseTuple c hc i ≤ b i :=
  ⟨(realise_spec (c i) (hc i)).1 _ (hab i).1, (realise_spec (c i) (hc i)).2 _ (hab i).2⟩

/-- Clamping to an interval containing `x` does not move a point away from `x`. -/
theorem abs_clamp_sub_le {lo hi x r : ℝ} (hlo : lo ≤ x) (hhi : x ≤ hi) :
    |max lo (min hi r) - x| ≤ |r - x| := by
  rcases le_total r hi with h1 | h1
  · rw [min_eq_right h1]
    rcases le_total lo r with h2 | h2
    · rw [max_eq_right h2]
    · rw [max_eq_left h2, abs_of_nonpos (by linarith), abs_of_nonpos (by linarith)]
      linarith
  · rw [min_eq_left h1, max_eq_right (hlo.trans hhi), abs_of_nonneg (by linarith),
      abs_of_nonneg (by linarith)]
    linarith

/-- **Apartness on cuts is nonvanishing at the real point.** -/
theorem polyApart_iff {n : ℕ} (P : MvPolynomial (Fin n) ℚ) (c : Fin n → Cut ℚ)
    (hc : ∀ i, (c i).Located) :
    PolyApart P c ↔ evalR P (realiseTuple c hc) ≠ 0 := by
  set x := realiseTuple c hc with hx
  constructor
  · rintro ⟨δ, hδ, a, b, hab, hP⟩ h0
    -- continuity at `x`: points near `x` have `|P| < δ`
    have hcont := (continuous_evalR P).continuousAt (x := x)
    rw [Metric.continuousAt_iff] at hcont
    obtain ⟨η, hη, hη'⟩ := hcont (δ : ℝ) (by exact_mod_cast hδ)
    -- a rational point of the box within `η/2` of `x` in each coordinate
    have hr : ∀ i, ∃ r : ℚ, |(r : ℝ) - x i| < η / 2 := fun i => by
      obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show x i - η / 2 < x i + η / 2 by linarith)
      exact ⟨r, abs_sub_lt_iff.mpr ⟨by linarith, by linarith⟩⟩
    choose r hr using hr
    set y : Fin n → ℚ := fun i => max (a i) (min (b i) (r i))
    have hyb : ∀ i, a i ≤ y i ∧ y i ≤ b i := fun i =>
      ⟨le_max_left _ _, max_le ((realise_mem_box hc hab i).1.trans (realise_mem_box hc hab i).2
        |> fun h => by exact_mod_cast h) (min_le_left _ _)⟩
    have hyx : ∀ i, |(y i : ℝ) - x i| < η / 2 := fun i => by
      have := abs_clamp_sub_le (r := (r i : ℝ)) (realise_mem_box hc hab i).1
        (realise_mem_box hc hab i).2
      have hcast : ((y i : ℚ) : ℝ) = max (a i : ℝ) (min (b i : ℝ) (r i : ℝ)) := by
        simp [y]
      rw [hcast]
      exact lt_of_le_of_lt this (hr i)
    have hdist : dist (fun i => (y i : ℝ)) x < η := by
      rw [dist_pi_lt_iff hη]
      intro i
      rw [Real.dist_eq]
      linarith [hyx i]
    have h1 := hη' hdist
    rw [Real.dist_eq, h0, sub_zero, evalR_cast] at h1
    have h2 := hP y hyb
    have : (δ : ℝ) ≤ |(MvPolynomial.eval y P : ℝ)| := by exact_mod_cast h2
    linarith
  · intro hne
    set m := |evalR P x| with hm
    have hmpos : 0 < m := abs_pos.mpr hne
    have hcont := (continuous_evalR P).continuousAt (x := x)
    rw [Metric.continuousAt_iff] at hcont
    obtain ⟨η, hη, hη'⟩ := hcont (m / 2) (half_pos hmpos)
    obtain ⟨ε, hε0, hεη⟩ := exists_rat_btwn (show (0 : ℝ) < η / 2 by linarith)
    obtain ⟨δ, hδ0, hδm⟩ := exists_rat_btwn (show (0 : ℝ) < m / 2 by linarith)
    have hres : ∀ i, ∃ ab : ℚ × ℚ, (c i).lower ab.1 ∧ (c i).upper ab.2 ∧ ab.2 - ab.1 ≤ ε :=
      fun i => by
        obtain ⟨a, b, ha, hb, hab⟩ := hc i ε (by exact_mod_cast hε0)
        exact ⟨(a, b), ha, hb, hab⟩
    choose ab hab using hres
    refine ⟨δ, by exact_mod_cast hδ0, fun i => (ab i).1, fun i => (ab i).2,
      fun i => ⟨(hab i).1, (hab i).2.1⟩, fun y hy => ?_⟩
    have hbox : ProbeBox c (fun i => (ab i).1) (fun i => (ab i).2) :=
      fun i => ⟨(hab i).1, (hab i).2.1⟩
    have hdist : dist (fun i => (y i : ℝ)) x < η := by
      rw [dist_pi_lt_iff hη]
      intro i
      rw [Real.dist_eq]
      have h1 := realise_mem_box hc hbox i
      have h2 : ((ab i).2 : ℝ) - (ab i).1 ≤ ε := by exact_mod_cast (hab i).2.2
      have h3 : ((ab i).1 : ℝ) ≤ y i := by exact_mod_cast (hy i).1
      have h4 : (y i : ℝ) ≤ (ab i).2 := by exact_mod_cast (hy i).2
      rw [abs_sub_lt_iff]
      constructor <;> simp only [x, realiseTuple] at h1 ⊢ <;> linarith [h1.1, h1.2]
    have h1 := hη' hdist
    rw [Real.dist_eq, evalR_cast] at h1
    have h2 : m / 2 ≤ |(MvPolynomial.eval y P : ℝ)| := by
      have := abs_sub_abs_le_abs_sub (evalR P x) ((MvPolynomial.eval y P : ℝ))
      rw [abs_sub_comm] at this
      linarith
    have : (δ : ℝ) ≤ |(MvPolynomial.eval y P : ℝ)| := by linarith
    exact_mod_cast this

/-- **Algebraic independence on cuts is algebraic independence of the real points.** -/
theorem algIndepCuts_iff {n : ℕ} (c : Fin n → Cut ℚ) (hc : ∀ i, (c i).Located) :
    AlgIndepCuts c ↔ AlgebraicIndependent ℚ (realiseTuple c hc) := by
  rw [algebraicIndependent_iff]
  have key : ∀ P : MvPolynomial (Fin n) ℚ,
      MvPolynomial.aeval (realiseTuple c hc) P = evalR P (realiseTuple c hc) := by
    intro P
    simp [evalR, MvPolynomial.aeval_def, MvPolynomial.eval_map]
  constructor
  · intro h P hP
    by_contra hne
    exact (polyApart_iff P c hc).mp (h P hne) (by rw [← key]; exact hP)
  · intro h P hne
    rw [polyApart_iff P c hc, ← key]
    exact fun h0 => hne (h P h0)

/-- **Algebraic on cuts is algebraic.** -/
theorem isAlgebraicCut_iff (c : Cut ℚ) (hc : c.Located) :
    IsAlgebraicCut c ↔ IsAlgebraic ℚ (realise c hc) := by
  have hc' : ∀ i, (![c] i).Located := fun i => by fin_cases i; exact hc
  have key : ∀ P : Polynomial ℚ,
      evalR (P.toMvPolynomial 0) (realiseTuple ![c] hc') = Polynomial.aeval (realise c hc) P := by
    intro P
    have : evalR (P.toMvPolynomial 0) (realiseTuple ![c] hc') =
        MvPolynomial.aeval (realiseTuple ![c] hc') (P.toMvPolynomial 0) := by
      simp [evalR, MvPolynomial.aeval_def, MvPolynomial.eval_map]
    rw [this, MvPolynomial.aeval_toMvPolynomial]
    rfl
  unfold IsAlgebraicCut IsAlgebraic
  simp only [polyApart_iff _ ![c] hc', key, not_not]

/-- **Linear independence on cuts.** No nonzero integer relation holds among the
real points. -/
theorem linIndepCuts_iff {n : ℕ} (c : Fin n → Cut ℚ) (hc : ∀ i, (c i).Located) :
    LinIndepCuts c ↔ ∀ v : Fin n → ℤ, v ≠ 0 → ∑ i, (v i : ℝ) * realiseTuple c hc i ≠ 0 := by
  have key : ∀ v : Fin n → ℤ,
      evalR (linForm v) (realiseTuple c hc) = ∑ i, (v i : ℝ) * realiseTuple c hc i := by
    intro v
    simp [evalR, linForm, MvPolynomial.smul_eq_C_mul]
  simp only [LinIndepCuts, polyApart_iff _ c hc, key]

/-- **Convergence on cuts is convergence of the real points.** -/
theorem cutsConverge_iff (k : ℕ → Cut ℚ) (hk : ∀ N, (k N).Located) (v : Cut ℚ)
    (hv : v.Located) :
    CutsConverge k v ↔ Tendsto (fun N => realise (k N) (hk N)) atTop (𝓝 (realise v hv)) := by
  rw [Metric.tendsto_atTop]
  constructor
  · intro h ε hε
    obtain ⟨ε', hε'0, hε'⟩ := exists_rat_btwn hε
    obtain ⟨N₀, hN₀⟩ := h ε' (by exact_mod_cast hε'0)
    refine ⟨N₀, fun N hN => ?_⟩
    obtain ⟨a, b, a', b', ha, hb, ha', hb', hw⟩ := hN₀ N hN
    have s1 := realise_spec (k N) (hk N)
    have s2 := realise_spec v hv
    have h1 := s1.1 a ha
    have h2 := s1.2 b hb
    have h3 := s2.1 a' ha'
    have h4 := s2.2 b' hb'
    have hw' : ((max b b' : ℚ) : ℝ) - ((min a a' : ℚ) : ℝ) ≤ ε' := by exact_mod_cast hw
    push_cast at hw'
    rw [Real.dist_eq, abs_sub_lt_iff]
    constructor
    · have := le_max_left (b : ℝ) b'
      have := min_le_right (a : ℝ) a'
      linarith
    · have := le_max_right (b : ℝ) b'
      have := min_le_left (a : ℝ) a'
      linarith
  · intro h ε hε
    have hε4 : (0 : ℚ) < ε / 4 := by positivity
    obtain ⟨N₀, hN₀⟩ := h (ε / 4 : ℚ) (by exact_mod_cast hε4)
    obtain ⟨a', b', ha', hb', hw'⟩ := hv (ε / 4) hε4
    refine ⟨N₀, fun N hN => ?_⟩
    obtain ⟨a, b, ha, hb, hw⟩ := hk N (ε / 4) hε4
    refine ⟨a, b, a', b', ha, hb, ha', hb', ?_⟩
    have s1 := realise_spec (k N) (hk N)
    have s2 := realise_spec v hv
    have h1 := s1.1 a ha
    have h2 := s1.2 b hb
    have h3 := s2.1 a' ha'
    have h4 := s2.2 b' hb'
    have hd := hN₀ N hN
    rw [Real.dist_eq, abs_sub_lt_iff] at hd
    have hw1 : (b : ℝ) - a ≤ ((ε / 4 : ℚ) : ℝ) := by exact_mod_cast hw
    have hw2 : (b' : ℝ) - a' ≤ ((ε / 4 : ℚ) : ℝ) := by exact_mod_cast hw'
    push_cast at hw1 hw2 hd
    have key : ((max b b' : ℚ) : ℝ) - ((min a a' : ℚ) : ℝ) ≤ ε := by
      push_cast
      rcases le_total (b : ℝ) b' with hbb | hbb <;>
        rcases le_total (a : ℝ) a' with haa | haa <;>
        simp only [max_eq_left, max_eq_right, min_eq_left, min_eq_right, hbb, haa] <;>
        linarith
    exact_mod_cast key

end QOU.Transcendental.Realisation.ConjectureCutRealisation
