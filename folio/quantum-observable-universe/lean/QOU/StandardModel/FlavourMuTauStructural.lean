import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Field.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Data.Fintype.Perm
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

/-!
# Structural assertions of the PMNS probes P2b–P9

Each statement below is a structural claim made in
`docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-results.md`. Numerical values
(sin²θ₁₃ of order 0.002–0.004 in P2–P7) are measurements of specific matrices at q₀ and are
not restated here.

* `hecke_mode_recursion` (P2b): vertex-operator modes satisfy `a_{m+2} = h a_{m+1} + a_m`.
* `baxter_diagonal_vanishes` (P2b): at the Jucys–Murphy spectral parameter `u = q^{-2d}` the
  Baxterised subtraction `h/(1-u)` equals the seminormal diagonal entry `q^d/[d]`, so the
  R-matrix is σ minus its diagonal.
* `reverse_word_inverse` (P8): for products of involutions, the reversed word is the inverse.
* `commute_of_scalar_on_blocks` (P9): a generator that is scalar on each block of an
  idempotent decomposition commutes with anything preserving it, whatever the parameters.
* `mutau_odd_first_entry_zero` (P8/P9): a μ–τ-odd vector has zero electron entry.
* `forced_charged_lepton_subgroup` (P5): among elements of order 3 in S₄, invariance under
  (12) up to inversion together with moving strand 4 forces the element to fix strand 3.
-/

namespace QOU.StandardModel.FlavourMuTau

/-- P2b: powers of a Hecke generator obey the two-term mode recursion. -/
theorem hecke_mode_recursion {A : Type*} [Ring A] (σ h : A) (hc : Commute h σ)
    (hecke : σ * σ = h * σ + 1) (m : ℕ) :
    σ ^ (m + 2) = h * σ ^ (m + 1) + σ ^ m := by
  have e1 : σ ^ (m + 2) = σ ^ m * (σ * σ) := by rw [pow_add, sq]
  have e2 : σ ^ (m + 1) = σ ^ m * σ := pow_succ σ m
  rw [e1, hecke, e2, mul_add, mul_one, ← mul_assoc, ((hc.pow_right m).eq).symm, mul_assoc]

/-- P2b: the Baxterised subtraction at `u = q^{-2d}` is the seminormal diagonal entry. -/
theorem baxter_diagonal_vanishes {F : Type*} [Field F] (q qi Q : F)
    (hden : Q - Q⁻¹ ≠ 0) (hQ : Q ≠ 0) (hh : q - qi ≠ 0) :
    (q - qi) / (1 - (Q⁻¹) ^ 2) = Q / ((Q - Q⁻¹) / (q - qi)) := by
  have h1 : 1 - (Q⁻¹) ^ 2 ≠ 0 := by
    intro h; apply hden
    have : Q * (Q - Q⁻¹) = Q ^ 2 * (1 - (Q⁻¹) ^ 2) := by field_simp
    have hq2 : Q ^ 2 ≠ 0 := pow_ne_zero 2 hQ
    rw [h, mul_zero] at this
    exact (mul_eq_zero.mp this).resolve_left hQ
  field_simp

/-- P8: for a word of involutions, the product along the reversed word is the inverse. -/
theorem reverse_word_inverse {A : Type*} [Monoid A] (ts : List A) (hinv : ∀ t ∈ ts, t * t = 1) :
    ts.prod * ts.reverse.prod = 1 := by
  induction ts with
  | nil => simp
  | cons a l ih =>
    have ha : a * a = 1 := hinv a (by simp)
    have hl : l.prod * l.reverse.prod = 1 := ih (fun t ht => hinv t (by simp [ht]))
    rw [List.prod_cons, List.reverse_cons, List.prod_append, List.prod_singleton]
    calc a * l.prod * (l.reverse.prod * a) = a * (l.prod * l.reverse.prod) * a := by
          simp only [mul_assoc]
      _ = 1 := by rw [hl, mul_one, ha]

/-- P9: a generator scalar on both blocks of an idempotent splitting commutes with every
element that preserves the splitting, independently of the scalars (the braid parameters). -/
theorem commute_of_scalar_on_blocks {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (e s : A) (a b : R) (hs : s * e = e * s) :
    (algebraMap R A a * e + algebraMap R A b * (1 - e)) * s =
      s * (algebraMap R A a * e + algebraMap R A b * (1 - e)) := by
  have hs' : s * (1 - e) = (1 - e) * s := by rw [mul_sub, sub_mul, mul_one, one_mul, hs]
  have ca : algebraMap R A a * s = s * algebraMap R A a := Algebra.commutes a s
  have cb : algebraMap R A b * s = s * algebraMap R A b := Algebra.commutes b s
  calc (algebraMap R A a * e + algebraMap R A b * (1 - e)) * s
      = algebraMap R A a * (e * s) + algebraMap R A b * ((1 - e) * s) := by
        rw [add_mul, mul_assoc, mul_assoc]
    _ = (algebraMap R A a * s) * e + (algebraMap R A b * s) * (1 - e) := by
        rw [← hs, ← hs', mul_assoc, mul_assoc]
    _ = s * (algebraMap R A a * e + algebraMap R A b * (1 - e)) := by
        rw [ca, cb, mul_add, mul_assoc, mul_assoc]

/-- P8/P9: if μ–τ exchange sends a vector to minus itself, its electron entry vanishes. -/
theorem mutau_odd_first_entry_zero {R : Type*} [CommRing R] [IsDomain R] (h2 : (2 : R) ≠ 0)
    (x y z : R) (hodd : x = -x ∧ z = -y ∧ y = -z) : x = 0 := by
  have : (2 : R) * x = 0 := by linear_combination hodd.1
  exact (mul_eq_zero.mp this).resolve_left h2

open Equiv in
/-- P5: strands are `0,1,2` (colour) and `3` (weak); `G_ν = ⟨swap 0 1⟩`. An element of order 3
whose subgroup is invariant under `G_ν` and which moves the weak strand fixes colour strand 2. -/
theorem forced_charged_lepton_subgroup :
    ∀ c : Perm (Fin 4), c ^ 3 = 1 → c ≠ 1 →
      (swap 0 1 * c * swap 0 1 = c ∨ swap 0 1 * c * swap 0 1 = c ^ 2) →
      c 3 ≠ 3 → c 2 = 2 := by
  decide

end QOU.StandardModel.FlavourMuTau
