import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NoncommRing

/-!
# No faithful paired-trace chart is a class function

Pure algebra; no measured value. Audit `docs/audits/2026-12-07-class-cut-chart.md`; preregistration
`computations/probes/mtower/class_cut_chart/PREREGISTRATION.md`.

A **paired-trace chart** is `r(a) = tr(s a · a) / tr(a)²` with `s` an anti-multiplicative map. Every
such chart has the cut law on a braided Markov tower (`CentreTraceChart.traceChart_chain`, which needs
only `s 1 = 1` and `s (x y) = s y · s x` and window membership) and ignores an idle strand when `s`
commutes with the strand inclusion (`CentreTraceChart.traceChart_idle`). This file decides which of
them are class functions.

* `paired_conj_of_central`: if `s g · g` is central, the paired trace is invariant under conjugation by
  `g`. Nothing else is needed: no positivity, no symmetry.
* `central_of_paired_conj`: conversely, if the paired form is symmetric (`tr ∘ s = tr`, `s` involutive),
  nondegenerate, `2` is cancellable in `R`, and the paired trace is invariant under conjugation by `g`,
  then `s g · g` is central.
* `block_twist_scalar`: on a block `P` where a Hecke generator `g` (`g² = h g + 1`) is not a scalar, a
  twist `x = s g` satisfying the same quadratic relation with `x P = ζ (g − h) P` forces `ζ = −1`.
* `no_faithful_class_chart` (**the no-go**): if the paired form is symmetric and faithful
  (`tr(s x · x) = 0 → x = 0`), then it is **not** invariant under conjugation by a Hecke generator that
  is non-scalar on some block on which central elements act as scalars. The isotropic witness is
  `(g + q⁻¹) P`.
* `grouplike_collapse`: when `s gᵢ · gᵢ` is a scalar `ζᵢ` for every letter, `s w · w = ζ₁⋯ζₘ` for every
  word: on a single braid such a chart is `ζ^e tr(1)/tr(w)²`, a `|tr|²` chart.
* `hecke_twist`: the sign twist `s g = h − g` (`= −g⁻¹`) respects the Hecke relation and has
  `s g · g = −1`: the unique scalar twist (`block_twist_scalar`).

So a chart that is both a class function and has the cut law exists in the paired-trace family only with
an isotropic (non-faithful, not positive) paired form, and on braids it carries no information beyond
`tr(w)` and the exponent sum. The production centre chart is a class function outside this family and
has no cut law; the production trace chart (`QOU_MTOWER_CHART=herm`) is faithful, so it is not a class
function.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.ClassCutChart

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

section Conjugation

variable (tr : A →+ R) (htr : ∀ x y, tr (x * y) = tr (y * x)) (s : A →+ A) (hs1 : s 1 = 1)
  (hsm : ∀ x y, s (x * y) = s y * s x)
include htr hs1 hsm

omit [Algebra R A] in
/-- **Central twist gives a class function.** If `s g · g` commutes with everything, the paired trace
`tr(s a · a)` is invariant under `a ↦ g a g⁻¹`. -/
theorem paired_conj_of_central (g gi : A) (hg : g * gi = 1) (hg' : gi * g = 1)
    (hz : ∀ y, s g * g * y = y * (s g * g)) (a : A) :
    tr (s (g * a * gi) * (g * a * gi)) = tr (s a * a) := by
  have hsi : s gi * s g = 1 := by rw [← hsm, hg, hs1]
  have e : s (g * a * gi) * (g * a * gi) = s gi * (s a * (s g * g) * a) * gi := by
    rw [hsm, hsm]; simp only [mul_assoc]
  rw [e, htr, ← hz (s a)]
  have : gi * (s gi * (s g * g * s a * a)) = gi * (s gi * s g) * g * (s a * a) := by
    simp only [mul_assoc]
  rw [this, hsi, mul_one, hg', one_mul]

omit [Algebra R A] htr hs1 in
/-- The symmetric paired form: `tr(s u · v) = tr(s v · u)`. -/
theorem paired_symm (htrs : ∀ x, tr (s x) = tr x) (hss : ∀ x, s (s x) = x) (u v : A) :
    tr (s u * v) = tr (s v * u) := by
  rw [← htrs (s u * v), hsm, hss]

omit [Algebra R A] in
/-- **Class invariance forces a central twist.** Symmetric, nondegenerate paired form, `2` cancellable:
if `tr(s a · a)` is invariant under conjugation by `g`, then `s g · g` is central. -/
theorem central_of_paired_conj (htrs : ∀ x, tr (s x) = tr x) (hss : ∀ x, s (s x) = x)
    (hnd : ∀ x, (∀ y, tr (s y * x) = 0) → x = 0) (h2 : ∀ r : R, 2 * r = 0 → r = 0)
    (g gi : A) (hg : g * gi = 1) (hg' : gi * g = 1)
    (hinv : ∀ a, tr (s (g * a * gi) * (g * a * gi)) = tr (s a * a)) (b : A) :
    s g * g * b = b * (s g * g) := by
  have hsym := paired_symm tr s hsm htrs hss
  -- polarisation: the conjugated bilinear form equals the original one
  have hpol : ∀ a c, tr (s (g * a * gi) * (g * c * gi)) = tr (s a * c) := by
    intro a c
    have h3 := hinv (a + c)
    have hac : g * (a + c) * gi = g * a * gi + g * c * gi := by rw [mul_add, add_mul]
    rw [hac, map_add, map_add, add_mul, mul_add, mul_add, map_add, map_add, map_add, add_mul,
      mul_add, mul_add, map_add, map_add, map_add, hinv a, hinv c,
      hsym (g * c * gi) (g * a * gi), hsym c a] at h3
    have : 2 * (tr (s (g * a * gi) * (g * c * gi)) - tr (s a * c)) = 0 := by
      linear_combination h3
    exact sub_eq_zero.1 (h2 _ this)
  -- the adjoint of conjugation by g is conjugation by s g
  set w := gi * s gi with hw
  have hwz : w * (s g * g) = 1 := by
    have : gi * s gi * (s g * g) = gi * (s gi * s g) * g := by simp only [mul_assoc]
    rw [hw, this, ← hsm, hg, hs1, mul_one, hg']
  have hzw : s g * g * w = 1 := by
    have : s g * g * (gi * s gi) = s g * (g * gi) * s gi := by simp only [mul_assoc]
    rw [hw, this, hg, mul_one, ← hsm, hg', hs1]
  have hadj : ∀ a c, tr (s (g * a * gi) * (g * c * gi)) = tr (s a * (s g * g * c * w)) := by
    intro a c
    rw [hsm, hsm]
    have e1 : s gi * (s a * s g) * (g * c * gi) = (s gi * (s a * (s g * g) * c)) * gi := by
      simp only [mul_assoc]
    have e2 : gi * (s gi * (s a * (s g * g) * c)) = w * (s a * (s g * g) * c) := by
      rw [hw]; simp only [mul_assoc]
    have e3 : s a * (s g * g) * c * w = s a * (s g * g * c * w) := by simp only [mul_assoc]
    rw [e1, htr, e2, htr, e3]
  have hfix : s g * g * b * w = b := by
    apply sub_eq_zero.1
    apply hnd
    intro y
    rw [mul_sub, map_sub, ← hadj, hpol, sub_self]
  calc s g * g * b = s g * g * b * (w * (s g * g)) := by rw [hwz, mul_one]
    _ = s g * g * b * w * (s g * g) := by simp only [mul_assoc]
    _ = b * (s g * g) := by rw [hfix]

end Conjugation

section Block

/-! ### A Hecke generator on a block: the only scalar twist is `−1` -/

variable (g P : A) (h : R) (hgg : g * g = h • g + 1) (hPP : P * P = P) (hPg : P * g = g * P)
include hgg hPP hPg

/-- Elements `a P + b g P` multiply like `R[g]/(g² − h g − 1)`. -/
theorem blk_mul (a b c d : R) :
    (a • P + b • (g * P)) * (c • P + d • (g * P)) =
      (a * c + b * d) • P + (a * d + b * c + b * d * h) • (g * P) := by
  have e1 : P * (g * P) = g * P := by rw [← mul_assoc, hPg, mul_assoc, hPP]
  have e2 : (g * P) * P = g * P := by rw [mul_assoc, hPP]
  have e3 : (g * P) * (g * P) = h • (g * P) + P := by
    have : (g * P) * (g * P) = (g * g) * (P * P) := by
      rw [mul_assoc, ← mul_assoc P, hPg]; simp only [mul_assoc]
    rw [this, hPP, hgg, add_mul, one_mul, smul_mul_assoc]
  simp only [add_mul, mul_add, smul_mul_smul_comm, hPP, e1, e2, e3, smul_add, smul_smul]
  module

/-- **The block twist is `−1`.** On a block `P` where `P` and `g P` are independent, if `x` satisfies the
same Hecke relation as `g`, commutes with `P`, and `x P = ζ (g − h) P`, then `ζ = −1`. -/
theorem block_twist_scalar [IsDomain R] (hh : h ≠ 0)
    (hind : ∀ a b : R, a • P + b • (g * P) = 0 → a = 0 ∧ b = 0)
    (x : A) (hxx : x * x = h • x + 1) (hxP : x * P = P * x) (ζ : R)
    (hy : x * P = (-(ζ * h)) • P + ζ • (g * P)) : ζ = -1 := by
  have hsq : (x * P) * (x * P) = h • (x * P) + P := by
    rw [mul_assoc, ← mul_assoc P, ← hxP, mul_assoc, hPP, ← mul_assoc, hxx, add_mul, one_mul,
      smul_mul_assoc]
  rw [hy, blk_mul g P h hgg hPP hPg] at hsq
  have hz : (-(ζ * h) * -(ζ * h) + ζ * ζ - (h * -(ζ * h) + 1)) • P
      + (-(ζ * h) * ζ + ζ * -(ζ * h) + ζ * ζ * h - h * ζ) • (g * P) = 0 := by
    rw [sub_smul, sub_smul]
    have : (h * -(ζ * h) + 1) • P + (h * ζ) • (g * P)
        = h • ((-(ζ * h)) • P + ζ • (g * P)) + P := by module
    rw [← sub_eq_zero] at hsq
    rw [← sub_eq_zero]
    calc _ = (-(ζ * h) * -(ζ * h) + ζ * ζ) • P
            + (-(ζ * h) * ζ + ζ * -(ζ * h) + ζ * ζ * h) • (g * P)
            - ((h * -(ζ * h) + 1) • P + (h * ζ) • (g * P)) - 0 := by module
      _ = 0 := by rw [this, hsq, sub_zero]
  obtain ⟨h1, h2⟩ := hind _ _ hz
  have h2' : h * (ζ * (ζ + 1)) = 0 := by linear_combination -h2
  rcases mul_eq_zero.1 ((mul_eq_zero.1 h2').resolve_left hh) with h0 | h0
  · rw [h0] at h1
    have : (1 : R) = 0 := by linear_combination -h1
    exact absurd this one_ne_zero
  · linear_combination h0

end Block

section NoGo

/-! ### The no-go -/

/-- **No faithful symmetric paired-trace chart is a class function** (for a Hecke generator acting
non-scalarly on a block). Data: a trace `tr`, an additive anti-multiplicative involution `s` fixing the
scalars with `tr ∘ s = tr`; a Hecke generator `g` (`g² = h g + 1`, `h = q − q⁻¹ ≠ 0`); a central
idempotent `P` on which every central element is a scalar (a simple block, Schur) and on which `g` is not
a scalar (`P`, `g P` independent). If the paired form is faithful, `tr(s x · x) = 0 → x = 0`, then
`a ↦ tr(s a · a)` is **not** invariant under conjugation by `g`. -/
theorem no_faithful_class_chart [IsDomain R] (tr : A →+ R) (htr : ∀ x y, tr (x * y) = tr (y * x))
    (s : A →+ A) (hs1 : s 1 = 1) (hsm : ∀ x y, s (x * y) = s y * s x)
    (hsR : ∀ (r : R) (x : A), s (r • x) = r • s x)
    (htrs : ∀ x, tr (s x) = tr x) (hss : ∀ x, s (s x) = x) (h2 : (2 : R) ≠ 0)
    (hfaith : ∀ x, tr (s x * x) = 0 → x = 0)
    (g P : A) (q qi h : R) (hq : q * qi = 1) (hh : h = q - qi) (hh0 : h ≠ 0)
    (hgg : g * g = h • g + 1) (hPP : P * P = P) (hPc : ∀ y, P * y = y * P)
    (hblock : ∀ z : A, (∀ y, z * y = y * z) → ∃ ζ : R, z * P = ζ • P)
    (hind : ∀ a b : R, a • P + b • (g * P) = 0 → a = 0 ∧ b = 0) :
    ¬ ∀ a, tr (s (g * (a * (g - h • 1))) * (g * (a * (g - h • 1)))) = tr (s a * a) := by
  intro hinv
  set gi := g - h • (1 : A) with hgi
  have hg : g * gi = 1 := by
    rw [hgi, mul_sub, hgg, mul_smul_comm, mul_one]; abel
  have hg' : gi * g = 1 := by
    rw [hgi, sub_mul, hgg, smul_mul_assoc, one_mul]; abel
  -- class invariance forces a central twist
  have hz := central_of_paired_conj tr htr s hs1 hsm htrs hss (fun x hx => hfaith x (hx x))
    (fun r hr => (mul_eq_zero.1 hr).resolve_left h2) g gi hg hg'
    (fun a => by simpa only [mul_assoc] using hinv a)
  obtain ⟨ζ, hζ⟩ := hblock (s g * g) (fun y => hz y)
  -- x = s g on the block is ζ (g − h)
  have hxP : s g * P = (-(ζ * h)) • P + ζ • (g * P) := by
    have : s g * P = s g * g * P * gi := by
      rw [mul_assoc (s g * g), hPc gi, ← mul_assoc, mul_assoc (s g), hg, mul_one]
    rw [this, hζ, smul_mul_assoc, hgi, mul_sub, mul_smul_comm, mul_one, ← hPc g, smul_sub,
      smul_smul]
    module
  have hxx : s g * s g = h • s g + 1 := by rw [← hsm, hgg, map_add, hsR, hs1]
  have hζ1 := block_twist_scalar g P h hgg hPP (hPc g) hh0 hind (s g) hxx (hPc (s g)).symm ζ hxP
  -- the isotropic vector (g + q⁻¹) P
  set e := (g + qi • (1 : A)) * P with he
  have hse : s (g + qi • (1 : A)) * ((g + qi • (1 : A)) * P) = 0 := by
    have t1 : s g * ((g + qi • (1 : A)) * P) = (s g * g) * P + qi • (s g * P) := by
      rw [add_mul, mul_add, smul_mul_assoc, one_mul, mul_smul_comm, mul_assoc]
    have t2 : qi • (1 : A) * ((g + qi • (1 : A)) * P) = qi • (g * P) + (qi * qi) • P := by
      rw [smul_mul_assoc, one_mul, add_mul, smul_mul_assoc, one_mul, smul_add, smul_smul]
    have hqh : (-1 + qi * h + qi * qi : R) = 0 := by rw [hh]; linear_combination hq
    rw [map_add, hsR, hs1, add_mul, t1, t2, hζ, hxP, hζ1]
    have : (-1 : R) • P + qi • ((-(-1 * h)) • P + (-1 : R) • (g * P)) + (qi • (g * P) + (qi * qi) • P)
        = (-1 + qi * h + qi * qi) • P := by module
    rw [this, hqh, zero_smul]
  have hQ : tr (s e * e) = 0 := by
    rw [he, hsm, mul_assoc, hse, mul_zero, map_zero]
  have he0 := hfaith e hQ
  have : qi • P + (1 : R) • (g * P) = 0 := by
    rw [← he0, he, add_mul, one_smul, smul_mul_assoc, one_mul, add_comm]
  exact one_ne_zero (hind _ _ this).2

end NoGo

section Construction

/-! ### What a class-invariant paired chart looks like -/

/-- **The Hecke sign twist.** `x = h − g` satisfies the Hecke relation of `g` and `x g = −1`: it is the
scalar twist forced by `block_twist_scalar`, and `s g = h − g` with reversal is the Iwahori–Matsumoto
twisted dagger. -/
theorem hecke_twist (g : A) (h : R) (hgg : g * g = h • g + 1) :
    (h • 1 - g) * (h • 1 - g) = h • (h • 1 - g) + 1 ∧ (h • 1 - g) * g = -1 := by
  constructor
  · simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hgg]
    module
  · rw [sub_mul, hgg, smul_mul_assoc, one_mul]; abel

omit [Algebra R A] in
/-- **On words in letters with scalar twist, the paired element is a scalar.** If `s gᵢ · gᵢ = cᵢ` with
each `cᵢ` central, then `s w · w = c₁ ⋯ cₘ` for the product `w = g₁ ⋯ gₘ`. So on a single braid a
class-invariant paired chart is `tr(ζ^e)/tr(w)²`: it is a `|tr|²` chart. -/
theorem grouplike_collapse (s : A → A) (hs1 : s 1 = 1) (hsm : ∀ x y, s (x * y) = s y * s x)
    (c : A → A) (hc : ∀ x y, c x * y = y * c x) :
    ∀ l : List A, (∀ x ∈ l, s x * x = c x) → s l.prod * l.prod = (l.map c).prod
  | [], _ => by simp [hs1]
  | x :: l, hl => by
    have ih := grouplike_collapse s hs1 hsm c hc l (fun y hy => hl y (List.mem_cons_of_mem _ hy))
    rw [List.prod_cons, hsm, List.map_cons, List.prod_cons]
    have : s l.prod * s x * (x * l.prod) = s l.prod * (s x * x) * l.prod := by
      simp only [mul_assoc]
    rw [this, hl x (List.mem_cons_self), ← hc x (s l.prod), mul_assoc, ih]

end Construction

end QOU.MassTheory.MTower.ClassCutChart
