import CompactQuantumMetrics.OqSLAntisymmetriser
import Mathlib.LinearAlgebra.BilinearForm.Orthogonal

/-!
# The projection onto the functions made from volume tensors

`inv q j` is the space of the functions on words of length `n j` that crossings make from the `j`-th
power of the volume tensor, over a commutative ring `R`.

* `inv_nondegenerate`: if the crossings form a semisimple algebra, the pairing `∑ u(c) v(c)` has no
  radical on `inv q j`. The proof uses that a semisimple ring is von Neumann regular; no order on `R` is
  needed.
* `VolumeSplits R q N`: the named hypothesis that `inv q j` and its orthogonal complement span all
  functions. `volumeSplits_of_isField` proves it if `R` is a field in which no `q`-integer is zero.
* `projAll h M`: under that hypothesis, the projection onto `inv q j` along its orthogonal complement if
  `M = n j`, and zero if `n` does not divide `M`. It is symmetric (`projAll_symm`), commutes with the
  crossings (`projAll_comm`) and is compatible with a further volume tensor (`projAll_ins`).
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat.WordTower

open Finset

section Ring

variable {n m M : ℕ} {R : Type*} [CommRing R]

/-- The pairing of two functions on words. -/
def dot (u v : W n M → R) : R := ∑ c, u c * v c

theorem dot_comm (u v : W n M → R) : dot u v = dot v u := sum_congr rfl fun _ _ => mul_comm _ _

theorem dot_act (X : Op R n M) (u v : W n M → R) : dot (act X u) v = dot u (act (tr X) v) := by
  simp only [dot, act, smul_eq_mul, sum_mul, mul_sum, ker_tr]
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

theorem dot_single (v : W n M → R) (c : W n M) : dot (Pi.single c 1) v = v c := by
  simp [dot, Pi.single_apply]

/-! ### Arrays on the last letters -/

/-- `1 ⊗ X`, with `k` new letters on the left. -/
def upk : ∀ k, Op R n m →ₐ[R] Op R n (m + k)
  | 0 => AlgHom.id R _
  | k + 1 => (up (M := m + k)).comp (upk k)

theorem act_upk {V : Type*} [AddCommGroup V] [Module R V] (X : Op R n m) : ∀ (k : ℕ) (v : W n (m + k) → V)
    (σ : W n k) (L : W n m), act (upk k X) v (app k σ L) = act X (fun K => v (app k σ K)) L
  | 0, _, _, _ => rfl
  | k + 1, v, σ, _ => (act_up (upk k X) v _ _).trans (act_upk X k (fun c => v (con (σ 0) c)) _ _)

theorem upk_mem (q : Rˣ) {X : Op R n m} (h : X ∈ BB n q m) : ∀ k, upk k X ∈ BB n q (m + k)
  | 0 => h
  | k + 1 => up_mem q (upk_mem q h k)

theorem act_upk_ins (q : Rˣ) (X : Op R n m) (w : W n m → R) :
    act (upk n X) (ins q w) = ins q (act X w) := by
  refine funext (forall_app.2 fun σ J => ?_)
  rw [act_upk, ins_app]
  simp only [ins_app]
  exact congrFun (act_smul_right (vol q σ) X w) J

theorem dot_ins (q : Rˣ) (X : Op R n (m + n)) (u w : W n m → R) :
    dot (ins q u) (act X (ins q w)) = dot u (act (cut q X) w) := by
  simp only [dot, act, sum_app, ins_app, smul_eq_mul, cut, ker_ofKer, sum_mul, mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun J _ => ?_
  rw [sum_comm]
  refine Eq.trans (sum_congr rfl fun τ _ => sum_comm) ?_
  rw [sum_comm]
  refine sum_congr rfl fun K _ => ?_
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

/-! ### Powers of the volume tensor -/

/-- `vol^{⊗ j}`. -/
def volPow (q : Rˣ) : ∀ j, W n (n * j) → R
  | 0 => fun _ => 1
  | j + 1 => ins q (volPow q j)

theorem exists_volPow (q : Rˣ) : ∀ j, ∃ c, volPow (n := n) q j c = 1
  | 0 => ⟨Fin.elim0, rfl⟩
  | j + 1 => by
    obtain ⟨c, hc⟩ := exists_volPow q j
    exact ⟨app n id c, by rw [volPow, ins_app, vol_id, hc, one_smul]⟩

theorem volPow_mul_mem {N : ℕ} {q : Rˣ} (h : QUnits q N) : ∀ j,
    (ofKer fun c d => volPow q j c * volPow q j d : Op R (N + 1) ((N + 1) * j)) ∈
      BB (N + 1) q ((N + 1) * j)
  | 0 => Algebra.mem_top
  | j + 1 => by
    have h1 : (ofKer fun c d => volPow q (j + 1) c * volPow q (j + 1) d :
        Op R (N + 1) ((N + 1) * j + (N + 1))) = volProj q * upk (N + 1)
          (ofKer fun c d => volPow q j c * volPow q j d) := by
      refine ext_act fun v => ?_
      rw [act_mul]
      refine funext (forall_app.2 fun σ J => ?_)
      have e1 : ∀ w : W (N + 1) ((N + 1) * j + (N + 1)) → R,
          act (volProj q) w (app (N + 1) σ J) = ∑ τ, vol q σ * vol q τ * w (app (N + 1) τ J) := fun w => by
        refine (sum_app (N + 1) _).trans (sum_congr rfl fun τ _ => ?_)
        simp
      rw [e1]
      simp only [act_upk]
      refine (sum_app (N + 1) _).trans (sum_congr rfl fun τ _ => ?_)
      simp only [act, ker_ofKer, smul_eq_mul, mul_sum]
      refine sum_congr rfl fun K _ => ?_
      rw [volPow, ins_app, ins_app, smul_eq_mul, smul_eq_mul]
      ring
    exact h1 ▸ mul_mem (volProj_mem h) (upk_mem q (volPow_mul_mem h j) (N + 1))

theorem transpose_mem_BB (q : Rˣ) {X : Op R n M} (h : X ∈ BB n q M) : tr X ∈ BB n q M := by
  cases M with
  | zero => exact Algebra.mem_top
  | succ M => exact transpose_mem_B q h

/-- The functions that crossings make from `vol^{⊗ j}`. -/
def inv (q : Rˣ) (j : ℕ) : Submodule R (W n (n * j) → R) where
  carrier := {v | ∃ X ∈ BB n q (n * j), act X (volPow q j) = v}
  add_mem' := by
    rintro _ _ ⟨X, hX, rfl⟩ ⟨Y, hY, rfl⟩
    exact ⟨X + Y, add_mem hX hY, act_add _ _ _⟩
  zero_mem' := ⟨0, zero_mem _, by funext c; simp [act]⟩
  smul_mem' := by
    rintro r _ ⟨X, hX, rfl⟩
    exact ⟨r • X, Subalgebra.smul_mem _ hX r, act_smul _ _ _⟩

theorem act_mem_inv {q : Rˣ} {j : ℕ} {X : Op R n (n * j)} (hX : X ∈ BB n q (n * j)) {v}
    (hv : v ∈ inv q j) : act X v ∈ inv q j := by
  obtain ⟨Y, hY, rfl⟩ := hv
  exact ⟨X * Y, mul_mem hX hY, act_mul _ _ _⟩

theorem ins_mem_inv {q : Rˣ} {j : ℕ} {v : W n (n * j) → R} (hv : v ∈ inv q j) :
    ins q v ∈ inv (n := n) q (j + 1) := by
  obtain ⟨Y, hY, rfl⟩ := hv
  exact ⟨upk n Y, upk_mem q hY n, act_upk_ins q Y _⟩

/-- A function orthogonal to `inv q j` stays orthogonal after a volume tensor is inserted. -/
theorem ins_orth {N : ℕ} {q : Rˣ} (h : QUnits q N) {j : ℕ} {v : W (N + 1) ((N + 1) * j) → R}
    (hv : ∀ u ∈ inv q j, dot u v = 0) : ∀ u ∈ inv q (j + 1), dot u (ins q v) = 0 := by
  rintro _ ⟨X, hX, rfl⟩
  rw [dot_act, volPow]
  refine (dot_ins q _ _ _).trans ?_
  have h1 := cut_mem h (transpose_mem_B q hX)
  have h2 := hv _ ⟨_, transpose_mem_BB q h1, rfl⟩
  rwa [dot_act, tr_tr] at h2

/-- A semisimple ring is von Neumann regular. -/
theorem exists_mul_mul_eq {A : Type*} [Ring A] [IsSemisimpleRing A] (a : A) : ∃ x, a * x * a = a := by
  obtain ⟨e, he, hI⟩ := IsSemisimpleRing.ideal_eq_span_idempotent (Ideal.span {a})
  obtain ⟨x, hx⟩ := Ideal.mem_span_singleton'.1 (show e ∈ Ideal.span {a} by
    rw [hI]; exact Ideal.mem_span_singleton_self e)
  obtain ⟨y, hy⟩ := Ideal.mem_span_singleton'.1 (show a ∈ Ideal.span {e} by
    rw [← hI]; exact Ideal.mem_span_singleton_self a)
  exact ⟨x, by rw [mul_assoc, hx, ← hy, mul_assoc, he.eq]⟩

/-- **The pairing has no radical on `inv q j`**, if the crossings form a semisimple algebra. -/
theorem inv_nondegenerate {N : ℕ} {q : Rˣ} (h : QUnits q N)
    (hss : ∀ M, IsSemisimpleRing (BB (R := R) (N + 1) q M)) {j : ℕ} {d : W (N + 1) ((N + 1) * j) → R} (hd : d ∈ inv q j)
    (h0 : ∀ u ∈ inv q j, dot u d = 0) : d = 0 := by
  have := hss ((N + 1) * j)
  obtain ⟨X, hX, rfl⟩ := hd
  set w := volPow (n := N + 1) q j
  let a : BB (N + 1) q ((N + 1) * j) := ⟨X * ofKer fun c d => w c * w d, mul_mem hX (volPow_mul_mem h j)⟩
  obtain ⟨⟨x, hx⟩, hxa⟩ := exists_mul_mul_eq a
  have ha : ∀ v, act a.1 v = dot w v • act X w := fun v => by
    rw [act_mul, ← act_smul_right]
    congr 1
    funext c
    simp only [act, dot, ker_ofKer, smul_eq_mul, Pi.smul_apply, sum_mul]
    exact sum_congr rfl fun _ _ => by ring
  obtain ⟨c, hc⟩ := exists_volPow (n := N + 1) q j
  have h1 : act a.1 (Pi.single c 1) = act X w := by
    rw [ha, dot_comm, dot_single, show w c = 1 from hc, one_smul]
  have h2 : dot w (act x (act X w)) = 0 := by
    have h3 := h0 _ ⟨_, transpose_mem_BB q hx, rfl⟩
    rwa [dot_act, tr_tr] at h3
  have h3 := congrArg (fun z => act z.1 (Pi.single c (1 : R))) hxa
  change act (a.1 * x * a.1) _ = act a.1 _ at h3
  rw [act_mul, act_mul, h1, ha, h2, zero_smul] at h3
  exact h3.symm

end Ring

section Splits

variable {n M N : ℕ} {R : Type*} [CommRing R] {q : Rˣ}

variable (R) in
/-- The functions made from volume tensors split off: the `q`-integers up to `N + 1` are units, and the
functions on words are the sum of `inv q j` and its orthogonal complement, for every `j`. -/
structure VolumeSplits (q : Rˣ) (N : ℕ) : Prop where
  units : QUnits q N
  nondegenerate : ∀ (j : ℕ) (d : W (N + 1) ((N + 1) * j) → R), d ∈ inv q j → (∀ u ∈ inv q j, dot u d = 0) → d = 0
  exists_proj : ∀ j : ℕ, ∃ P : Op R (N + 1) ((N + 1) * j),
    (∀ v, act P v ∈ inv q j) ∧ ∀ v, ∀ u ∈ inv q j, dot u (v - act P v) = 0

/-- The projection onto `inv q j`. -/
noncomputable def proj (h : VolumeSplits R q N) (j : ℕ) : Op R (N + 1) ((N + 1) * j) := (h.exists_proj j).choose

variable (h : VolumeSplits R q N) {j : ℕ}

theorem proj_mem (v) : act (proj h j) v ∈ inv q j := (h.exists_proj j).choose_spec.1 v

theorem proj_orth (v) : ∀ u ∈ inv q j, dot u (v - act (proj h j) v) = 0 := (h.exists_proj j).choose_spec.2 v

/-- The projection is determined by the two parts. -/
theorem proj_eq {v u : W (N + 1) ((N + 1) * j) → R} (hu : u ∈ inv q j)
    (h0 : ∀ u' ∈ inv q j, dot u' (v - u) = 0) : act (proj h j) v = u := by
  rw [← sub_eq_zero]
  refine h.nondegenerate j _ (sub_mem (proj_mem h v) hu) fun u' hu' => ?_
  have h1 := proj_orth h v u' hu'
  have h2 := h0 u' hu'
  have h3 : ∀ a b, dot u' (a - b) = dot u' a - dot u' b := fun a b => by
    simp [dot, mul_sub, sum_sub_distrib]
  rw [h3] at h1 h2 ⊢
  linear_combination h2 - h1

theorem act_sub_right (X : Op R n M) (v w : W n M → R) : act X (v - w) = act X v - act X w := by
  funext c; simp [act, mul_sub, sum_sub_distrib]

theorem proj_comm {X : Op R (N + 1) ((N + 1) * j)} (hX : X ∈ BB (N + 1) q ((N + 1) * j)) :
    X * proj h j = proj h j * X := by
  refine ext_act fun v => ?_
  rw [act_mul, act_mul]
  refine (proj_eq h (act_mem_inv hX (proj_mem h v)) fun u hu => ?_).symm
  rw [← act_sub_right]
  have h1 := proj_orth h v _ (act_mem_inv (transpose_mem_BB q hX) hu)
  rwa [dot_act, tr_tr] at h1

theorem proj_symm (c d) : ker (proj h j) c d = ker (proj h j) d c := by
  have h1 : ∀ c d, ker (proj h j) c d = act (proj h j) (Pi.single d 1) c := fun c d => by
    simp [act, Pi.single_apply]
  have h3 : ∀ u a b : W (N + 1) ((N + 1) * j) → R, dot u (a - b) = dot u a - dot u b := fun u a b => by
    simp [dot, mul_sub, sum_sub_distrib]
  have h2 : ∀ u v, dot u (act (proj h j) v) = dot (act (proj h j) u) (act (proj h j) v) := fun u v => by
    have h4 := proj_orth h u _ (proj_mem h v)
    rw [h3, dot_comm _ u, sub_eq_zero] at h4
    rw [h4, dot_comm]
  have h5 := h2 (Pi.single c 1) (Pi.single d 1)
  have h6 := h2 (Pi.single d 1) (Pi.single c 1)
  rw [dot_single, ← h1] at h5 h6
  rw [h5, h6, dot_comm]

theorem proj_ins (v : W (N + 1) ((N + 1) * j) → R) :
    act (proj h (j + 1)) (ins q v) = ins q (act (proj h j) v) := by
  refine proj_eq h (ins_mem_inv (proj_mem h v)) ?_
  have h1 : ins q v - ins q (act (proj h j) v) = ins (n := N + 1) q (v - act (proj h j) v) := by
    funext c; simp [ins, mul_sub]
  rw [h1]
  exact ins_orth h.units (proj_orth h v)

theorem proj_zero : proj h 0 = 1 := by
  refine ext_act fun v => ?_
  rw [act_one]
  refine proj_eq h ⟨v Fin.elim0 • 1, Algebra.mem_top, ?_⟩ fun u _ => by simp [dot]
  funext c
  obtain rfl : c = Fin.elim0 := funext fun i => i.elim0
  rw [act_smul, act_one]
  simp [volPow]

/-! ### The family of all lengths -/

/-- The projection for words of any length. It is zero unless the degree divides the length. -/
noncomputable def projAll (M : ℕ) : Op R (N + 1) M :=
  if e : (N + 1) * (M / (N + 1)) = M then cast (congrArg (Op R (N + 1)) e) (proj h (M / (N + 1))) else 0

theorem projAll_mul (j : ℕ) : projAll h ((N + 1) * j) = proj h j := by
  have key : ∀ k (e : (N + 1) * k = (N + 1) * j), cast (congrArg (Op R (N + 1)) e) (proj h k) = proj h j := by
    intro k e
    obtain rfl : k = j := Nat.eq_of_mul_eq_mul_left (Nat.succ_pos N) e
    rfl
  have e : (N + 1) * ((N + 1) * j / (N + 1)) = (N + 1) * j := by rw [Nat.mul_div_cancel_left _ (Nat.succ_pos N)]
  rw [projAll, dite_eq_left e]
  exact key _ e

theorem projAll_eq_zero (hM : ¬ (N + 1) ∣ M) : projAll h M = 0 :=
  dite_eq_right fun e => hM ⟨_, e.symm⟩

theorem projAll_symm (M) (c d) : ker (projAll h M) c d = ker (projAll h M) d c := by
  by_cases hM : (N + 1) ∣ M
  · obtain ⟨j, rfl⟩ := hM
    rw [projAll_mul]; exact proj_symm h c d
  · rw [projAll_eq_zero h hM]; rfl

theorem projAll_comm {X : Op R (N + 1) M} (hX : X ∈ BB (N + 1) q M) :
    X * projAll h M = projAll h M * X := by
  by_cases hM : (N + 1) ∣ M
  · obtain ⟨j, rfl⟩ := hM
    rw [projAll_mul]; exact proj_comm h hX
  · rw [projAll_eq_zero h hM, mul_zero, zero_mul]

theorem projAll_zero : projAll h 0 = 1 := (projAll_mul h 0).trans (proj_zero h)

theorem projAll_ins (v : W (N + 1) M → R) :
    act (projAll h (M + (N + 1))) (ins q v) = ins q (act (projAll h M) v) := by
  by_cases hM : (N + 1) ∣ M
  · obtain ⟨j, rfl⟩ := hM
    have e : projAll h ((N + 1) * j + (N + 1)) = proj h (j + 1) := projAll_mul h (j + 1)
    rw [projAll_mul, e]; exact proj_ins h v
  · rw [projAll_eq_zero h hM, projAll_eq_zero h fun h1 => hM ((Nat.dvd_add_left (dvd_refl _)).1 h1)]
    funext c
    simp [act, ins]

end Splits

section IsField

variable {n N : ℕ} {K : Type*} [CommRing K] {q : Kˣ}

open QOU.SchurWeyl QOU.SchurWeyl.SemisimpleCriterion

/-- The crossings form a semisimple algebra. -/
theorem isSemisimpleRing_BB (hK : IsField K) (h : ∀ N, QUnits q N) : ∀ M, IsSemisimpleRing (BB n q M)
  | 0 => by
    let _ := hK.toField
    refine RingHom.isSemisimpleRing_of_surjective (algebraMap K (BB n q 0)) fun X => ?_
    exact ⟨_, Subtype.ext (scalar_of_zero X.1).symm⟩
  | M + 1 => by
    have := hK.nontrivial
    have h1 : IsSemisimpleRing (Hecke K (q : K) ((q⁻¹ : Kˣ) : K) M) :=
      (isSemisimpleRing_hecke_iff_of_isField M hK q).2 fun k h2 hk => (h M k h2 hk).ne_zero
    have h2 : IsSemisimpleRing (rho n q (le_refl M)).range :=
      RingHom.isSemisimpleRing_of_surjective (rho n q (le_refl M)).rangeRestrict.toRingHom
        (rho n q (le_refl M)).rangeRestrict_surjective
    rw [range_rho] at h2
    exact h2

/-- Over a field, a subspace with no radical splits off. -/
theorem exists_proj_of_nondegenerate (hK : IsField K) {M : ℕ} (U : Submodule K (W n M → K))
    (h0 : ∀ d ∈ U, (∀ u ∈ U, dot u d = 0) → d = 0) : ∃ P : Op K n M,
      (∀ v, act P v ∈ U) ∧ ∀ v, ∀ u ∈ U, dot u (v - act P v) = 0 := by
  let _ := hK.toField
  let B : LinearMap.BilinForm K (W n M → K) :=
    LinearMap.mk₂ K dot (fun _ _ _ => by simp [dot, add_mul, sum_add_distrib])
      (fun _ _ _ => by simp [dot, mul_sum, mul_assoc]) (fun _ _ _ => by simp [dot, mul_add, sum_add_distrib])
      (fun _ _ _ => by simp [dot, mul_sum, mul_left_comm])
  have hr : B.IsRefl := fun u v huv => (dot_comm v u).trans huv
  have hc := (LinearMap.BilinForm.isCompl_orthogonal_iff_disjoint (W := U) hr).2
    (Submodule.disjoint_def.2 fun d hd h1 => h0 d hd fun u hu => h1 u hu)
  let π : Op K n M := U.subtype ∘ₗ Submodule.projectionOnto _ _ hc
  have hπ : ∀ v, act π v = π v := fun v => funext fun c => (apply_eq π v c).symm
  refine ⟨π, fun v => ?_, fun v u hu => ?_⟩
  · rw [hπ]; exact Subtype.property _
  · rw [hπ]
    have h1 : v - π v ∈ B.orthogonal U := by
      rw [← Submodule.ker_projectionOnto hc, LinearMap.mem_ker, map_sub, sub_eq_zero]
      exact (Submodule.projectionOnto_apply_left hc _).symm
    exact h1 u hu

/-- **Over a field in which no `q`-integer is zero, the functions made from volume tensors split off.** -/
theorem volumeSplits_of_isField (hK : IsField K) (h : ∀ N, QUnits q N) (N : ℕ) : VolumeSplits K q N :=
  have h1 := fun (j : ℕ) (d : W (N + 1) ((N + 1) * j) → K) (hd : d ∈ inv q j) =>
    inv_nondegenerate (h N) (isSemisimpleRing_BB hK h) hd
  ⟨h N, h1, fun j => exists_proj_of_nondegenerate hK _ (h1 j)⟩

end IsField

end QOU.AlgebraicSubstrate.OqMat.WordTower
