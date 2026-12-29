import BraidKnotOctonion.TwoRowMultiplicity
import HeckeTemperleyLieb.TLRectFibreFunctor
import HeckeTemperleyLieb.TemperleyLiebMarkovNondegenerate
import BraidKnotOctonion.QuantumGLNotRootOfUnity

/-!
# The Temperley–Lieb algebra acts faithfully on `(R²)^{⊗n}`, over every commutative ring

`tlAct_injective`: `TL_{m+1}(q + q⁻¹) → End((R²)^{⊗(m+1)})`, `e_a ↦ q - σ_a`, is injective for every
unit `q` of every commutative ring `R`, roots of unity included. The operator `q - σ_a` is minus the
operator of the diagram `U_a` at `q⁻¹` (`eEnd_eq_rho`), `TL_{m+1}` is the endomorphism algebra of the
diagram category (`TLRect.toEnd_injective`), and the diagram operators are linearly independent
(`TLRectFibre.rhoM_injective`).

## Base ring (§7c)

Any commutative ring.

LaTeX label: `prop:knot-eigenbasis-complete`
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.TwoRow

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebDimCatalan
open QOU.SchurWeyl.QuantumGLRing (Tensor braidEnd endOf)
open QOU.SchurWeyl.QuantumGL (braidEnd_apply_word)
open CategoryTheory QOU.HeckeTemperleyLieb

noncomputable section

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- The action of `TL_{m+1}(q + q⁻¹)` on `(R²)^{⊗(m+1)}`, `e_a ↦ q - σ_a`. -/
def tlAct (m : ℕ) : TLFin R ((q : R) + ((q⁻¹ : Rˣ) : R)) m →ₐ[R] Module.End R (Tensor R 2 (m + 1)) :=
  (endOf R 2 (m + 1)).toAlgHom.comp (tlRep (q : R) ((q⁻¹ : Rˣ) : R) m (Units.mul_inv q))

theorem tlAct_e {m : ℕ} (a : Fin m) : tlAct q m (e R _ adjFin a) = eEnd q a := (eEnd_eq a).symm

/-! ## Sign change -/

/-- `TL(δ) → TL(δ')`, `e_a ↦ -e_a`, for `δ' = -δ`. -/
def negTL (m : ℕ) (δ δ' : R) (h : δ' = -δ) : TLFin R δ m →ₐ[R] TLFin R δ' m :=
  lift R δ adjFin (fun a => -e R δ' adjFin a)
    (fun a => by rw [neg_mul_neg, e_sq, h, map_neg, neg_mul, mul_neg])
    (fun a b hab => by rw [neg_mul_neg, mul_neg, e_adjacent hab])
    (fun a b hab => by rw [neg_mul_neg, neg_mul_neg, e_farCommute hab])

variable {m : ℕ}

theorem negTL_e (δ δ' : R) (h : δ' = -δ) (a : Fin m) :
    negTL m δ δ' h (e R δ adjFin a) = -e R δ' adjFin a := lift_e _ _ _ _ _ _ _ _

theorem negTL_negTL (δ δ' : R) (h : δ' = -δ) (h' : δ = -δ') (t : TLFin R δ m) :
    negTL m δ' δ h' (negTL m δ δ' h t) = t := by
  have : (negTL m δ' δ h').comp (negTL m δ δ' h) = AlgHom.id R _ :=
    hom_ext _ _ _ _ _ fun a => by
      rw [AlgHom.comp_apply, negTL_e, map_neg, negTL_e, neg_neg]; rfl
  exact congrArg (fun φ => φ t) this

/-! ## The operator `e_a` is minus the diagram operator `U_a` at `q⁻¹` -/

theorem wordAt_of_lt {n : ℕ} (x : Fin n → Fin 2) (i : Fin n) : RTL.wordAt x i = x i := by
  unfold RTL.wordAt; rw [dif_pos i.2]

theorem off_iff (a : Fin m) (x y : Fin (m + 1) → Fin 2) :
    (∀ p ∈ TLRectFibre.offI (m + 1) a, RTL.wordAt y p = RTL.wordAt x p)
      ↔ ∀ i, i ≠ a.castSucc → i ≠ a.succ → y i = x i := by
  constructor
  · intro h i h1 h2
    have := h i (by
      simp only [TLRectFibre.offI, Finset.mem_erase, Finset.mem_range]
      exact ⟨fun e => h2 (Fin.ext e), fun e => h1 (Fin.ext e), i.2⟩)
    rwa [wordAt_of_lt, wordAt_of_lt] at this
  · intro h p hp
    simp only [TLRectFibre.offI, Finset.mem_erase, Finset.mem_range] at hp
    have := h ⟨p, hp.2.2⟩ (fun e => hp.2.1 (congrArg Fin.val e)) (fun e => hp.1 (congrArg Fin.val e))
    have h1 := wordAt_of_lt x ⟨p, hp.2.2⟩
    have h2 := wordAt_of_lt y ⟨p, hp.2.2⟩
    simp only at h1 h2
    rw [h1, h2, this]

theorem single_eq (a : Fin m) (x y : Fin (m + 1) → Fin 2)
    (h : ∀ i, i ≠ a.castSucc → i ≠ a.succ → y i = x i) :
    (Pi.single y 1 : Tensor R 2 (m + 1)) x =
      if x a.castSucc = y a.castSucc ∧ x a.succ = y a.succ then (1 : R) else 0 := by
  rw [Pi.single_apply]
  refine if_congr ⟨fun e => by rw [e]; exact ⟨rfl, rfl⟩, fun e => funext fun i => ?_⟩ rfl rfl
  by_cases h4 : i = a.castSucc
  · rw [h4, e.1]
  by_cases h5 : i = a.succ
  · rw [h5, e.2]
  exact (h i h4 h5).symm

theorem single_swap_eq (a : Fin m) (x y : Fin (m + 1) → Fin 2)
    (h : ∀ i, i ≠ a.castSucc → i ≠ a.succ → y i = x i) :
    (Pi.single y 1 : Tensor R 2 (m + 1)) (x ∘ Equiv.swap a.castSucc a.succ) =
      if x a.succ = y a.castSucc ∧ x a.castSucc = y a.succ then (1 : R) else 0 := by
  rw [single_eq a _ _ fun i h1 h2 => by
    rw [Function.comp_apply, Equiv.swap_apply_of_ne_of_ne h1 h2, h i h1 h2]]
  simp only [Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right]

/-- **`e_a = -U_a`**, where `U_a` is the operator of the diagram `U_a` at the parameter `q⁻¹`. -/
theorem eEnd_eq_rho (a : Fin m) :
    eEnd q a = -(TLRectFibre.rhoL ((q⁻¹ : Rˣ) : R)
      (TLRect.U (m + 1) a (Nat.succ_lt_succ a.2)) : Module.End R (Tensor R 2 (m + 1))) := by
  refine TLRectFibre.ext_coeff fun x y => ?_
  have h1 : TLRectFibre.coeff (-(TLRectFibre.rhoL ((q⁻¹ : Rˣ) : R)
      (TLRect.U (m + 1) a (Nat.succ_lt_succ a.2)) : Module.End R (Tensor R 2 (m + 1)))) x y
      = -(RTL.rho ((q⁻¹ : Rˣ) : R) (TLRect.U (m + 1) a (Nat.succ_lt_succ a.2)) x y) := by
    rw [← TLRectFibre.coeff_rhoL]; rfl
  have h2 : TLRectFibre.coeff (eEnd q a) x y = (q : R) * (Pi.single y 1 : Tensor R 2 (m + 1)) x
      - braidEnd (q : R) ((q⁻¹ : Rˣ) : R) a (Pi.single y 1) x := rfl
  have h3 : ∀ z : Fin (m + 1) → Fin 2, RTL.wordAt z a = z a.castSucc ∧
      RTL.wordAt z (a + 1) = z a.succ := fun z =>
    ⟨wordAt_of_lt z a.castSucc, wordAt_of_lt z a.succ⟩
  have h4 : Ring.inverse ((q⁻¹ : Rˣ) : R) = q := by rw [Ring.inverse_unit, inv_inv]
  have h5 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  rw [h1, h2, TLRectFibre.rho_Ugen, braidEnd_apply_word, (h3 x).1, (h3 x).2, (h3 y).1, (h3 y).2]
  by_cases hoff : ∀ i, i ≠ a.castSucc → i ≠ a.succ → y i = x i
  · rw [if_pos ((off_iff a x y).2 hoff), single_swap_eq a x y hoff, single_eq a x y hoff]
    generalize x a.castSucc = x0
    generalize x a.succ = x1
    generalize y a.castSucc = y0
    generalize y a.succ = y1
    fin_cases x0 <;> fin_cases x1 <;> fin_cases y0 <;> fin_cases y1 <;>
      simp [RTL.capE, RTL.cupX, h5]
  · have h6 : (Pi.single y 1 : Tensor R 2 (m + 1)) x = 0 :=
      Pi.single_eq_of_ne (fun e => hoff fun i _ _ => by rw [e]) _
    have h7 : (Pi.single y 1 : Tensor R 2 (m + 1)) (x ∘ Equiv.swap a.castSucc a.succ) = 0 :=
      Pi.single_eq_of_ne (fun e => hoff fun i k1 k2 => by
        rw [← e, Function.comp_apply, Equiv.swap_apply_of_ne_of_ne k1 k2]) _
    rw [if_neg (fun e => hoff ((off_iff a x y).1 e)), h6, h7]
    simp

/-! ## Faithfulness -/

/-- The action of `TL_{m+1}` is the diagram representation at `q⁻¹`, after `e_a ↦ -U_a`. -/
theorem tlAct_eq_rhoM (δ : R) (hδ : δ = -(((q⁻¹ : Rˣ) : R) + Ring.inverse ((q⁻¹ : Rˣ) : R)))
    (h : δ = -((q : R) + ((q⁻¹ : Rˣ) : R)))
    (t : TLFin R ((q : R) + ((q⁻¹ : Rˣ) : R)) m) :
    tlAct q m t = TLRectFibre.rhoM ((q⁻¹ : Rˣ) : R) (TLRect.toEnd δ m (negTL m _ δ h t)).asHom := by
  induction QOU.MathlibExt.TemperleyLiebMarkov.mem_adjoin_e t using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨a, rfl⟩ := hy
    rw [tlAct_e, negTL_e, map_neg, TLRect.toEnd_e, eEnd_eq_rho, ← neg_one_smul R (TLRect.gen δ m a)]
    refine Eq.trans ?_ (TLRectFibre.rhoM_smul _ _ _).symm
    refine LinearMap.ext fun v => ?_
    rw [LinearMap.smul_apply, neg_one_smul]
    exact congrArg Neg.neg (LinearMap.congr_fun (TLRectFibre.rhoM_dg _ _).symm v)
  | algebraMap r =>
    rw [AlgHom.commutes, AlgHom.commutes, AlgHom.commutes, Algebra.algebraMap_eq_smul_one,
      Algebra.algebraMap_eq_smul_one]
    refine Eq.trans ?_ (TLRectFibre.rhoM_smul _ _ _).symm
    congr 1
    exact (TLRectFibre.rhoM_id _ _).symm
  | add x y _ _ hx hy => rw [map_add, map_add, map_add, hx, hy]; exact (TLRectFibre.rhoM_add _ _ _).symm
  | mul x y _ _ hx hy =>
    rw [map_mul, map_mul, TLRect.toEnd_mul, TLRectFibre.rhoM_comp (Units.isUnit _) hδ, hx, hy]
    rfl

/-- **The Temperley–Lieb algebra acts faithfully**: `TL_{m+1}(q + q⁻¹) → End((R²)^{⊗(m+1)})`,
`e_a ↦ q - σ_a`, is injective for every unit `q` of every commutative ring `R`. -/
theorem tlAct_injective : Function.Injective (tlAct q m) := by
  intro s t hst
  have hinv : Ring.inverse ((q⁻¹ : Rˣ) : R) = q := by rw [Ring.inverse_unit, inv_inv]
  have hδ : -((q : R) + ((q⁻¹ : Rˣ) : R))
      = -(((q⁻¹ : Rˣ) : R) + Ring.inverse ((q⁻¹ : Rˣ) : R)) := by rw [hinv, add_comm]
  rw [tlAct_eq_rhoM q _ hδ rfl, tlAct_eq_rhoM q _ hδ rfl] at hst
  have h1 := TLRect.toEnd_injective _ _
    (End.ext (TLRectFibre.rhoM_injective (Units.isUnit _) hδ (m + 1) (m + 1) hst))
  rw [← negTL_negTL _ _ rfl (neg_neg _).symm s, h1, negTL_negTL]

end

end QOU.SchurWeyl.TwoRow
