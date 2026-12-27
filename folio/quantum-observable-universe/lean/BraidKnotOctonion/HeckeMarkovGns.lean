/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.HeckeLimitTraceUnique
import BraidKnotOctonion.MarkovRadicalTL
import BraidKnotOctonion.TensorTowerGeneral
import BraidKnotOctonion.WtraceTwistedPositivity
import HeckeTemperleyLieb.HeckeColimitFamilyTrace
import MathlibExt.PositiveTraceGns

/-!
# The Markov trace on the Hecke tower is positive

Let `R` be a linearly ordered commutative ring and `q` a unit. On `H_∞(q)`, the direct limit of the
Hecke algebras `H_n(q)`, let `†` be the anti-involution that fixes every generator. The Markov trace
with parameter `q² / (q + q⁻¹)` satisfies `0 ≤ tr (x† x)` and `tr (x†) = tr x`. This is hypothesis
(P) of `prop:algebraic-gns-embedding`, so the algebraic GNS construction applies to `H_∞(q)`.

## Why it holds

`H_{m+1}(q)` acts on the tensor power `(R²)^{⊗(m+1)}`. On words `a` of length `m + 1` in two letters
the braid generators are symmetric for the pairing `⟨v, w⟩ = ∑ₐ v a · w a`, so the operator of `x†`
is the adjoint of the operator of `x` (`act_dag`). The Markov trace is `∑ₐ κₐ ⟨x eₐ, eₐ⟩`, where
`κₐ` is a product of factors `q^{±1} / (q + q⁻¹)`. These are positive for either sign of `q`. Hence
`tr (x† x) = ∑ₐ κₐ ⟨x eₐ, x eₐ⟩` is a sum of squares with positive weights, and it vanishes only
when `x` acts as zero.

## Results

* `dag_dag`, `heckeIncl_dag`, `dagLim`: `†` is an involution, is compatible with adding a strand,
  and so passes to `H_∞(q)`. Any commutative ring.
* `markovFamily_dag_mul`: the sum of squares, over any commutative ring where `q + q⁻¹` is a unit.
* `isPositiveTrace_markovLim`: positivity on `H_∞(q)`. `markovLim` is the only trace with this
  parameter (`markovLim_unique`).
* `null_ofLim_iff`, `null_ofLim_iff_toTL`: an element of `H_{n+1}(q)` is null iff it acts as zero on
  `(R²)^{⊗(n+1)}`, iff its image in `TL_{n+1}(q + q⁻¹)` is zero.
* `markovLim_gns`: the ideal of null elements, the definite form and the faithful `*`-action.

The completion to a Hilbert space is not treated here.

-- Ref: [jones1985]; [wenzl1988]; [jimbo1986]; [leitner2026] `prop:algebraic-gns-embedding`,
-- bean qou-dtrs
-/

namespace QOU.SchurWeyl.HeckeMarkovGns

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeDirectedSystem
open QOU.SchurWeyl.HeckeColimit QOU.SchurWeyl.HeckeColimitFamilyTrace
open QOU.SchurWeyl.HeckeLimitTraceUnique QOU.SchurWeyl.HeckeCoset
open QOU.SchurWeyl.QuantumGLRing (Tensor braidEnd rhoGL_σ kSl2)
open QOU.SchurWeyl.QuantumGL (braidEnd_apply_word)
open QOU.SchurWeyl.SeparatedRing (act)
open QOU.SchurWeyl.TwoRow
open QOU.PhotonInaudibleTL (toTL)
open PositiveTraceGns

section Dagger

variable (K : Type*) [CommRing K] (q qi : K)

/-- **`†` is an involution.** -/
theorem dag_dag (n : ℕ) (x : Hecke K q qi n) :
    Hecke.dag K q qi n (Hecke.dag K q qi n x) = x := by
  let f : Hecke K q qi n →ₐ[K] Hecke K q qi n :=
    ((AlgEquiv.opOp K (Hecke K q qi n)).symm.toAlgHom.comp
      (AlgHom.op (Hecke.dagOp K q qi n))).comp (Hecke.dagOp K q qi n)
  have hf : ∀ y, f y = Hecke.dag K q qi n (Hecke.dag K q qi n y) := fun _ => rfl
  have h : f = AlgHom.id K _ := Hecke.hom_ext K q qi n fun i => by
    rw [hf, Hecke.dag_σ, Hecke.dag_σ, AlgHom.id_apply]
  rw [← hf, h, AlgHom.id_apply]

/-- **`†` commutes with adding a strand.** -/
theorem heckeIncl_dag (n : ℕ) (x : Hecke K q qi n) :
    heckeIncl K q qi n (Hecke.dag K q qi n x)
      = Hecke.dag K q qi (n + 1) (heckeIncl K q qi n x) := by
  let f : Hecke K q qi n →ₐ[K] (Hecke K q qi (n + 1))ᵐᵒᵖ :=
    (AlgHom.op (heckeIncl K q qi n)).comp (Hecke.dagOp K q qi n)
  let g : Hecke K q qi n →ₐ[K] (Hecke K q qi (n + 1))ᵐᵒᵖ :=
    (Hecke.dagOp K q qi (n + 1)).comp (heckeIncl K q qi n)
  have h : f = g := Hecke.hom_ext K q qi n fun i => by
    apply MulOpposite.unop_injective
    show heckeIncl K q qi n (Hecke.dag K q qi n (Hecke.σ K q qi n i))
      = Hecke.dag K q qi (n + 1) (heckeIncl K q qi n (Hecke.σ K q qi n i))
    rw [Hecke.dag_σ, heckeIncl_σ, Hecke.dag_σ]
  exact congrArg MulOpposite.unop (AlgHom.congr_fun h x)

theorem heckeInclLE_dag (i j : ℕ) (hij : i ≤ j) (x : Hecke K q qi i) :
    heckeInclLE K q qi i j hij (Hecke.dag K q qi i x)
      = Hecke.dag K q qi j (heckeInclLE K q qi i j hij x) := by
  induction j, hij using Nat.le_induction with
  | base => rw [heckeInclLE_self]; rfl
  | succ n hn ih =>
      rw [heckeInclLE_succ K q qi i n hn, AlgHom.comp_apply, AlgHom.comp_apply, ih, heckeIncl_dag]

/-- **The anti-involution `†` of `H_∞(q)`.** -/
noncomputable def dagLim : HeckeLim K q qi →ₗ[K] HeckeLim K q qi :=
  DirectLimit.Module.lift K ℕ (Hecke K q qi) (heckeF K q qi)
    (fun n => (ofLimₐ K q qi n).toLinearMap ∘ₗ Hecke.dag K q qi n)
    (fun i j hij x => by
      show ofLimₐ K q qi j (Hecke.dag K q qi j (heckeInclLE K q qi i j hij x))
        = ofLimₐ K q qi i (Hecke.dag K q qi i x)
      rw [← heckeInclLE_dag, ofLimₐ_comp])

@[simp] theorem dagLim_ofLim (n : ℕ) (x : Hecke K q qi n) :
    dagLim K q qi (ofLimₐ K q qi n x) = ofLimₐ K q qi n (Hecke.dag K q qi n x) :=
  DirectLimit.Module.lift_of (f := heckeF K q qi) _ _ x

/-- `†` fixes every generator of `H_∞(q)`. -/
theorem dagLim_gLim (n : ℕ) : dagLim K q qi (gLim K q qi n) = gLim K q qi n := by
  rw [gLim, dagLim_ofLim, Hecke.dag_σ]

theorem isAntiInvolution_dagLim : IsAntiInvolution (dagLim K q qi) where
  mul x y := by
    induction x, y using DirectLimit.induction₂ (f := heckeF K q qi) with
    | _ i x y =>
      show dagLim K q qi (ofLimₐ K q qi i x * ofLimₐ K q qi i y)
        = dagLim K q qi (ofLimₐ K q qi i y) * dagLim K q qi (ofLimₐ K q qi i x)
      rw [← map_mul, dagLim_ofLim, dagLim_ofLim, dagLim_ofLim, Hecke.dag_mul, map_mul]
  invol x := by
    induction x using DirectLimit.induction (f := heckeF K q qi) with
    | _ i x =>
      show dagLim K q qi (dagLim K q qi (ofLimₐ K q qi i x)) = ofLimₐ K q qi i x
      rw [dagLim_ofLim, dagLim_ofLim, dag_dag]

end Dagger

section Adjoint

variable {R : Type*} [CommRing R] {q : Rˣ}

/-- **The braid generators are symmetric** for the pairing `∑ₐ v a · w a`. -/
theorem braidEnd_symm {d m : ℕ} (q qi : R) (i : Fin m) (v w : Tensor R d (m + 1)) :
    ∑ a, braidEnd q qi i v a * w a = ∑ a, v a * braidEnd q qi i w a := by
  have key : ∀ v w : Tensor R d (m + 1), ∑ a, braidEnd q qi i v a * w a
      = (∑ a, (if a i.castSucc = a i.succ then q
          else if a i.castSucc < a i.succ then q - qi else 0) * (v a * w a))
        + ∑ a, if a i.castSucc = a i.succ then 0
            else v (a ∘ Equiv.swap i.castSucc i.succ) * w a := by
    intro v w
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [braidEnd_apply_word]
    split_ifs <;> ring
  rw [Finset.sum_congr rfl fun a _ => mul_comm (v a) (braidEnd q qi i w a), key, key]
  congr 1
  · exact Finset.sum_congr rfl fun a _ => by rw [mul_comm (v a)]
  · refine Fintype.sum_equiv ((Equiv.swap i.castSucc i.succ).arrowCongr (Equiv.refl _)) _ _
      fun a => ?_
    have e : (Equiv.swap i.castSucc i.succ).arrowCongr (Equiv.refl (Fin d)) a
        = a ∘ Equiv.swap i.castSucc i.succ := rfl
    have e2 : (a ∘ Equiv.swap i.castSucc i.succ) ∘ Equiv.swap i.castSucc i.succ = a := by
      funext k; simp
    rw [e, e2]
    simp only [Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right]
    exact if_congr eq_comm rfl (mul_comm _ _)

/-- **The operator of `x†` is the adjoint of the operator of `x`.** -/
theorem act_dag (d m : ℕ) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) (v w : Tensor R d (m + 1)) :
    ∑ a, act d m q x v a * w a = ∑ a, v a * act d m q (Hecke.dag R _ _ m x) w a := by
  have hx : x ∈ Algebra.adjoin R (Set.range (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m)) := by
    rw [adjoin_range_σ_eq_top]; exact Algebra.mem_top
  induction hx using Algebra.adjoin_induction generalizing v w with
  | mem y hy =>
      obtain ⟨i, rfl⟩ := hy
      rw [Hecke.dag_σ]
      have e : act d m q (Hecke.σ R _ _ m i) = braidEnd (q : R) ((q⁻¹ : Rˣ) : R) i :=
        rhoGL_σ _ _ _ m i
      rw [e]
      exact braidEnd_symm _ _ i v w
  | algebraMap r =>
      simp only [Algebra.algebraMap_eq_smul_one, map_smul, Hecke.dag_one, map_one]
      refine Finset.sum_congr rfl fun a _ => ?_
      show r * v a * w a = v a * (r * w a)
      ring
  | add y z _ _ hy hz =>
      rw [map_add, map_add, map_add]
      simp only [LinearMap.add_apply, Pi.add_apply, add_mul, mul_add, Finset.sum_add_distrib]
      rw [hy, hz]
  | mul y z _ _ hy hz =>
      rw [Hecke.dag_mul, map_mul, map_mul]
      simp only [Module.End.mul_apply]
      rw [hy, hz]

end Adjoint

section Level

variable {R : Type*} [CommRing R] (q u : Rˣ) (hu : (u : R) = (q : R) + ((q⁻¹ : Rˣ) : R))

/-- The weight `κₐ`: a product of factors `q^{±1} / (q + q⁻¹)`. -/
def kappa {n : ℕ} (a : Fin n → Fin 2) : R :=
  ∏ k, ((u⁻¹ : Rˣ) : R) * kSl2 ((q⁻¹ : Rˣ) : R) (q : R) (a k)

/-- The Markov trace is the weighted sum of the diagonal coefficients. -/
theorem markovFamily_apply (n : ℕ) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) :
    (markovFamily q u hu).tr n x = ∑ a, kappa q u a * act 2 n q x (Pi.single a 1) a := by
  show ((u⁻¹ : Rˣ) : R) ^ (n + 1) * qtr q n x = _
  rw [qtr_apply, tra_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Module.End.mul_apply, Kop_apply, kappa, Finset.prod_mul_distrib, Finset.prod_const,
    Finset.card_univ, Fintype.card_fin, mul_assoc]

/-- The trace is hermitian: `tr (x†) = tr x`. -/
theorem markovFamily_dag (n : ℕ) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) :
    (markovFamily q u hu).tr n (Hecke.dag R _ _ n x) = (markovFamily q u hu).tr n x := by
  rw [markovFamily_apply, markovFamily_apply]
  refine Finset.sum_congr rfl fun a _ => congrArg _ ?_
  simpa [Pi.single_apply] using (act_dag 2 n x (Pi.single a 1) (Pi.single a 1)).symm

/-- **`tr (x† x) = ∑ₐ κₐ ⟨x eₐ, x eₐ⟩`.** -/
theorem markovFamily_dag_mul (n : ℕ) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) :
    (markovFamily q u hu).tr n (Hecke.dag R _ _ n x * x)
      = ∑ a, kappa q u a * ∑ c, act 2 n q x (Pi.single a 1) c * act 2 n q x (Pi.single a 1) c := by
  rw [markovFamily_apply]
  refine Finset.sum_congr rfl fun a _ => congrArg _ ?_
  rw [act_dag, map_mul, Module.End.mul_apply]
  simp [Pi.single_apply]

variable [LinearOrder R] [IsStrictOrderedRing R]

include hu in
/-- **The weights are positive**, for either sign of `q`. -/
theorem kappa_pos {n : ℕ} (a : Fin n → Fin 2) : 0 < kappa q u a := by
  refine Finset.prod_pos fun k _ => ?_
  have h1 : ((u⁻¹ : Rˣ) : R) * (u : R) = 1 := u.inv_mul
  have h2 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hq := pow_two_pos_of_ne_zero q.ne_zero
  have hqi := pow_two_pos_of_ne_zero (q⁻¹).ne_zero
  have hui := pow_two_pos_of_ne_zero (u⁻¹).ne_zero
  rw [hu] at h1
  unfold kSl2
  split_ifs
  · have e : ((u⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)
        = ((u⁻¹ : Rˣ) : R) ^ 2 * (1 + ((q⁻¹ : Rˣ) : R) ^ 2) := by
      linear_combination (-(((u⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R))) * h1
        + ((u⁻¹ : Rˣ) : R) ^ 2 * h2
    rw [e]; positivity
  · have e : ((u⁻¹ : Rˣ) : R) * (q : R) = ((u⁻¹ : Rˣ) : R) ^ 2 * (1 + (q : R) ^ 2) := by
      linear_combination (-(((u⁻¹ : Rˣ) : R) * (q : R))) * h1 + ((u⁻¹ : Rˣ) : R) ^ 2 * h2
    rw [e]; positivity

/-- **Positivity at each level.** -/
theorem markovFamily_dag_mul_nonneg (n : ℕ) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) :
    0 ≤ (markovFamily q u hu).tr n (Hecke.dag R _ _ n x * x) := by
  rw [markovFamily_dag_mul]
  exact Finset.sum_nonneg fun a _ => mul_nonneg (kappa_pos q u hu a).le
    (Finset.sum_nonneg fun c _ => mul_self_nonneg _)

/-- **The null elements at each level are those that act as zero on the tensor power.** -/
theorem markovFamily_dag_mul_eq_zero_iff (n : ℕ) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) :
    (markovFamily q u hu).tr n (Hecke.dag R _ _ n x * x) = 0 ↔ act 2 n q x = 0 := by
  rw [markovFamily_dag_mul]
  constructor
  · intro h
    have hc : ∀ a : Fin (n + 1) → Fin 2,
        0 ≤ ∑ c, act 2 n q x (Pi.single a 1) c * act 2 n q x (Pi.single a 1) c :=
      fun a => Finset.sum_nonneg fun c _ => mul_self_nonneg _
    refine LinearMap.ext fun v => funext fun c => ?_
    rw [apply_eq_sum]
    refine Finset.sum_eq_zero fun a _ => ?_
    have h1 := (Finset.sum_eq_zero_iff_of_nonneg
      fun a _ => mul_nonneg (kappa_pos q u hu a).le (hc a)).mp h a (Finset.mem_univ _)
    have h2 := (mul_eq_zero.mp h1).resolve_left (kappa_pos q u hu a).ne'
    have h3 := (Finset.sum_eq_zero_iff_of_nonneg fun c _ => mul_self_nonneg _).mp h2 c
      (Finset.mem_univ _)
    rw [mul_self_eq_zero.mp h3, mul_zero]
  · intro h
    simp [h]

end Level

section Limit

variable {R : Type*} [CommRing R] (q u : Rˣ) (hu : (u : R) = (q : R) + ((q⁻¹ : Rˣ) : R))

/-- **The Markov trace on `H_∞(q)`** with parameter `q² / (q + q⁻¹)`. -/
noncomputable def markovLim : HeckeLim R (q : R) ((q⁻¹ : Rˣ) : R) →ₗ[R] R :=
  trFam (markovFamily q u hu)

theorem markovLim_ofLim (n : ℕ) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) :
    markovLim q u hu (ofLimₐ R _ _ n x) = (markovFamily q u hu).tr n x :=
  trFam_ofLim _ n x

/-- A trace on `H_∞(q)` with this parameter equals `markovLim`. -/
theorem markovLim_unique {τ : HeckeLim R (q : R) ((q⁻¹ : Rˣ) : R) →ₗ[R] R}
    (h : IsLimitTrace (((u⁻¹ : Rˣ) : R) * (q : R) ^ 2) τ) : τ = markovLim q u hu :=
  limitTrace_unique h ⟨trFam_one _, trFam_cyclic _, trFam_markov _⟩

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Hypothesis (P): the Markov trace on `H_∞(q)` is positive, tracial and hermitian.** -/
theorem isPositiveTrace_markovLim :
    IsPositiveTrace (dagLim R (q : R) ((q⁻¹ : Rˣ) : R)) (markovLim q u hu) where
  nonneg x := by
    induction x using DirectLimit.induction (f := heckeF R (q : R) ((q⁻¹ : Rˣ) : R)) with
    | _ i x =>
      show 0 ≤ markovLim q u hu (dagLim R _ _ (ofLimₐ R _ _ i x) * ofLimₐ R _ _ i x)
      rw [dagLim_ofLim, ← map_mul, markovLim_ofLim]
      exact markovFamily_dag_mul_nonneg q u hu i x
  cyclic := trFam_cyclic _
  herm x := by
    induction x using DirectLimit.induction (f := heckeF R (q : R) ((q⁻¹ : Rˣ) : R)) with
    | _ i x =>
      show markovLim q u hu (dagLim R _ _ (ofLimₐ R _ _ i x)) = markovLim q u hu (ofLimₐ R _ _ i x)
      rw [dagLim_ofLim, markovLim_ofLim, markovLim_ofLim, markovFamily_dag]

/-- **An element of a finite level is null iff it acts as zero on the tensor power.** -/
theorem null_ofLim_iff (n : ℕ) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) :
    Null (dagLim R _ _) (markovLim q u hu) (ofLimₐ R _ _ n x) ↔ act 2 n q x = 0 := by
  rw [Null, dagLim_ofLim, ← map_mul, markovLim_ofLim, markovFamily_dag_mul_eq_zero_iff]

/-- **The null elements are the Temperley–Lieb kernel**: an element of `H_{n+1}(q)` is null iff
`σᵢ ↦ q − eᵢ` sends it to zero in `TL_{n+1}(q + q⁻¹)`. The sums `1 + q² + ⋯ + q^{2(k−1)}` that
`rad_iff_toTL` needs to be nonzero are positive here. -/
theorem null_ofLim_iff_toTL (n : ℕ) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) :
    Null (dagLim R _ _) (markovLim q u hu) (ofLimₐ R _ _ n x) ↔ toTL n q.mul_inv x = 0 := by
  have hz : ((u⁻¹ : Rˣ) : R) * (q : R) ^ 2 * ((q : R) + ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2 := by
    rw [← hu]
    linear_combination (q : R) ^ 2 * u.inv_mul
  rw [← MarkovRadical.rad_iff_toTL (fun k hk _ => mem_nonZeroDivisors_of_ne_zero
    (Finset.sum_pos (fun j _ => pow_pos (pow_two_pos_of_ne_zero q.ne_zero) j)
      ⟨0, Finset.mem_range.mpr (by omega)⟩).ne') hz (markovFamily q u hu) x]
  constructor
  · intro h b
    rw [null_ofLim_iff] at h
    have e : act 2 n q (x * b) = 0 := by rw [map_mul, h, zero_mul]
    rw [markovFamily_apply, e]
    simp
  · intro h
    rw [Null, dagLim_ofLim, ← map_mul, markovLim_ofLim, MarkovTraceFamily.tr_cyclic]
    exact h _

/-- **The GNS construction on `H_∞(q)`** (`prop:algebraic-gns-embedding` without hypothesis (P)).
The Markov trace is positive and hermitian; the null elements form a two-sided ideal; the form `tr (x† y)` is well defined and definite modulo
null elements; left multiplication is a `*`-action, and `a` acts as zero iff `a` is null. -/
theorem markovLim_gns :
    let s := dagLim R (q : R) ((q⁻¹ : Rˣ) : R)
    let tr := markovLim q u hu
    IsPositiveTrace s tr ∧
    (Null s tr 0 ∧ (∀ x y, Null s tr x → Null s tr y → Null s tr (x + y)) ∧
      (∀ a x, Null s tr x → Null s tr (a * x)) ∧ (∀ x a, Null s tr x → Null s tr (x * a))) ∧
    (∀ x x' y y', Null s tr (x - x') → Null s tr (y - y') → tr (s x * y) = tr (s x' * y')) ∧
    (∀ x, Null s tr x ↔ ∀ y, tr (y * x) = 0) ∧
    (∀ a x y, tr (s (a * x) * y) = tr (s x * (s a * y))) ∧
    (∀ a, (∀ b, Null s tr (a * b)) ↔ Null s tr a) := by
  have hs := isAntiInvolution_dagLim R (q : R) ((q⁻¹ : Rˣ) : R)
  have ht := isPositiveTrace_markovLim q u hu
  exact ⟨ht, ⟨null_zero, fun _ _ => null_add ht.nonneg, fun a _ => null_mul_left hs ht.nonneg a,
    fun _ a hx => null_mul_right hs ht hx a⟩, fun _ _ _ _ => form_congr hs ht, null_iff hs ht,
    act_adjoint hs, act_faithful hs ht⟩

end Limit

end QOU.SchurWeyl.HeckeMarkovGns
