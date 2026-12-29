import BraidKnotOctonion.TorusKnotColouredJones.DoubleBraiding

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The full twist on the tensor powers of `V_d`

Let `V_d` be the module of `U_q(sl₂)` of dimension `d + 1`, and let the last strand of `V_d^{⊗(n+2)}` go once round the others:
this is the double braiding of `V_d^{⊗(n+1)}` and `V_d`. The full twist `D_n` on `n + 1` strands is the product of these.

* `Dec`: a module is *decomposed* when the identity is a finite sum of maps `M → V_a → M` of modules. Every `V_a ⊗ V_b` and every
  tensor power of `V_d` is decomposed (`dec_ot`, `dec_pw`).
* **`full_hom`**: on the image of any map of modules `V_a → V_d^{⊗(n+1)}` the full twist is the scalar
  `s^{C(a) - (n+1) C(d)}`, `C(a) = a (a + 2)`.
* `round_succ`: the last strand of `n + 3` goes round the others by crossing its neighbour, going round the first `n + 1`, and
  crossing back.

*Proof of `full_hom`.* Induction on `n`. The module `V_d^{⊗(n+1)}` is decomposed, so the statement for `n + 1` reduces to the double
braiding of a single `V_a` with `V_d`, by naturality. A map `V_c → V_a ⊗ V_d` is determined by the image of the highest weight vector,
where the double braiding is a scalar (`dbl_hw`). The terms `C(a)` cancel. ∎

The base ring is any commutative ring in which the `q^n - 1`, `n > 0`, are units.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VII, XIV; [rosso-jones1993].
-/

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 200000

namespace QOU.Mass.QuantumSl2.Alg

open Quasitriangular Finset
open scoped TensorProduct

universe u

variable {R : Type u} [CommRing R] {s si : R} {hsi : s * si = 1}
  {M N P M' : Type u} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] [AddCommGroup P] [Module R P]
  [AddCommGroup M'] [Module R M']

local notation "z" => zpowOf s si hsi

/-! ### Decomposed modules -/

/-- The identity is a finite sum of maps through the modules `V_a`. -/
def Dec (ρ : WtRep hsi (Module.End R M)) : Prop :=
  ∃ (K : Type) (_ : Fintype K) (a : K → ℕ) (i : ∀ k, V R (a k) →ₗ[R] M) (p : ∀ k, M →ₗ[R] V R (a k)),
    (∀ k, IsWtHom (irrepWt hsi (a k)) ρ (i k)) ∧ (∀ k, IsWtHom ρ (irrepWt hsi (a k)) (p k)) ∧
      ∑ k, i k ∘ₗ p k = LinearMap.id

theorem dec_irr (a : ℕ) : Dec (irrepWt (R := R) hsi a) :=
  ⟨Unit, inferInstance, fun _ => a, fun _ => LinearMap.id, fun _ => LinearMap.id, fun _ => IsWtHom.id _, fun _ => IsWtHom.id _,
    by simp⟩

/-- A module that is a sum of retracts of decomposed modules is decomposed. -/
theorem Dec.glue {ρ : WtRep hsi (Module.End R M)} {K : Type} [Fintype K] {Q : K → Type u} [∀ k, AddCommGroup (Q k)]
    [∀ k, Module R (Q k)] {σ : ∀ k, WtRep hsi (Module.End R (Q k))} (hσ : ∀ k, Dec (σ k)) (i : ∀ k, Q k →ₗ[R] M)
    (p : ∀ k, M →ₗ[R] Q k) (hi : ∀ k, IsWtHom (σ k) ρ (i k)) (hp : ∀ k, IsWtHom ρ (σ k) (p k))
    (h : ∑ k, i k ∘ₗ p k = LinearMap.id) : Dec ρ := by
  choose L _ a j r hj hr hjr using hσ
  refine ⟨Σ k, L k, inferInstance, fun x => a x.1 x.2, fun x => i x.1 ∘ₗ j x.1 x.2, fun x => r x.1 x.2 ∘ₗ p x.1,
    fun x => (hi _).comp (hj _ _), fun x => (hr _ _).comp (hp _), ?_⟩
  rw [Fintype.sum_sigma, ← h]
  refine sum_congr rfl fun k _ => LinearMap.ext fun m => ?_
  have h1 := congrArg (i k) (LinearMap.congr_fun (hjr k) (p k m))
  simp only [LinearMap.sum_apply, LinearMap.comp_apply, LinearMap.id_apply, map_sum] at h1 ⊢
  exact h1

/-- A retract of a decomposed module is decomposed. -/
theorem Dec.retract {ρ : WtRep hsi (Module.End R M)} {σ : WtRep hsi (Module.End R N)} (hσ : Dec σ) {i : N →ₗ[R] M}
    {p : M →ₗ[R] N} (hi : IsWtHom σ ρ i) (hp : IsWtHom ρ σ p) (h : i ∘ₗ p = LinearMap.id) : Dec ρ :=
  Dec.glue (K := Unit) (fun _ => hσ) (fun _ => i) (fun _ => p) (fun _ => hi) (fun _ => hp) (by simpa using h)

theorem Dec.of_equiv {ρ : WtRep hsi (Module.End R M)} {σ : WtRep hsi (Module.End R N)} (hσ : Dec σ) (e : M ≃ₗ[R] N)
    (he : IsWtHom ρ σ e.toLinearMap) : Dec ρ :=
  hσ.retract he.symm he (LinearMap.ext fun x => e.symm_apply_apply x)

/-- Tensoring on the right. -/
theorem Dec.ot (hs : UnitGeneric s) {ρ : WtRep hsi (Module.End R M)} {σ : WtRep hsi (Module.End R N)} (hρ : Dec ρ)
    (h : ∀ a, Dec ((irrepWt hsi a).ot σ)) : Dec (ρ.ot σ) := by
  obtain ⟨K, _, a, i, p, hi, hp, hip⟩ := hρ
  refine Dec.glue (fun k => h (a k)) (fun k => TensorProduct.map (i k) LinearMap.id) (fun k => TensorProduct.map (p k) LinearMap.id)
    (fun k => (hi k).tmap hs (IsWtHom.id _)) (fun k => (hp k).tmap hs (IsWtHom.id _)) ?_
  refine TensorProduct.ext' fun x y => ?_
  have h1 := LinearMap.congr_fun hip x
  simp only [LinearMap.sum_apply, LinearMap.comp_apply, LinearMap.id_apply, TensorProduct.map_tmul] at h1 ⊢
  rw [← TensorProduct.sum_tmul, h1]

/-- The projections of a direct sum of modules are maps of modules. -/
theorem IsSum.proj {A B C : WtMod hsi} (h : WtMod.IsSum A B C) :
    ∃ (i : A.M →ₗ[R] C.M) (p : C.M →ₗ[R] A.M) (j : B.M →ₗ[R] C.M) (r : C.M →ₗ[R] B.M), IsWtHom A.rep C.rep i ∧ IsWtHom C.rep A.rep p ∧
      IsWtHom B.rep C.rep j ∧ IsWtHom C.rep B.rep r ∧ p ∘ₗ i = LinearMap.id ∧ r ∘ₗ j = LinearMap.id ∧ i ∘ₗ p + j ∘ₗ r = LinearMap.id := by
  obtain ⟨i, p, j, r, hi, hj, h1, h2, h3⟩ := h
  have e1 : ∀ x, p (i x) = x := LinearMap.congr_fun h1
  have e2 : ∀ x, r (j x) = x := LinearMap.congr_fun h2
  have e3 : ∀ x, i (p x) + j (r x) = x := LinearMap.congr_fun h3
  have pj : ∀ y, p (j y) = 0 := fun y => by
    have := congrArg p (e3 (j y))
    rw [map_add, e1, e2] at this; exact left_eq_add.1 this.symm
  have ri : ∀ y, r (i y) = 0 := fun y => by
    have := congrArg r (e3 (i y))
    rw [map_add, e1, e2] at this; exact right_eq_add.1 this.symm
  have key : ∀ {X : Module.End R C.M} {X' : Module.End R A.M} {X'' : Module.End R B.M}, i ∘ₗ X' = X ∘ₗ i → j ∘ₗ X'' = X ∘ₗ j →
      p ∘ₗ X = X' ∘ₗ p ∧ r ∘ₗ X = X'' ∘ₗ r := fun {X X' X''} a b => by
    have a' : ∀ x, X (i x) = i (X' x) := fun x => (LinearMap.congr_fun a x).symm
    have b' : ∀ x, X (j x) = j (X'' x) := fun x => (LinearMap.congr_fun b x).symm
    constructor <;> refine LinearMap.ext fun x => ?_ <;> rw [LinearMap.comp_apply, LinearMap.comp_apply] <;>
      nth_rewrite 1 [← e3 x] <;> rw [map_add, a', b', map_add]
    · rw [e1, pj, add_zero]
    · rw [e2, ri, zero_add]
  exact ⟨i, p, j, r, hi, ⟨(key hi.E hj.E).1, (key hi.F hj.F).1, fun a => (key (hi.P a) (hj.P a)).1⟩, hj,
    ⟨(key hi.E hj.E).2, (key hi.F hj.F).2, fun a => (key (hi.P a) (hj.P a)).2⟩, h1, h2, h3⟩

/-- `V_a ⊗ V_1` is decomposed. -/
theorem dec_ot_one (hs : UnitGeneric s) : ∀ a, Dec ((irrepWt (R := R) hsi a).ot (irrepWt hsi 1))
  | 0 => (dec_irr 1).of_equiv zeroTen (isWtHom_zeroTen hs)
  | a + 1 => by
    obtain ⟨i, p, j, r, hi, hp, hj, hr, -, -, h⟩ := IsSum.proj (WtMod.isSum_irr (hsi := hsi) hs a)
    let e : Bool → ℕ := fun b => cond b (a + 2) a
    exact ⟨Bool, inferInstance, e, fun b => match b with | true => i | false => j, fun b => match b with | true => p | false => r,
      fun b => match b with | true => hi | false => hj, fun b => match b with | true => hp | false => hr,
      by rw [Fintype.sum_bool]; exact h⟩

/-- Reassociating three modules is a map of modules. -/
theorem isWtHom_assoc (hs : UnitGeneric s) (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N))
    (τ : WtRep hsi (Module.End R P)) : IsWtHom ((ρ.ot σ).ot τ) (ρ.ot (σ.ot τ)) (TensorProduct.assoc R M N P).toLinearMap := by
  refine isWtHom_of_Kp hs (TensorProduct.ext_threefold fun x y w => ?_) (TensorProduct.ext_threefold fun x y w => ?_)
    (TensorProduct.ext_threefold fun x y w => rfl)
  · change TensorProduct.assoc R M N P ((ρ.E x ⊗ₜ[R] σ.Kp y + x ⊗ₜ[R] σ.E y) ⊗ₜ[R] τ.Kp w + (x ⊗ₜ[R] y) ⊗ₜ[R] τ.E w) =
      ρ.E x ⊗ₜ[R] (σ.Kp y ⊗ₜ[R] τ.Kp w) + x ⊗ₜ[R] (σ.E y ⊗ₜ[R] τ.Kp w + y ⊗ₜ[R] τ.E w)
    rw [TensorProduct.add_tmul, map_add, map_add, TensorProduct.tmul_add, add_assoc]; rfl
  · change TensorProduct.assoc R M N P ((ρ.F x ⊗ₜ[R] y + ρ.Km x ⊗ₜ[R] σ.F y) ⊗ₜ[R] w + (ρ.Km x ⊗ₜ[R] σ.Km y) ⊗ₜ[R] τ.F w) =
      ρ.F x ⊗ₜ[R] (y ⊗ₜ[R] w) + ρ.Km x ⊗ₜ[R] (σ.F y ⊗ₜ[R] w + σ.Km y ⊗ₜ[R] τ.F w)
    rw [TensorProduct.add_tmul, map_add, map_add, TensorProduct.tmul_add, add_assoc]; rfl

/-- `V_a ⊗ V_0 ≃ V_a`. -/
noncomputable def tenZero (a : ℕ) : V R a ⊗[R] V R 0 ≃ₗ[R] V R a :=
  (TensorProduct.congr (LinearEquiv.refl R _) (LinearEquiv.funUnique (Fin 1) R R)).trans (TensorProduct.rid R _)

theorem tenZero_tmul (a : ℕ) (x : V R a) (y : V R 0) : tenZero a (x ⊗ₜ[R] y) = y 0 • x := rfl

theorem isWtHom_tenZero (hs : UnitGeneric s) (a : ℕ) :
    IsWtHom ((irrepWt hsi a).ot (irrepWt hsi 0)) (irrepWt hsi a) (tenZero (R := R) a).toLinearMap := by
  refine isWtHom_of_Kp hs (TensorProduct.ext' fun x y => ?_) (TensorProduct.ext' fun x y => ?_) (TensorProduct.ext' fun x y => ?_)
  · change tenZero a (irrepE (s ^ 2) (si ^ 2) a x ⊗ₜ[R] irrepKp (s ^ 2) (si ^ 2) 0 y + x ⊗ₜ[R] irrepE (s ^ 2) (si ^ 2) 0 y) =
      irrepE (s ^ 2) (si ^ 2) a (tenZero a (x ⊗ₜ[R] y))
    rw [(irrep_zero _ _ y).1, (irrep_zero _ _ y).2.2.1, TensorProduct.tmul_zero, add_zero, tenZero_tmul, tenZero_tmul, map_smul]
  · change tenZero a (irrepF (s ^ 2) (si ^ 2) a x ⊗ₜ[R] y + irrepKm (s ^ 2) (si ^ 2) a x ⊗ₜ[R] irrepF (s ^ 2) (si ^ 2) 0 y) =
      irrepF (s ^ 2) (si ^ 2) a (tenZero a (x ⊗ₜ[R] y))
    rw [(irrep_zero _ _ y).2.1, TensorProduct.tmul_zero, add_zero, tenZero_tmul, tenZero_tmul, map_smul]
  · change tenZero a (irrepKp (s ^ 2) (si ^ 2) a x ⊗ₜ[R] irrepKp (s ^ 2) (si ^ 2) 0 y) =
      irrepKp (s ^ 2) (si ^ 2) a (tenZero a (x ⊗ₜ[R] y))
    rw [(irrep_zero _ _ y).2.2.1, tenZero_tmul, tenZero_tmul, map_smul]

/-- **`V_a ⊗ V_b` is decomposed.** -/
theorem dec_ot (hs : UnitGeneric s) (a b : ℕ) : Dec ((irrepWt (R := R) hsi a).ot (irrepWt hsi b)) := by
  induction b using Nat.twoStepInduction with
  | zero => exact (dec_irr a).of_equiv (tenZero a) (isWtHom_tenZero hs a)
  | one => exact dec_ot_one hs a
  | more b _ ih =>
    obtain ⟨i, p, j, r, hi, hp, -, -, h, -, -⟩ := IsSum.proj (WtMod.isSum_irr (hsi := hsi) hs b)
    have h1 : Dec ((irrepWt (R := R) hsi a).ot ((irrepWt hsi (b + 1)).ot (irrepWt hsi 1))) :=
      (ih.ot hs (dec_ot_one hs)).of_equiv (TensorProduct.assoc R _ _ _).symm (isWtHom_assoc hs _ _ _).symm
    refine h1.retract (i := TensorProduct.map LinearMap.id p) (p := TensorProduct.map LinearMap.id i)
      ((IsWtHom.id _).tmap hs hp) ((IsWtHom.id _).tmap hs hi) (TensorProduct.ext' fun x y => ?_)
    exact congrArg (x ⊗ₜ[R] ·) (LinearMap.congr_fun h y)

/-! ### The double braiding on the image of a simple module -/

/-- The double braiding. -/
noncomputable def dbl (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N)) : Module.End R (M ⊗[R] N) :=
  (Rc σ ρ).toLinearMap ∘ₗ (Rc ρ σ).toLinearMap

theorem dbl_wtHom (hs : UnitGeneric s) (ρ : WtRep hsi (Module.End R M)) (σ : WtRep hsi (Module.End R N)) :
    IsWtHom (ρ.ot σ) (ρ.ot σ) (dbl ρ σ) := (Rc_E hs σ ρ).comp (Rc_E hs ρ σ)

theorem dbl_natural {ρ : WtRep hsi (Module.End R M)} {ρ' : WtRep hsi (Module.End R M')} (σ : WtRep hsi (Module.End R N))
    {f : M →ₗ[R] M'} (hf : IsWtHom ρ ρ' f) :
    dbl ρ' σ ∘ₗ TensorProduct.map f LinearMap.id = TensorProduct.map f LinearMap.id ∘ₗ dbl ρ σ :=
  LinearMap.ext fun x => by
    change Rc σ ρ' (Rc ρ' σ (TensorProduct.map f LinearMap.id x)) = TensorProduct.map f LinearMap.id (Rc σ ρ (Rc ρ σ x))
    rw [← Rc_natural hf (IsWtHom.id σ), ← Rc_natural (IsWtHom.id σ) hf]

/-- A map out of `V_c` is determined by the image of `v_0`. -/
theorem hom_ext_top (hs : UnitGeneric s) {c : ℕ} {ρ : WtRep hsi (Module.End R M)} {f g : V R c →ₗ[R] M}
    (hf : IsWtHom (irrepWt hsi c) ρ f) (hg : IsWtHom (irrepWt hsi c) ρ g) (h : f (vb c 0) = g (vb c 0)) : f = g := by
  have key : ∀ (j : ℕ) (hj : j < c + 1), f (vb c ⟨j, hj⟩) = g (vb c ⟨j, hj⟩) := by
    intro j
    induction j with
    | zero => intro _; exact h
    | succ j ih =>
      intro hj
      have e1 := LinearMap.congr_fun hf.F (vb c ⟨j, by omega⟩)
      have e2 := LinearMap.congr_fun hg.F (vb c ⟨j, by omega⟩)
      have e3 : (irrepWt (R := R) hsi c).F (vb c ⟨j, by omega⟩) = qintOf (s ^ 2) (si ^ 2) (j + 1) • vb c ⟨j + 1, hj⟩ :=
        (irrepF_vb c _).trans (dif_pos (show j < c by omega))
      rw [LinearMap.comp_apply, LinearMap.comp_apply, e3, map_smul] at e1 e2
      rw [ih (by omega), ← e2] at e1
      exact (isUnit_qint hs hsi j.succ_pos).smul_left_cancel.1 e1
  exact (Pi.basisFun R (Fin (c + 1))).ext fun j => by rw [Pi.basisFun_apply]; exact key j j.isLt

theorem irr_top (c : ℕ) : (irrepWt (R := R) hsi c).E (vb c 0) = 0 ∧ (irrepWt (R := R) hsi c).P c (vb c 0) = vb c 0 :=
  ⟨irrepE_vb_zero c 0 rfl, (opOn_vb c _ 0).trans (if_pos (by simp [wt]))⟩

/-- A highest weight vector of `V_d` is a multiple of `v_0`. -/
theorem hw_irr (hs : UnitGeneric s) {d : ℕ} {y : V R d} (hy : (irrepWt hsi d).E y = 0) : y = y 0 • vb d 0 := by
  have h : ∀ i (hi : i < d + 1), i ≠ 0 → y ⟨i, hi⟩ = 0 := fun i hi h0 => by
    obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero h0
    have h1 := LinearMap.congr_fun (cf_E (s ^ 2) (si ^ 2) d i) y
    have h2 : cf d i (irrepE (s ^ 2) (si ^ 2) d y) = 0 := (congrArg (cf d i) hy).trans (map_zero _)
    rw [LinearMap.comp_apply, h2, LinearMap.smul_apply, cf, dif_pos hi] at h1
    exact (isUnit_qint hs hsi (show 0 < d - i by omega)).mul_right_eq_zero.1 h1.symm
  funext ⟨i, hi⟩
  rw [Pi.smul_apply, smul_eq_mul]
  change _ = y 0 * (Pi.single 0 1 : Fin (d + 1) → R) ⟨i, hi⟩
  by_cases h0 : i = 0
  · subst h0; rw [show (⟨0, hi⟩ : Fin (d + 1)) = 0 from rfl, Pi.single_eq_same, mul_one]
  · rw [h i hi h0, Pi.single_eq_of_ne (fun e => h0 (congrArg Fin.val e)), mul_zero]

/-- **Schur's lemma**, for different modules. -/
theorem schur_ne (hs : UnitGeneric s) {a d : ℕ} (had : a ≠ d) {f : V R a →ₗ[R] V R d} (hf : IsWtHom (irrepWt hsi a) (irrepWt hsi d) f) :
    f = 0 := by
  have h1 := LinearMap.congr_fun hf.E (vb a 0)
  have h2 := LinearMap.congr_fun (hf.P a) (vb a 0)
  rw [LinearMap.comp_apply, LinearMap.comp_apply] at h1 h2
  rw [(irr_top a).1, map_zero] at h1
  rw [(irr_top a).2] at h2
  refine hom_ext_top hs hf ⟨by simp, by simp, fun _ => by simp⟩ ?_
  have h3 := hw_irr hs h1.symm
  have h4 : (irrepWt (R := R) hsi d).P a (vb d 0) = 0 :=
    (opOn_vb d _ 0).trans (if_neg fun e => had (by simp only [wt, Fin.val_zero] at e; push_cast at e; omega))
  rw [LinearMap.zero_apply, h2, h3, map_smul, h4, smul_zero]

/-- **Schur's lemma**: a module endomorphism of `V_d` is a scalar. -/
theorem schur_eq (hs : UnitGeneric s) {d : ℕ} {f : V R d →ₗ[R] V R d} (hf : IsWtHom (irrepWt hsi d) (irrepWt hsi d) f) :
    f = f (vb d 0) 0 • LinearMap.id := by
  have h1 := LinearMap.congr_fun hf.E (vb d 0)
  rw [LinearMap.comp_apply, LinearMap.comp_apply, (irr_top d).1, map_zero] at h1
  have hc : ∀ X : Module.End R (V R d), (f (vb d 0) 0 • LinearMap.id) ∘ₗ X = X ∘ₗ (f (vb d 0) 0 • LinearMap.id) := fun X => by
    rw [LinearMap.smul_comp, LinearMap.comp_smul, LinearMap.id_comp, LinearMap.comp_id]
  refine hom_ext_top hs hf ⟨hc _, hc _, fun _ => hc _⟩ ?_
  rw [LinearMap.smul_apply, LinearMap.id_apply]
  exact hw_irr hs h1.symm

/-- **The double braiding on the image of `V_c → V_a ⊗ V_b`.** -/
theorem dbl_hom (hs : UnitGeneric s) {a b c : ℕ} {f : V R c →ₗ[R] V R a ⊗[R] V R b} (hf : IsWtHom (irrepWt hsi c) (otW hsi a b) f) :
    dbl (irrepWt hsi a) (irrepWt hsi b) ∘ₗ f = z (cas c - cas a - cas b) • f := by
  have h1 := LinearMap.congr_fun hf.E (vb c 0)
  have h2 := LinearMap.congr_fun (hf.P c) (vb c 0)
  rw [LinearMap.comp_apply, LinearMap.comp_apply] at h1 h2
  rw [(irr_top c).1, map_zero] at h1
  rw [(irr_top c).2] at h2
  refine hom_ext_top hs ((dbl_wtHom hs _ _).comp hf) ⟨?_, ?_, fun e => ?_⟩ (dbl_hw hs h1.symm h2.symm)
  · rw [LinearMap.smul_comp, hf.E, LinearMap.comp_smul]
  · rw [LinearMap.smul_comp, hf.F, LinearMap.comp_smul]
  · rw [LinearMap.smul_comp, hf.P, LinearMap.comp_smul]

/-! ### Tensor powers and the full twist -/

/-- `V_d^{⊗(n+1)}`. -/
noncomputable def pw (hsi : s * si = 1) (d : ℕ) : ℕ → WtMod hsi
  | 0 => WtMod.irr hsi d
  | n + 1 => ⟨(pw hsi d n).M ⊗[R] V R d, (pw hsi d n).rep.ot (irrepWt hsi d)⟩

theorem dec_pw (hs : UnitGeneric s) (d : ℕ) : ∀ n, Dec (pw (R := R) hsi d n).rep
  | 0 => dec_irr d
  | n + 1 => (dec_pw hs d n).ot hs fun a => dec_ot hs a d

/-- The last strand goes once round the others. -/
noncomputable def round (hsi : s * si = 1) (d n : ℕ) : Module.End R (pw (R := R) hsi d (n + 1)).M := dbl (pw hsi d n).rep (irrepWt hsi d)

/-- An operator on the first strands. -/
noncomputable def upM {d n : ℕ} (f : Module.End R (pw (R := R) hsi d n).M) : Module.End R (pw (R := R) hsi d (n + 1)).M :=
  TensorProduct.map f LinearMap.id

/-- The full twist on `n + 1` strands. -/
noncomputable def full (hsi : s * si = 1) (d : ℕ) : (n : ℕ) → Module.End R (pw (R := R) hsi d n).M
  | 0 => 1
  | n + 1 => upM (full hsi d n) * round hsi d n

theorem comp_sum_smul {K : Type} [Fintype K] {T : Module.End R M} (g : K → N →ₗ[R] M) (c : R) (h : ∀ k, T ∘ₗ g k = c • g k) :
    T ∘ₗ ∑ k, g k = c • ∑ k, g k := by
  refine LinearMap.ext fun x => ?_
  rw [LinearMap.comp_apply, LinearMap.smul_apply, LinearMap.sum_apply, map_sum, smul_sum]
  exact sum_congr rfl fun k _ => LinearMap.congr_fun (h k) x

/-- **The full twist on the image of `V_a → V_d^{⊗(n+1)}`** is the scalar `s^{C(a) - (n+1) C(d)}`. -/
theorem full_hom (hs : UnitGeneric s) (d : ℕ) : ∀ (n a : ℕ) (f : V R a →ₗ[R] (pw (R := R) hsi d n).M),
    IsWtHom (irrepWt hsi a) (pw hsi d n).rep f → full hsi d n ∘ₗ f = z (cas a - (n + 1) * cas d) • f
  | 0, a, f, hf => by
    by_cases had : a = d
    · subst had
      rw [show (cas a - ((0 : ℕ) + 1) * cas a : ℤ) = 0 by push_cast; ring, zpowOf_zero, one_smul]; rfl
    · have h : f = 0 := schur_ne hs had hf
      rw [h, LinearMap.comp_zero, smul_zero]
  | n + 1, c, f, hf => by
    obtain ⟨K, _, a, i, p, hi, hp, h⟩ := dec_pw (R := R) (hsi := hsi) hs d n
    have h0 : ∑ k, TensorProduct.map (i k) (LinearMap.id : V R d →ₗ[R] V R d) ∘ₗ (TensorProduct.map (p k) LinearMap.id ∘ₗ f) = f := by
      refine LinearMap.ext fun x => ?_
      have h2 : ∑ k, TensorProduct.map (i k) (LinearMap.id : V R d →ₗ[R] V R d) ∘ₗ TensorProduct.map (p k) LinearMap.id = LinearMap.id := by
        refine TensorProduct.ext' fun x y => ?_
        have h1 := LinearMap.congr_fun h x
        simp only [LinearMap.sum_apply, LinearMap.comp_apply, LinearMap.id_apply, TensorProduct.map_tmul] at h1 ⊢
        rw [← TensorProduct.sum_tmul, h1]
      have h3 := LinearMap.congr_fun h2 (f x)
      rw [LinearMap.sum_apply] at h3 ⊢
      exact h3
    have key : ∀ k, full hsi d (n + 1) ∘ₗ (TensorProduct.map (i k) (LinearMap.id : V R d →ₗ[R] V R d) ∘ₗ
        (TensorProduct.map (p k) LinearMap.id ∘ₗ f)) =
        z (cas c - ((n + 1 : ℕ) + 1) * cas d) • (TensorProduct.map (i k) (LinearMap.id : V R d →ₗ[R] V R d) ∘ₗ
            (TensorProduct.map (p k) LinearMap.id ∘ₗ f)) := by
      intro k
      have hg : IsWtHom (irrepWt hsi c) (otW hsi (a k) d) (TensorProduct.map (p k) LinearMap.id ∘ₗ f) :=
        ((hp k).tmap hs (IsWtHom.id _)).comp hf
      set g := TensorProduct.map (p k) (LinearMap.id : V R d →ₗ[R] V R d) ∘ₗ f
      have e1 := dbl_natural (irrepWt hsi d) (hi k)
      have e2 := dbl_hom hs hg
      have e3 : TensorProduct.map (full hsi d n) (LinearMap.id : V R d →ₗ[R] V R d) ∘ₗ TensorProduct.map (i k) LinearMap.id =
          z (cas (a k) - (n + 1) * cas d) • TensorProduct.map (i k) LinearMap.id := by
        rw [← TensorProduct.map_comp, full_hom hs d n _ _ (hi k), LinearMap.comp_id, TensorProduct.map_smul_left]
      change TensorProduct.map (full hsi d n) LinearMap.id ∘ₗ ((dbl (pw hsi d n).rep (irrepWt hsi d) ∘ₗ
          TensorProduct.map (i k) LinearMap.id) ∘ₗ g) = _
      rw [e1, LinearMap.comp_assoc, e2, LinearMap.comp_smul, LinearMap.comp_smul, ← LinearMap.comp_assoc, e3, LinearMap.smul_comp,
          smul_smul, ← zpowOf_add]
      congr 2; push_cast; ring
    conv_lhs => rw [← h0]
    conv_rhs => rw [← h0]
    exact comp_sum_smul _ _ key

/-! ### Going round one more strand -/

/-- The crossing of the last two strands. -/
noncomputable def lastX (hsi : s * si = 1) (d n : ℕ) : Module.End R (pw (R := R) hsi d (n + 2)).M :=
  (TensorProduct.assoc R (pw (R := R) hsi d n).M (V R d) (V R d)).symm.toLinearMap ∘ₗ
    LinearMap.lTensor _ (Rc (irrepWt hsi d) (irrepWt hsi d)).toLinearMap ∘ₗ
        (TensorProduct.assoc R (pw (R := R) hsi d n).M (V R d) (V R d)).toLinearMap

/-- **One more strand**: `X_{n+1} = σ X_n σ`. -/
theorem round_succ (hs : UnitGeneric s) (d n : ℕ) : round (R := R) hsi d (n + 1) = lastX hsi d n * upM (round hsi d n) * lastX hsi d n := by
  refine LinearMap.ext fun x => ?_
  change Rc (irrepWt hsi d) ((pw hsi d n).rep.ot (irrepWt hsi d)) (Rc ((pw hsi d n).rep.ot (irrepWt hsi d)) (irrepWt hsi d) x) = _
  rw [Rc_tensor_right hs, Rc_tensor_left hs, LinearEquiv.symm_apply_apply]
  have h1 : ∀ y, LinearMap.rTensor (V R d) (Rc (irrepWt hsi d) (pw hsi d n).rep).toLinearMap
      (LinearMap.rTensor (V R d) (Rc (pw hsi d n).rep (irrepWt hsi d)).toLinearMap y) = upM (round hsi d n) y := fun y =>
    LinearMap.congr_fun (LinearMap.rTensor_comp (V R d) _ _).symm y
  rw [h1]; rfl

end QOU.Mass.QuantumSl2.Alg
