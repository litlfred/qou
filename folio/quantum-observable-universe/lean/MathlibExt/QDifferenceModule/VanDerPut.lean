/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.QDifferenceModule.Classification
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# The irreducible `q`-difference modules (van der Put 2006, Theorem 3.4)

Let `K` be the field of the convergent Laurent series in `z` over an algebraically closed field `k`
with an absolute value, and let `0 < |q| < 1`. For `n ≥ 1` choose an `n`-th root `q^{1/n}` of `q`.
For `t` prime to `n` and `c ≠ 0`, the module `E(c z^{t/n})` is the field of the convergent series in
`x = z^{1/n}` with the operator `Φ f = c x^t f(q^{1/n} x)`. Then

1. `E(c z^{t/n})` is a `q`-difference module of dimension `n`, irreducible and pure of slope `t/n`;
2. for `|q|^{1/n} < |c_i| ≤ 1`, `E(c₁ z^{t/n})` and `E(c₂ z^{t/n})` are isomorphic if and only if
   `c₁^n = c₂^n`;
3. every irreducible `q`-difference module over `K` is isomorphic to such an `E(c z^{t/n})`.

* `van_der_put_theorem_3_4`: the theorem over `k`;
* `van_der_put_theorem_3_4_complex`: the case `k = ℂ` of the paper, `K = ℂ({z})`.

## Hypotheses

The paper has `k = ℂ`. The proof uses only that every polynomial over `k` that is not constant has a
root, and that `k` has an absolute value with `|q| < 1`; it holds for the `p`-adic numbers `ℂ_p`
too. The series form a field only if `k` is a field. If `a ≠ 0` in `k` is not invertible, part 3
fails: an irreducible quotient of `E / a E` is annihilated by `a`, and the modules `E(c z^{t/n})`
are torsion free.

-- Ref: [vanderput2006] Theorem 3.4.
-- Ref: [vanderput-reversat2007] Proposition 1.3.
-/

set_option autoImplicit false

namespace MathlibExt.QDifferenceModule

/-- A domain in which every nonconstant polynomial has a root is a field. -/
theorem isField_of_roots {k : Type*} [CommRing k] [IsDomain k]
    (hk : ∀ p : Polynomial k, p.natDegree ≠ 0 → ∃ x, p.eval x = 0) : IsField k :=
  ⟨exists_pair_ne k, mul_comm, fun {a} ha => by
    obtain ⟨x, hx⟩ := hk (Polynomial.C a * Polynomial.X + Polynomial.C (-1)) (by
      rw [Polynomial.natDegree_linear ha]; exact one_ne_zero)
    refine ⟨x, ?_⟩
    simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X] at hx
    linear_combination hx⟩

/-- **van der Put 2006, Theorem 3.4**, over an algebraically closed field `k` with an absolute value
`v`, for `|q| < 1` and any choice `r n` of the roots `q^{1/n}`. The condition `|q|^{1/n} < |c|` is
written `|q| < |c|^n`.

Cited result: arxiv-math-0612592v1#theorem:3.4 -/
theorem van_der_put_theorem_3_4 {k : Type*} [CommRing k] [IsDomain k]
    (hk : ∀ p : Polynomial k, p.natDegree ≠ 0 → ∃ x, p.eval x = 0) (v : AbsoluteValue k ℝ)
    {q : kˣ} (hq : v q < 1) (r : ℕ → kˣ) (hr : ∀ n, 0 < n → r n ^ n = q) :
    (∀ (n : ℕ) [NeZero n] (t : ℤ) (c : kˣ), IsCoprime t (n : ℤ) →
      IsDifferenceModule v q (ramOp (v := v) n (r n) c t) ∧
      Nonempty (Module.Basis (Fin n) (ConvLaurent v) (Ramified v n)) ∧
      IsPure v (ramOp (v := v) n (r n) c t) (t / n) ∧
      IsIrreducible v (ramOp (v := v) n (r n) c t)) ∧
    (∀ (n : ℕ) [NeZero n] (t : ℤ) (c₁ c₂ : kˣ), IsCoprime t (n : ℤ) →
      v q < v (c₁ : k) ^ n → v (c₁ : k) ≤ 1 → v q < v (c₂ : k) ^ n → v (c₂ : k) ≤ 1 →
      (IsIso v (ramOp (v := v) n (r n) c₁ t) (ramOp (v := v) n (r n) c₂ t) ↔ c₁ ^ n = c₂ ^ n)) ∧
    ∀ {M : Type*} [AddCommGroup M] [Module (ConvLaurent v) M] (Φ : M → M),
      IsDifferenceModule v q Φ → IsIrreducible v Φ → ∃ (n : ℕ) (_ : NeZero n) (t : ℤ) (c : kˣ), IsCoprime t (n : ℤ) ∧
        v q < v (c : k) ^ n ∧ v (c : k) ≤ 1 ∧ IsIso v Φ (ramOp (v := v) n (r n) c t) := by
  have hf := isField_of_roots hk
  refine ⟨fun n _ t c ht => ⟨isDifferenceModule_ramOp (hr n (Nat.pos_of_neZero n)) c t, ⟨basis n⟩,
      isPure_ramOp (r n) c ht hf, isIrreducible_ramOp (r n) c ht hf⟩,
    fun n _ t c₁ c₂ ht h1 h1' h2 h2' => ⟨fun h => ?_, isIso_of_pow_eq (r n) c₁ c₂ ht⟩,
    fun Φ h hi => exists_isIso_ramOp hk hf hq r hr h hi⟩
  exact pow_eq_of_isIso_of_normalised (hr n (Nat.pos_of_neZero n)) c₁ c₂ t h1 h1' h2 h2' h

/-- The usual absolute value of `ℂ`. -/
noncomputable def complexAbs : AbsoluteValue ℂ ℝ where
  toFun z := ‖z‖
  map_mul' := norm_mul
  nonneg' := norm_nonneg
  eq_zero' _ := norm_eq_zero
  add_le' := norm_add_le

/-- **van der Put 2006, Theorem 3.4**, for `K = ℂ({z})`, as in the paper. -/
theorem van_der_put_theorem_3_4_complex {q : ℂˣ} (hq : complexAbs q < 1)
    (r : ℕ → ℂˣ) (hr : ∀ n, 0 < n → r n ^ n = q) :
    let v := complexAbs
    (∀ (n : ℕ) [NeZero n] (t : ℤ) (c : ℂˣ), IsCoprime t (n : ℤ) →
      IsDifferenceModule v q (ramOp (v := v) n (r n) c t) ∧
      Nonempty (Module.Basis (Fin n) (ConvLaurent v) (Ramified v n)) ∧
      IsPure v (ramOp (v := v) n (r n) c t) (t / n) ∧
      IsIrreducible v (ramOp (v := v) n (r n) c t)) ∧
    (∀ (n : ℕ) [NeZero n] (t : ℤ) (c₁ c₂ : ℂˣ), IsCoprime t (n : ℤ) →
      v q < v (c₁ : ℂ) ^ n → v (c₁ : ℂ) ≤ 1 → v q < v (c₂ : ℂ) ^ n → v (c₂ : ℂ) ≤ 1 →
      (IsIso v (ramOp (v := v) n (r n) c₁ t) (ramOp (v := v) n (r n) c₂ t) ↔ c₁ ^ n = c₂ ^ n)) ∧
    ∀ {M : Type*} [AddCommGroup M] [Module (ConvLaurent v) M] (Φ : M → M),
      IsDifferenceModule v q Φ → IsIrreducible v Φ → ∃ (n : ℕ) (_ : NeZero n) (t : ℤ) (c : ℂˣ), IsCoprime t (n : ℤ) ∧
        v q < v (c : ℂ) ^ n ∧ v (c : ℂ) ≤ 1 ∧ IsIso v Φ (ramOp (v := v) n (r n) c t) :=
  van_der_put_theorem_3_4 (fun p hp => IsAlgClosed.exists_root p fun h =>
    hp (Polynomial.natDegree_eq_of_degree_eq_some h)) _ hq r hr

end MathlibExt.QDifferenceModule

