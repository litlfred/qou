import BraidKnotOctonion.CableWeightModules
import HeckeTemperleyLieb.HabiroProp71

set_option backward.isDefEq.respectTransparency false

/-!
# The bracket of a closed cable braid is a quantum trace

* `closure_eq_trace`: the Kauffman bracket of the closure of an endomorphism `f` of `n` strands is
  `(-1)^n tr(K ρ(f))`, the quantum trace on the `n`-th tensor power of `V_1`.
* `closure_borBraid_eq`: the bracket of the Borromean braid `(σ₁σ₂⁻¹)³` with its strands replaced by cables of `l`, `m`, `n` strands is
  `(-1)^{l+m+n}` times the quantum trace `borTr` on the tensor powers.

**Why.** Closing one strand contracts its two letters with the cup and the cap. The product of the cup and the cap is `-K` on `V_1`.

-- Ref: [habiro2000] §2; [turaev1994]
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.Alg

open Quasitriangular CategoryTheory MonoidalCategory
open QOU.HeckeTemperleyLieb.TLRect QOU.HeckeTemperleyLieb.TLRectFibre RTL QOU.HeckeTemperleyLieb.RingAround
open scoped TensorProduct

universe u

variable {K : Type u} [CommRing K] (A : Kˣ)

/-- The weight of a letter: `q⁻¹` for the lowest weight vector `0`, `q` for `1`, `q = A²`. -/
def kl (a : Fin 2) : K := if a = 0 then ((A⁻¹ : Kˣ) : K) ^ 2 else (A : K) ^ 2

theorem cab1_Kp (u : Wd K 1) (w : Fin 1 → Fin 2) : (cab1 A).Kp u w = kl A (w 0) * u w := by
  obtain ⟨v, rfl⟩ := (lett (K := K)).surjective u
  have h := (isWtHom_conj lett (irrepWt A.mul_inv 1)).Kp v
  refine (congrFun h w).symm.trans ?_
  refine LinearMap.congr_fun (f := (LinearMap.proj w) ∘ₗ lett.toLinearMap ∘ₗ (irrepWt A.mul_inv 1).Kp)
    (g := kl A (w 0) • ((LinearMap.proj w) ∘ₗ lett.toLinearMap)) ((Pi.basisFun K (Fin 2)).ext fun j => ?_) v
  have hj : (Pi.basisFun K (Fin 2)) j = vb 1 j := Pi.basisFun_apply K _ j
  rw [hj]
  have hk := irrepKp_vb (q := (A : K) ^ 2) (qi := ((A⁻¹ : Kˣ) : K) ^ 2) (m := 1) j
  refine (congrArg (fun y => lett (K := K) y w) hk).trans ?_
  change lett (K := K) (_ • vb 1 j) w = kl A (w 0) * lett (K := K) (vb 1 j) w
  rw [map_smul]
  change _ * (vb 1 j : V K 1) (Fin.rev (w 0)) = _ * (vb 1 j : V K 1) (Fin.rev (w 0))
  generalize w 0 = c
  fin_cases j <;> fin_cases c <;> simp [vb, kl]

theorem cab_Kp (n : ℕ) (u : Wd K n) (w : Fin n → Fin 2) : (cab A n).Kp u w = (∏ i, kl A (w i)) * u w := by
  induction n with
  | zero =>
    have h := (irrep_zero (R := K) ((A : K) ^ 2) (((A⁻¹ : Kˣ) : K) ^ 2)
      ((LinearEquiv.funCongrLeft K K (Equiv.ofUnique (Fin 0 → Fin 2) (Fin 1))).symm u)).2.2.1
    rw [Finset.univ_eq_empty, Finset.prod_empty, one_mul]
    refine congrFun ((congrArg (LinearEquiv.funCongrLeft K K (Equiv.ofUnique (Fin 0 → Fin 2) (Fin 1))) h).trans
      (LinearEquiv.apply_symm_apply _ _)) w
  | succ n ih =>
    obtain ⟨t, rfl⟩ := (app n 1).surjective u
    have h := (isWtHom_conj (app n 1) ((cab A n).ot (cab1 A))).Kp t
    refine (congrFun h w).symm.trans ?_
    refine LinearMap.congr_fun (f := (LinearMap.proj w) ∘ₗ (app n 1).toLinearMap ∘ₗ ((cab A n).ot (cab1 A)).Kp)
      (g := (∏ i, kl A (w i)) • ((LinearMap.proj w) ∘ₗ (app n 1).toLinearMap)) (TensorProduct.ext' fun x y => ?_) t
    change app n 1 ((cab A n).Kp x ⊗ₜ (cab1 A).Kp y) w = (∏ i, kl A (w i)) * app n 1 (x ⊗ₜ y) w
    rw [app_tmul, app_tmul, ih, cab1_Kp, Fin.prod_univ_castSucc]
    have e1 : ∀ i : Fin n, wl (a := n) (b := 1) w i = w i.castSucc := fun i => rfl
    have e2 : wr (a := n) (b := 1) w 0 = w (Fin.last n) := rfl
    simp only [e1, e2]; ring

/-- `K` on a tensor power is `K` on the two parts. -/
theorem app_Kp (n m : ℕ) (t : Wd K n ⊗[K] Wd K m) :
    (cab A (n + m)).Kp (app n m t) = app n m (TensorProduct.map (cab A n).Kp (cab A m).Kp t) := by
  refine LinearMap.congr_fun (f := (cab A (n + m)).Kp ∘ₗ (app n m).toLinearMap)
    (g := (app n m).toLinearMap ∘ₗ TensorProduct.map (cab A n).Kp (cab A m).Kp) (TensorProduct.ext' fun x y => funext fun w => ?_) t
  change (cab A (n + m)).Kp (app n m (x ⊗ₜ y)) w = app n m ((cab A n).Kp x ⊗ₜ (cab A m).Kp y) w
  rw [cab_Kp, app_tmul, app_tmul, cab_Kp, cab_Kp, Fin.prod_univ_add]
  change ((∏ i, kl A (w (Fin.castAdd m i))) * ∏ i, kl A (w (Fin.natAdd n i))) * _ = _
  simp only [wl, wr]; ring

theorem trace_Wd {n : ℕ} (F : Module.End K (Wd K n)) : LinearMap.trace K _ F = ∑ x, coeff F x x := by
  rw [LinearMap.trace_eq_matrix_trace K (Pi.basisFun K _)]
  refine Finset.sum_congr rfl fun x _ => ?_
  change LinearMap.toMatrix (Pi.basisFun K _) (Pi.basisFun K _) F x x = _
  rw [LinearMap.toMatrix_apply, Pi.basisFun_repr, Pi.basisFun_apply]; rfl

theorem trace_K_mul {n : ℕ} (F : Module.End K (Wd K n)) :
    LinearMap.trace K _ ((cab A n).Kp ∘ₗ F) = ∑ x, (∏ i, kl A (x i)) * coeff F x x := by
  rw [trace_Wd]
  exact Finset.sum_congr rfl fun x _ => cab_Kp A n _ x

/-- The cup times the cap on one strand is `-K`. -/
theorem cup_cap (a c : Fin 2) : ∑ b, capE (qS A) a b * cupX (qS A) c b = -(if a = c then kl A a else 0) := by
  rw [Fin.sum_univ_two]
  fin_cases a <;> fin_cases c <;> simp only [capE, cupX, ringInverse_qS, kl] <;> simp [qS]

/-- The entries of a morphism with its last strand closed. -/
theorem ent_closeLast (n : ℕ) (f : obj (δS A) (n + 1) ⟶ obj (δS A) (n + 1)) (x y : Fin n → Fin 2) :
    QOU.HeckeTemperleyLieb.TLRect.ent (qS A) (closeLast n f) x y = -∑ a : Fin 1 → Fin 2, kl A (a 0) * QOU.HeckeTemperleyLieb.TLRect.ent (qS A) f (Fin.append x a) (Fin.append y a) := by
  have hq := qS_isUnit A
  have hd := δS_eq A
  let o : Fin 0 → Fin 2 := Fin.elim0
  have h : closeLast n f = (((((ρ_ (obj (δS A) n)).inv ≫ obj (δS A) n ◁ cupU) ≫ (α_ (obj (δS A) n) (obj (δS A) 1) (obj (δS A) 1)).inv) ≫
      (f ▷ obj (δS A) 1 : (obj (δS A) n ⊗ obj (δS A) 1) ⊗ obj (δS A) 1 ⟶ (obj (δS A) n ⊗ obj (δS A) 1) ⊗ obj (δS A) 1)) ≫
      (α_ (obj (δS A) n) (obj (δS A) 1) (obj (δS A) 1)).hom) ≫ obj (δS A) n ◁ capU ≫ (ρ_ (obj (δS A) n)).hom := by
    rw [closeLast_eq]; unfold ptr; monoidal
  rw [h, ← Category.assoc _ (obj (δS A) n ◁ capU), ent_comp_rho_hom _ x o, ent_comp_wl hq hd]
  refine (sum_words (a := 1) (b := 1) _).trans ?_
  rw [← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun a _ => ?_
  have e : ∀ b : Fin 1 → Fin 2, _ = _ := fun b => congrArg₂ (· * ·) (ent_capU (δ := δS A) (q := qS A) a b o)
    (ent_clK hq hd (X := obj (δS A) n) (Y := obj (δS A) 1) (Y' := obj (δS A) 1) cupU f x y a b o)
  refine (Finset.sum_congr rfl fun b _ => e b).trans ?_
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  have e2 : ∀ w b : Fin 1 → Fin 2, QOU.HeckeTemperleyLieb.TLRect.ent (qS A) (cupU (δ := δS A)) (Fin.append w b) o = cupX (qS A) (w 0) (b 0) := fun w b => ent_cupU hq w b o
  have e3 : ∀ w : Fin 1 → Fin 2, ∑ b : Fin 1 → Fin 2, capE (qS A) (a 0) (b 0) * cupX (qS A) (w 0) (b 0) = -(if a = w then kl A (a 0) else 0) := fun w => by
    refine ((Equiv.funUnique (Fin 1) (Fin 2)).sum_comp (fun b => capE (qS A) (a 0) b * cupX (qS A) (w 0) b)).trans ?_
    rw [cup_cap]
    refine congrArg _ (if_congr ⟨fun h => funext fun i => by rw [Subsingleton.elim i 0, h], fun h => by rw [h]⟩ rfl rfl)
  refine (Finset.sum_congr rfl (g := fun w => QOU.HeckeTemperleyLieb.TLRect.ent (qS A) f (Fin.append x a) (Fin.append y w) * -(if a = w then kl A (a 0) else 0)) fun w _ => ?_).trans ?_
  · change _ = _ * -(if a = w then kl A (a 0) else 0)
    rw [← e3 w, Finset.mul_sum]
    refine Finset.sum_congr rfl fun b _ => ?_
    refine (congrArg (fun z => capE (qS A) (a 0) (b 0) * (QOU.HeckeTemperleyLieb.TLRect.ent (qS A) f (Fin.append x a) (Fin.append y w) * z)) (e2 w b)).trans ?_
    ring
  · rw [Finset.sum_eq_single a (fun w _ hw => by rw [if_neg (Ne.symm hw), neg_zero, mul_zero]) (fun h => absurd (Finset.mem_univ _) h), if_pos rfl]
    ring

/-- **The bracket of the closure is a quantum trace.** -/
theorem closure_eq_trace : ∀ (n : ℕ) (f : obj (δS A) n ⟶ obj (δS A) n),
    closure n f = (-1) ^ n * LinearMap.trace K _ ((cab A n).Kp ∘ₗ rhoM (qS A) f)
  | 0, f => by
    rw [trace_K_mul, pow_zero, one_mul, Fintype.sum_unique, Finset.univ_eq_empty, Finset.prod_empty, one_mul]
    obtain ⟨c, h, -⟩ := ent_scalar_low (qS_isUnit A) (δS_eq A) 0 f
    have h0 : low (δS A) 0 = ⊥ := by
      rw [low, Submodule.span_eq_bot]; rintro x ⟨k, hk, -⟩; omega
    rw [h0, Submodule.mem_bot, sub_eq_zero] at h
    rw [h, rhoM_smul, coeff_smul, rhoM_id', coeff_id, if_pos rfl, mul_one]
    change c * (dg (TLDiagram.id 0) : obj (δS A) 0 ⟶ obj (δS A) 0) (TLDiagram.id 0) = c
    simp [dg]
  | n + 1, f => by
    refine (closure_eq_trace n (closeLast n f)).trans ?_
    rw [trace_K_mul, trace_K_mul, sum_words, pow_succ, mul_assoc, neg_one_mul, ← Finset.sum_neg_distrib]
    refine congrArg _ (Finset.sum_congr rfl fun x _ => ?_)
    refine (congrArg _ (ent_closeLast A n f x x)).trans ?_
    rw [mul_neg, Finset.mul_sum]
    refine congrArg _ (Finset.sum_congr rfl fun a _ => ?_)
    rw [Fin.prod_univ_add, Fin.prod_univ_one, Fin.append_right, mul_assoc]
    simp only [Fin.append_left]

/-! ## The Borromean braid -/

/-- Juxtaposition of three words. -/
noncomputable def app3 (l m n : ℕ) : (Wd K l ⊗[K] Wd K m) ⊗[K] Wd K n ≃ₗ[K] Wd K (l + m + n) :=
  (TensorProduct.congr (app l m) (LinearEquiv.refl K _)).trans (app (l + m) n)

theorem app3_apply (l m n : ℕ) (t : (Wd K l ⊗[K] Wd K m) ⊗[K] Wd K n) :
    app3 l m n t = app (l + m) n (LinearMap.rTensor _ (app l m).toLinearMap t) := rfl

theorem app3_Kp (l m n : ℕ) (t : (Wd K l ⊗[K] Wd K m) ⊗[K] Wd K n) :
    (cab A (l + m + n)).Kp (app3 l m n t) = app3 l m n (k3 (cab A l) (cab A m) (cab A n) t) := by
  rw [app3_apply, app3_apply, app_Kp]
  refine congrArg (app (l + m) n) (LinearMap.congr_fun
    (f := TensorProduct.map (cab A (l + m)).Kp (cab A n).Kp ∘ₗ LinearMap.rTensor _ (app l m).toLinearMap)
    (g := LinearMap.rTensor _ (app l m).toLinearMap ∘ₗ k3 (cab A l) (cab A m) (cab A n)) (TensorProduct.ext' fun x y => ?_) t)
  change (cab A (l + m)).Kp (app l m x) ⊗ₜ[K] (cab A n).Kp y =
    app l m (TensorProduct.map (cab A l).Kp (cab A m).Kp x) ⊗ₜ[K] (cab A n).Kp y
  rw [app_Kp]

/-- The inverse crossing of two cables. -/
theorem rhoM_br_inv (hs : UnitGeneric (A : K)) (n m : ℕ) (t : Wd K m ⊗[K] Wd K n) :
    letI := kaufS A
    rhoM (qS A) (β_ (obj (δS A) n) (obj (δS A) m)).inv (app m n t) = app n m ((Rc (cab A n) (cab A m)).symm t) := by
  letI := kaufS A
  have h := rhoM_br A hs n m ((Rc (cab A n) (cab A m)).symm t)
  rw [LinearEquiv.apply_symm_apply] at h
  rw [← h, ← LinearMap.comp_apply, ← rhoM_comp (qS_isUnit A) (δS_eq A), Iso.hom_inv_id, rhoM_id']; rfl

/-- One step `σ₁σ₂⁻¹` on three cables. -/
theorem rhoM_borStep (hs : UnitGeneric (A : K)) (l m n : ℕ) (t : (Wd K l ⊗[K] Wd K m) ⊗[K] Wd K n) :
    rhoM (qS A) (borStep A rfl (obj (δS A) l) (obj (δS A) m) (obj (δS A) n)) (app3 l m n t) =
      app3 m n l (borSt (cab A l) (cab A m) (cab A n) t) := by
  letI := kaufS A
  have hq := qS_isUnit A
  have hd := δS_eq A
  have e : borStep A rfl (obj (δS A) l) (obj (δS A) m) (obj (δS A) n) =
      (β_ (obj (δS A) l) (obj (δS A) m)).hom ▷ obj (δS A) n ≫ (α_ (obj (δS A) m) (obj (δS A) l) (obj (δS A) n)).hom ≫
        obj (δS A) m ◁ (β_ (obj (δS A) n) (obj (δS A) l)).inv ≫ (α_ (obj (δS A) m) (obj (δS A) n) (obj (δS A) l)).inv := rfl
  rw [e, rhoM_comp hq hd, rhoM_comp hq hd, rhoM_comp hq hd]
  simp only [LinearMap.comp_apply]
  rw [app3_apply]
  have s1 := rhoM_wr_app (q := qS A) (δ := δS A) (f := (β_ (obj (δS A) l) (obj (δS A) m)).hom)
    (g := (Rc (cab A l) (cab A m)).toLinearMap) (rhoM_br A hs l m) n t
  refine (congrArg (fun y => rhoM (qS A) (α_ (obj (δS A) m) (obj (δS A) n) (obj (δS A) l)).inv (rhoM (qS A) (obj (δS A) m ◁ (β_ (obj (δS A) n) (obj (δS A) l)).inv)
    (rhoM (qS A) (α_ (obj (δS A) m) (obj (δS A) l) (obj (δS A) n)).hom y))) s1).trans ?_
  have s2 := rhoM_assoc (q := qS A) (δ := δS A) (LinearMap.rTensor (Wd K n) (Rc (cab A l) (cab A m)).toLinearMap t)
  refine (congrArg (fun y => rhoM (qS A) (α_ (obj (δS A) m) (obj (δS A) n) (obj (δS A) l)).inv
    (rhoM (qS A) (obj (δS A) m ◁ (β_ (obj (δS A) n) (obj (δS A) l)).inv) y)) s2).trans ?_
  have s3 := rhoM_wl_app (q := qS A) (δ := δS A) (f := (β_ (obj (δS A) n) (obj (δS A) l)).inv)
    (g := (Rc (cab A n) (cab A l)).symm.toLinearMap) (rhoM_br_inv A hs n l) m
    (TensorProduct.assoc K _ _ _ (LinearMap.rTensor (Wd K n) (Rc (cab A l) (cab A m)).toLinearMap t))
  refine (congrArg (rhoM (qS A) (α_ (obj (δS A) m) (obj (δS A) n) (obj (δS A) l)).inv) s3).trans ?_
  exact rhoM_assoc_inv hq hd _

theorem rhoM_borBraid (hs : UnitGeneric (A : K)) (l m n : ℕ) (t : (Wd K l ⊗[K] Wd K m) ⊗[K] Wd K n) :
    rhoM (qS A) (borBraid A rfl l m n : obj (δS A) (l + m + n) ⟶ _) (app3 l m n t) =
      app3 l m n (borBr (cab A l) (cab A m) (cab A n) t) := by
  have e : rhoM (qS A) (borBraid A rfl l m n : obj (δS A) (l + m + n) ⟶ _) (app3 l m n t) =
      rhoM (qS A) (borStep A rfl (obj (δS A) n) (obj (δS A) l) (obj (δS A) m)) (rhoM (qS A) (borStep A rfl (obj (δS A) m) (obj (δS A) n) (obj (δS A) l))
        (rhoM (qS A) (borStep A rfl (obj (δS A) l) (obj (δS A) m) (obj (δS A) n)) (app3 l m n t))) := by
    rw [borBraid]
    refine (LinearMap.congr_fun (rhoM_comp (qS_isUnit A) (δS_eq A) _ _) _).trans ?_
    exact LinearMap.congr_fun (rhoM_comp (qS_isUnit A) (δS_eq A) _ _) _
  rw [e, rhoM_borStep A hs, rhoM_borStep A hs, rhoM_borStep A hs]; rfl

/-- **The bracket of the Borromean braid on three cables is a quantum trace.** -/
theorem closure_borBraid_eq (hs : UnitGeneric (A : K)) (l m n : ℕ) :
    closure (l + m + n) (borBraid A rfl l m n : obj (δS A) (l + m + n) ⟶ _) =
      (-1) ^ (l + m + n) * borTr (cab A l) (cab A m) (cab A n) := by
  rw [closure_eq_trace, borTr,
    ← LinearMap.trace_conj' (k3 (cab A l) (cab A m) (cab A n) ∘ₗ borBr (cab A l) (cab A m) (cab A n)) (app3 l m n)]
  refine congrArg (fun F => (-1) ^ (l + m + n) * LinearMap.trace K (Wd K (l + m + n)) F) (LinearMap.ext fun u => ?_)
  obtain ⟨t, rfl⟩ := (app3 l m n).surjective u
  rw [LinearEquiv.conj_apply_apply, LinearEquiv.symm_apply_apply, LinearMap.comp_apply, rhoM_borBraid A hs, app3_Kp, LinearMap.comp_apply]

end QOU.Mass.QuantumSl2.Alg
