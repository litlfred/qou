import HeckeTemperleyLieb.TemperleyLiebMarkovNondegenerate
import Mathlib.Algebra.Order.Star.Basic
import Mathlib.Algebra.Star.StarRingHom
import Mathlib.Tactic.NoncommRing

/-!
# Positive Markov traces on the Temperley–Lieb tower

Let `K` be a commutative ring with an involution (`star`) and let `δ` be fixed by it. The
Temperley–Lieb algebra has one additive map `rev` that reverses products, is conjugate-linear and
fixes every generator (`rev`). A Markov trace `τ` is
**positive** (`Positive`) when `τ (rev x · x) ≥ 0` for every `x`; this is the positivity of Jones
1983.

For a positive trace, over any ordered commutative ring with involution and without zero divisors:

* `Positive.radical`: `τ (rev x · x) = 0` exactly when `x` is in the radical of the trace form
  (Cauchy–Schwarz);
* `Positive.star_mul_self_le_one`: a unitary `u`, that is `rev u · u = 1`, has
  `star (τ u) · τ u ≤ 1`;
* `Positive.eq_scalar_iff`: for `star c · c = 1`, a unitary `u` has `τ u = c` exactly when `u - c`
  is in the radical.

No division, no completeness and no representation is used.
-/

namespace QOU.MathlibExt.TemperleyLiebMarkov

open QOU.MathlibExt.TemperleyLieb

/-! ## The reversal -/

section Reversal

/-- The opposite ring of an algebra, with the scalars acting through the involution of the base
ring. -/
def ConjOp (A : Type*) : Type _ := Aᵐᵒᵖ

variable {K : Type*} [CommRing K] [StarRing K]

instance {A : Type*} [Ring A] : Ring (ConjOp A) := inferInstanceAs (Ring Aᵐᵒᵖ)

instance {A : Type*} [Ring A] [Algebra K A] : Algebra K (ConjOp A) :=
  ((algebraMap K Aᵐᵒᵖ).comp (starRingEnd K)).toAlgebra' fun c x => Algebra.commutes (A := Aᵐᵒᵖ) (star c) x

variable {δ : K} (hδ : star δ = δ) {B : Type*} {Adj : B → B → Prop}

/-- The reversal, as an algebra map to the opposite algebra with conjugate scalars. -/
noncomputable def revHom : TemperleyLiebAlgebra K δ Adj →ₐ[K] ConjOp (TemperleyLiebAlgebra K δ Adj) :=
  lift K δ Adj (fun i => MulOpposite.op (e K δ Adj i))
    (fun i => by
      change MulOpposite.op (e K δ Adj i * e K δ Adj i) = MulOpposite.op (e K δ Adj i * algebraMap K _ (star δ))
      rw [hδ, e_sq, Algebra.commutes])
    (fun i j h => by
      change MulOpposite.op (e K δ Adj i * (e K δ Adj j * e K δ Adj i)) = MulOpposite.op (e K δ Adj i)
      rw [← mul_assoc, e_adjacent h])
    (fun i j h => by
      change MulOpposite.op (e K δ Adj j * e K δ Adj i) = MulOpposite.op (e K δ Adj i * e K δ Adj j)
      rw [e_farCommute h])

/-- **The reversal** of the Temperley–Lieb algebra: it reverses products, conjugates scalars and
fixes the generators. -/
noncomputable def rev : TemperleyLiebAlgebra K δ Adj →+ TemperleyLiebAlgebra K δ Adj where
  toFun x := MulOpposite.unop (revHom hδ x)
  map_zero' := congrArg MulOpposite.unop (map_zero (revHom hδ))
  map_add' x y := congrArg MulOpposite.unop (map_add (revHom hδ) x y)

@[simp] theorem rev_e (i : B) : rev hδ (e K δ Adj i) = e K δ Adj i :=
  congrArg MulOpposite.unop (lift_e (A := ConjOp (TemperleyLiebAlgebra K δ Adj)) K δ Adj _ _ _ _ i)

theorem rev_mul (x y : TemperleyLiebAlgebra K δ Adj) : rev hδ (x * y) = rev hδ y * rev hδ x :=
  congrArg MulOpposite.unop (map_mul (revHom hδ) x y)

@[simp] theorem rev_one : rev hδ (1 : TemperleyLiebAlgebra K δ Adj) = 1 :=
  congrArg MulOpposite.unop (map_one (revHom hδ))

theorem rev_algebraMap (c : K) :
    rev hδ (algebraMap K (TemperleyLiebAlgebra K δ Adj) c) = algebraMap K _ (star c) :=
  congrArg MulOpposite.unop ((revHom hδ).commutes c)

theorem rev_smul (c : K) (x : TemperleyLiebAlgebra K δ Adj) : rev hδ (c • x) = star c • rev hδ x := by
  rw [Algebra.smul_def, rev_mul, rev_algebraMap, ← Algebra.commutes, Algebra.smul_def]

/-- Reversing twice is the identity. -/
@[simp] theorem rev_rev (x : TemperleyLiebAlgebra K δ Adj) : rev hδ (rev hδ x) = x := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; rw [rev_e, rev_e]
  | algebraMap r => rw [rev_algebraMap, rev_algebraMap, star_star]
  | add y z _ _ hy hz => rw [map_add, map_add, hy, hz]
  | mul y z _ _ hy hz => rw [rev_mul, rev_mul, hy, hz]

theorem rev_incl (n : ℕ) (x : TLFin K δ n) : rev hδ (incl δ n x) = incl δ n (rev hδ x) := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; rw [incl_e, rev_e, rev_e, incl_e]
  | algebraMap r => rw [AlgHom.commutes, rev_algebraMap, rev_algebraMap, AlgHom.commutes]
  | add y z _ _ hy hz => rw [map_add, map_add, map_add, map_add, hy, hz]
  | mul y z _ _ hy hz => rw [map_mul, rev_mul, rev_mul, map_mul, hy, hz]

end Reversal

/-! ## The trace of a reversed element -/

section TraceReversal

variable {K : Type*} [CommRing K] [StarRing K] {δ ε : K} (T : MarkovTower δ ε) (hδ : star δ = δ)

omit [StarRing K] in
/-- A property of level `n + 1` that is linear and holds on `ι a` and `ι a · e · ι b` holds
everywhere. -/
theorem tau_mem_jones (n : ℕ) (P : TLFin K δ (n + 1) → Prop) (hadd : ∀ x y, P x → P y → P (x + y))
    (hsmul : ∀ (c : K) x, P x → P (c • x)) (h0 : ∀ x, P (incl δ n x))
    (h1 : ∀ a b : TLFin K δ n, P (incl δ n a * e K δ adjFin (Fin.last n) * incl δ n b)) (x : TLFin K δ (n + 1)) :
    P x := by
  have hx : x ∈ LinearMap.range (incl δ n).toLinearMap ⊔ JJ δ n := by
    rw [sup_eq_top δ n (hProp δ n)]; exact Submodule.mem_top
  obtain ⟨y, ⟨c, rfl⟩, z, hz, rfl⟩ := Submodule.mem_sup.mp hx
  refine hadd _ _ (h0 c) ?_
  clear hx
  induction hz using Submodule.span_induction with
  | mem w hw => obtain ⟨a, b, rfl⟩ := hw; exact h1 a b
  | zero => simpa using h0 0
  | add a b _ _ ha hb => exact hadd _ _ ha hb
  | smul r a _ ha => exact hsmul r a ha

omit [StarRing K] in
theorem tau_incl_last_incl (n : ℕ) (a b : TLFin K δ n) :
    T.τ (n + 1) (incl δ n a * e K δ adjFin (Fin.last n) * incl δ n b) = ε * T.τ n (b * a) := by
  rw [T.tr_comm, ← mul_assoc, ← map_mul, T.tr_markov]

include T in
/-- The trace of the reversed element is the conjugate of the trace. -/
theorem tau_rev (hε : star ε = ε) : ∀ (n : ℕ) (x : TLFin K δ n), T.τ n (rev hδ x) = star (T.τ n x)
  | 0, x => by
    have h := mul_eq_aug_smul (p := (1 : TLFin K δ 0)) (fun i => i.elim0) x
    rw [one_mul] at h
    rw [h, rev_smul, rev_one, map_smul, map_smul, T.tr_one, smul_eq_mul, smul_eq_mul, mul_one, mul_one]
  | n + 1, x => by
    refine tau_mem_jones n (fun x => T.τ (n + 1) (rev hδ x) = star (T.τ (n + 1) x)) (fun x y hx hy => ?_)
      (fun c x hx => ?_) (fun x => ?_) (fun a b => ?_) x <;> beta_reduce at *
    · rw [map_add, map_add, map_add, hx, hy, star_add]
    · rw [rev_smul, map_smul, map_smul, hx, smul_eq_mul, smul_eq_mul, star_mul']
    · rw [rev_incl, T.tr_incl, T.tr_incl, tau_rev hε n]
    · rw [rev_mul, rev_mul, rev_e, rev_incl, rev_incl, ← mul_assoc, tau_incl_last_incl, tau_incl_last_incl,
        ← rev_mul, tau_rev hε n, star_mul', hε]

end TraceReversal

/-! ## Positive traces -/

section Positive

variable {K : Type*} [CommRing K] [StarRing K] [PartialOrder K] {δ ε : K}

/-- A Markov trace is **positive** at level `n` when `τ (rev x · x) ≥ 0` for every `x`. -/
def Positive (T : MarkovTower δ ε) (hδ : star δ = δ) (n : ℕ) : Prop := ∀ x : TLFin K δ n, 0 ≤ T.τ n (rev hδ x * x)

variable {T : MarkovTower δ ε} {hδ : star δ = δ} {n : ℕ}

variable [StarOrderedRing K]

/-- **Cauchy–Schwarz**: for a positive trace, `τ (rev x · x) = 0` puts `x` in the radical of the
trace form. -/
theorem Positive.radical [NoZeroDivisors K] (hT : Positive T hδ n) (hε : star ε = ε) {x : TLFin K δ n}
    (hx : T.τ n (rev hδ x * x) = 0) (y : TLFin K δ n) : T.τ n (x * y) = 0 := by
  -- it is enough to treat `h = τ (rev z · x)` with `z = rev y`
  set z := rev hδ y
  set h := T.τ n (rev hδ z * x)
  have hzx : T.τ n (rev hδ x * z) = star h := by
    rw [← tau_rev T hδ hε, rev_mul, rev_rev]
  set F := T.τ n (rev hδ z * z)
  have hF : 0 ≤ F := hT z
  have hFs : star F = F := (tau_rev T hδ hε n _).symm.trans (by rw [rev_mul, rev_rev hδ z])
  have key (a c : K) (ha : star a = a) : 0 ≤ a * (c * star h) + star c * (a * h) + star c * c * F := by
    have := hT (a • x + c • z)
    simp only [map_add, rev_smul, add_mul, mul_add, smul_mul_smul_comm, map_smul, smul_eq_mul, hx, hzx, ha] at this
    convert this using 1
    ring
  have hhh : 0 ≤ star h * h := star_mul_self_nonneg h
  have e : h = 0 := by
    have h1 : F * (star h * h) = 0 := by
      refine le_antisymm ?_ (by convert star_left_conjugate_nonneg hF h using 1; (try ring))
      have := key F (-h) hFs
      rw [star_neg] at this
      have e : F * (-h * star h) + -star h * (F * h) + -star h * -h * F = -(F * (star h * h)) := by ring
      rw [e] at this
      exact neg_nonneg.1 this
    have h2 : star h * h = 0 := by
      refine le_antisymm ?_ hhh
      rcases mul_eq_zero.1 h1 with hF0 | h0
      · have := key 1 (-h) (star_one _)
        rw [star_neg, hF0] at this
        have e : 1 * (-h * star h) + -star h * (1 * h) + -star h * -h * 0 = -(star h * h) + -(star h * h) := by ring
        rw [e] at this
        exact neg_nonneg.1 (this.trans (add_le_of_nonpos_right (neg_nonpos.2 hhh)))
      · exact h0.le
    rcases mul_eq_zero.1 h2 with h | h
    · exact star_eq_zero.1 h
    · exact h
  rw [T.tr_comm, ← rev_rev hδ y]
  exact e

omit [StarRing K] [PartialOrder K] [StarOrderedRing K] in
/-- The trace of `1` is `1` at every level. -/
theorem tau_one' (T : MarkovTower δ ε) : ∀ n, T.τ n 1 = 1
  | 0 => T.tr_one
  | n + 1 => by rw [← map_one (incl δ n), T.tr_incl, tau_one' T n]

omit [PartialOrder K] [StarOrderedRing K] in
/-- `τ (rev (u − c) · (u − c)) = 1 + star c · c − star c · τ u − c · star (τ u)` for a unitary `u`.
-/
theorem tau_sub_scalar (hε : star ε = ε) {u : TLFin K δ n} (hu : rev hδ u * u = 1) (c : K) :
    T.τ n (rev hδ (u - c • 1) * (u - c • 1)) = 1 + star c * c - star c * T.τ n u - c * star (T.τ n u) := by
  rw [map_sub, rev_smul, rev_one, sub_mul, mul_sub, mul_sub, hu]
  simp only [map_sub, map_smul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, tau_rev T hδ hε, tau_one' T,
    smul_eq_mul]
  ring

/-- **The trace of a unitary has absolute value at most one.** -/
theorem Positive.star_mul_self_le_one (hT : Positive T hδ n) (hε : star ε = ε) {u : TLFin K δ n}
    (hu : rev hδ u * u = 1) : star (T.τ n u) * T.τ n u ≤ 1 := by
  have h := hT (u - T.τ n u • 1)
  rw [tau_sub_scalar hε hu] at h
  rw [← sub_nonneg]
  convert h using 1
  ring

/-- **The extreme values of the trace detect the scalars**: for a unitary `u` and `star c · c = 1`,
`τ u = c` exactly when `u - c` is in the radical of the trace form. -/
theorem Positive.eq_scalar_iff [NoZeroDivisors K] (hT : Positive T hδ n) (hε : star ε = ε) {u : TLFin K δ n}
    (hu : rev hδ u * u = 1) {c : K} (hc : star c * c = 1) :
    T.τ n u = c ↔ ∀ y, T.τ n ((u - c • 1) * y) = 0 := by
  constructor
  · intro h
    refine hT.radical hε ?_
    rw [tau_sub_scalar hε hu, h]
    linear_combination -hc
  · intro h
    have := h 1
    rwa [mul_one, map_sub, map_smul, tau_one' T, smul_eq_mul, mul_one, sub_eq_zero] at this

end Positive

end QOU.MathlibExt.TemperleyLiebMarkov
