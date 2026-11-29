import BraidKnotOctonion.RMatrixSl2
import Mathlib.LinearAlgebra.Matrix.Trace
import QOU.BraidsAndKnots.RationalAssociator.DrinfeldKohno

/-!
# Bridge A, formal form: the Drinfeld braiding of a rational associator against Jimbo's

Bean `qou-5ufw`, constructive item 1.2 (owner choice 2026-11-29): the KZ side of Bridge A taken
over `ℚ` and modulo `h^N`, with a rational associator in place of the KZ monodromy. This file
states the comparison for `V = k²` (the `𝔤𝔩₂` fundamental) on three strands and proves what
follows from it.

**Setting.** `k` is a commutative `ℚ`-algebra and `c ∈ k` with `c ^ N = 0`; for
`k = ℚ[h]/(h^N)` take `c = h`. The `𝔤𝔩₂` Casimir acts on `V ⊗ V` by the flip, so `t_ij ↦ P_ij`.
For `Φ ∈ ℚ⟨X, Y⟩` the Drinfeld generators on `V^{⊗3}` are

* `dSigma1 N c = P₁₂ · E_N(c P₁₂)`,
* `dSigma2 N Φ c = Φ(c P₂₃, c P₁₂) · P₂₃ · E_N(c P₂₃) · Φ(c P₁₂, c P₂₃)`,

with `E_N(x) = Σ_{i<N} x^i / (2^i i!)` (`exp(x/2)` truncated, as `RationalAssociator.expHalfTrunc`)
and `Φ(B, A) = Φ(A, B)⁻¹` for a rational associator (Drinfeld's (5.12)). Jimbo's side is
`rc1`, `rc2` of `BraidKnotOctonion.RMatrixSl2` at `q = E_N(c)`, `q⁻¹ = E_N(−c)`.

## Results (sorry-free)

* `DrinfeldJimboConj N Φ` — the cited hypothesis: for every such `k, c` there is an invertible,
  weight-preserving `F` with `F · dSigma_j = Ř_j · F`, `j = 1, 2`.
* `intertwine_eval`, `trace_siteWeight_eval_eq` — an intertwiner of the generators intertwines
  every noncommutative polynomial in them, and a weight-preserving one leaves every site-weighted
  trace unchanged.
* `formalBridgeA` — **Bridge A, formal form, three strands, conditional on the cited result.**
  For every braid word (a polynomial `p` in the two generators; `σ_j⁻¹ = σ_j − (q − q⁻¹)`) and every
  site weight `w`, `Tr(K_w · Ř(p)) = Tr(K_w · dσ(p))` in `k`. The left side is the Jimbo trace that
  `massClass` normalises; the right side is built from the rational associator alone.
* `drinfeldJimboConj_one` — the hypothesis at `N = 1` (the `q = 1` base point), for every
  `phiPoly r`.

## Not proved here

* `DrinfeldJimboConj 3 (phiPoly (1/24))`, the first level at which the associator enters, is
  verified in exact arithmetic (sympy; an explicit `F = 1 + c X₁ + c² X₂` exists with `X₁, X₂`
  weight-preserving and rational), and without the associator (`Φ = 1`) no `F` exists at all,
  since the braid relation then fails at order `c²`. Its Lean proof is not written yet.
* `n` strands for `n ≥ 4` needs the Drinfeld braid action on `V^{⊗n}` from the associator
  (`HAdicDrinfeld.ModuleHexagon` gives the braided category, not the action on a fixed tensor
  power).
* That the corpus's own connection is KZ is Bridge A2, unchanged by this file.

-- Ref: [drinfeld1991] V. G. Drinfeld, On quasitriangular quasi-Hopf algebras and on a group that
--   is closely connected with Gal(Q̄/Q), Leningrad Math. J. 2 (1991), Thm A, Thm A″ (p. 3)
-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987), Thm 1.2.8
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.FormalBridgeA

open QOU.IwahoriHecke.RMatrix
open QOU.BraidsAndKnots.RationalAssociator (eval phiPoly eval_phiPoly phi)

/-- The basis of `V^{⊗3}`, `V = k²`. -/
abbrev T : Type := Fin 2 × Fin 2 × Fin 2

variable {k : Type*} [CommRing k] [Algebra ℚ k]

/-- The flip of the first two tensor factors. -/
def p12 : Matrix T T k := Matrix.of fun a b => if a = (b.2.1, b.1, b.2.2) then 1 else 0

/-- The flip of the last two tensor factors. -/
def p23 : Matrix T T k := Matrix.of fun a b => if a = (b.1, b.2.2, b.2.1) then 1 else 0

/-- `exp(x/2)` truncated at degree `N`: `Σ_{i<N} x^i / (2^i i!)`. -/
noncomputable def expHalfT {R : Type*} [Ring R] [Algebra ℚ R] (N : ℕ) (x : R) : R :=
  ∑ i ∈ Finset.range N, ((2 ^ i * i.factorial : ℕ) : ℚ)⁻¹ • x ^ i

/-- `q = e^{h/2}` modulo `h^N`, at `h = c`. -/
noncomputable def qh (N : ℕ) (c : k) : k := expHalfT N c

/-- `q⁻¹ = e^{−h/2}` modulo `h^N`, at `h = c`. -/
noncomputable def qhInv (N : ℕ) (c : k) : k := expHalfT N (-c)

/-- The first Drinfeld generator `P₁₂ · E_N(c P₁₂)`. -/
noncomputable def dSigma1 (N : ℕ) (c : k) : Matrix T T k := p12 * expHalfT N (c • p12)

/-- The second Drinfeld generator `Φ(c P₂₃, c P₁₂) · P₂₃ E_N(c P₂₃) · Φ(c P₁₂, c P₂₃)`. -/
noncomputable def dSigma2 (N : ℕ) (Φ : FreeAlgebra ℚ (Fin 2)) (c : k) : Matrix T T k :=
  eval (c • p23) (c • p12) Φ * (p23 * expHalfT N (c • p23)) * eval (c • p12) (c • p23) Φ

/-- The weight of a basis vector: the number of tensor factors equal to `e₁`. -/
def wt (a : T) : ℕ := a.1.val + a.2.1.val + a.2.2.val

/-- `F` maps each weight space into itself. -/
def WeightPreserving (F : Matrix T T k) : Prop := ∀ a b, wt a ≠ wt b → F a b = 0

/-- The site weight `K_w = w^{⊗3}`, `w = (w 0, w 1)`, as a diagonal matrix. -/
def siteWeight3 (w : Fin 2 → k) : Matrix T T k :=
  Matrix.diagonal fun a => w a.1 * w a.2.1 * w a.2.2

/-- **Formal Drinfeld–Kohno for the `𝔤𝔩₂` fundamental on three strands, modulo `h^N`.** For every
commutative `ℚ`-algebra `K` and `c ∈ K` with `c ^ N = 0` there is an invertible weight-preserving
`F` carrying the Drinfeld generators of `Φ` to Jimbo's, `F · dσ_j = Ř_j(q) · F`, at
`q = e^{c/2}` modulo `c^N`. For `Φ` a rational Drinfeld associator this is Drinfeld's theorem
(the quasi-Hopf algebra `(U𝔤⟦h⟧, Δ, e^{ht/2}, Φ)` is twist-equivalent to `U_h𝔤`, and the twist
fixes the Cartan subalgebra), read on `V^{⊗3}` and truncated.

Cited result: drinfeld1991-quasitriangular#theorem:A (with Theorem A″, p. 3) -/
def DrinfeldJimboConj (N : ℕ) (Φ : FreeAlgebra ℚ (Fin 2)) : Prop :=
  ∀ (K : Type) [CommRing K] [Algebra ℚ K] (c : K), c ^ N = 0 →
    ∃ F G : Matrix T T K, F * G = 1 ∧ G * F = 1 ∧ WeightPreserving F ∧
      F * dSigma1 N c = rc1 (qh N c) (qhInv N c) * F ∧
      F * dSigma2 N Φ c = rc2 (qh N c) (qhInv N c) * F

/-! ## Intertwiners and site-weighted traces -/

/-- An intertwiner of two pairs of generators intertwines every polynomial in them. -/
theorem intertwine_eval {F X Y X' Y' : Matrix T T k} (h1 : F * X = X' * F)
    (h2 : F * Y = Y' * F) (p : FreeAlgebra ℚ (Fin 2)) :
    F * eval X Y p = eval X' Y' p * F := by
  induction p using FreeAlgebra.induction
  next r =>
    rw [AlgHom.commutes, AlgHom.commutes]
    exact (Algebra.commutes r F).symm
  next i =>
    fin_cases i
    · simpa [eval] using h1
    · simpa [eval] using h2
  next a b ha hb =>
    rw [map_mul, map_mul, ← mul_assoc, ha, mul_assoc, hb, ← mul_assoc]
  next a b ha hb =>
    rw [map_add, map_add, mul_add, add_mul, ha, hb]

omit [Algebra ℚ k] in
theorem siteWeight_entry_eq {a b : T} (h : wt a = wt b) (w : Fin 2 → k) :
    w a.1 * w a.2.1 * w a.2.2 = w b.1 * w b.2.1 * w b.2.2 := by
  obtain ⟨a1, a2, a3⟩ := a
  obtain ⟨b1, b2, b3⟩ := b
  revert h
  fin_cases a1 <;> fin_cases a2 <;> fin_cases a3 <;> fin_cases b1 <;> fin_cases b2 <;>
    fin_cases b3 <;> intro h <;> first | (simp [wt] at h; done) | ring

omit [Algebra ℚ k] in
/-- A weight-preserving matrix commutes with every site weight. -/
theorem commute_siteWeight3 {F : Matrix T T k} (hF : WeightPreserving F) (w : Fin 2 → k) :
    siteWeight3 w * F = F * siteWeight3 w := by
  ext a b
  simp only [siteWeight3, Matrix.diagonal_mul, Matrix.mul_diagonal]
  by_cases h : wt a = wt b
  · rw [siteWeight_entry_eq h w, mul_comm]
  · rw [hF a b h, mul_zero, zero_mul]

/-- **A weight-preserving intertwiner leaves every site-weighted trace unchanged.** -/
theorem trace_siteWeight_eval_eq {F G X Y X' Y' : Matrix T T k} (hGF : G * F = 1)
    (hFG : F * G = 1) (hF : WeightPreserving F) (h1 : F * X = X' * F) (h2 : F * Y = Y' * F)
    (w : Fin 2 → k) (p : FreeAlgebra ℚ (Fin 2)) :
    Matrix.trace (siteWeight3 w * eval X' Y' p) = Matrix.trace (siteWeight3 w * eval X Y p) := by
  have hconj : eval X' Y' p = F * eval X Y p * G := by
    rw [intertwine_eval h1 h2 p, mul_assoc, hFG, mul_one]
  have hD := commute_siteWeight3 hF w
  rw [hconj]
  calc Matrix.trace (siteWeight3 w * (F * eval X Y p * G))
      = Matrix.trace (F * (siteWeight3 w * eval X Y p) * G) := by
        congr 1
        simp only [← mul_assoc, hD]
    _ = Matrix.trace (G * (F * (siteWeight3 w * eval X Y p))) := Matrix.trace_mul_comm _ _
    _ = Matrix.trace (siteWeight3 w * eval X Y p) := by rw [← mul_assoc, hGF, one_mul]

/-- **Bridge A, formal form, on three strands, conditional on the cited Drinfeld–Kohno
comparison.** For every braid word `p` (a polynomial in the two generators) and every site
weight `w`, the site-weighted Jimbo trace at `q = e^{c/2}` equals the site-weighted trace of the
Drinfeld braiding built from the rational associator `Φ`, in `K`, modulo `c^N`. -/
theorem formalBridgeA {N : ℕ} {Φ : FreeAlgebra ℚ (Fin 2)} (hDK : DrinfeldJimboConj N Φ)
    (K : Type) [CommRing K] [Algebra ℚ K] (c : K) (hc : c ^ N = 0) (w : Fin 2 → K)
    (p : FreeAlgebra ℚ (Fin 2)) :
    Matrix.trace (siteWeight3 w * eval (rc1 (qh N c) (qhInv N c)) (rc2 (qh N c) (qhInv N c)) p) =
      Matrix.trace (siteWeight3 w * eval (dSigma1 N c) (dSigma2 N Φ c) p) := by
  obtain ⟨F, G, hFG, hGF, hF, h1, h2⟩ := hDK K c hc
  exact trace_siteWeight_eval_eq hGF hFG hF h1 h2 w p

/-! ## The base point `N = 1` -/

theorem expHalfT_one {R : Type*} [Ring R] [Algebra ℚ R] (x : R) : expHalfT 1 x = 1 := by
  simp [expHalfT]

omit [Algebra ℚ k] in
theorem rc1_one_one : rc1 (1 : k) 1 = p12 := by
  ext a b
  fin_cases a <;> fin_cases b <;> simp [rc1, rCheck, p12, Prod.ext_iff]

omit [Algebra ℚ k] in
theorem rc2_one_one : rc2 (1 : k) 1 = p23 := by
  ext a b
  fin_cases a <;> fin_cases b <;> simp [rc2, rCheck, p23, Prod.ext_iff]

/-- At `N = 1` (so `c = 0`) both sides are the permutation matrices and `F = 1` works. -/
theorem drinfeldJimboConj_one (r : ℚ) : DrinfeldJimboConj 1 (phiPoly r) := by
  intro K _ _ c hc
  rw [pow_one] at hc
  subst hc
  refine ⟨1, 1, one_mul 1, one_mul 1, fun a b hab => Matrix.one_apply_ne fun h => hab (congrArg wt h),
    ?_, ?_⟩
  · simp [dSigma1, qh, qhInv, expHalfT_one, rc1_one_one]
  · simp [dSigma2, qh, qhInv, expHalfT_one, rc2_one_one, eval_phiPoly, phi]

end QOU.BraidsAndKnots.HAdicDrinfeld.FormalBridgeA
