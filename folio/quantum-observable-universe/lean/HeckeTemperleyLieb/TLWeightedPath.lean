import HeckeTemperleyLieb.TLPathModel
import HeckeTemperleyLieb.TLNegligibleKernel

/-!
# The path representation of the Temperley–Lieb algebras with weights on the edges

`TLPathModel` represents `TL_{n+1}(δ)` on the paths of a graph from a vector `ν` of units whose
squares form an eigenvector. Here the data is a weight `w a x` for every oriented edge, with

`w a x * w x a = 1` for adjacent `a`, `x`, and `Σ_{x ∼ a} w a x = δ`.

An eigenvector `μ` of units gives such a weight, `w a x = μ x / μ a` (`weight_of_eigenvector`), so
no square roots are needed and the base is any commutative ring.

* `wOp w i`: the generator `e_i`; it is nonzero only when `h_i = h_{i+2} = a`, and then it is the
  sum over the neighbours `x` of `a` of `w a x` times the value at the path with `h_{i+1} = x`;
* `wRepE`: the representation; `wRepE_incl`: adding a strand adds a step that is not moved;
* `wRepE_eq_zero_of_negl`: if `p_k` acts by zero, then every negligible element acts by zero.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
-/

set_option autoImplicit false

namespace QOU.MathlibExt.TemperleyLiebPath

open Finset QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLNegligible

variable {K : Type*} [CommRing K] {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop}
  [DecidableRel A] {n : ℕ} (hA : ∀ a b, A a b → A b a)

/-- The generator `e_i` with edge weights `w`. -/
noncomputable def wOp (w : V → V → K) (i : Fin n) : Module.End K (Path A n → K) where
  toFun v p := if p.1 (pa i) = p.1 (pc i) then
      ∑ x ∈ univ.filter (A (p.1 (pa i))), w (p.1 (pa i)) x * v (upd p i x)
    else 0
  map_add' v v' := by
    funext p; simp only [Pi.add_apply]; split_ifs
    · rw [← sum_add_distrib]; exact sum_congr rfl fun _ _ => by ring
    · ring
  map_smul' c v := by
    funext p; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs
    · rw [mul_sum]; exact sum_congr rfl fun _ _ => by ring
    · ring

theorem wOp_apply (w : V → V → K) (i : Fin n) (v : Path A n → K) (p : Path A n) :
    wOp w i v p = if p.1 (pa i) = p.1 (pc i) then
      ∑ x ∈ univ.filter (A (p.1 (pa i))), w (p.1 (pa i)) x * v (upd p i x)
    else 0 := rfl

variable {w : V → V → K} {δ : K} (hw : ∀ a x, A a x → w a x * w x a = 1)
  (hδ : ∀ a, ∑ x ∈ univ.filter (A a), w a x = δ)

include hA hδ in
theorem wOp_sq (i : Fin n) :
    wOp w i * wOp w i = algebraMap K (Module.End K (Path A n → K)) δ * wOp w i := by
  apply LinearMap.ext; intro v; funext p
  simp only [Module.End.mul_apply, Module.algebraMap_end_apply, Pi.smul_apply, smul_eq_mul]
  rw [wOp_apply, wOp_apply]
  split_ifs with hac
  · have hin : ∀ x ∈ univ.filter (A (p.1 (pa i))),
        w (p.1 (pa i)) x * wOp w i v (upd p i x) = w (p.1 (pa i)) x *
          ∑ y ∈ univ.filter (A (p.1 (pa i))), w (p.1 (pa i)) y * v (upd p i y) := by
      intro x hx
      have hne := fun t (ht : t ≠ pb i) => upd_apply_ne p i x ht
      rw [wOp_apply, hne _ (pa_ne_pb i), hne _ (pc_ne_pb i), if_pos hac]
      rw [sum_congr rfl fun y hy => by
        rw [upd_upd p i (cnd_of hA p i hac (mem_filter.1 hy).2)]]
    rw [sum_congr rfl hin, ← sum_mul, hδ]
  · ring

include hA hw in
theorem wOp_braid_up {i j : Fin n} (hij : i.val + 1 = j.val) :
    wOp (A := A) w i * wOp w j * wOp w i = wOp w i := by
  have e1 : pa j = pb i := Fin.ext (by simp [pa, pb]; omega)
  have e2 : pb j = pc i := Fin.ext (by simp [pb, pc]; omega)
  have e3 : pc j ≠ pb i := by simp [pc, pb, Fin.ext_iff]; omega
  have e4 : pa i ≠ pb j := by simp [pa, pb, Fin.ext_iff]; omega
  have e5 : pb i ≠ pb j := by simp [pb, Fin.ext_iff]; omega
  apply LinearMap.ext; intro v; funext p
  simp only [Module.End.mul_apply]
  rw [wOp_apply, wOp_apply w i v p]
  split_ifs with hac
  swap; · rfl
  set a := p.1 (pa i) with ha
  set d := p.1 (pc j) with hd'
  have hd : A a d := by
    rw [hac]; exact p.2 _ _ (by simp [pc]; omega)
  rw [sum_eq_single_of_mem d (mem_filter.2 ⟨mem_univ _, hd⟩)]
  · set q := upd p i d with hq
    have hcq : Cnd p i d := cnd_of hA p i hac hd
    have qa : q.1 (pa j) = d := by rw [e1, hq, upd_apply_pb p i hcq]
    have qc : q.1 (pc j) = d := by rw [hq, upd_apply_ne p i d e3]
    have qb : q.1 (pb j) = a := by rw [e2, hq, upd_apply_ne p i d (pc_ne_pb i), ← hac]
    rw [wOp_apply, qa, qc, if_pos rfl]
    rw [sum_eq_single_of_mem a (mem_filter.2 ⟨mem_univ _, hA _ _ hd⟩)]
    · set r := upd q j a with hr
      have hcr : Cnd q j a := by
        unfold Cnd; rw [qa, qc]; exact ⟨hA _ _ hd, hd⟩
      have ra : r.1 (pa i) = a := by
        rw [hr, upd_apply_ne q j a e4, hq, upd_apply_ne p i d (pa_ne_pb i)]
      have rc : r.1 (pc i) = a := by rw [hr, ← e2, upd_apply_pb q j hcr]
      have rb : r.1 (pb i) = d := by
        rw [hr, upd_apply_ne q j a e5, hq, upd_apply_pb p i hcq]
      have hrp : ∀ t, t ≠ pb i → r.1 t = p.1 t := by
        intro t ht
        by_cases htj : t = pb j
        · rw [htj, hr, upd_apply_pb q j hcr, e2, ← hac]
        · rw [hr, upd_apply_ne q j a htj, hq, upd_apply_ne p i d ht]
      rw [wOp_apply, ra, rc, if_pos rfl]
      rw [sum_congr rfl fun z hz => by
        rw [upd_congr hrp (cnd_of hA p i hac (mem_filter.1 hz).2)]]
      calc _ = (w a d * w d a) * ∑ z ∈ univ.filter (A a), w a z * v (upd p i z) := by ring
        _ = _ := by rw [hw a d hd, one_mul]
    · intro y hy hya
      have hcy : Cnd q j y := by
        have := (mem_filter.1 hy).2
        unfold Cnd; rw [qa, qc]; exact ⟨this, hA _ _ this⟩
      rw [wOp_apply, upd_apply_ne q j y e4, ← e2, upd_apply_pb q j hcy, hq,
        upd_apply_ne p i d (pa_ne_pb i), if_neg (Ne.symm hya), mul_zero]
  · intro x hx hxd
    have hcx : Cnd p i x := cnd_of hA p i hac (mem_filter.1 hx).2
    rw [wOp_apply, e1, upd_apply_pb p i hcx, upd_apply_ne p i x e3, if_neg hxd, mul_zero]


include hA hw in
theorem wOp_braid_down {i j : Fin n} (hij : j.val + 1 = i.val) :
    wOp (A := A) w i * wOp w j * wOp w i = wOp w i := by
  have e1 : pc j = pb i := Fin.ext (by simp [pc, pb]; omega)
  have e2 : pb j = pa i := Fin.ext (by simp [pb, pa]; omega)
  have e3 : pa j ≠ pb i := by simp [pa, pb, Fin.ext_iff]; omega
  have e4 : pc i ≠ pb j := by simp [pc, pb, Fin.ext_iff]; omega
  have e5 : pb i ≠ pb j := by simp [pb, Fin.ext_iff]; omega
  apply LinearMap.ext; intro v; funext p
  simp only [Module.End.mul_apply]
  rw [wOp_apply, wOp_apply w i v p]
  split_ifs with hac
  swap; · rfl
  set a := p.1 (pa i) with ha
  set d := p.1 (pa j) with hd'
  have hd : A a d := hA _ _ (p.2 _ _ (by simp [pa]; omega))
  rw [sum_eq_single_of_mem d (mem_filter.2 ⟨mem_univ _, hd⟩)]
  · set q := upd p i d with hq
    have hcq : Cnd p i d := cnd_of hA p i hac hd
    have qa : q.1 (pa j) = d := by rw [hq, upd_apply_ne p i d e3]
    have qc : q.1 (pc j) = d := by rw [e1, hq, upd_apply_pb p i hcq]
    have qb : q.1 (pb j) = a := by rw [e2, hq, upd_apply_ne p i d (pa_ne_pb i)]
    rw [wOp_apply, qa, qc, if_pos rfl]
    rw [sum_eq_single_of_mem a (mem_filter.2 ⟨mem_univ _, hA _ _ hd⟩)]
    · set r := upd q j a with hr
      have hcr : Cnd q j a := by
        unfold Cnd; rw [qa, qc]; exact ⟨hA _ _ hd, hd⟩
      have ra : r.1 (pa i) = a := by rw [hr, ← e2, upd_apply_pb q j hcr]
      have rc : r.1 (pc i) = a := by
        rw [hr, upd_apply_ne q j a e4, hq, upd_apply_ne p i d (pc_ne_pb i), ← hac]
      have rb : r.1 (pb i) = d := by
        rw [hr, upd_apply_ne q j a e5, hq, upd_apply_pb p i hcq]
      have hrp : ∀ t, t ≠ pb i → r.1 t = p.1 t := by
        intro t ht
        by_cases htj : t = pb j
        · rw [htj, hr, upd_apply_pb q j hcr, e2]
        · rw [hr, upd_apply_ne q j a htj, hq, upd_apply_ne p i d ht]
      rw [wOp_apply, ra, rc, if_pos rfl]
      rw [sum_congr rfl fun z hz => by
        rw [upd_congr hrp (cnd_of hA p i hac (mem_filter.1 hz).2)]]
      calc _ = (w a d * w d a) * ∑ z ∈ univ.filter (A a), w a z * v (upd p i z) := by ring
        _ = _ := by rw [hw a d hd, one_mul]
    · intro y hy hya
      have hcy : Cnd q j y := by
        have := (mem_filter.1 hy).2
        unfold Cnd; rw [qa, qc]; exact ⟨this, hA _ _ this⟩
      rw [wOp_apply, ← e2, upd_apply_pb q j hcy, upd_apply_ne q j y e4, hq,
        upd_apply_ne p i d (pc_ne_pb i), ← hac, if_neg hya, mul_zero]
  · intro x hx hxd
    have hcx : Cnd p i x := cnd_of hA p i hac (mem_filter.1 hx).2
    rw [wOp_apply, e1, upd_apply_pb p i hcx, upd_apply_ne p i x e3, if_neg (Ne.symm hxd),
      mul_zero]

include hA in
theorem wOp_comm {i j : Fin n} (hfar : i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val) :
    wOp (A := A) w i * wOp w j = wOp w j * wOp w i := by
  have hpj : pa j ≠ pb i ∧ pc j ≠ pb i ∧ pb j ≠ pb i := by
    simp [pa, pb, pc, Fin.ext_iff]; omega
  have hpi : pa i ≠ pb j ∧ pc i ≠ pb j ∧ pb i ≠ pb j := by
    simp [pa, pb, pc, Fin.ext_iff]; omega
  apply LinearMap.ext; intro v; funext p
  simp only [Module.End.mul_apply]
  rw [wOp_apply w i, wOp_apply w j]
  simp only [wOp_apply w j _ (upd p i _), wOp_apply w i _ (upd p j _),
    upd_apply_ne p i _ hpj.1, upd_apply_ne p i _ hpj.2.1,
    upd_apply_ne p j _ hpi.1, upd_apply_ne p j _ hpi.2.1]
  by_cases hi : p.1 (pa i) = p.1 (pc i) <;> by_cases hj : p.1 (pa j) = p.1 (pc j) <;>
    simp only [hi, hj, if_true, if_false, mul_zero, sum_const_zero]
  simp only [mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun y hy => sum_congr rfl fun x hx => ?_
  have hx' : A (p.1 (pa i)) x := by rw [hi]; exact (mem_filter.1 hx).2
  have hy' : A (p.1 (pa j)) y := by rw [hj]; exact (mem_filter.1 hy).2
  rw [upd_comm hfar p (cnd_of hA p i hi hx') (cnd_of hA p j hj hy')]
  ring


/-! ## 3. Operators that only see paths with the same endpoint -/

theorem wOp_loc (w : V → V → K) (i : Fin n) : IsLoc A (wOp w i) := by
  intro u u' p h
  rw [wOp_apply, wOp_apply]
  split_ifs
  · refine sum_congr rfl fun x _ => ?_
    rw [h _ (upd_apply_ne p i x (last_ne_pb i))]
  · rfl

/-- **The weighted path representation** `TL_{n+1}(δ) → Loc`, `e_i ↦ wOp w i`. -/
noncomputable def wRepL (n : ℕ) : TLFin K δ n →ₐ[K] Loc K A n :=
  lift K δ adjFin (fun i => (⟨wOp w i, wOp_loc w i⟩ : Loc K A n))
    (fun i => Subtype.ext (wOp_sq hA hδ i))
    (fun i j h => by
      rcases h with h | h
      · exact Subtype.ext (wOp_braid_up hA hw h)
      · exact Subtype.ext (wOp_braid_down hA hw h))
    (fun i j h => by
      by_cases hij : i = j
      · subst hij; rfl
      · apply Subtype.ext
        apply wOp_comm hA
        have h1 : i.val ≠ j.val := fun h' => hij (Fin.ext h')
        have h2 : ¬ (i.val + 1 = j.val ∨ j.val + 1 = i.val) := h
        omega)

@[simp] theorem wRepL_e (i : Fin n) :
    (wRepL hA hw hδ n (e K δ adjFin i) : Module.End K (Path A n → K)) = wOp w i := by
  rw [wRepL, lift_e]

include hA in
theorem wOp_castSucc (w : V → V → K) (i : Fin n) :
    extE (wOp (A := A) w i) = wOp w i.castSucc := by
  apply LinearMap.ext; intro u; funext p
  rw [extE_apply, wOp_apply, wOp_apply, init_pa, init_pc]
  split_ifs with hac
  · refine sum_congr rfl fun x hx => ?_
    have hc : Cnd (initP p) i x := by
      unfold Cnd; rw [init_pa, init_pc, ← hac]
      exact ⟨(mem_filter.1 hx).2, by
        have := (mem_filter.1 hx).2
        exact (hA _ _ this)⟩
    have hl : A ((upd (initP p) i x).1 (Fin.last _)) (p.1 (Fin.last _)) := by
      rw [upd_apply_ne _ _ _ (last_ne_pb i)]; exact valid_last p
    rw [dif_pos hl, snocP_upd p i hc hl]
  · rfl

theorem wRepL_incl (x : TLFin K δ n) :
    wRepL hA hw hδ (n + 1) (incl δ n x) = extHom n (wRepL hA hw hδ n x) := by
  have h : ((Loc K A (n + 1)).val.comp (wRepL hA hw hδ (n + 1))).comp (incl δ n) =
      ((Loc K A (n + 1)).val.comp (extHom n)).comp (wRepL hA hw hδ n) :=
    hom_ext K δ adjFin _ _ (fun i => by
      simp only [AlgHom.comp_apply, incl_e, Subalgebra.coe_val, wRepL_e]
      show _ = extE ((wRepL hA hw hδ n) (e K δ adjFin i) : Module.End K (Path A n → K))
      rw [wRepL_e]
      exact (wOp_castSucc hA w i).symm)
  exact Subtype.ext (AlgHom.congr_fun h x)

/-- The weighted path representation as operators. -/
noncomputable def wRepE (n : ℕ) : TLFin K δ n →ₐ[K] Module.End K (Path A n → K) :=
  (Loc K A n).val.comp (wRepL hA hw hδ n)

theorem wRepE_e (i : Fin n) : wRepE hA hw hδ n (e K δ adjFin i) = wOp w i :=
  wRepL_e hA hw hδ i

theorem wRepE_loc (x : TLFin K δ n) : IsLoc A (wRepE hA hw hδ n x) := (wRepL hA hw hδ n x).2

theorem wRepE_incl (x : TLFin K δ n) :
    wRepE hA hw hδ (n + 1) (incl δ n x) = extE (wRepE hA hw hδ n x) :=
  congrArg Subtype.val (wRepL_incl hA hw hδ x)

/-- **Negligible elements act by zero** on the paths of a graph on which `p_k` acts by zero. -/
theorem wRepE_eq_zero_of_negl {ε : K} (T : MarkovTower δ ε) (hε : δ * ε = 1) {k : ℕ}
    (hS : ∀ m ≤ k, JWSpec δ m) (hτ : ∀ m < k, IsUnit (T.τ m (jw δ m)))
    (hk : wRepE (A := A) hA hw hδ k (jw δ k) = 0) (N : ℕ) (x : TLFin K δ N) (hx : Negl T N x) :
    wRepE (A := A) hA hw hδ N x = 0 :=
  eq_zero_of_negl T (fun n => wRepE (A := A) hA hw hδ n)
    (fun n x h => by
      rw [wRepE_incl, h]
      apply LinearMap.ext; intro u; funext p
      rw [extE_apply]; rfl) hε hS hτ hk N x hx

omit [DecidableEq V] in
/-- An eigenvector of units gives edge weights. -/
theorem weight_of_eigenvector (μ : V → Kˣ)
    (hμ : ∀ a, ∑ x ∈ univ.filter (A a), (μ x : K) = δ * μ a) :
    (∀ a x, A a x → ((μ x * (μ a)⁻¹ : Kˣ) : K) * ((μ a * (μ x)⁻¹ : Kˣ) : K) = 1) ∧
      ∀ a, ∑ x ∈ univ.filter (A a), ((μ x * (μ a)⁻¹ : Kˣ) : K) = δ := by
  refine ⟨fun a x _ => ?_, fun a => ?_⟩
  · rw [← Units.val_mul, ← Units.val_one]; congr 1; group
  · simp only [Units.val_mul]
    rw [← sum_mul, hμ, mul_assoc, Units.mul_inv, mul_one]

end QOU.MathlibExt.TemperleyLiebPath
