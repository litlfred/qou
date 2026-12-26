import BraidKnotOctonion.TensorTowerComplete
import BraidKnotOctonion.TensorTowerLimit
import HeckeTemperleyLieb.MarkovTraceUnique

/-!
# The quantum trace of the tensor tower is the Markov trace, over a commutative ring
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.TwoRow

open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral QOU.Mathlib QOU.SchurWeyl.UniformSplitting
open QOU.SchurWeyl.SemisimpleCriterion hiding rep rep_σ rep_qJM repAll repAll_apply repAll_bijective
  repAll_surjective diagAlg isUnit_coupling single_elem_mem single_elem_self_mem
open QOU.SchurWeyl.QuantumGLRing (Tensor braidEnd rhoGL rhoGL_σ weightEnd weightEnd_apply cartanEnd
  kSl2 sl2GensEnd uqGensCartan content_zero_add_content_one)
open QOU.SchurWeyl.QuantumGL (content braidEnd_apply_word)
open QOU.SchurWeyl.SeparatedRing Module.SplitIsotypic QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.TensorTower (append append_apply rhoGL_heckeIncl_append)

noncomputable section

variable {R : Type*} [CommRing R] {q : Rˣ} {m : ℕ}

/-! ## The quantum trace -/

/-- The sum of the diagonal coefficients. -/
def tra {n : ℕ} : Module.End R (Tensor R 2 n) →ₗ[R] R where
  toFun L := ∑ a, L (Pi.single a 1) a
  map_add' L M := by simp [Finset.sum_add_distrib]
  map_smul' r L := by simp [Finset.mul_sum]

theorem tra_apply {n : ℕ} (L : Module.End R (Tensor R 2 n)) :
    tra L = ∑ a, L (Pi.single a 1) a := rfl

theorem apply_eq_sum {n : ℕ} (L : Module.End R (Tensor R 2 n)) (v : Tensor R 2 n)
    (a : Fin n → Fin 2) : L v a = ∑ b, v b * L (Pi.single b 1) a := by
  conv_lhs => rw [show v = ∑ b, v b • (Pi.single b 1 : Tensor R 2 n) by
    funext c; simp [Finset.sum_apply, Pi.single_apply]]
  rw [map_sum, Finset.sum_apply]
  exact Finset.sum_congr rfl fun b _ => by rw [map_smul]; rfl

theorem tra_mul_comm {n : ℕ} (L M : Module.End R (Tensor R 2 n)) : tra (L * M) = tra (M * L) := by
  rw [tra_apply, tra_apply]
  simp only [Module.End.mul_apply]
  rw [Finset.sum_congr rfl fun a _ => apply_eq_sum L (M (Pi.single a 1)) a, Finset.sum_comm]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [apply_eq_sum M]
  exact Finset.sum_congr rfl fun a _ => mul_comm _ _

/-- The element `K` of `U_q(sl₂)` on the tensor power. -/
def Kop (q : Rˣ) (n : ℕ) : Module.End R (Tensor R 2 n) := cartanEnd (kSl2 ((q⁻¹ : Rˣ) : R) (q : R))

theorem Kop_apply {n : ℕ} (v : Tensor R 2 n) (a : Fin n → Fin 2) :
    Kop q n v a = (∏ k, kSl2 ((q⁻¹ : Rˣ) : R) (q : R) (a k)) * v a := rfl

/-- **The quantum trace** `x ↦ Tr(K x)` on `H_{m+1}(q)`. -/
def qtr (q : Rˣ) (m : ℕ) : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m →ₗ[R] R :=
  (tra.comp (LinearMap.mulLeft R (Kop q (m + 1)))).comp (act 2 m q).toLinearMap

theorem qtr_apply (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) :
    qtr q m x = tra (Kop q (m + 1) * act 2 m q x) := rfl

theorem Kop_comm (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) :
    act 2 m q x * Kop q (m + 1) = Kop q (m + 1) * act 2 m q x :=
  QuantumGLRing.rhoGL_commute_cartan _ _ _ m _ x

theorem qtr_cyclic (x y : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) : qtr q m (x * y) = qtr q m (y * x) := by
  have h1 := map_mul (act 2 m q) x y
  have h2 := map_mul (act 2 m q) y x
  rw [qtr_apply, qtr_apply, h1, h2, ← mul_assoc, ← Kop_comm, mul_assoc, tra_mul_comm, mul_assoc]

theorem append_single (a : Fin (m + 1) → Fin 2) (c : Fin 2) :
    append (Pi.single c (1 : R)) m (Pi.single a 1)
      = Pi.single (Fin.snoc a c : Fin (m + 2) → Fin 2) 1 := by
  funext w
  rw [append_apply]
  induction w using Fin.snocCases with
  | _ b y =>
    have e1 : (fun k : Fin (m + 1) => (Fin.snoc b y : Fin (m + 2) → Fin 2) k.castSucc) = b :=
      funext fun k => Fin.snoc_castSucc (α := fun _ => Fin 2) _ _ _
    have e2 : (Fin.snoc b y : Fin (m + 2) → Fin 2) (Fin.last _) = y :=
      Fin.snoc_last (α := fun _ => Fin 2) _ _
    rw [e1, e2]
    by_cases h : (Fin.snoc b y : Fin (m + 2) → Fin 2) = Fin.snoc a c
    · obtain ⟨rfl, rfl⟩ := Fin.snoc_injective2 h
      simp
    · rw [Pi.single_eq_of_ne h]
      by_cases h1 : b = a
      · subst h1
        rw [Pi.single_eq_of_ne (fun e : y = c => h (by rw [e])), mul_zero]
      · rw [Pi.single_eq_of_ne h1, zero_mul]

/-- The operator of `x ∈ H_{m+1}` on `m + 2` factors does not see the last factor. -/
theorem act_incl_snoc (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) (a b : Fin (m + 1) → Fin 2)
    (c c' : Fin 2) :
    act 2 (m + 1) q (heckeIncl R _ _ m x) (Pi.single (Fin.snoc a c : Fin (m + 2) → Fin 2) 1)
      (Fin.snoc b c' : Fin (m + 2) → Fin 2)
      = act 2 m q x (Pi.single a 1) b * if c' = c then 1 else 0 := by
  rw [← append_single]
  refine (congrFun (rhoGL_heckeIncl_append (Pi.single c (1 : R)) _ _ (Units.mul_inv q) m x _)
    _).trans ?_
  rw [append_apply]
  simp only [Fin.snoc_castSucc, Fin.snoc_last, Pi.single_apply]
  rfl

theorem prod_snoc (a : Fin (m + 1) → Fin 2) (c : Fin 2) :
    ∏ k, kSl2 ((q⁻¹ : Rˣ) : R) (q : R) ((Fin.snoc a c : Fin (m + 2) → Fin 2) k)
      = (∏ k, kSl2 ((q⁻¹ : Rˣ) : R) (q : R) (a k)) * kSl2 ((q⁻¹ : Rˣ) : R) (q : R) c := by
  rw [Fin.prod_univ_castSucc]
  simp only [Fin.snoc_castSucc, Fin.snoc_last]

theorem sum_snoc (f : (Fin (m + 2) → Fin 2) → R) :
    ∑ w, f w = ∑ a : Fin (m + 1) → Fin 2, (f (Fin.snoc a 0) + f (Fin.snoc a 1)) := by
  rw [← (Fin.snocEquiv fun _ : Fin (m + 2) => Fin 2).sum_comp, Fintype.sum_prod_type,
    Finset.sum_comm]
  exact Finset.sum_congr rfl fun a _ => Fin.sum_univ_two _

theorem qtr_incl (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) :
    qtr q (m + 1) (heckeIncl R _ _ m x) = ((q : R) + ((q⁻¹ : Rˣ) : R)) * qtr q m x := by
  rw [qtr_apply, qtr_apply, tra_apply, tra_apply, sum_snoc, Finset.mul_sum]
  refine Finset.sum_congr rfl fun a _ => ?_
  simp only [Module.End.mul_apply, Kop_apply, act_incl_snoc, prod_snoc]
  simp [kSl2]
  ring

/-- **The Markov property of the quantum trace.** -/
theorem qtr_markov (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) :
    qtr q (m + 1) (heckeIncl R _ _ m x * Hecke.σ R _ _ (m + 1) (Fin.last m))
      = (q : R) ^ 2 * qtr q m x := by
  have hσ : ∀ (a b : Fin (m + 1) → Fin 2) (c : Fin 2),
      act 2 (m + 1) q (Hecke.σ R _ _ (m + 1) (Fin.last m))
          (Pi.single (Fin.snoc a c : Fin (m + 2) → Fin 2) 1) (Fin.snoc b c : Fin (m + 2) → Fin 2)
        = (if a (Fin.last m) = c then (q : R) else if a (Fin.last m) < c then
            (q : R) - ((q⁻¹ : Rˣ) : R) else 0) * if b = a then 1 else 0 := by
    intro a b c
    have hs : ∀ u : Fin (m + 1) → Fin 2,
        (Pi.single (Fin.snoc a c : Fin (m + 2) → Fin 2) (1 : R) : Tensor R 2 (m + 2))
          (Fin.snoc u c : Fin (m + 2) → Fin 2) = if u = a then 1 else 0 := by
      intro u
      rw [Pi.single_apply]
      exact if_congr ⟨fun h => (Fin.snoc_injective2 h).1, fun h => by rw [h]⟩ rfl rfl
    have h1 : (Fin.snoc b c : Fin (m + 2) → Fin 2) (Fin.last m).castSucc = b (Fin.last m) :=
      Fin.snoc_castSucc (α := fun _ => Fin 2) _ _ _
    have h2 : (Fin.snoc b c : Fin (m + 2) → Fin 2) (Fin.last m).succ = c := by
      rw [Fin.succ_last]; exact Fin.snoc_last (α := fun _ => Fin 2) _ _
    refine (congrFun (LinearMap.congr_fun (rhoGL_σ _ _ (Units.mul_inv q) (m + 1) _) _) _).trans ?_
    rw [braidEnd_apply_word, h1, h2, hs]
    by_cases hb : b (Fin.last m) = c
    · rw [if_pos hb]
      by_cases hba : b = a
      · subst hba; rw [if_pos hb]
      · rw [if_neg hba, mul_zero, mul_zero]
    · rw [if_neg hb]
      have h3 : (Pi.single (Fin.snoc a c : Fin (m + 2) → Fin 2) (1 : R) : Tensor R 2 (m + 2))
          ((Fin.snoc b c : Fin (m + 2) → Fin 2) ∘
            Equiv.swap (Fin.last m).castSucc (Fin.last m).succ) = 0 := by
        refine Pi.single_eq_of_ne (fun h => hb ?_) _
        have h4 := congrFun h (Fin.last m).succ
        rw [Function.comp_apply, Equiv.swap_apply_right, h1, Fin.succ_last] at h4
        exact h4.trans (Fin.snoc_last (α := fun _ => Fin 2) _ _)
      rw [h3, add_zero]
      by_cases hba : b = a
      · subst hba; rw [if_neg hb, if_pos rfl]; split_ifs <;> simp
      · rw [if_neg hba]; simp
  have hx : ∀ (a : Fin (m + 1) → Fin 2) (c : Fin 2),
      (act 2 (m + 1) q (heckeIncl R _ _ m x) (act 2 (m + 1) q (Hecke.σ R _ _ (m + 1) (Fin.last m))
          (Pi.single (Fin.snoc a c : Fin (m + 2) → Fin 2) 1))) (Fin.snoc a c : Fin (m + 2) → Fin 2)
        = (if a (Fin.last m) = c then (q : R) else if a (Fin.last m) < c then
            (q : R) - ((q⁻¹ : Rˣ) : R) else 0) * act 2 m q x (Pi.single a 1) a := by
    intro a c
    rw [apply_eq_sum, sum_snoc]
    simp only [act_incl_snoc]
    have e : ∀ u : Fin (m + 1) → Fin 2, ∀ z : Fin 2, ∀ f : Fin 2 → R, ∀ r : R,
        f 0 * (r * if z = 0 then 1 else 0) + f 1 * (r * if z = 1 then 1 else 0) = f z * r := by
      intro _ z f r
      fin_cases z <;> simp
    rw [Finset.sum_congr rfl fun u _ => e u c (fun y => act 2 (m + 1) q
      (Hecke.σ R _ _ (m + 1) (Fin.last m)) (Pi.single (Fin.snoc a c : Fin (m + 2) → Fin 2) 1)
      (Fin.snoc u y : Fin (m + 2) → Fin 2)) (act 2 m q x (Pi.single u 1) a)]
    simp only [hσ]
    rw [Finset.sum_eq_single a (fun u _ hu => by rw [if_neg hu, mul_zero, zero_mul])
      (fun h => absurd (Finset.mem_univ _) h), if_pos rfl, mul_one]
  have hu : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have h1 := map_mul (act 2 (m + 1) q) (heckeIncl R _ _ m x) (Hecke.σ R _ _ (m + 1) (Fin.last m))
  rw [qtr_apply, qtr_apply, h1, tra_apply, tra_apply, sum_snoc, Finset.mul_sum]
  refine Finset.sum_congr rfl fun a _ => ?_
  simp only [Module.End.mul_apply, Kop_apply, hx, prod_snoc]
  generalize a (Fin.last m) = t
  fin_cases t
  · simp [kSl2]
    linear_combination (1 - 1 : R) * hu
  · simp [kSl2]
    linear_combination (1 - 1 : R) * hu

end

end QOU.SchurWeyl.TwoRow
