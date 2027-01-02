import CompactQuantumMetrics.OqSLVolumeProjection
import CompactQuantumMetrics.OqSLInvariantOperators

/-!
# The integral of `O_q(SL_n)`

A family of kernels, one for each length of words, that commutes with the crossings gives a linear
functional on `O_q(M_n)` with the entries of the kernels as its values on products of generators. If the
quantum determinant acts on the family as the identity, the functional descends to `O_q(SL_n)`
(`functional`, `functional_strandProd`). No basis of `O_q(SL_n)` is used.

`integral h` is the functional of the projections `projAll h`, for `n = N + 1`. It is defined over a
commutative ring over which the functions made from volume tensors split off (`VolumeSplits`); that holds
over a field in which no `q`-integer is zero.

* `integral_one`: its value at `1` is `1`.
* `integral_left`, `integral_right`: it is invariant on both sides. This follows from `coa_inv`: the
  functions made from volume tensors are invariant under the coaction, because the determinant is `1`.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat.WordTower

open Finset MulOpposite

variable {n m M N : ℕ} {R : Type*} [CommRing R] (q : Rˣ)

section Cross

variable {V : Type*} [AddCommGroup V] [Module R V]

/-- The family `Z` commutes with the endomorphism `X`. -/
def Cross (X : Op R n M) (Z : W n M → W n M → V) : Prop :=
  ∀ c d, act X (fun e => Z e d) c = act (tr X) (Z c) d

theorem Cross.add {X Y : Op R n M} {Z : W n M → W n M → V} (hX : Cross X Z) (hY : Cross Y Z) :
    Cross (X + Y) Z := fun c d => by
  rw [act_add, tr_add, act_add, Pi.add_apply, Pi.add_apply, hX, hY]

theorem Cross.algebraMap (r : R) (Z : W n M → W n M → V) : Cross (algebraMap R (Op R n M) r) Z := fun c d => by
  rw [Algebra.algebraMap_eq_smul_one, tr_smul, tr_one, act_smul, act_smul,
    act_one, act_one]; rfl

theorem Cross.mul {X Y : Op R n M} {Z : W n M → W n M → V} (hX : Cross X Z) (hY : Cross Y Z) :
    Cross (X * Y) Z := fun c d => by
  rw [act_mul, tr_mul, act_mul, funext fun e => hY e d]
  simp only [act, smul_sum, smul_comm (ker X c _)]
  rw [sum_comm]
  simp only [← smul_sum]
  exact sum_congr rfl fun e _ => congrArg _ (hX c e)

theorem cross_of_mem {Z : W n (M + 1) → W n (M + 1) → V} (h : ∀ p < M, Cross (g q M p) Z)
    {X : Op R n (M + 1)} (hX : X ∈ B n q M) : Cross X Z := by
  refine Algebra.adjoin_induction (p := fun X _ => Cross X Z) ?_ (fun r => .algebraMap r Z)
    (fun _ _ _ _ => .add) (fun _ _ _ _ => .mul) hX
  rintro _ ⟨p, hp, rfl⟩
  exact h p hp

theorem cross_of_mem_zero {Z : W n 0 → W n 0 → V} (X : Op R n 0) : Cross X Z := by
  rw [scalar_of_zero X]; exact .algebraMap _ _

theorem up_transpose (X : Op R n M) : tr (up X) = up (tr X) := by
  refine ker_ext (forall_con.2 fun i c => forall_con.2 fun j d => ?_)
  simp only [ker_tr, up_con, eq_comm]

theorem cross_up {X : Op R n M} {Z : W n (M + 1) → W n (M + 1) → V} :
    Cross (up X) Z ↔ ∀ i j, Cross X fun c d => Z (con i c) (con j d) := by
  have h : ∀ i j c d, (act (up X) (fun e => Z e (con j d)) (con i c) = act (tr (up X)) (Z (con i c)) (con j d)) ↔
      act X (fun e => Z (con i e) (con j d)) c = act (tr X) (fun e => Z (con i c) (con j e)) d := fun i j c d => by
    rw [up_transpose, act_up, act_up]
  exact ⟨fun H i j c d => (h i j c d).1 (H _ _), fun H => forall_con.2 fun i c => forall_con.2 fun j d =>
    (h i j c d).2 (H i j c d)⟩

theorem tw_transpose : tr (tw q : Op R n (M + 2)) = tw q :=
  ker_ext fun c d => (ker_tr _ _ _).trans (tw_symm q d c)

theorem cross_tw {Z : W n (M + 2) → W n (M + 2) → V} : Cross (tw q) Z ↔ ∀ i k j l c d,
    braidDiag q i k • Z (con i (con k c)) (con j (con l d)) + braidSwap R i k • Z (con k (con i c)) (con j (con l d)) =
    braidDiag q j l • Z (con i (con k c)) (con j (con l d)) + braidSwap R j l • Z (con i (con k c)) (con l (con j d)) := by
  rw [Cross, tw_transpose]
  constructor
  · intro h i k j l c d
    have := h (con i (con k c)) (con j (con l d))
    rw [act_tw, act_tw] at this
    exact neg_injective this
  · intro h
    refine forall_con.2 fun i => forall_con.2 fun k c => forall_con.2 fun j => forall_con.2 fun l d => ?_
    rw [act_tw, act_tw]
    exact congrArg _ (h i k j l c d)

end Cross

/-! ### Products of the entries of a family -/

section Strands

variable {A : Type*} [Ring A] [Algebra R A]

/-- The product of the entries `y (c k) (d k)`. -/
def strands (y : Fin n → Fin n → A) (c d : W n M) : A := (List.ofFn fun k => y (c k) (d k)).prod

theorem strands_con (y : Fin n → Fin n → A) (i j : Fin n) (c d : W n M) :
    strands y (con i c) (con j d) = y i j * strands y c d := by
  rw [strands, List.ofFn_succ, List.prod_cons]; rfl

theorem strands_zero (y : Fin n → Fin n → A) (c d : W n 0) : strands y c d = 1 := rfl

theorem strands_app (y : Fin n → Fin n → A) : ∀ (k : ℕ) (σ τ : W n k) (c d : W n m),
    strands y (app k σ c) (app k τ d) = strands y σ τ * strands y c d
  | 0, _, _, _, _ => by rw [strands_zero, one_mul]; rfl
  | k + 1, σ, τ, c, d => by
    rw [← con_self_tail σ, ← con_self_tail τ, app_con, app_con, strands_con, strands_con, strands_app y k, mul_assoc]

variable {q} {y : Fin n → Fin n → A}

theorem Cross.const_mul {X : Op R n M} {Z : W n M → W n M → A} (h : Cross X Z) (a : A) :
    Cross X fun c d => a * Z c d := fun c d => by
  have := congrArg (a * ·) (h c d)
  simpa only [act, mul_sum, mul_smul_comm] using this

theorem cross_strands (hy : IsFRT (R := R) (q := q) y) : ∀ M p, Cross (g q M p) (strands (M := M + 1) y)
  | 0, p => by
    have : (g q 0 p : Op R n 1) = algebraMap R _ 0 := (map_zero _).symm
    rw [this]; exact .algebraMap _ _
  | M + 1, 0 => (cross_tw q).2 fun i k j l c d => by
    simpa only [strands_con, add_mul, smul_mul_assoc, mul_assoc] using
      congrArg (· * strands y c d) ((isFRT_iff y).1 hy i k j l)
  | M + 1, p + 1 => cross_up.2 fun i j => by
    simp only [strands_con]
    exact (cross_strands hy M p).const_mul _

theorem cross_strands_of_mem (hy : IsFRT (R := R) (q := q) y) : ∀ {M} {X : Op R n M}, X ∈ BB n q M →
    Cross X (strands y)
  | 0, X, _ => cross_of_mem_zero X
  | M + 1, _, hX => cross_of_mem q (fun p _ => cross_strands hy M p) hX

/-- The coaction of a family `y` of generators on functions on words. -/
def coa (y : Fin n → Fin n → A) (v : W n M → R) (c : W n M) : A := ∑ e, v e • strands y c e

theorem coa_act (hy : IsFRT (R := R) (q := q) y) {X : Op R n M} (hX : X ∈ BB n q M) (v : W n M → R) :
    coa y (act X v) = act X (coa y v) := by
  funext c
  have h := fun f => cross_strands_of_mem hy hX c f
  simp only [act, ker_tr] at h
  have h1 : coa y (act X v) c = ∑ f, v f • ∑ e, ker X e f • strands y c e := by
    simp only [coa, act, sum_smul, smul_sum, smul_assoc]
    rw [sum_comm]
    exact sum_congr rfl fun f _ => sum_congr rfl fun e _ => smul_comm _ _ _
  have h2 : act X (coa y v) c = ∑ f, v f • ∑ e, ker X c e • strands y e f := by
    simp only [coa, act, smul_sum]
    rw [sum_comm]
    exact sum_congr rfl fun f _ => sum_congr rfl fun e _ => smul_comm _ _ _
  rw [h1, h2]
  exact sum_congr rfl fun f _ => by rw [h]

theorem coa_vol {y : Fin (N + 1) → Fin (N + 1) → A} (hy : IsFRT (R := R) (q := q) y) (hq : QUnits q N) (hd : minor q y univ univ = 1) (σ) :
    coa y (vol q) σ = vol q σ • (1 : A) := by
  have h1 : ∀ p < N, act (g q (0 + N) p) (coa y (ins (m := 0) q fun _ => (1 : R))) =
      (q : R) • coa y (ins (m := 0) q fun _ => (1 : R)) := fun p hp => by
    rw [← coa_act hy (show g q (0 + N) p ∈ BB (N + 1) q (0 + (N + 1)) from g_mem q (hp.trans_le (Nat.le_add_left _ _))), act_ins _ hp]
    funext c; simp [coa, smul_sum, mul_smul]
  have h2 : ∀ σ : W (N + 1) (N + 1), coa y (ins (m := 0) q fun _ => (1 : R)) (app (m := 0) (N + 1) σ Fin.elim0) =
      coa y (vol q) σ := fun σ => by
    rw [coa, sum_app, coa]
    refine sum_congr rfl fun τ _ => ?_
    rw [Fintype.sum_unique, ins_app, strands_app, strands_zero, mul_one, smul_eq_mul, mul_one]
  have h3 := eq_vol_of_act hq h1 σ Fin.elim0
  rw [h2, h2] at h3
  rw [h3]
  congr 1
  rw [← hd, det_eq_sum_perm, coa]
  symm
  refine sum_of_injOn (fun σ => ⇑σ) (fun a _ b _ h => DFunLike.coe_injective h)
    (fun _ _ => mem_coe.2 (mem_univ _)) ?_ ?_
  · intro f _ hf
    rw [vol, ite_eq_right, zero_smul]
    exact fun h2 => hf ⟨Equiv.ofBijective f (Finite.injective_iff_bijective.1 h2), mem_coe.2 (mem_univ _), rfl⟩
  · intro σ _
    rw [vol, ite_eq_left σ.injective]; rfl

theorem coa_ins {y : Fin (N + 1) → Fin (N + 1) → A} (hy : IsFRT (R := R) (q := q) y) (hq : QUnits q N) (hd : minor q y univ univ = 1)
    {v : W (N + 1) m → R} (hv : ∀ c, coa y v c = v c • (1 : A)) (c) : coa y (ins q v) c = ins q v c • (1 : A) := by
  revert c
  refine forall_app.2 fun σ J => ?_
  have h1 := coa_vol hy hq hd σ
  have h2 := hv J
  rw [coa] at h1 h2
  rw [coa, sum_app]
  simp only [ins_app, strands_app, smul_eq_mul]
  rw [mul_smul, ← h2, smul_sum]
  have h3 : ∀ x : A, vol q σ • x = (vol q σ • (1 : A)) * x := fun x => by rw [smul_mul_assoc, one_mul]
  simp only [fun e => h3 (v e • strands y J e), ← h1, sum_mul]
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by rw [smul_mul_smul_comm]

/-- **The functions made from volume tensors are invariant.** -/
theorem coa_inv {y : Fin (N + 1) → Fin (N + 1) → A} (hy : IsFRT (R := R) (q := q) y) (hq : QUnits q N) (hd : minor q y univ univ = 1)
    {j : ℕ} {v : W (N + 1) ((N + 1) * j) → R} (hv : v ∈ inv q j) (c) : coa y v c = v c • (1 : A) := by
  obtain ⟨X, hX, rfl⟩ := hv
  have h0 : ∀ j c, coa y (volPow (n := N + 1) q j) c = volPow q j c • (1 : A) := fun j => by
    induction j with
    | zero => exact fun c => (Fintype.sum_unique (ι := W (N + 1) 0) _).trans rfl
    | succ j ih => exact coa_ins hy hq hd ih
  rw [coa_act hy hX, funext (h0 j)]
  simp only [act, sum_smul, smul_assoc]

end Strands

/-! ### Functionals from families of kernels -/

section Functional

variable (R n) in
/-- The families of kernels that commute with every crossing. -/
def Fam : Submodule R (∀ M, W n M → W n M → R) where
  carrier := {Q | ∀ M p, Cross (g q M p) (Q (M + 1))}
  add_mem' h h' M p c d := by
    have h1 := h M p c d
    have h2 := h' M p c d
    exact (congrFun (act_add_right _ _ _) _).trans ((congrArg₂ _ h1 h2).trans (congrFun (act_add_right _ _ _) _).symm)
  zero_mem' M p c d := by simp [act]
  smul_mem' r Q h M p c d :=
    (congrFun (act_smul_right r _ fun e => Q (M + 1) e d) _).trans ((congrArg (r • ·) (h M p c d)).trans
      (congrFun (act_smul_right r _ (Q (M + 1) c)) _).symm)

/-- Fix the first letters. -/
def slice (i j : Fin n) : Module.End R (Fam n R q) where
  toFun Q := ⟨fun M c d => Q.1 (M + 1) (con i c) (con j d), fun M p => cross_up.1 (Q.2 (M + 1) (p + 1)) i j⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem isFRT_slice : IsFRT (R := R) (q := q) fun i j : Fin n => op (slice q i j) := by
  refine (isFRT_iff _).2 fun i k j l => ?_
  simp only [← op_mul, ← op_smul, ← op_add]
  congr 1
  refine LinearMap.ext fun Q => Subtype.ext (funext fun M => funext fun c => funext fun d => ?_)
  exact (cross_tw q).1 (Q.2 (M + 1) 0) i k j l c d

variable (R n) in
/-- The algebra acts on families by fixing first letters. -/
noncomputable def famHom : OqMat R q n →ₐ[R] (Module.End R (Fam n R q))ᵐᵒᵖ := lift _ (isFRT_slice q)

theorem famHom_strands : ∀ {k : ℕ} (σ τ : W n k) (Q : Fam n R q) (M) (c d : W n M),
    ((unop (famHom n R q (strands (x R q n) σ τ))) Q).1 M c d = Q.1 (M + k) (app k σ c) (app k τ d)
  | 0, _, _, _, _, _, _ => by rw [strands_zero, map_one]; rfl
  | k + 1, σ, τ, Q, M, c, d => by
    rw [← con_self_tail σ, ← con_self_tail τ, strands_con, map_mul, unop_mul, Module.End.mul_apply,
      famHom_strands, famHom, lift_x]
    rfl

/-- The families on which the determinant acts as the identity. -/
noncomputable def DetFam : Submodule R (Fam n R q) := LinearMap.eqLocus (unop (famHom n R q (qdet R q n))) LinearMap.id

theorem famHom_mem (a : OqMat R q n) {Q} (hQ : Q ∈ DetFam (n := n) q) : unop (famHom n R q a) Q ∈ DetFam q := by
  change unop (famHom n R q (qdet R q n)) (unop (famHom n R q a) Q) = unop (famHom n R q a) Q
  rw [← Module.End.mul_apply, ← unop_mul, ← map_mul, ← qdet_mul_comm, map_mul, unop_mul, Module.End.mul_apply]
  exact congrArg _ hQ

variable (R n) in
/-- The same action on `DetFam`. -/
noncomputable def detHom : OqMat R q n →ₐ[R] (Module.End R (DetFam (R := R) (n := n) q))ᵐᵒᵖ :=
  AlgHom.ofLinearMap
    { toFun := fun a => op ((unop (famHom n R q a)).restrict fun _ => famHom_mem q a)
      map_add' := fun a b => unop_injective (LinearMap.ext fun Q => Subtype.ext (by simp))
      map_smul' := fun r a => unop_injective (LinearMap.ext fun Q => Subtype.ext (by simp)) }
    (unop_injective (LinearMap.ext fun Q => Subtype.ext (by simp)))
    (fun a b => unop_injective (LinearMap.ext fun Q => Subtype.ext (by simp)))

/-- The linear functional on `O_q(SL_n)` of a family of kernels. -/
noncomputable def functional (Q : DetFam (R := R) (n := n) q) : OqSL R q n →ₗ[R] R where
  toFun a := ((unop (slLift (detHom n R q) (unop_injective (LinearMap.ext fun Q => Subtype.ext Q.2)) a)) Q).1.1 0
    Fin.elim0 Fin.elim0
  map_add' a b := by simp
  map_smul' r a := by simp

theorem functional_strandProd (Q : DetFam (R := R) (n := n) q) (c d : W n M) :
    functional q Q (strandProd R q c d) = Q.1.1 M c d := by
  have h1 : strandProd R q c d = toSL R q n (strands (x R q n) c d) := by
    rw [strandProd, strands, map_list_prod, List.map_ofFn]; rfl
  have h2 : functional q Q (strandProd R q c d) =
      ((unop (famHom n R q (strands (x R q n) c d))) Q.1).1 0 Fin.elim0 Fin.elim0 := by
    rw [h1]
    exact congrArg (fun z : (Module.End R (DetFam (R := R) (n := n) q))ᵐᵒᵖ => ((unop z) Q).1.1 0 Fin.elim0 Fin.elim0)
      (slLift_toSL (detHom n R q) _ _)
  rw [h2, famHom_strands]
  have key : ∀ k (c d : W n k) (F : ∀ M, W n M → W n M → R),
      F (0 + k) (app (m := 0) k c Fin.elim0) (app (m := 0) k d Fin.elim0) = F k c d := by
    intro k
    induction k with
    | zero => intro c d F; rw [Subsingleton.elim c Fin.elim0, Subsingleton.elim d Fin.elim0]; rfl
    | succ k ih =>
      intro c d F
      have := ih (Fin.tail c) (Fin.tail d) fun M a b => F (M + 1) (con (c 0) a) (con (d 0) b)
      rw [con_self_tail, con_self_tail] at this
      exact this
  exact key M c d Q.1.1

/-- The determinant acts on a family by inserting a volume tensor. -/
theorem famHom_qdet (Q : Fam n R q) (M) (c d : W n M) :
    ((unop (famHom n R q (qdet R q n))) Q).1 M c d =
      ∑ τ, vol q τ * Q.1 (M + n) (app n id c) (app n τ d) := by
  have h : qdet R q n = ∑ τ : W n n, vol q τ • strands (x R q n) id τ := by
    rw [qdet_eq_sum_perm]
    refine sum_of_injOn (fun σ => ⇑σ) (fun a _ b _ h => DFunLike.coe_injective h)
      (fun _ _ => mem_coe.2 (mem_univ _)) ?_ ?_
    · intro f _ hf
      rw [vol, ite_eq_right, zero_smul]
      exact fun h2 => hf ⟨Equiv.ofBijective f (Finite.injective_iff_bijective.1 h2), mem_coe.2 (mem_univ _), rfl⟩
    · intro σ _
      rw [vol, ite_eq_left σ.injective]; rfl
  let e : (Module.End R (Fam n R q))ᵐᵒᵖ →ₗ[R] R :=
    { toFun := fun z => ((unop z) Q).1 M c d, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
  change e (famHom n R q (qdet R q n)) = _
  rw [h, map_sum, map_sum]
  refine sum_congr rfl fun τ _ => ?_
  rw [map_smul, map_smul, smul_eq_mul]
  exact congrArg _ (famHom_strands q id τ Q M c d)

end Functional

/-! ### The integral -/

theorem span_strandProd : Submodule.span R {a | ∃ M, ∃ c d : W n M, a = strandProd R q c d} = ⊤ := by
  have h1 : ∀ M (c d : W n M), strandProd R q c d = strands (slx R q n) c d := fun _ _ _ => rfl
  let S : Subalgebra R (OqSL R q n) := (Submodule.span R {a | ∃ M, ∃ c d : W n M, a = strandProd R q c d}).toSubalgebra
    (Submodule.subset_span ⟨0, Fin.elim0, Fin.elim0, rfl⟩) fun a b ha hb => by
      have h := Submodule.mul_mem_mul ha hb
      rw [Submodule.span_mul_span] at h
      refine Submodule.span_mono ?_ h
      rintro _ ⟨_, ⟨M, c, d, rfl⟩, _, ⟨M', c', d', rfl⟩, rfl⟩
      exact ⟨_, app M c c', app M d d', (strands_app (slx R q n) M c d c' d').symm⟩
  have hS : S = ⊤ := by
    rw [eq_top_iff, ← adjoin_slx, Algebra.adjoin_le_iff]
    rintro _ ⟨⟨i, j⟩, rfl⟩
    exact Submodule.subset_span ⟨1, fun _ => i, fun _ => j, by simp [strandProd]⟩
  exact (Submodule.eq_top_iff').2 fun a => (hS ▸ Algebra.mem_top : a ∈ S)

section Splits

variable {q : Rˣ} (h : VolumeSplits R q N)

theorem projAll_cross (M p) : Cross (g q M p) (ker (projAll h (M + 1))) := by
  have h0 : ∀ M p, g (n := N + 1) q M p ∈ B (N + 1) q M := by
    intro M
    induction M with
    | zero => exact fun _ => zero_mem _
    | succ M ih =>
      rintro (_ | p)
      · exact g_mem q (Nat.succ_pos M)
      · exact up_mem q (M := M + 1) (ih p)
  intro c d
  have h1 := congrArg (ker · c d) (projAll_comm h (M := M + 1) (h0 M p))
  simp only [ker_mul] at h1
  simp only [act, ker_tr, smul_eq_mul]
  exact h1.trans (sum_congr rfl fun _ _ => mul_comm _ _)

/-- The projections, as a family on which the determinant is the identity. -/
noncomputable def projFam : DetFam (R := R) (n := N + 1) q :=
  ⟨⟨fun M => ker (projAll h M), projAll_cross h⟩, Subtype.ext <| funext fun M => funext fun c => funext fun d => by
    refine (famHom_qdet q _ M c d).trans ?_
    have h1 := congrFun (projAll_ins h (Pi.single d 1)) (app (N + 1) id c)
    rw [ins_app, vol_id, one_smul] at h1
    have h2 : act (projAll h M) (Pi.single d 1) c = ker (projAll h M) c d := by simp [act, Pi.single_apply]
    rw [h2] at h1
    refine Eq.trans ?_ h1
    refine Eq.trans ?_ (sum_app (N + 1) _).symm
    refine sum_congr rfl fun τ _ => ?_
    simp only [ins_app, Pi.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero, sum_ite_eq', mem_univ, ite_true]
    exact mul_comm _ _⟩

/-- **The integral of `O_q(SL_n)`.** -/
noncomputable def integral : OqSL R q (N + 1) →ₗ[R] R := functional q (projFam h)

/-- The integral of a product of matrix coefficients is an entry of the projection onto invariants. -/
theorem integral_strandProd (c d : W (N + 1) M) : integral h (strandProd R q c d) = ker (projAll h M) c d :=
  functional_strandProd q _ c d

theorem integral_one : integral h 1 = 1 := by
  refine (integral_strandProd h (Fin.elim0 : W (N + 1) 0) Fin.elim0).trans ?_
  rw [projAll_zero]; exact (ker_one _ _).trans (ite_eq_left rfl)

theorem coa_projAll {A : Type*} [Ring A] [Algebra R A] {y : Fin (N + 1) → Fin (N + 1) → A}
    (hy : IsFRT (R := R) (q := q) y) (hd : minor q y univ univ = 1) (c d : W (N + 1) M) :
    ∑ e, ker (projAll h M) e d • strands y c e = ker (projAll h M) c d • (1 : A) := by
  by_cases hM : (N + 1) ∣ M
  · obtain ⟨j, rfl⟩ := hM
    have h1 := coa_inv hy h.units hd (proj_mem h (Pi.single d 1)) c
    have h2 : ∀ c, act (proj h j) (Pi.single d 1) c = ker (projAll h _) c d := fun c => by
      simp [act, Pi.single_apply, projAll_mul]
    rw [coa] at h1
    simpa only [h2] using h1
  · simp [projAll_eq_zero h hM]

open TensorProduct

/-- **Left invariance.** -/
theorem integral_left (a : OqSL R q (N + 1)) :
    TensorProduct.rid R _ ((integral h).lTensor _ (Coalgebra.comul a)) = integral h a • 1 := by
  have h0 : a ∈ Submodule.span R {a | ∃ M, ∃ c d : W (N + 1) M, a = strandProd R q c d} := by
    rw [span_strandProd]; trivial
  induction h0 using Submodule.span_induction with
  | mem _ hx =>
    obtain ⟨M, c, d, rfl⟩ := hx
    rw [comul_strandProd, integral_strandProd, ← coa_projAll h isFRT_slx det_slx c d]
    simp only [map_sum, LinearMap.lTensor_tmul, TensorProduct.rid_tmul, integral_strandProd]
    rfl
  | zero => simp
  | add _ _ _ _ h1 h2 => simp only [map_add, h1, h2, add_smul]
  | smul r _ _ h1 => simp only [map_smul, h1, smul_assoc]

/-- **Right invariance.** -/
theorem integral_right (a : OqSL R q (N + 1)) :
    TensorProduct.lid R _ ((integral h).rTensor _ (Coalgebra.comul a)) = integral h a • 1 := by
  have h0 : a ∈ Submodule.span R {a | ∃ M, ∃ c d : W (N + 1) M, a = strandProd R q c d} := by
    rw [span_strandProd]; trivial
  induction h0 using Submodule.span_induction with
  | mem _ hx =>
    obtain ⟨M, c, d, rfl⟩ := hx
    rw [comul_strandProd, integral_strandProd, projAll_symm,
      ← coa_projAll h isFRT_slx.transpose ((minor_transpose isFRT_slx _ _).trans det_slx) d c]
    simp only [map_sum, LinearMap.rTensor_tmul, TensorProduct.lid_tmul, integral_strandProd]
    exact sum_congr rfl fun e _ => by rw [projAll_symm]; rfl
  | zero => simp
  | add _ _ _ _ h1 h2 => simp only [map_add, h1, h2, add_smul]
  | smul r _ _ h1 => simp only [map_smul, h1, smul_assoc]

end Splits

end QOU.AlgebraicSubstrate.OqMat.WordTower
