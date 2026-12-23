import BraidKnotOctonion.ExplicitCentralIdempotentCentreBasis
import BraidKnotOctonion.HashBlockIdempotent

/-!
# The Murphy–Lagrange projectors in the uniform seminormal representations

`K` is a field and `q ≠ 0` is not a root of unity.  The explicit projector `proj q n T` of a standard
tableau `T`, a polynomial in the Jucys–Murphy elements, acts in the seminormal representations `rep` of
`HeckeSplittingUniform` as the projection to the basis vector of `T`:

* `rep_proj_apply_of_ne` : its values vanish at every other tableau, of any shape;
* `rep_proj_apply_self` : at `T` it does not change the value;
* `trace_rep_proj` : so its trace is `1` on the block of `T` and `0` on the others.

Both sides are compared through the eigenvalues of the Jucys–Murphy elements, which tell the tableaux
apart.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.SeminormalProjectors

open QOU.SchurWeyl QOU.SchurWeyl.UniformSplitting QOU.Mathlib
  QOU.BraidKnot.ExplicitCentralIdempotentGeneral QOU.BraidKnot.CentralIdempotentInvolution
open QOU.SchurWeyl.JMProjector QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.HeckeSeparable
  QOU.BraidKnot.SeminormalGeneral
open QOU.BraidKnot
open QOU.SchurWeyl.SemisimpleCriterion (exists_cont_ne exists_cell_ne Blocks)

variable {K : Type*} [Field K] (q : K) (hq0 : q ≠ 0)
  (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)

include hq2 in
/-- For `q` not a root of unity in a field, every `1 + q² + ⋯ + q^{2(k-1)}`, `k ≥ 1`, is a unit. -/
theorem qIntUnits_of_notRootOfUnity (N : ℕ) : QIntUnits (Units.mk0 q hq0) N := by
  intro k h1 _
  rw [isUnit_iff_ne_zero]
  intro h0
  have h := geom_sum_mul (q ^ 2) k
  rw [show ∑ i ∈ Finset.range k, (q ^ 2) ^ i = 0 from h0, zero_mul, ← pow_mul] at h
  exact hq2 (2 * k) (by omega) (sub_eq_zero.1 h.symm)

include hq2 in
theorem qz_eq_qInt2 (c : ℤ) : qz (Units.mk0 q hq0) c = qInt2 q c := by
  have hs : q ^ 2 - 1 ≠ 0 := sub_ne_zero.mpr (GenericParameter.sq_ne_one hq2)
  refine mul_left_cancel₀ hs ?_
  rw [sq_sub_one_mul_qInt2 q hq0]
  refine (sq_sub_one_mul_qz (Units.mk0 q hq0) c).trans ?_
  simp [QOU.BraidKnot.SeminormalGeneral.qpow2]

include hq0 in
theorem jm_eq_smul_jmAdd : ∀ k, jm q q⁻¹ n k = q • jmAdd q n k
  | 0 => by simp [jm, jmAdd, jmAddIn]
  | k + 1 => by
      by_cases hk : k < n
      · rw [jm, dif_pos hk, jm_eq_smul_jmAdd k,
          show jmAdd q n (k + 1) = _ from jmAddIn_succ q _ hk, smul_add, smul_smul,
          mul_inv_cancel₀ hq0, one_smul, mul_smul_comm, smul_mul_assoc, add_comm]
      · rw [jm, dif_neg hk, jm_eq_smul_jmAdd k,
          show jmAdd q n (k + 1) = _ from jmAddIn_succ_of_le q _ (by omega)]

include hq0 hq2 in
theorem jmAdd_mul_proj {lam : Nat.Partition (n + 1)}
    (T : QOU.Mathlib.StandardYoungTableau (partitionShape lam)) {k : ℕ} (hk : k ≤ n) :
    jmAdd q n k * proj q n T = qInt2 q (contentVec T k) • proj q n T := by
  refine (AnyChar.heckeWedderburnF q hq0 hq2 n).injective ?_
  rw [map_mul, map_smul, proj_eq_symm q hq0 hq2 n, AlgEquiv.apply_symm_apply]
  funext nu
  rw [Pi.mul_apply, Pi.smul_apply]
  by_cases hn : nu = lam
  · subst hn
    rw [Pi.single_eq_same]
    have e : AnyChar.heckeWedderburnF q hq0 hq2 n (jmAdd q n k) nu
        = seminormalRep q hq0 hq2 n (partitionShape_card_succ nu) (jmAdd q n k) := rfl
    rw [e, seminormalRep_jmAdd q hq0 hq2 n _ k hk]
    ext S U
    rw [Matrix.diagonal_mul, Matrix.smul_apply, smul_eq_mul]
    by_cases hS : T = S
    · rw [hS]
    · rw [Matrix.single_apply_of_row_ne hS, mul_zero, mul_zero]
  · rw [Pi.single_eq_of_ne hn, mul_zero, smul_zero]
/-- The values of the projector of `T` vanish at every tableau other than `T`, of any shape. -/
theorem rep_proj_apply_of_ne {lam mu : Nat.Partition (n + 1)}
    (T : QOU.Mathlib.StandardYoungTableau (partitionShape lam))
    (S : SeminormalGeneral.SYT (partitionShape mu) (n + 1))
    (hne : (⟨lam, SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam) T⟩ :
      Σ lam : Nat.Partition (n + 1), SeminormalGeneral.SYT (partitionShape lam) (n + 1)) ≠ ⟨mu, S⟩)
    (f : SeminormalGeneral.SYT (partitionShape mu) (n + 1) → K) :
    rep (qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1)) (partitionShape mu) (proj q n T) f S = 0 := by
  set h := qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1)
  let T' := SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam) T
  obtain ⟨k, hk0, hkn⟩ := exists_cont_ne T'.2 S.2
    (exists_cell_ne partitionShape_injective (U := ⟨lam, T'⟩) (V := ⟨mu, S⟩) hne)
  have hu : IsUnit (qz (Units.mk0 q hq0) (cont (T'.1 k).1) - qz (Units.mk0 q hq0) (cont (S.1 k).1)) := by
    rw [qz_sub]; exact (isUnit_qpow2 _ _).mul (h.isUnit hk0 hkn)
  have hc : cont (T'.1 k).1 = contentVec T k := rfl
  have h1 : jm q q⁻¹ n k * proj q n T = (q * qz (Units.mk0 q hq0) (cont (T'.1 k).1)) • proj q n T := by
    rw [jm_eq_smul_jmAdd q hq0 n, smul_mul_assoc, jmAdd_mul_proj q hq0 hq2 n T (Nat.lt_succ_iff.1 k.2),
      smul_smul, hc, qz_eq_qInt2 q hq0 hq2]
  have h2 := congrArg (fun y => rep h (partitionShape mu) y f S) h1
  have h3 : rep h (partitionShape mu) (jm q q⁻¹ n k * proj q n T) f S
      = q * qz (Units.mk0 q hq0) (cont (S.1 k).1) * rep h (partitionShape mu) (proj q n T) f S := by
    rw [map_mul, Module.End.mul_apply]
    exact rep_jm h _ k k.2 _ S
  have h4 : rep h (partitionShape mu)
        ((q * qz (Units.mk0 q hq0) (cont (T'.1 k).1)) • proj q n T) f S
      = q * qz (Units.mk0 q hq0) (cont (T'.1 k).1) * rep h (partitionShape mu) (proj q n T) f S := by
    rw [map_smul]; rfl
  have h5 : (q * (qz (Units.mk0 q hq0) (cont (T'.1 k).1) - qz (Units.mk0 q hq0) (cont (S.1 k).1)))
      * rep h (partitionShape mu) (proj q n T) f S = 0 := by
    linear_combination h3 - h4 - h2
  exact ((isUnit_iff_ne_zero.2 hq0).mul hu).mul_right_eq_zero.1 h5
/-- The projector of a tableau of shape `λ` vanishes on `V_μ`, `μ ≠ λ`. -/
theorem rep_proj_of_ne {lam mu : Nat.Partition (n + 1)} (hne : mu ≠ lam)
    (T : QOU.Mathlib.StandardYoungTableau (partitionShape lam)) :
    rep (qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1)) (partitionShape mu) (proj q n T) = 0 :=
  LinearMap.ext fun f => funext fun S => rep_proj_apply_of_ne q hq0 hq2 n T S
    (fun he => hne (congrArg Sigma.fst he).symm) f

/-- The projector of `T` does not change the value at `T`. -/
theorem rep_proj_apply_self {lam : Nat.Partition (n + 1)}
    (T : QOU.Mathlib.StandardYoungTableau (partitionShape lam))
    (f : SeminormalGeneral.SYT (partitionShape lam) (n + 1) → K) :
    rep (qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1)) (partitionShape lam) (proj q n T) f
        (SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam) T)
      = f (SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam) T) := by
  set h := qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1)
  have e := congrArg (fun y => rep h (partitionShape lam) y f
    (SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam) T)) (sum_centralIdem q hq0 hq2 n)
  simp only [centralIdem, map_sum, map_one, LinearMap.sum_apply, Finset.sum_apply,
    Module.End.one_apply] at e
  rw [Finset.sum_eq_single lam, Finset.sum_eq_single T] at e
  · exact e
  · intro U _ hU
    refine rep_proj_apply_of_ne q hq0 hq2 n U _ (fun he => hU ?_) f
    simpa using he
  · exact fun hS => absurd (Finset.mem_univ T) hS
  · intro mu _ hmu
    exact Finset.sum_eq_zero fun U _ => rep_proj_apply_of_ne q hq0 hq2 n U _
      (fun he => hmu (congrArg Sigma.fst he)) f
  · exact fun hS => absurd (Finset.mem_univ lam) hS

/-- The trace of a projector is `1` on its block and `0` on the others. -/
theorem trace_rep_proj {lam : Nat.Partition (n + 1)}
    (T : QOU.Mathlib.StandardYoungTableau (partitionShape lam)) (mu : Nat.Partition (n + 1)) :
    ∑ S, rep (qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1)) (partitionShape mu) (proj q n T)
        (Pi.single S 1) S = if mu = lam then 1 else 0 := by
  split_ifs with hm
  · subst hm
    rw [Finset.sum_eq_single (SeminormalBridge.sytEquivFilling (partitionShape_card_succ mu) T)
      (fun S _ hS => rep_proj_apply_of_ne q hq0 hq2 n T S (fun he => hS (by simpa using he.symm)) _)
      (fun hS => absurd (Finset.mem_univ _) hS), rep_proj_apply_self q hq0 hq2 n T, Pi.single_eq_same]
  · rw [rep_proj_of_ne q hq0 hq2 n hm T]; simp

end QOU.SchurWeyl.SeminormalProjectors
