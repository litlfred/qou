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

* `DrinfeldJimboConj N Φ` — the comparison for one `Φ`: for every such `k, c` there is an
  invertible, weight-preserving `F` with `F · dSigma_j = Ř_j · F`, `j = 1, 2`. Weight
  preservation is our own addition, not stated in the sources; the trace argument needs it.
* `IsAssociatorMod N Φ` — `Φ` is a Drinfeld associator modulo degree `N`: inversion, pentagon
  and hexagon on every Drinfeld–Kohno family whose length-`N` words vanish. Group-likeness is not
  encoded (`ℚ⟨X, Y⟩` carries no coproduct here).
* `DrinfeldKohnoCited N` — **the cited result**: every associator modulo degree `N` satisfies
  `DrinfeldJimboConj N`. `isAssociatorMod_three` checks the hypothesis is met by
  `Φ = 1 + [X, Y]/24` at `N = 3`.
* `intertwine_eval`, `trace_siteWeight_eval_eq` — an intertwiner of the generators intertwines
  every noncommutative polynomial in them, and a weight-preserving one leaves every site-weighted
  trace unchanged.
* `formalBridgeA`, `formalBridgeA_of_cited` — **Bridge A, formal form, three strands,
  conditional on the comparison** (for one `Φ`, or for every associator via the cited result).
  For every braid word (a polynomial `p` in the two generators; `σ_j⁻¹ = σ_j − (q − q⁻¹)`) and every
  site weight `w`, `Tr(K_w · Ř(p)) = Tr(K_w · dσ(p))` in `k`. The left side is the Jimbo trace that
  `massClass` normalises; the right side is built from the rational associator alone.
* `drinfeldJimboConj_one` — the hypothesis at `N = 1` (the `q = 1` base point), for every
  `phiPoly r`.
* `drinfeldJimboConj_three` — **the hypothesis at `N = 3` for `Φ = 1 + [X, Y]/24`, proved**, by
  an explicit integer conjugator `F = 1 + d A₁ + d² A₂` at `c = 24 d`. This is the first level at
  which the associator enters; with `Φ = 1` no conjugator exists.
* `electron_trace_three`, `muon_trace_three` — the owner-ruled electron `σ₀σ₁σ₀` and muon
  `σ₀⁴σ₁⁻¹` site-weighted traces from Jimbo's R-matrix equal those from the Drinfeld braiding of
  `Φ = 1 + [X, Y]/24`, modulo `c³`, unconditionally. The Jimbo side contains no associator.

## Not proved here

* *(Superseded: `DrinfeldKohnoThree.drinfeldKohnoCited` proves `DrinfeldJimboConj N Φ` for
  every `N` and every associator modulo degree `N`.)* `DrinfeldJimboConj N Φ` for `N ≥ 4`. From `c³` on, `Φ` has degree-3 terms with `ζ(3)`-type
  coefficients in the KZ associator; a rational `Φ` must be chosen there, and the statement that
  the traces do not depend on that choice is not proved here. The `N = 3` traces above use the
  stage-1 `Φ = 1 + [X, Y]/24` of `RationalAssociator`, and only that `Φ`.
* `n` strands for `n ≥ 4` needs the Drinfeld braid action on `V^{⊗n}` from the associator
  (`HAdicDrinfeld.ModuleHexagon` gives the braided category, not the action on a fixed tensor
  power).
* That the corpus's own connection is KZ is Bridge A2, unchanged by this file.

-- Ref: [drinfeld1991] V. G. Drinfeld, On quasitriangular quasi-Hopf algebras and on a group that
--   is closely connected with Gal(Q̄/Q), Leningrad Math. J. 2 (1991), Thms A, A″ (p. 832), B
-- Ref: [drinfeld1990] V. G. Drinfeld, Quasi-Hopf algebras, Leningrad Math. J. 1 (1990)
--   (the twist equivalence with U_h𝔤; not held in the library)
-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987), Thm 1.2.8
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.FormalBridgeA

open QOU.IwahoriHecke.RMatrix
open QOU.BraidsAndKnots.RationalAssociator (eval eval_X eval_Y phiPoly eval_phiPoly phi expHalf
  Trunc3 DK3 DK4 Pentagon pentagon_phiPoly hexagon)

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

/-- **The Drinfeld–Kohno comparison for one `Φ`, on three strands, modulo `h^N`.** For every
commutative `ℚ`-algebra `K` and `c ∈ K` with `c ^ N = 0` there is an invertible
weight-preserving `F` carrying the Drinfeld generators of `Φ` to Jimbo's, `F · dσ_j = Ř_j(q) · F`,
at `q = e^{c/2}` modulo `c^N`.

The weight-preserving condition is **our own addition**: the cited sources give a twist
equivalence, not that the twist preserves weights on `V^{⊗3}`. It is what lets the trace
argument (`commute_siteWeight3`) go through, and it holds in the `N = 3` case proved below. -/
def DrinfeldJimboConj (N : ℕ) (Φ : FreeAlgebra ℚ (Fin 2)) : Prop :=
  ∀ (K : Type) [CommRing K] [Algebra ℚ K] (c : K), c ^ N = 0 →
    ∃ F G : Matrix T T K, F * G = 1 ∧ G * F = 1 ∧ WeightPreserving F ∧
      F * dSigma1 N c = rc1 (qh N c) (qhInv N c) * F ∧
      F * dSigma2 N Φ c = rc2 (qh N c) (qhInv N c) * F

/-- Every word of length `N` in elements of `S` vanishes. -/
def TruncWords {R : Type*} [Ring R] (N : ℕ) (S : Set R) : Prop :=
  ∀ l : List R, l.length = N → (∀ x ∈ l, x ∈ S) → l.prod = 0

/-- **`Φ` is a Drinfeld associator modulo degree `N`**, in the corpus's conventions
(`RationalAssociator.LowDegree`): on every algebra over `ℚ` and every Drinfeld–Kohno family whose
words of length `N` vanish, `Φ` satisfies inversion, the pentagon, and the hexagon with
`E = E_N(t/2)`. Group-likeness, also a hypothesis of the source, is not encoded here. -/
structure IsAssociatorMod (N : ℕ) (Φ : FreeAlgebra ℚ (Fin 2)) : Prop where
  inversion : ∀ (R : Type) [Ring R] [Algebra ℚ R] (a b : R),
    TruncWords N ({a, b} : Set R) → eval a b Φ * eval b a Φ = 1
  pentagon : ∀ (R : Type) [Ring R] [Algebra ℚ R] (t12 t13 t14 t23 t24 t34 : R),
    TruncWords N ({t12, t13, t14, t23, t24, t34} : Set R) → DK4 t12 t13 t14 t23 t24 t34 →
      Pentagon Φ t12 t13 t23 t24 t34
  hexagon : ∀ (R : Type) [Ring R] [Algebra ℚ R] (t12 t13 t23 : R),
    TruncWords N ({t12, t13, t23} : Set R) → DK3 t12 t13 t23 →
      expHalfT N (t13 + t23) =
        eval t13 t12 Φ * expHalfT N t13 * eval t23 t13 Φ * expHalfT N t23 * eval t12 t23 Φ

/-- **The cited Drinfeld–Kohno comparison, on three strands, modulo `h^N`**: every rational
associator modulo degree `N` satisfies `DrinfeldJimboConj N`. Deriving this needs Drinfeld 1991
Theorems A (the KZ associator and its uniqueness up to twist), A″ (a rational associator,
`Φ = exp P(h t¹², h t²³)` with `P` a rational Lie series) and B (associators over `ℚ` are related
by twists), together with the twist equivalence of `(U𝔤⟦h⟧, Δ, e^{ht/2}, Φ_KZ)` with `U_h𝔤`, which
is in Drinfeld 1990, *Quasi-Hopf algebras* (not held), and Kohno 1987. Theorem A″ alone is
rational existence only and mentions neither `U_h𝔤` nor Jimbo's R-matrix.

The claim ids below are not numeric, so `cited-result-audit.py` (which matches
`#theorem:<digits>`) does not register them; Theorem A″ has no claim id in the library's
`candidates.json`.

Cited result: drinfeld1991-quasitriangular#theorem:A, drinfeld1991-quasitriangular#theorem:B

**Now proved** in `DrinfeldKohnoThree.drinfeldKohnoCited`, for every `N`, by rigidity of the Hecke
algebra `H₃(q)` (the Casimir of `H₃` is the intertwiner); the weight condition is part of what is
proved there. -/
def DrinfeldKohnoCited (N : ℕ) : Prop :=
  ∀ Φ : FreeAlgebra ℚ (Fin 2), IsAssociatorMod N Φ → DrinfeldJimboConj N Φ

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

/-- **Bridge A, formal form, from the cited result**, for an associator `Φ` modulo degree `N`. -/
theorem formalBridgeA_of_cited {N : ℕ} {Φ : FreeAlgebra ℚ (Fin 2)} (hcite : DrinfeldKohnoCited N)
    (hΦ : IsAssociatorMod N Φ) (K : Type) [CommRing K] [Algebra ℚ K] (c : K) (hc : c ^ N = 0)
    (w : Fin 2 → K) (p : FreeAlgebra ℚ (Fin 2)) :
    Matrix.trace (siteWeight3 w * eval (rc1 (qh N c) (qhInv N c)) (rc2 (qh N c) (qhInv N c)) p) =
      Matrix.trace (siteWeight3 w * eval (dSigma1 N c) (dSigma2 N Φ c) p) :=
  formalBridgeA (hcite Φ hΦ) K c hc w p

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

/-! ## The first level at which the associator enters, `N = 3`

Write `c = 24 d`. Then `q = 1 + 12d + 72d²`, `q⁻¹ = 1 − 12d + 72d²`,
`Φ(c P₁₂, c P₂₃) = 1 + 24d² C` with `C = P₁₂P₂₃ − P₂₃P₁₂`, and every matrix below has integer
entries. The conjugator is `F = 1 + d A₁ + d² A₂`, found in exact arithmetic by
`computations/probes/formal_bridge_a_three_strand_conj_probe.py` (`A₁ = 24 X₁`, `A₂ = 576 X₂`);
`G = 1 − d A₁ + d² (A₁² − A₂)` is its inverse and `F' = F · Φ(c P₂₃, c P₁₂) = 1 + d A₁ + d² B₂`. -/

section Three

omit [Algebra ℚ k] in
theorem p12_mul_self : (p12 : Matrix T T k) * p12 = 1 := by
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [p12, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
      Prod.ext_iff]

omit [Algebra ℚ k] in
theorem p23_mul_self : (p23 : Matrix T T k) * p23 = 1 := by
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [p23, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
      Prod.ext_iff]

theorem expHalfT_three {R : Type*} [Ring R] [Algebra ℚ R] (x : R) :
    expHalfT 3 x = 1 + (2⁻¹ : ℚ) • x + (8⁻¹ : ℚ) • x ^ 2 := by
  simp only [expHalfT, Finset.sum_range_succ, Finset.sum_range_zero, zero_add, pow_zero,
    pow_one, Nat.factorial_zero, Nat.factorial_one, Nat.factorial_two]
  norm_num

theorem s_half (d : k) : (2⁻¹ : ℚ) • ((24 : ℚ) • d) = 12 * d := by
  have h : (2⁻¹ * 24 : ℚ) = 12 := by norm_num
  rw [smul_smul, h, Algebra.smul_def, map_ofNat]

theorem s_eighth (d : k) : (8⁻¹ : ℚ) • ((24 : ℚ) • d) ^ 2 = 72 * d ^ 2 := by
  have h : (8⁻¹ * 24 ^ 2 : ℚ) = 72 := by norm_num
  rw [smul_pow, smul_smul, h, Algebra.smul_def, map_ofNat]

theorem s_phi (d : k) : (1 / 24 : ℚ) • (((24 : ℚ) • d) * ((24 : ℚ) • d)) = 24 * d ^ 2 := by
  have h : (1 / 24 * (24 * 24) : ℚ) = 24 := by norm_num
  rw [smul_mul_smul_comm, smul_smul, h, Algebra.smul_def, map_ofNat, sq]

theorem qh_three (d : k) : qh 3 ((24 : ℚ) • d) = 1 + 12 * d + 72 * d ^ 2 := by
  rw [qh, expHalfT_three, s_half, s_eighth]

theorem qhInv_three (d : k) : qhInv 3 ((24 : ℚ) • d) = 1 - 12 * d + 72 * d ^ 2 := by
  rw [qhInv, expHalfT_three, smul_neg, s_half, neg_sq, s_eighth]
  ring

theorem mul_expHalfT_three (d : k) (P : Matrix T T k) (hP : P * P = 1) :
    P * expHalfT 3 (((24 : ℚ) • d) • P) = P + (12 * d) • 1 + (72 * d ^ 2) • P := by
  rw [expHalfT_three, smul_pow, sq P, hP, ← smul_assoc (2⁻¹ : ℚ) ((24 : ℚ) • d) P,
    ← smul_assoc (8⁻¹ : ℚ) (((24 : ℚ) • d) ^ 2) (1 : Matrix T T k), s_half, s_eighth]
  simp only [mul_add, mul_one, Matrix.mul_smul, hP]

theorem phi_three (d : k) (A B : Matrix T T k) :
    eval (((24 : ℚ) • d) • A) (((24 : ℚ) • d) • B) (phiPoly (1 / 24)) =
      1 + (24 * d ^ 2) • (A * B - B * A) := by
  rw [eval_phiPoly, phi, smul_mul_smul_comm ((24 : ℚ) • d) A ((24 : ℚ) • d) B,
    smul_mul_smul_comm ((24 : ℚ) • d) B ((24 : ℚ) • d) A, ← smul_sub, ← smul_assoc, s_phi]

/-- The integer matrix `A₁ = 24 X₁` of the `N = 3` conjugator. -/
def conjA1 : Matrix T T k :=
  Matrix.of fun a b =>
    if a = (0, 0, 1) ∧ b = (0, 1, 0) then (6 : k) else
    if a = (0, 0, 1) ∧ b = (1, 0, 0) then (6 : k) else
    if a = (0, 1, 0) ∧ b = (0, 0, 1) then (-6 : k) else
    if a = (0, 1, 0) ∧ b = (1, 0, 0) then (6 : k) else
    if a = (0, 1, 1) ∧ b = (0, 1, 1) then (4 : k) else
    if a = (0, 1, 1) ∧ b = (1, 0, 1) then (6 : k) else
    if a = (0, 1, 1) ∧ b = (1, 1, 0) then (6 : k) else
    if a = (1, 0, 0) ∧ b = (0, 0, 1) then (-6 : k) else
    if a = (1, 0, 0) ∧ b = (0, 1, 0) then (-6 : k) else
    if a = (1, 0, 1) ∧ b = (0, 1, 1) then (-6 : k) else
    if a = (1, 0, 1) ∧ b = (1, 0, 1) then (4 : k) else
    if a = (1, 0, 1) ∧ b = (1, 1, 0) then (6 : k) else
    if a = (1, 1, 0) ∧ b = (0, 1, 1) then (-6 : k) else
    if a = (1, 1, 0) ∧ b = (1, 0, 1) then (-6 : k) else
    if a = (1, 1, 0) ∧ b = (1, 1, 0) then (4 : k) else
    0

/-- The integer matrix `A₂ = 576 X₂` of the `N = 3` conjugator. -/
def conjA2 : Matrix T T k :=
  Matrix.of fun a b =>
    if a = (0, 0, 1) ∧ b = (0, 1, 0) then (24 : k) else
    if a = (0, 0, 1) ∧ b = (1, 0, 0) then (24 : k) else
    if a = (0, 1, 0) ∧ b = (0, 0, 1) then (-24 : k) else
    if a = (0, 1, 1) ∧ b = (1, 0, 1) then (24 : k) else
    if a = (0, 1, 1) ∧ b = (1, 1, 0) then (72 : k) else
    if a = (1, 0, 0) ∧ b = (0, 0, 1) then (48 : k) else
    if a = (1, 0, 1) ∧ b = (0, 1, 1) then (-24 : k) else
    0

/-- The integer matrix `B₂ = A₂ − 24 C` of the `N = 3` conjugator. -/
def conjB2 : Matrix T T k :=
  Matrix.of fun a b =>
    if a = (0, 0, 1) ∧ b = (1, 0, 0) then (48 : k) else
    if a = (0, 1, 0) ∧ b = (1, 0, 0) then (-24 : k) else
    if a = (0, 1, 1) ∧ b = (1, 0, 1) then (48 : k) else
    if a = (0, 1, 1) ∧ b = (1, 1, 0) then (48 : k) else
    if a = (1, 0, 0) ∧ b = (0, 0, 1) then (24 : k) else
    if a = (1, 0, 0) ∧ b = (0, 1, 0) then (24 : k) else
    if a = (1, 0, 1) ∧ b = (0, 1, 1) then (-48 : k) else
    if a = (1, 0, 1) ∧ b = (1, 1, 0) then (24 : k) else
    if a = (1, 1, 0) ∧ b = (0, 1, 1) then (24 : k) else
    if a = (1, 1, 0) ∧ b = (1, 0, 1) then (-24 : k) else
    0

/-- The integer matrix `A₁² − A₂` of the `N = 3` conjugator. -/
def conjG2 : Matrix T T k :=
  Matrix.of fun a b =>
    if a = (0, 0, 1) ∧ b = (0, 0, 1) then (-72 : k) else
    if a = (0, 0, 1) ∧ b = (0, 1, 0) then (-60 : k) else
    if a = (0, 0, 1) ∧ b = (1, 0, 0) then (12 : k) else
    if a = (0, 1, 0) ∧ b = (0, 0, 1) then (-12 : k) else
    if a = (0, 1, 0) ∧ b = (0, 1, 0) then (-72 : k) else
    if a = (0, 1, 0) ∧ b = (1, 0, 0) then (-36 : k) else
    if a = (0, 1, 1) ∧ b = (0, 1, 1) then (-56 : k) else
    if a = (0, 1, 1) ∧ b = (1, 0, 1) then (-12 : k) else
    if a = (0, 1, 1) ∧ b = (1, 1, 0) then (12 : k) else
    if a = (1, 0, 0) ∧ b = (0, 0, 1) then (-12 : k) else
    if a = (1, 0, 0) ∧ b = (0, 1, 0) then (-36 : k) else
    if a = (1, 0, 0) ∧ b = (1, 0, 0) then (-72 : k) else
    if a = (1, 0, 1) ∧ b = (0, 1, 1) then (-60 : k) else
    if a = (1, 0, 1) ∧ b = (1, 0, 1) then (-56 : k) else
    if a = (1, 0, 1) ∧ b = (1, 1, 0) then (12 : k) else
    if a = (1, 1, 0) ∧ b = (0, 1, 1) then (-12 : k) else
    if a = (1, 1, 0) ∧ b = (1, 0, 1) then (-84 : k) else
    if a = (1, 1, 0) ∧ b = (1, 1, 0) then (-56 : k) else
    0

/-- The commutator `C = P₁₂P₂₃ − P₂₃P₁₂`, written out. -/
def commP : Matrix T T k :=
  Matrix.of fun a b =>
    if a = (0, 0, 1) ∧ b = (0, 1, 0) then (1 : k) else
    if a = (0, 0, 1) ∧ b = (1, 0, 0) then (-1 : k) else
    if a = (0, 1, 0) ∧ b = (0, 0, 1) then (-1 : k) else
    if a = (0, 1, 0) ∧ b = (1, 0, 0) then (1 : k) else
    if a = (0, 1, 1) ∧ b = (1, 0, 1) then (-1 : k) else
    if a = (0, 1, 1) ∧ b = (1, 1, 0) then (1 : k) else
    if a = (1, 0, 0) ∧ b = (0, 0, 1) then (1 : k) else
    if a = (1, 0, 0) ∧ b = (0, 1, 0) then (-1 : k) else
    if a = (1, 0, 1) ∧ b = (0, 1, 1) then (1 : k) else
    if a = (1, 0, 1) ∧ b = (1, 1, 0) then (-1 : k) else
    if a = (1, 1, 0) ∧ b = (0, 1, 1) then (-1 : k) else
    if a = (1, 1, 0) ∧ b = (1, 0, 1) then (1 : k) else
    0

theorem expHalfT_three_eq {R : Type*} [Ring R] [Algebra ℚ R] (x : R) :
    expHalfT 3 x = expHalf x := by
  rw [expHalfT_three, expHalf, sq]
  norm_num

theorem trunc3_of_truncWords {R : Type*} [Ring R] {S : Set R} (h : TruncWords 3 S) :
    Trunc3 S := by
  intro x y z hx hy hz
  have := h [x, y, z] rfl (by
    simp only [List.mem_cons, List.mem_nil_iff, or_false]
    rintro w (rfl | rfl | rfl) <;> assumption)
  simpa [mul_assoc] using this

/-- The hypothesis of the cited result is met: `Φ = 1 + [X, Y]/24` is an associator modulo
degree 3 (from `RationalAssociator.LowDegree`). -/
theorem isAssociatorMod_three : IsAssociatorMod 3 (phiPoly (1 / 24)) where
  inversion R _ _ a b h := by
    rw [eval_phiPoly, eval_phiPoly]
    exact QOU.BraidsAndKnots.RationalAssociator.inversion _ (trunc3_of_truncWords h)
  pentagon R _ _ _ _ _ _ _ _ h hDK := pentagon_phiPoly _ (trunc3_of_truncWords h) hDK
  hexagon R _ _ t12 t13 t23 h hDK := by
    simp only [eval_phiPoly, expHalfT_three_eq]
    exact hexagon (trunc3_of_truncWords h) hDK.n12_3 hDK.n13_2

set_option maxHeartbeats 8000000 in
omit [Algebra ℚ k] in
theorem comm12 : (p12 : Matrix T T k) * p23 - p23 * p12 = commP := by
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [p12, p23, commP, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
      Matrix.sub_apply, Prod.ext_iff]

omit [Algebra ℚ k] in
theorem comm21 : (p23 : Matrix T T k) * p12 - p12 * p23 = -commP := by
  rw [← comm12, neg_sub]

/-- The conjugator `F = 1 + d A₁ + d² A₂`. -/
def conjF (d : k) : Matrix T T k := 1 + d • conjA1 + d ^ 2 • conjA2

/-- Its inverse modulo `d³`, `G = 1 − d A₁ + d² (A₁² − A₂)`. -/
def conjG (d : k) : Matrix T T k := 1 - d • conjA1 + d ^ 2 • conjG2

/-- `F' = F · Φ(c P₂₃, c P₁₂)` modulo `d³`. -/
def conjF' (d : k) : Matrix T T k := 1 + d • conjA1 + d ^ 2 • conjB2

omit [Algebra ℚ k] in
theorem d_pow_four {d : k} (hd : d ^ 3 = 0) : d ^ 4 = 0 := by
  rw [pow_succ, hd, zero_mul]

set_option maxHeartbeats 8000000 in
omit [Algebra ℚ k] in
theorem conjF_mul_conjG {d : k} (hd : d ^ 3 = 0) : conjF d * conjG d = 1 := by
  have hd4 := d_pow_four hd
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [conjF, conjG, conjA1, conjA2, conjG2, Matrix.mul_apply, Fintype.sum_prod_type,
      Fin.sum_univ_two, Matrix.add_apply, Matrix.sub_apply, Matrix.one_apply,
      Prod.ext_iff] <;>
    (try ring_nf) <;> (try simp only [hd, hd4, zero_mul, add_zero, sub_zero])
    <;> (try ring_nf)

set_option maxHeartbeats 8000000 in
omit [Algebra ℚ k] in
theorem conjG_mul_conjF {d : k} (hd : d ^ 3 = 0) : conjG d * conjF d = 1 := by
  have hd4 := d_pow_four hd
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [conjF, conjG, conjA1, conjA2, conjG2, Matrix.mul_apply, Fintype.sum_prod_type,
      Fin.sum_univ_two, Matrix.add_apply, Matrix.sub_apply, Matrix.one_apply,
      Prod.ext_iff] <;>
    (try ring_nf) <;> (try simp only [hd, hd4, zero_mul, add_zero, sub_zero])
    <;> (try ring_nf)

set_option maxHeartbeats 8000000 in
omit [Algebra ℚ k] in
theorem conjF_weightPreserving (d : k) : WeightPreserving (conjF d) := by
  intro a b
  fin_cases a <;> fin_cases b <;>
    simp [wt, conjF, conjA1, conjA2, Matrix.add_apply,
      Prod.ext_iff]

set_option maxHeartbeats 8000000 in
omit [Algebra ℚ k] in
/-- `F` carries the first Drinfeld generator to `Ř₁`. -/
theorem conjF_sigma1 {d : k} (hd : d ^ 3 = 0) :
    conjF d * (p12 + (12 * d) • 1 + (72 * d ^ 2) • p12) =
      rc1 (1 + 12 * d + 72 * d ^ 2) (1 - 12 * d + 72 * d ^ 2) * conjF d := by
  have hd4 := d_pow_four hd
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [conjF, conjA1, conjA2, p12, rc1, rCheck, Matrix.mul_apply, Fintype.sum_prod_type,
      Fin.sum_univ_two, Matrix.add_apply, Matrix.smul_apply, Matrix.one_apply, Prod.ext_iff] <;>
    (try ring_nf) <;> (try simp only [hd, hd4, zero_mul, add_zero, sub_zero])
    <;> (try ring_nf)

set_option maxHeartbeats 8000000 in
omit [Algebra ℚ k] in
/-- `F'` carries the bare second generator `P₂₃ E(c P₂₃)` to `Ř₂`. -/
theorem conjF'_sigma2 {d : k} (hd : d ^ 3 = 0) :
    conjF' d * (p23 + (12 * d) • 1 + (72 * d ^ 2) • p23) =
      rc2 (1 + 12 * d + 72 * d ^ 2) (1 - 12 * d + 72 * d ^ 2) * conjF' d := by
  have hd4 := d_pow_four hd
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [conjF', conjA1, conjB2, p23, rc2, rCheck, Matrix.mul_apply, Fintype.sum_prod_type,
      Fin.sum_univ_two, Matrix.add_apply, Matrix.smul_apply, Matrix.one_apply, Prod.ext_iff] <;>
    (try ring_nf) <;> (try simp only [hd, hd4, zero_mul, add_zero, sub_zero])
    <;> (try ring_nf)

set_option maxHeartbeats 8000000 in
omit [Algebra ℚ k] in
/-- `F · Φ(c P₂₃, c P₁₂) = F'` modulo `d³`. -/
theorem conjF_mul_phiInv {d : k} (hd : d ^ 3 = 0) :
    conjF d * (1 + (24 * d ^ 2) • -commP) = conjF' d := by
  have hd4 := d_pow_four hd
  ext a b
  fin_cases a <;> fin_cases b <;>
    simp [conjF, conjF', conjA1, conjA2, conjB2, commP, Matrix.mul_apply, Fintype.sum_prod_type,
      Fin.sum_univ_two, Matrix.add_apply, Matrix.one_apply,
      Prod.ext_iff] <;>
    (try ring_nf) <;> (try simp only [hd, hd4, zero_mul, add_zero, sub_zero])
    <;> (try ring_nf)

omit [Algebra ℚ k] in
/-- `Φ(c P₂₃, c P₁₂) · Φ(c P₁₂, c P₂₃) = 1` modulo `d³`. -/
theorem phiInv_mul_phi {d : k} (hd : d ^ 3 = 0) :
    (1 + (24 * d ^ 2) • -commP) * (1 + (24 * d ^ 2) • (commP : Matrix T T k)) = 1 := by
  have hd4 := d_pow_four hd
  have h : (24 * d ^ 2) * (24 * d ^ 2) = 0 := by
    rw [show (24 * d ^ 2) * (24 * d ^ 2) = 576 * d ^ 4 by ring, hd4, mul_zero]
  rw [add_mul, one_mul, mul_add, mul_one, smul_mul_smul_comm, h, zero_smul, add_zero,
    smul_neg, add_neg_cancel_right]

/-- **The Drinfeld–Kohno comparison at `N = 3` for the stage-1 rational associator, proved.**
`DrinfeldJimboConj 3 (phiPoly (1/24))` holds: on `V^{⊗3}`, modulo `c³`, the Drinfeld braiding of
`Φ = 1 + [X, Y]/24` is conjugate to Jimbo's by a weight-preserving `F`. This is the first order at
which the associator enters, and it is needed there: with `Φ = 1` no conjugator exists. -/
theorem drinfeldJimboConj_three : DrinfeldJimboConj 3 (phiPoly (1 / 24)) := by
  intro K _ _ c hc
  obtain ⟨d, rfl⟩ : ∃ d : K, c = (24 : ℚ) • d :=
    ⟨(24 : ℚ)⁻¹ • c, by rw [smul_smul]; norm_num⟩
  have hd : d ^ 3 = 0 := by
    calc d ^ 3 = ((24 : ℚ)⁻¹) ^ 3 • (((24 : ℚ) • d) ^ 3) := by rw [smul_pow, smul_smul]; norm_num
      _ = 0 := by rw [hc, smul_zero]
  refine ⟨conjF d, conjG d, conjF_mul_conjG hd, conjG_mul_conjF hd, conjF_weightPreserving d,
    ?_, ?_⟩
  · rw [dSigma1, mul_expHalfT_three d p12 p12_mul_self, qh_three, qhInv_three]
    exact conjF_sigma1 hd
  · rw [dSigma2, phi_three, phi_three, mul_expHalfT_three d p23 p23_mul_self, qh_three,
      qhInv_three, comm12, comm21]
    calc conjF d * ((1 + (24 * d ^ 2) • -commP) * (p23 + (12 * d) • 1 + (72 * d ^ 2) • p23) *
          (1 + (24 * d ^ 2) • commP))
        = conjF d * (1 + (24 * d ^ 2) • -commP) * (p23 + (12 * d) • 1 + (72 * d ^ 2) • p23) *
          (1 + (24 * d ^ 2) • commP) := by simp only [mul_assoc]
      _ = rc2 (1 + 12 * d + 72 * d ^ 2) (1 - 12 * d + 72 * d ^ 2) * conjF d *
          ((1 + (24 * d ^ 2) • -commP) * (1 + (24 * d ^ 2) • commP)) := by
        rw [conjF_mul_phiInv hd, conjF'_sigma2 hd, ← conjF_mul_phiInv hd]
        simp only [mul_assoc]
      _ = rc2 (1 + 12 * d + 72 * d ^ 2) (1 - 12 * d + 72 * d ^ 2) * conjF d := by
        rw [phiInv_mul_phi hd, mul_one]

/-! ## The lepton traces at `N = 3`

The owner-ruled electron `σ₀σ₁σ₀` and muon `σ₀⁴σ₁⁻¹`, with `σ₀ ↦ Ř₁`, `σ₁ ↦ Ř₂` on Jimbo's side
and `σ₀ ↦ dσ₁`, `σ₁ ↦ dσ₂` on Drinfeld's. The inverse is written through the Hecke relation,
`σ⁻¹ = σ − (q − q⁻¹)`, on both sides with the same scalar `q − q⁻¹ ∈ K`. -/

/-- **The electron trace at `N = 3` is the same computed from Jimbo's R-matrix and from the
Drinfeld braiding of `Φ = 1 + [X, Y]/24`**, for every site weight, modulo `c³`. -/
theorem electron_trace_three (K : Type) [CommRing K] [Algebra ℚ K] (c : K) (hc : c ^ 3 = 0)
    (w : Fin 2 → K) :
    Matrix.trace (siteWeight3 w * (rc1 (qh 3 c) (qhInv 3 c) * rc2 (qh 3 c) (qhInv 3 c) *
        rc1 (qh 3 c) (qhInv 3 c))) =
      Matrix.trace (siteWeight3 w * (dSigma1 3 c * dSigma2 3 (phiPoly (1 / 24)) c *
        dSigma1 3 c)) := by
  have h := formalBridgeA drinfeldJimboConj_three K c hc w
    (FreeAlgebra.ι ℚ 0 * FreeAlgebra.ι ℚ 1 * FreeAlgebra.ι ℚ 0)
  simpa only [map_mul, eval_X, eval_Y] using h

/-- **The muon trace at `N = 3`**, the same comparison for `σ₀⁴σ₁⁻¹`. -/
theorem muon_trace_three (K : Type) [CommRing K] [Algebra ℚ K] (c : K) (hc : c ^ 3 = 0)
    (w : Fin 2 → K) :
    Matrix.trace (siteWeight3 w * (rc1 (qh 3 c) (qhInv 3 c) ^ 4 *
        (rc2 (qh 3 c) (qhInv 3 c) - (qh 3 c - qhInv 3 c) • 1))) =
      Matrix.trace (siteWeight3 w * (dSigma1 3 c ^ 4 *
        (dSigma2 3 (phiPoly (1 / 24)) c - (qh 3 c - qhInv 3 c) • 1))) := by
  have h1 := formalBridgeA drinfeldJimboConj_three K c hc w
    (FreeAlgebra.ι ℚ 0 ^ 4 * FreeAlgebra.ι ℚ 1)
  have h2 := formalBridgeA drinfeldJimboConj_three K c hc w (FreeAlgebra.ι ℚ 0 ^ 4)
  simp only [map_mul, map_pow, eval_X, eval_Y] at h1 h2
  simp only [mul_sub, Matrix.mul_smul, mul_one, Matrix.trace_sub, Matrix.trace_smul, h1, h2]

end Three

end QOU.BraidsAndKnots.HAdicDrinfeld.FormalBridgeA
