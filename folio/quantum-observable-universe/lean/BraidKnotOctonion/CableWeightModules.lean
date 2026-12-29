import BraidKnotOctonion.WeightModuleChebyshev
import HeckeTemperleyLieb.TLRectFibreBraided
import HeckeTemperleyLieb.CableEntries

/-!
# Cables of the Kauffman crossing and the braiding of tensor powers

Let `A` be a unit of a commutative ring `K` such that `A^{2n} - 1` is a unit for every `n > 0` (`UnitGeneric`). The fibre functor
`ρ` of the Temperley–Lieb category sends the cable of `n` strands to the space of words of length `n` in two letters. This space
is the `n`-th tensor power of the module `V_1` of `U_q(sl₂)`, `q = A²` (`cab n`). Here:

* `rhoM_br`: `ρ` sends the crossing of a cable of `n` strands with a cable of `m` strands to the R-matrix braiding `Rc` of
  the tensor powers.

**Why.** For one strand on each side both are the same operator on `V_1 ⊗ V_1`. Both sides satisfy the two hexagons,
which reduce the crossing of two cables to crossings of single strands.

-- Ref: [kassel1995] Ch. XII, XIV; [habiro2000] §2
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.Alg

open Quasitriangular CategoryTheory MonoidalCategory
open QOU.HeckeTemperleyLieb.TLRect QOU.HeckeTemperleyLieb.TLRectFibre RTL
open scoped TensorProduct

universe u

section Conj

variable {R : Type u} [CommRing R] {s si : R} {hsi : s * si = 1} {M N P : Type u} [AddCommGroup M] [Module R M]
  [AddCommGroup N] [Module R N] [AddCommGroup P] [Module R P]

/-- A weight module structure carried along a linear equivalence. -/
noncomputable def WtRep.conj (e : M ≃ₗ[R] N) (ρ : WtRep hsi (Module.End R M)) : WtRep hsi (Module.End R N) :=
  ρ.map (LinearEquiv.conjAlgEquiv R e).toAlgHom

theorem isWtHom_conj (e : M ≃ₗ[R] N) (ρ : WtRep hsi (Module.End R M)) : IsWtHom ρ (ρ.conj e) e.toLinearMap :=
  ⟨LinearMap.ext fun x => congrArg (fun y => e (ρ.E y)) (e.symm_apply_apply x).symm,
   LinearMap.ext fun x => congrArg (fun y => e (ρ.F y)) (e.symm_apply_apply x).symm,
   fun a => LinearMap.ext fun x => congrArg (fun y => e (ρ.P a y)) (e.symm_apply_apply x).symm⟩

/-- `ρ` is the sum of trivial modules: `E = F = 0` and the only weight is `0`. -/
structure IsTriv (ρ : WtRep hsi (Module.End R M)) : Prop where
  E : ρ.E = 0
  F : ρ.F = 0
  P : ρ.P 0 = 1

theorem IsTriv.P_ne {ρ : WtRep hsi (Module.End R M)} (h : IsTriv ρ) {a : ℤ} (ha : a ≠ 0) : ρ.P a = 0 := by
  have := ρ.P_mul a 0
  rwa [h.P, mul_one, if_neg ha] at this

theorem isTriv_irrWt_zero : IsTriv (irrepWt (R := R) hsi 0) := by
  refine ⟨LinearMap.ext fun x => (irrep_zero _ _ x).1, LinearMap.ext fun x => (irrep_zero _ _ x).2.1, ext_vb fun j => ?_⟩
  have hj : wt 0 (j : ℕ) = 0 := by have := j.isLt; simp only [wt]; omega
  exact (opOn_vb 0 _ j).trans (if_pos hj)

theorem IsTriv.conj {ρ : WtRep hsi (Module.End R M)} (h : IsTriv ρ) (e : M ≃ₗ[R] N) : IsTriv (ρ.conj e) :=
  ⟨(congrArg (LinearEquiv.conjAlgEquiv R e).toAlgHom h.E).trans (map_zero (LinearEquiv.conjAlgEquiv R e)),
   (congrArg (LinearEquiv.conjAlgEquiv R e).toAlgHom h.F).trans (map_zero (LinearEquiv.conjAlgEquiv R e)),
   (congrArg (LinearEquiv.conjAlgEquiv R e).toAlgHom h.P).trans (map_one (LinearEquiv.conjAlgEquiv R e))⟩

theorem rSum_zero {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B] (E : A) (F : B) : rSum s si E F 0 = 1 := by
  simp [rSum, rcoefOf, qfactOf, Algebra.TensorProduct.one_def]

theorem sum_PP (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N)) :
    ∑ a ∈ ρ.S, ∑ b ∈ σ.S, ρ.P a ⊗ₜ[R] σ.P b = 1 := by
  simp only [← TensorProduct.tmul_sum, ← TensorProduct.sum_tmul, ρ.P_sum, σ.P_sum]; rfl

theorem theta_triv_left {ρ : WtRep hsi (Module.End R M)} (h : IsTriv ρ) (σ : WtRep hsi (Module.End R N)) : theta ρ σ = 1 := by
  rw [theta, ← sum_PP ρ σ]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  by_cases ha : a = 0
  · rw [ha, zero_mul, zpowOf_zero, one_smul]
  · rw [h.P_ne ha, TensorProduct.zero_tmul, smul_zero]

theorem theta_triv_right {ρ : WtRep hsi (Module.End R M)} (h : IsTriv ρ) (σ : WtRep hsi (Module.End R N)) : theta σ ρ = 1 := by
  rw [theta, ← sum_PP σ ρ]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  by_cases hb : b = 0
  · rw [hb, mul_zero, zpowOf_zero, one_smul]
  · rw [h.P_ne hb, TensorProduct.tmul_zero, smul_zero]

theorem Rc_triv_left {ρ : WtRep hsi (Module.End R M)} (h : IsTriv ρ) (σ : WtRep hsi (Module.End R N)) (x : M) (y : N) :
    Rc ρ σ (x ⊗ₜ y) = y ⊗ₜ x := by
  have h1 := LinearMap.congr_fun (Rc_eq ρ σ (k := 0) (by rw [h.E, zero_add, pow_one])) (x ⊗ₜ y)
  refine h1.trans ?_
  rw [rCheckWt, rOp, rmat, rSum_zero, theta_triv_left h, mul_one]; rfl

theorem Rc_triv_right {ρ : WtRep hsi (Module.End R M)} (h : IsTriv ρ) (σ : WtRep hsi (Module.End R N)) (x : M) (y : N) :
    Rc σ ρ (y ⊗ₜ x) = x ⊗ₜ y := by
  have h1 := LinearMap.congr_fun (Rc_eq σ ρ σ.nk_nil.1) (y ⊗ₜ x)
  refine h1.trans ?_
  rw [rCheckWt, rOp, rmat_eq_of_le σ ρ (Nat.zero_le _) (Or.inr (by rw [h.F, zero_add, pow_one])), rmat, rSum_zero,
    theta_triv_right h, mul_one]; rfl

end Conj

section Words

variable (K : Type u) [CommRing K]

/-- The functions on words of length `n` in two letters. -/
abbrev Wd (n : ℕ) : Type u := (Fin n → Fin 2) → K

variable {K}

/-- Juxtaposition of words: `Wd n ⊗ Wd m ≃ Wd (n + m)`. -/
noncomputable def app (n m : ℕ) : Wd K n ⊗[K] Wd K m ≃ₗ[K] Wd K (n + m) :=
  ((Pi.basisFun K _).tensorProduct (Pi.basisFun K _)).equiv (Pi.basisFun K _) (Fin.appendEquiv n m)

theorem app_tmul {n m : ℕ} (u : Wd K n) (v : Wd K m) (w : Fin (n + m) → Fin 2) : app n m (u ⊗ₜ v) w = u (wl w) * v (wr w) := by
  have h : (LinearMap.proj w).comp (app n m).toLinearMap =
      TensorProduct.lift ((LinearMap.mul K K).compl₁₂ (LinearMap.proj (wl w)) (LinearMap.proj (wr w))) := by
    refine ((Pi.basisFun K _).tensorProduct (Pi.basisFun K _)).ext fun ⟨a, b⟩ => ?_
    change app n m (((Pi.basisFun K _).tensorProduct (Pi.basisFun K _)) (a, b)) w = _
    rw [app, Module.Basis.equiv_apply, Module.Basis.tensorProduct_apply]
    simp only [Pi.basisFun_apply, TensorProduct.lift.tmul, LinearMap.compl₁₂_apply, LinearMap.proj_apply, LinearMap.mul_apply',
      Pi.single_apply]
    have : (w = Fin.appendEquiv n m (a, b)) ↔ (wl w = a ∧ wr w = b) := by
      rw [word_ext]; change wl w = wl (Fin.append a b) ∧ wr w = wr (Fin.append a b) ↔ _
      rw [wl_append, wr_append]
    simp only [this]
    split_ifs <;> simp_all
  exact LinearMap.congr_fun h (u ⊗ₜ v)

theorem tensLin_app {n m n' m' : ℕ} (F : Wd K n →ₗ[K] Wd K m) (G : Wd K n' →ₗ[K] Wd K m') (t : Wd K n ⊗[K] Wd K n') :
    tensLin F G (app n n' t) = app m m' (TensorProduct.map F G t) := by
  suffices h : (tensLin F G).comp (app n n').toLinearMap = (app m m').toLinearMap.comp (TensorProduct.map F G) from
    LinearMap.congr_fun h t
  refine TensorProduct.ext' fun u v => funext fun w => ?_
  change tensLin F G (app n n' (u ⊗ₜ v)) w = app m m' (F u ⊗ₜ G v) w
  rw [app_tmul, apply_eq_sum, sum_words, apply_eq_sum F, apply_eq_sum G, Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  rw [coeff_tensLin, app_tmul, wl_append, wr_append]; ring

variable {q δ : K}

theorem rhoM_wr {a b : ℕ} (f : obj δ a ⟶ obj δ b) (c : ℕ) (t : Wd K a ⊗[K] Wd K c) :
    rhoM q (f ▷ obj δ c) (app a c t) = app b c (LinearMap.rTensor _ (rhoM q f) t) := by
  have h : rhoM q (f ▷ obj δ c) = tensLin (rhoM q f) (rhoM q (𝟙 (obj δ c))) := by
    rw [← tensorHom_id]; exact rhoM_tensL q f (𝟙 (obj δ c))
  rw [h, rhoM_id' (q := q) (obj δ c)]
  exact tensLin_app _ _ t

theorem rhoM_wl {a b : ℕ} (f : obj δ a ⟶ obj δ b) (c : ℕ) (t : Wd K c ⊗[K] Wd K a) :
    rhoM q (obj δ c ◁ f) (app c a t) = app c b (LinearMap.lTensor _ (rhoM q f) t) := by
  have h : rhoM q (obj δ c ◁ f) = tensLin (rhoM q (𝟙 (obj δ c))) (rhoM q f) := by
    rw [← id_tensorHom]; exact rhoM_tensL q (𝟙 (obj δ c)) f
  rw [h, rhoM_id' (q := q) (obj δ c)]
  exact tensLin_app _ _ t

/-- Reassociation of three words. -/
theorem rhoM_assoc {a b c : ℕ} (t : (Wd K a ⊗[K] Wd K b) ⊗[K] Wd K c) :
    rhoM q (α_ (obj δ a) (obj δ b) (obj δ c)).hom (app (a + b) c (LinearMap.rTensor _ (app a b).toLinearMap t)) =
      app a (b + c) (LinearMap.lTensor _ (app b c).toLinearMap (TensorProduct.assoc K _ _ _ t)) := by
  suffices h : (rhoM q (α_ (obj δ a) (obj δ b) (obj δ c)).hom) ∘ₗ (app (a + b) c).toLinearMap ∘ₗ LinearMap.rTensor _ (app a b).toLinearMap =
      (app a (b + c)).toLinearMap ∘ₗ LinearMap.lTensor _ (app b c).toLinearMap ∘ₗ (TensorProduct.assoc K _ _ _).toLinearMap from
    LinearMap.congr_fun h t
  have e : rhoM q (α_ (obj δ a) (obj δ b) (obj δ c)).hom = reidx (K := K) (Nat.add_assoc a b c) :=
    rhoM_eqToHom (congrArg (obj δ) (Nat.add_assoc a b c))
  refine TensorProduct.ext_threefold fun x y z => funext fun w => ?_
  rw [e]
  change app (a + b) c (app a b (x ⊗ₜ y) ⊗ₜ z) (w ∘ Fin.cast (Nat.add_assoc a b c)) = app a (b + c) (x ⊗ₜ app b c (y ⊗ₜ z)) w
  rw [app_tmul, app_tmul, app_tmul, app_tmul, wl_wl_cast, wr_wl_cast, wr_cast, mul_assoc]

theorem rhoM_assoc_inv (hq : IsUnit q) (hd : δ = -(q + Ring.inverse q)) {a b c : ℕ} (t : Wd K a ⊗[K] (Wd K b ⊗[K] Wd K c)) :
    rhoM q (α_ (obj δ a) (obj δ b) (obj δ c)).inv (app a (b + c) (LinearMap.lTensor _ (app b c).toLinearMap t)) =
      app (a + b) c (LinearMap.rTensor _ (app a b).toLinearMap ((TensorProduct.assoc K _ _ _).symm t)) := by
  have h := rhoM_assoc (q := q) (δ := δ) ((TensorProduct.assoc K _ _ _).symm t)
  rw [LinearEquiv.apply_symm_apply] at h
  rw [← h, ← LinearMap.comp_apply, ← rhoM_comp hq hd, Iso.hom_inv_id, rhoM_id']; rfl

theorem rhoM_wl_app {a b a' b' : ℕ} {f : obj δ (a + b) ⟶ obj δ (a' + b')} {g : Wd K a ⊗[K] Wd K b →ₗ[K] Wd K a' ⊗[K] Wd K b'}
    (h : ∀ t, rhoM q f (app a b t) = app a' b' (g t)) (c : ℕ) (u : Wd K c ⊗[K] (Wd K a ⊗[K] Wd K b)) :
    rhoM q (obj δ c ◁ f) (app c (a + b) (LinearMap.lTensor _ (app a b).toLinearMap u)) =
      app c (a' + b') (LinearMap.lTensor _ (app a' b').toLinearMap (LinearMap.lTensor _ g u)) := by
  have e : (rhoM q f) ∘ₗ (app a b).toLinearMap = (app a' b').toLinearMap ∘ₗ g := LinearMap.ext h
  rw [rhoM_wl, ← LinearMap.comp_apply, ← LinearMap.lTensor_comp, ← LinearMap.comp_apply, ← LinearMap.lTensor_comp]
  exact congrArg (fun z => app c (a' + b') (LinearMap.lTensor _ z u)) e

theorem rhoM_wr_app {a b a' b' : ℕ} {f : obj δ (a + b) ⟶ obj δ (a' + b')} {g : Wd K a ⊗[K] Wd K b →ₗ[K] Wd K a' ⊗[K] Wd K b'}
    (h : ∀ t, rhoM q f (app a b t) = app a' b' (g t)) (c : ℕ) (u : (Wd K a ⊗[K] Wd K b) ⊗[K] Wd K c) :
    rhoM q (f ▷ obj δ c) (app (a + b) c (LinearMap.rTensor _ (app a b).toLinearMap u)) =
      app (a' + b') c (LinearMap.rTensor _ (app a' b').toLinearMap (LinearMap.rTensor _ g u)) := by
  have e : (rhoM q f) ∘ₗ (app a b).toLinearMap = (app a' b').toLinearMap ∘ₗ g := LinearMap.ext h
  rw [rhoM_wr, ← LinearMap.comp_apply, ← LinearMap.rTensor_comp, ← LinearMap.comp_apply, ← LinearMap.rTensor_comp]
  exact congrArg (fun z => app (a' + b') c (LinearMap.rTensor _ z u)) e

end Words

section Cable

variable {K : Type u} [CommRing K] (A : Kˣ)

/-- The letters as the weight basis of `V_1`: the letter `0` is the lowest weight vector. -/
noncomputable def lett : V K 1 ≃ₗ[K] Wd K 1 :=
  LinearEquiv.funCongrLeft K K ((Equiv.funUnique (Fin 1) (Fin 2)).trans Fin.revPerm)

/-- The space of words of length `1` as the module `V_1`. -/
noncomputable def cab1 : WtRep (A.mul_inv) (Module.End K (Wd K 1)) := (irrepWt A.mul_inv 1).conj lett

/-- The space of words of length `n` as the tensor power of `V_1`. -/
noncomputable def cab : (n : ℕ) → WtRep (A.mul_inv) (Module.End K (Wd K n))
  | 0 => (irrepWt A.mul_inv 0).conj (LinearEquiv.funCongrLeft K K (Equiv.ofUnique (Fin 0 → Fin 2) (Fin 1)))
  | n + 1 => ((cab n).ot (cab1 A)).conj (app n 1)

theorem isTriv_cab_zero : IsTriv (cab A 0) := isTriv_irrWt_zero.conj _

/-- The entries of the Kauffman crossing on words of length two. -/
theorem coeff_kauf (z w : Fin 2 → Fin 2) : coeff (rhoM (δ := δS A) (qS A) (kauf (δS A) A)) z w =
    (A : K) * (if z = w then 1 else 0) + ((A⁻¹ : Kˣ) : K) * (capE (qS A) (w 0) (w 1) * cupX (qS A) (z 0) (z 1)) := by
  rw [kauf, rhoM_add, rhoM_smul, rhoM_smul, rhoM_dg, coeff_add, coeff_smul, coeff_smul, coeff_rhoL]
  erw [rhoM_id]
  rw [coeff_id, QOU.HeckeTemperleyLieb.TLRectFibre.rho_Ugen (qS A) (N := 2) (i := 0) (by norm_num) z w]
  have hoff : offI 2 0 = ∅ := by decide
  rw [hoff]
  simp only [Finset.notMem_empty, IsEmpty.forall_iff, implies_true, if_true, mul_one]
  rw [wordAt_of_lt w (show 0 < 2 by norm_num), wordAt_of_lt w (show 0 + 1 < 2 by norm_num),
    wordAt_of_lt z (show 0 < 2 by norm_num), wordAt_of_lt z (show 0 + 1 < 2 by norm_num)]
  rfl

theorem app_lett (i j : Fin 2) (w : Fin 2 → Fin 2) :
    app 1 1 (lett (vb 1 i) ⊗ₜ[K] lett (vb 1 j)) w = if w = ![i.rev, j.rev] then 1 else 0 := by
  have h : ∀ (k : Fin 2) (u : Fin 1 → Fin 2), lett (K := K) (vb 1 k) u = if u 0 = k.rev then 1 else 0 := fun k u => by
    change (vb 1 k : V K 1) (Fin.rev (u 0)) = _
    rw [vb, Pi.single_apply]
    exact if_congr (by rw [Fin.rev_eq_iff]) rfl rfl
  rw [app_tmul, h, h]
  have e : (w = ![i.rev, j.rev]) ↔ (wl (a := 1) (b := 1) w 0 = i.rev ∧ wr (a := 1) (b := 1) w 0 = j.rev) := by
    constructor
    · rintro rfl; exact ⟨rfl, rfl⟩
    · rintro ⟨h0, h1⟩; funext k; fin_cases k
      · exact h0
      · exact h1
  simp only [e]
  split_ifs <;> simp_all

/-- One crossing on the weight basis. -/
theorem rhoM_one_vb (i j : Fin 2) :
    (A : K) • rhoM (δ := δS A) (qS A) (kauf (δS A) A) (app 1 1 (lett (vb 1 i) ⊗ₜ[K] lett (vb 1 j))) =
      app 1 1 (TensorProduct.map lett.toLinearMap lett.toLinearMap (heckeR A.mul_inv (vb 1 i ⊗ₜ vb 1 j))) := by
  have hA : (A : K) * ((A⁻¹ : Kˣ) : K) = 1 := A.mul_inv
  have e1 : app 1 1 (lett (K := K) (vb 1 i) ⊗ₜ[K] lett (vb 1 j)) = Pi.single ![i.rev, j.rev] 1 := funext fun w => by
    rw [app_lett, Pi.single_apply]
  have L : ∀ w, rhoM (δ := δS A) (qS A) (kauf (δS A) A) (app 1 1 (lett (vb 1 i) ⊗ₜ[K] lett (vb 1 j))) w = _ := fun w =>
    (congrArg (fun y => rhoM (δ := δS A) (qS A) (kauf (δS A) A) y w) e1).trans (coeff_kauf A w ![i.rev, j.rev])
  obtain ⟨h00, h11, h01, h10⟩ := heckeR_basis (R := K) A.mul_inv
  have T : ∀ a b : Fin 2, ∀ w, app 1 1 (TensorProduct.map lett.toLinearMap lett.toLinearMap (vb 1 a ⊗ₜ[K] vb 1 b)) w =
      if w = ![a.rev, b.rev] then 1 else 0 := fun a b w => app_lett a b w
  funext w
  rw [Pi.smul_apply, L]
  have hw : w = ![w 0, w 1] := by funext k; fin_cases k <;> rfl
  rw [hw]
  generalize w 0 = c, w 1 = d
  fin_cases i <;> fin_cases j
  · refine Eq.trans ?_ (congrArg (fun y => app 1 1 (TensorProduct.map lett.toLinearMap lett.toLinearMap y) ![c, d]) h00).symm
    simp only [map_smul, Pi.smul_apply, T]
    fin_cases c <;> fin_cases d <;> simp [capE, cupX]
    ring1
  · refine Eq.trans ?_ (congrArg (fun y => app 1 1 (TensorProduct.map lett.toLinearMap lett.toLinearMap y) ![c, d]) h01).symm
    simp only [T]
    fin_cases c <;> fin_cases d <;> simp [capE, cupX, ringInverse_qS]
    rw [qS]
    linear_combination ((A : K) * ((A⁻¹ : Kˣ) : K) + 1) * hA
    linear_combination (-(A : K)) * hA
  · refine Eq.trans ?_ (congrArg (fun y => app 1 1 (TensorProduct.map lett.toLinearMap lett.toLinearMap y) ![c, d]) h10).symm
    simp only [map_add, map_smul, Pi.add_apply, Pi.smul_apply, T]
    fin_cases c <;> fin_cases d <;> simp [capE, cupX, qS]
    linear_combination (-((A⁻¹ : Kˣ) : K) ^ 2) * hA
  · refine Eq.trans ?_ (congrArg (fun y => app 1 1 (TensorProduct.map lett.toLinearMap lett.toLinearMap y) ![c, d]) h11).symm
    simp only [map_smul, Pi.smul_apply, T]
    fin_cases c <;> fin_cases d <;> simp [capE, cupX]
    ring1

theorem smul_Rc_irr (x : V K 1 ⊗[K] V K 1) :
    (A : K) • Rc (irrepWt A.mul_inv 1) (irrepWt A.mul_inv 1) x = heckeR A.mul_inv x :=
  congrArg ((A : K) • ·) (LinearMap.congr_fun (Rc_eq (irrepWt A.mul_inv 1) (irrepWt A.mul_inv 1) (irrepWt_nil A.mul_inv 1).1) x)

theorem rhoM_one_lett (x : V K 1 ⊗[K] V K 1) :
    rhoM (δ := δS A) (qS A) (kauf (δS A) A) (app 1 1 (TensorProduct.map lett.toLinearMap lett.toLinearMap x)) =
      app 1 1 (TensorProduct.map lett.toLinearMap lett.toLinearMap (Rc (irrepWt A.mul_inv 1) (irrepWt A.mul_inv 1) x)) := by
  have h : (A : K) • (rhoM (δ := δS A) (qS A) (kauf (δS A) A) ∘ₗ (app 1 1).toLinearMap ∘ₗ TensorProduct.map lett.toLinearMap lett.toLinearMap) =
      (app 1 1).toLinearMap ∘ₗ TensorProduct.map lett.toLinearMap lett.toLinearMap ∘ₗ heckeR A.mul_inv :=
    (tbasis 1 1).ext fun p => by rw [tbasis_apply]; exact rhoM_one_vb A p.1 p.2
  have h' := LinearMap.congr_fun h x
  refine (A.isUnit.smul_left_cancel).1 (h'.trans ?_)
  change app 1 1 (TensorProduct.map lett.toLinearMap lett.toLinearMap (heckeR A.mul_inv x)) = _
  rw [← smul_Rc_irr, map_smul, map_smul]

/-- One crossing. -/
theorem rhoM_one (t : Wd K 1 ⊗[K] Wd K 1) :
    letI := kaufS A
    rhoM (qS A) (β_ (obj (δS A) 1) (obj (δS A) 1)).hom (app 1 1 t) = app 1 1 (Rc (cab1 A) (cab1 A) t) := by
  letI := kaufS A
  obtain ⟨x, rfl⟩ : ∃ x, t = TensorProduct.map lett.toLinearMap lett.toLinearMap x :=
    ⟨(TensorProduct.congr lett lett).symm t, ((TensorProduct.congr lett lett).apply_symm_apply t).symm⟩
  have e : (β_ (obj (δS A) 1) (obj (δS A) 1)).hom = kauf (δS A) A := kaufBraided_one_one A rfl
  have h1 := Rc_natural (isWtHom_conj lett (irrepWt A.mul_inv 1)) (isWtHom_conj lett (irrepWt A.mul_inv 1)) x
  rw [e]
  exact (rhoM_one_lett A x).trans (congrArg (app 1 1) h1)

theorem rhoM_zero_left {n : ℕ} (t : Wd K 0 ⊗[K] Wd K n) :
    letI := kaufS A
    rhoM (qS A) (β_ (obj (δS A) 0) (obj (δS A) n)).hom (app 0 n t) = app n 0 (TensorProduct.comm K _ _ t) := by
  letI := kaufS A
  have e : (β_ (obj (δS A) 0) (obj (δS A) n)).hom = (λ_ (obj (δS A) n)).hom ≫ (ρ_ (obj (δS A) n)).inv :=
    braiding_tensorUnit_left _
  have h : rhoM (δ := δS A) (qS A) (λ_ (obj (δS A) n)).hom = reidx (K := K) (Nat.zero_add n) :=
    rhoM_eqToHom (congrArg (obj (δS A)) (Nat.zero_add n))
  rw [e, rhoM_comp (qS_isUnit A) (δS_eq A), rho_inv, rhoM_id', h]
  refine LinearMap.congr_fun (f := reidx (K := K) (Nat.zero_add n) ∘ₗ (app 0 n).toLinearMap)
    (g := (app n 0).toLinearMap ∘ₗ (TensorProduct.comm K _ _).toLinearMap) (TensorProduct.ext' fun x y => funext fun w => ?_) t
  change app 0 n (x ⊗ₜ y) (w ∘ Fin.cast (Nat.zero_add n)) = app n 0 (y ⊗ₜ x) w
  rw [app_tmul, app_tmul, wr_cast_zero, mul_comm]
  exact congrArg₂ (· * ·) rfl (congrArg x (Subsingleton.elim _ _))

theorem rhoM_zero_right {n : ℕ} (t : Wd K n ⊗[K] Wd K 0) :
    letI := kaufS A
    rhoM (qS A) (β_ (obj (δS A) n) (obj (δS A) 0)).hom (app n 0 t) = app 0 n (TensorProduct.comm K _ _ t) := by
  letI := kaufS A
  have e : (β_ (obj (δS A) n) (obj (δS A) 0)).hom = (ρ_ (obj (δS A) n)).hom ≫ (λ_ (obj (δS A) n)).inv :=
    braiding_tensorUnit_right _
  have h : rhoM (δ := δS A) (qS A) (λ_ (obj (δS A) n)).inv = reidx (K := K) (Nat.zero_add n).symm :=
    rhoM_eqToHom (congrArg (obj (δS A)) (Nat.zero_add n)).symm
  have hid : rhoM (δ := δS A) (qS A) (ρ_ (obj (δS A) n)).hom = LinearMap.id := rhoM_id' (obj (δS A) n)
  rw [e, rhoM_comp (qS_isUnit A) (δS_eq A), hid, h]
  refine LinearMap.congr_fun (f := reidx (K := K) (Nat.zero_add n).symm ∘ₗ (app n 0).toLinearMap)
    (g := (app 0 n).toLinearMap ∘ₗ (TensorProduct.comm K _ _).toLinearMap) (TensorProduct.ext' fun x y => funext fun w => ?_) t
  change app n 0 (x ⊗ₜ y) (w ∘ Fin.cast (Nat.zero_add n).symm) = app 0 n (y ⊗ₜ x) w
  rw [app_tmul, app_tmul, mul_comm]
  refine congrArg₂ (· * ·) (congrArg y (Subsingleton.elim _ _)) (congrArg x (funext fun i => ?_))
  exact congrArg w (Fin.ext (by simp))

/-- A cable crossing one strand. -/
theorem rhoM_col (hs : UnitGeneric (A : K)) (n : ℕ) : ∀ t : Wd K n ⊗[K] Wd K 1,
    letI := kaufS A
    rhoM (qS A) (β_ (obj (δS A) n) (obj (δS A) 1)).hom (app n 1 t) = app 1 n (Rc (cab A n) (cab1 A) t) := by
  letI := kaufS A
  induction n with
  | zero =>
    intro t
    refine (rhoM_zero_left A t).trans (congrArg (app 1 0) ?_)
    exact LinearMap.congr_fun (f := (TensorProduct.comm K _ _).toLinearMap) (g := (Rc (cab A 0) (cab1 A)).toLinearMap)
      (TensorProduct.ext' fun x y => (Rc_triv_left (isTriv_cab_zero A) (cab1 A) x y).symm) t
  | succ n ih =>
    intro t
    obtain ⟨x, rfl⟩ : ∃ x, t = LinearMap.rTensor _ (app n 1).toLinearMap x :=
      ⟨(TensorProduct.congr (app n 1) (LinearEquiv.refl K _)).symm t,
        ((TensorProduct.congr (app n 1) (LinearEquiv.refl K _)).apply_symm_apply t).symm⟩
    have hq := qS_isUnit A
    have hd := δS_eq A
    have e : (β_ (obj (δS A) (n + 1)) (obj (δS A) 1)).hom = _ :=
      BraidedCategory.braiding_tensor_left_hom (obj (δS A) n) (obj (δS A) 1) (obj (δS A) 1)
    rw [e, rhoM_comp hq hd, rhoM_comp hq hd, rhoM_comp hq hd, rhoM_comp hq hd]
    simp only [LinearMap.comp_apply]
    have s1 := rhoM_assoc (q := qS A) (δ := δS A) x
    have s2 := rhoM_wl_app (g := (Rc (cab1 A) (cab1 A)).toLinearMap) (rhoM_one A) n (TensorProduct.assoc K _ _ _ x)
    have s3 := rhoM_assoc_inv hq hd (LinearMap.lTensor _ (Rc (cab1 A) (cab1 A)).toLinearMap (TensorProduct.assoc K _ _ _ x))
    have s4 := rhoM_wr_app (g := (Rc (cab A n) (cab1 A)).toLinearMap) ih 1 ((TensorProduct.assoc K _ _ _).symm
      (LinearMap.lTensor _ (Rc (cab1 A) (cab1 A)).toLinearMap (TensorProduct.assoc K _ _ _ x)))
    have s5 := rhoM_assoc (q := qS A) (δ := δS A) (LinearMap.rTensor _ (Rc (cab A n) (cab1 A)).toLinearMap ((TensorProduct.assoc K _ _ _).symm
      (LinearMap.lTensor _ (Rc (cab1 A) (cab1 A)).toLinearMap (TensorProduct.assoc K _ _ _ x))))
    have s6 := Rc_tensor_left (ρ := cab A n) (σ := cab1 A) (τ := cab1 A) hs x
    have s7 := Rc_natural (isWtHom_conj (app n 1) ((cab A n).ot (cab1 A))) (IsWtHom.id (cab1 A)) x
    refine (congrArg _ (congrArg _ (congrArg _ (congrArg _ s1)))).trans ?_
    refine (congrArg _ (congrArg _ (congrArg _ s2))).trans ?_
    refine (congrArg _ (congrArg _ s3)).trans ?_
    refine (congrArg _ s4).trans (s5.trans ?_)
    refine congrArg (app 1 (n + 1)) (Eq.trans ?_ s7)
    exact congrArg (LinearMap.lTensor _ (app n 1).toLinearMap) s6.symm

/-- **`ρ` sends the crossing of two cables to the R-matrix braiding of the tensor powers.** -/
theorem rhoM_br (hs : UnitGeneric (A : K)) (n m : ℕ) : ∀ t : Wd K n ⊗[K] Wd K m,
    letI := kaufS A
    rhoM (qS A) (β_ (obj (δS A) n) (obj (δS A) m)).hom (app n m t) = app m n (Rc (cab A n) (cab A m) t) := by
  letI := kaufS A
  induction m with
  | zero =>
    intro t
    refine (rhoM_zero_right A t).trans (congrArg (app 0 n) ?_)
    exact LinearMap.congr_fun (f := (TensorProduct.comm K _ _).toLinearMap) (g := (Rc (cab A n) (cab A 0)).toLinearMap)
      (TensorProduct.ext' fun x y => (Rc_triv_right (isTriv_cab_zero A) (cab A n) y x).symm) t
  | succ m ih =>
    intro t
    obtain ⟨x, rfl⟩ : ∃ x, t = LinearMap.lTensor _ (app m 1).toLinearMap x :=
      ⟨(TensorProduct.congr (LinearEquiv.refl K _) (app m 1)).symm t,
        ((TensorProduct.congr (LinearEquiv.refl K _) (app m 1)).apply_symm_apply t).symm⟩
    have hq := qS_isUnit A
    have hd := δS_eq A
    have e : (β_ (obj (δS A) n) (obj (δS A) (m + 1))).hom = _ :=
      BraidedCategory.braiding_tensor_right_hom (obj (δS A) n) (obj (δS A) m) (obj (δS A) 1)
    rw [e, rhoM_comp hq hd, rhoM_comp hq hd, rhoM_comp hq hd, rhoM_comp hq hd]
    simp only [LinearMap.comp_apply]
    have s1 := rhoM_assoc_inv hq hd x
    have s2 := rhoM_wr_app (g := (Rc (cab A n) (cab A m)).toLinearMap) ih 1 ((TensorProduct.assoc K _ _ _).symm x)
    have s3 := rhoM_assoc (q := qS A) (δ := δS A) (LinearMap.rTensor _ (Rc (cab A n) (cab A m)).toLinearMap ((TensorProduct.assoc K _ _ _).symm x))
    have s4 := rhoM_wl_app (g := (Rc (cab A n) (cab1 A)).toLinearMap) (rhoM_col A hs n) m (TensorProduct.assoc K _ _ _
      (LinearMap.rTensor _ (Rc (cab A n) (cab A m)).toLinearMap ((TensorProduct.assoc K _ _ _).symm x)))
    have s5 := rhoM_assoc_inv hq hd (LinearMap.lTensor _ (Rc (cab A n) (cab1 A)).toLinearMap (TensorProduct.assoc K _ _ _
      (LinearMap.rTensor _ (Rc (cab A n) (cab A m)).toLinearMap ((TensorProduct.assoc K _ _ _).symm x))))
    have s6 := Rc_tensor_right (ρ := cab A n) (σ := cab A m) (τ := cab1 A) hs x
    have s7 := Rc_natural (IsWtHom.id (cab A n)) (isWtHom_conj (app m 1) ((cab A m).ot (cab1 A))) x
    refine (congrArg _ (congrArg _ (congrArg _ (congrArg _ s1)))).trans ?_
    refine (congrArg _ (congrArg _ (congrArg _ s2))).trans ?_
    refine (congrArg _ (congrArg _ s3)).trans ?_
    refine (congrArg _ s4).trans (s5.trans ?_)
    refine congrArg (app (m + 1) n) (Eq.trans ?_ s7)
    exact congrArg (LinearMap.rTensor _ (app m 1).toLinearMap) s6.symm

end Cable

end QOU.Mass.QuantumSl2.Alg
