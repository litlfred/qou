import BraidKnotOctonion.QuantumSl2ZhengEnd

/-!
# The flype, over a commutative ring

Stage G6a of the ring-first redo of the clasp/belt chain. Planar moves for operators on
`V ⊗ V`, in coefficients (`ent`), with no field and no matrix type:

* the half turn `rot (rot Ř) = Ř`, so `rot Ř⁻¹ = Ř` (`rotL_rotL_rCheck`, `rotL_rCheckInv`), and
  its coefficient form `ent_rCheck_halfTurn`;
* rotation inside a trace, `tr(W · rot M) = tr(nat W · M)` (`trace_mul_rotL`), with the bending
  `natE`;
* the loop lemma `nat((K ⊗ K) X(Y)) = (−1)^m X̄ · nat((K ⊗ K) Y)` for the hook `X(Y)` that closes
  the third strand of `Ř₂ (Y ⊗ 1) Ř₂` (`natE_kk_hookE`, from `loop_kernel`), and the bending of a
  graded operator `nat((K ⊗ K) Y) = rot Y · (K⁻¹ ⊗ K)` (`natE_kk_graded`);
* the clasp flip `X̄ = (−1)^m s^{m(m+2)} Ř X` and `X X̄ = X̄ X`, read on strings
  (`claspXbar_eq_rCheck_mul_claspX`, `claspX_comm_claspXbar`);
* the flype `tr((K⊗K) X(Ř⁻²) Ř⁻¹) = (−1)^m s^{m(m+2)} tr((K⊗K) X(Ř²) X)` (`trace_flype`).

These replace the field-and-matrix files `QuantumSl2HalfTurn`, `QuantumSl2Loop`,
`QuantumSl2LoopLemma`, `QuantumSl2ClaspFlip` and `QuantumSl2Flype`.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. XIV
-- Ref: [kauffman1987] Kauffman, "State models and the Jones polynomial", Topology 26 (1987)
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

variable {R : Type*} [CommRing R]

section Coord

variable (m : ℕ)

/-- The operator on `V ⊗ V` with prescribed coefficients. -/
noncomputable def endOf (c : Fin (m + 1) × Fin (m + 1) → Fin (m + 1) × Fin (m + 1) → R) :
    Module.End R (V R m ⊗[R] V R m) :=
  (tbasis m m).constr R fun x => ∑ y, c y x • tbasis m m y

theorem ent_endOf (c : Fin (m + 1) × Fin (m + 1) → Fin (m + 1) × Fin (m + 1) → R)
    (y x : Fin (m + 1) × Fin (m + 1)) : ent (endOf m c) y x = c y x := by
  unfold ent endOf
  rw [(tbasis m m).constr_basis, map_sum]
  simp only [LinearEquiv.map_smul, (tbasis m m).repr_self, Finsupp.coe_finset_sum,
    Finset.sum_apply, Finsupp.smul_apply, Finsupp.single_apply, smul_eq_mul, mul_ite, mul_one,
    mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]

theorem ext_ent {f g : Module.End R (V R m ⊗[R] V R m)} (h : ∀ y x, ent f y x = ent g y x) :
    f = g :=
  (tbasis m m).ext fun x => (tbasis m m).repr.injective (Finsupp.ext fun y => h y x)

theorem trace_eq_sum_ent (f : Module.End R (V R m ⊗[R] V R m)) :
    LinearMap.trace R _ f = ∑ x, ent f x x := by
  rw [LinearMap.trace_eq_matrix_trace R (tbasis m m) f]
  change ∑ x, LinearMap.toMatrix (tbasis m m) (tbasis m m) f x x = _
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [LinearMap.toMatrix_apply]; rfl

end Coord

section HalfTurn

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

theorem ent_rotL_rotL (Z : Module.End R (V R m ⊗[R] V R m)) (y1 y2 x1 x2 : Fin (m + 1)) :
    ent (rotL hsi m (rotL hsi m Z)) (y1, y2) (x1, x2)
      = capB hsi m x1 * cupA hsi m y2.rev
        * (capB hsi m x2 * cupA hsi m y1.rev * ent Z (x2.rev, x1.rev) (y2.rev, y1.rev)) := by
  rw [ent_rotL, ent_rotL]

/-- **The last row of `Ř`**: `Ř` reaches `v_a ⊗ v_m` only from `v_m ⊗ v_a`. -/
theorem ent_rCheck_rowLast (a : Fin (m + 1)) (x : Fin (m + 1) × Fin (m + 1)) :
    ent Ř (a, Fin.last m) x
      = if x = (Fin.last m, a) then zpowOf s si hsi (wt m m * wt m a) else 0 := by
  obtain ⟨p, r⟩ := x
  rw [ent_eq_crd]
  dsimp only
  rw [Fin.val_last, crd_rCheck_gen hsi m p r a m (Nat.lt_succ_iff.mp p.isLt)
    (Nat.lt_succ_iff.mp a.isLt) le_rfl]
  by_cases h : (p : ℕ) = m ∧ (a : ℕ) = r
  · obtain ⟨h1, h2⟩ := h
    have hp : p = Fin.last m := Fin.ext (by rw [h1, Fin.val_last])
    have hr : r = a := Fin.ext h2.symm
    subst hp hr
    rw [if_pos ⟨le_rfl, by simp⟩, if_pos rfl]
    simp [rcoefOf_zero]
  · rw [if_neg, if_neg]
    · intro h'; apply h; simp only [Prod.mk.injEq] at h'; rw [h'.1, h'.2]; simp
    · intro h'; apply h; constructor <;> omega

theorem apply_eq_of_ent {f g : Module.End R (V R m ⊗[R] V R m)} (x : Fin (m + 1) × Fin (m + 1))
    (h : ∀ y, ent f y x = ent g y x) : f (tbasis m m x) = g (tbasis m m x) :=
  (tbasis m m).repr.injective (Finsupp.ext fun y => h y)

theorem wt_rev' (a : Fin (m + 1)) : wt m (a.rev : ℕ) = -wt m a := by
  unfold wt; rw [val_rev_eq]; push_cast [Nat.cast_sub (show (a : ℕ) ≤ m by omega)]; ring

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

/-- **The half turn**: rotating a crossing twice gives it back, `rot (rot Ř) = Ř`. -/
theorem rotL_rotL_rCheck : (rotL hsi m (rotL hsi m Ř) : Module.End R (V R m ⊗[R] V R m)) = Ř := by
  have hm := hm_of_hfact m hu hfact
  have hR := rCheck_hom m hsi hu (hint_of_hfact m hu hfact)
  have hW := rotL_hom hsi m hm (rotL_hom hsi m hm hR)
  rw [← sub_eq_zero]
  refine eq_zero_of_dF_comm (s ^ 2) (si ^ 2) m (hF_of_hfact m hu hfact) _ ?_ ?_
  · have h1 : (rotL hsi m (rotL hsi m Ř) : Module.End R _) * dF (s ^ 2) (si ^ 2) m
        = dF (s ^ 2) (si ^ 2) m * rotL hsi m (rotL hsi m Ř) := by
      rw [← fkVV_F s si m, Module.End.mul_eq_comp, Module.End.mul_eq_comp]; exact hW.1
    have h2 : Ř * dF (s ^ 2) (si ^ 2) m = dF (s ^ 2) (si ^ 2) m * Ř := by
      rw [← fkVV_F s si m, Module.End.mul_eq_comp, Module.End.mul_eq_comp]; exact hR.1
    refine LinearMap.ext fun v => ?_
    simp only [Module.End.mul_apply, LinearMap.sub_apply, LinearMap.map_sub]
    rw [← Module.End.mul_apply Ř, h2, Module.End.mul_apply,
      ← Module.End.mul_apply (rotL hsi m (rotL hsi m Ř)), h1, Module.End.mul_apply]
  · intro k
    have e0 : (⟨0, by omega⟩ : Fin (m + 1)) = 0 := rfl
    rw [e0, LinearMap.sub_apply, sub_eq_zero, ← tbasis_apply m m (0, k)]
    refine apply_eq_of_ent m (0, k) fun y => ?_
    obtain ⟨y1, y2⟩ := y
    rw [ent_rotL_rotL, ent_rCheck_col0, Fin.rev_zero, ent_rCheck_rowLast]
    by_cases hy : y1 = k ∧ y2 = 0
    · obtain ⟨rfl, rfl⟩ := hy
      rw [if_pos (by rw [Fin.rev_zero]), if_pos rfl]
      have hA := cupA_rev_capB hsi m hu hfact (0 : Fin (m + 1))
      have hB := cupA_rev_capB hsi m hu hfact y1
      have hz : zpowOf s si hsi (wt m m * wt m (y1.rev : ℕ)) = zpowOf s si hsi (wt m ((0 : Fin (m + 1)) : ℕ) * wt m y1) := by
        congr 1; rw [wt_rev']; unfold wt; simp; ring
      rw [Fin.rev_zero] at hA
      rw [hz]
      simp only [Fin.rev_zero, Fin.val_zero] at hA hz ⊢
      linear_combination (capB hsi m y1 * cupA hsi m y1.rev
        * zpowOf s si hsi (wt m 0 * wt m y1)) * hA
        + zpowOf s si hsi (wt m 0 * wt m y1) * hB
    · rw [if_neg, if_neg, mul_zero, mul_zero]
      · intro h; apply hy; simp only [Prod.mk.injEq] at h; exact ⟨h.1, h.2⟩
      · intro h; apply hy; simp only [Prod.mk.injEq, Fin.rev_inj] at h
        refine ⟨h.2, ?_⟩
        rw [← Fin.rev_rev y2, h.1, Fin.rev_last]

/-- **Rotating the inverse crossing**: `rot Ř⁻¹ = Ř`. -/
theorem rotL_rCheckInv : (rotL hsi m (Ring.inverse Ř) : Module.End R (V R m ⊗[R] V R m)) = Ř := by
  rw [← rotL_rCheck_eq_inv hsi m hu hfact, rotL_rotL_rCheck hsi m hu hfact]

/-- **The half-turn symmetry of `Ř` in coefficients.** -/
theorem ent_rCheck_halfTurn (y1 y2 x1 x2 : Fin (m + 1)) :
    ent Ř (y1, y2) (x1, x2)
      = capB hsi m x1 * cupA hsi m y2.rev
        * (capB hsi m x2 * cupA hsi m y1.rev * ent Ř (x2.rev, x1.rev) (y2.rev, y1.rev)) := by
  conv_lhs => rw [← rotL_rotL_rCheck hsi m hu hfact]
  rw [ent_rotL_rotL]

end HalfTurn

end QOU.Mass.QuantumSl2.Alg

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

variable {R : Type*} [CommRing R]

section Loop

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m
local notation "Kw" i => zpowOf s si hsi (2 * wt m (i : ℕ))

theorem ent_smul (c : R) (f : Module.End R (V R m ⊗[R] V R m)) (y x : Fin (m + 1) × Fin (m + 1)) :
    ent (c • f) y x = c * ent f y x := by
  unfold ent; rw [LinearMap.smul_apply, LinearEquiv.map_smul, Finsupp.smul_apply, smul_eq_mul]

theorem coe_kU (r : Fin (m + 1)) : ((kU hsi m r : Rˣ) : R) = Kw r := rfl

theorem Kw_mul_eq {a b c d : Fin (m + 1)} (h : (a : ℕ) + b = c + d) :
    (Kw a) * (Kw b) = (Kw c) * (Kw d) := by
  rw [← zpowOf_add, ← zpowOf_add]; congr 1; unfold wt
  have h' : ((a : ℕ) : ℤ) + (b : ℕ) = (c : ℕ) + (d : ℕ) := by exact_mod_cast h
  linarith

theorem Kw_rev_mul (a : Fin (m + 1)) : (Kw a.rev) * (Kw a) = 1 := by
  rw [zpowOf_wt_rev, mul_comm, zpowOf_mul_neg]

/-- Sum reordering `Σ_r Σ_u Σ_w Σ_v = Σ_u Σ_v Σ_r Σ_w`. -/
theorem sum_swap4 {ι M : Type*} [Fintype ι] [AddCommMonoid M] (f : ι → ι → ι → ι → M) :
    ∑ r, ∑ u, ∑ w, ∑ v, f r u w v = ∑ u, ∑ v, ∑ r, ∑ w, f r u w v := by
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun u _ => ?_
  calc _ = ∑ r, ∑ v, ∑ w, f r u w v := Finset.sum_congr rfl fun r _ => Finset.sum_comm
    _ = _ := Finset.sum_comm

/-- **Bending** an operator inside a trace: the first output of `W` goes down to the left and
its second input up to the right, `nat W = (cap ⊗ 1 ⊗ 1)(1 ⊗ W ⊗ 1)(1 ⊗ 1 ⊗ cup)` read the
other way round. -/
noncomputable def natE (W : Module.End R (V R m ⊗[R] V R m)) : Module.End R (V R m ⊗[R] V R m) :=
  endOf m fun y x => capB hsi m x.1.rev * cupA hsi m y.2 * ent W (x.1.rev, y.1) (x.2, y.2.rev)

/-- **Rotation inside a trace**: `tr(W · rot M) = tr(nat W · M)`. -/
theorem trace_mul_rotL (W M : Module.End R (V R m ⊗[R] V R m)) :
    LinearMap.trace R _ (W * rotL hsi m M) = LinearMap.trace R _ (natE hsi m W * M) := by
  rw [trace_eq_sum_ent, trace_eq_sum_ent]
  simp only [ent_mul, natE, ent_endOf]
  rw [← Fintype.sum_prod_type', ← Fintype.sum_prod_type']
  let e : (Fin (m + 1) × Fin (m + 1)) × (Fin (m + 1) × Fin (m + 1))
      ≃ (Fin (m + 1) × Fin (m + 1)) × (Fin (m + 1) × Fin (m + 1)) :=
    { toFun := fun p => ((p.1.2, p.2.2.rev), (p.1.1.rev, p.2.1))
      invFun := fun p => ((p.2.1.rev, p.1.1), (p.2.2, p.1.2.rev))
      left_inv := fun p => by simp
      right_inv := fun p => by simp }
  refine Fintype.sum_equiv e _ _ fun p => ?_
  obtain ⟨⟨y1, y2⟩, ⟨x1, x2⟩⟩ := p
  simp only [e, Equiv.coe_fn_mk, ent_rotL, Fin.rev_rev]
  ring

theorem capB_rev (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
    (i : Fin (m + 1)) : capB hsi m i.rev = (-1) ^ m * (Kw i.rev) * capB hsi m i := by
  have e1 := cupA_capB_rev hsi m hu hfact i
  have e2 := cupA_rev_capB hsi m hu hfact i
  have e3 := cupA_rev' hsi m i
  have e4 := Kw_rev_mul hsi m i
  have e5 := neg_one_pow_sq (R := R) m
  linear_combination (-capB hsi m i.rev) * e2
    + capB hsi m i * (-1) ^ m * (Kw i.rev) * (-capB hsi m i.rev * e3 + e1)
    - capB hsi m i * cupA hsi m i.rev * capB hsi m i.rev * (((-1) ^ m) ^ 2 * e4 + e5)

theorem ent_kk_mul (f : Module.End R (V R m ⊗[R] V R m)) (y x : Fin (m + 1) × Fin (m + 1)) :
    ent (kk s si m * f) y x = (Kw y.1) * (Kw y.2) * ent f y x := by
  rw [ent_mul]
  simp only [ent_kk hsi m, ite_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, if_true, kU2,
    Units.val_mul, coe_kU]

/-- The weight `K⁻¹ ⊗ K` as an operator on `V ⊗ V`. -/
noncomputable def kInvK : Module.End R (V R m ⊗[R] V R m) :=
  endOf m fun y x => if y = x then (Kw x.1.rev) * (Kw x.2) else 0

/-- The hook kernel `X(Y)`: close the third strand of `Ř₂ (Y ⊗ 1) Ř₂` with the weight `K`. -/
noncomputable def hookK (Y : Module.End R (V R m ⊗[R] V R m)) (y x : Fin (m + 1) × Fin (m + 1)) : R :=
  ∑ r : Fin (m + 1), ∑ u : Fin (m + 1), ∑ w : Fin (m + 1), ∑ v : Fin (m + 1),
    (Kw r) * ent Ř (y.2, r) (u, w) * ent Y (y.1, u) (x.1, v) * ent Ř (v, w) (x.2, r)

/-- **The hook** `X(Y)` as an operator on `V ⊗ V`. -/
noncomputable def hookE (Y : Module.End R (V R m ⊗[R] V R m)) : Module.End R (V R m ⊗[R] V R m) :=
  endOf m (hookK hsi m Y)

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

/-- **The loop kernel.** Closing the third strand of two crossings against a cup is a mirror
clasp coefficient: only planar moves (half turn, crossing symmetry, the snake) are used. -/
theorem loop_kernel (y1 y2 u v : Fin (m + 1)) :
    cupA hsi m y2 * (Kw y1) * ∑ r : Fin (m + 1), ∑ w : Fin (m + 1),
        (Kw r) * ent Ř (y1, r) (u, w) * ent Ř (v, w) (y2.rev, r)
      = (-1) ^ m * cupA hsi m v.rev * (Kw u) * capB hsi m u * cupA hsi m y2.rev
        * ent (Ring.inverse Ř * Ring.inverse Ř) (u.rev, y1) (v.rev, y2.rev) := by
  rw [ent_mul, Fintype.sum_prod_type]
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun w _ => ?_
  conv_rhs => rw [← Equiv.sum_comp Fin.revPerm]
  refine Finset.sum_congr rfl fun r _ => ?_
  simp only [Fin.revPerm_apply]
  rw [ent_rCheckInv hsi m hu hfact, ent_rCheckInv hsi m hu hfact, Fin.rev_rev, Fin.rev_rev,
    ent_rCheck_halfTurn hsi m hu hfact y1 r u w]
  have hg := gradeP_rCheck hsi m
  by_cases h2 : (v : ℕ) + w = (y2.rev : ℕ) + r
  swap
  · rw [GradeP.ent_eq_zero m hg (v, w) (y2.rev, r) h2]; ring
  by_cases h1 : ((w.rev : Fin (m + 1)) : ℕ) + u.rev = (r.rev : ℕ) + y1.rev
  swap
  · rw [GradeP.ent_eq_zero m hg (w.rev, u.rev) (r.rev, y1.rev) h1]; ring
  have hK : (Kw y1) * (Kw y2) = (Kw u) * (Kw v.rev) := by
    refine Kw_mul_eq hsi m ?_
    simp only [val_rev_eq] at h1 h2 ⊢
    have := y1.isLt; have := y2.isLt; have := u.isLt; have := v.isLt; have := w.isLt
    have := r.isLt
    omega
  have hA2 := cupA_rev' hsi m y2
  have hAr := cupA_rev' hsi m r
  have hAv := cupA_rev' hsi m v.rev
  rw [Fin.rev_rev] at hAv
  have hv := cupA_capB_rev hsi m hu hfact v
  have hsq := neg_one_pow_sq (R := R) m
  set X := capB hsi m u * cupA hsi m r.rev * capB hsi m w * cupA hsi m y1.rev * cupA hsi m y2.rev
    * ent Ř (w.rev, u.rev) (r.rev, y1.rev) * ent Ř (v, w) (y2.rev, r)
  rw [hA2, hAr, hAv]
  linear_combination ((-1) ^ m * (Kw r) * X) * hK
    - ((-1) ^ m * (Kw u) * (Kw v.rev) * (Kw r) * X) * hsq
    - (((-1) ^ m) ^ 3 * (Kw u) * (Kw v.rev) * (Kw r) * X) * hv

/-- **The loop lemma.** Bending the hook turns the closed loop into a mirror clasp:
`nat((K ⊗ K) X(Y)) = (−1)^m X̄ · nat((K ⊗ K) Y)`. -/
theorem natE_kk_hookE (Y : Module.End R (V R m ⊗[R] V R m)) :
    natE hsi m (kk s si m * hookE hsi m Y)
      = (-1 : R) ^ m • (claspXbar hsi m * natE hsi m (kk s si m * Y)) := by
  refine ext_ent m fun ⟨y1, y2⟩ ⟨x1, x2⟩ => ?_
  have eL : ent (natE hsi m (kk s si m * hookE hsi m Y)) (y1, y2) (x1, x2)
      = ∑ u : Fin (m + 1), ∑ v : Fin (m + 1), ent Y (x1.rev, u) (x2, v)
          * (capB hsi m x1.rev * (Kw x1.rev) * (cupA hsi m y2 * (Kw y1)
            * ∑ r : Fin (m + 1), ∑ w : Fin (m + 1),
              (Kw r) * ent Ř (y1, r) (u, w) * ent Ř (v, w) (y2.rev, r))) := by
    simp only [natE, hookE, ent_endOf, ent_kk_mul hsi m, hookK]
    simp only [Finset.mul_sum]
    rw [sum_swap4]
    refine Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun v _ =>
      Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun w _ => ?_
    ring
  have eR : ent ((-1 : R) ^ m • (claspXbar hsi m * natE hsi m (kk s si m * Y))) (y1, y2) (x1, x2)
      = ∑ u : Fin (m + 1), ∑ v : Fin (m + 1), ent Y (x1.rev, u) (x2, v)
          * (capB hsi m x1.rev * (Kw x1.rev) * ((-1) ^ m * cupA hsi m v.rev * (Kw u)
            * capB hsi m u * cupA hsi m y2.rev
            * ent (Ring.inverse Ř * Ring.inverse Ř) (u.rev, y1) (v.rev, y2.rev))) := by
    rw [ent_smul, ent_mul, Fintype.sum_prod_type, Finset.mul_sum]
    refine Finset.sum_congr rfl fun u _ => ?_
    rw [← Equiv.sum_comp Fin.revPerm, Finset.mul_sum]
    refine Finset.sum_congr rfl fun v _ => ?_
    simp only [Fin.revPerm_apply, claspXbar, ent_rotL, natE, ent_endOf, ent_kk_mul hsi m,
      Fin.rev_rev]
    ring
  rw [eL, eR]
  refine Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun v _ => ?_
  rw [loop_kernel hsi m hu hfact]

/-- **Bending a graded operator**: `nat((K ⊗ K) Y) = rot Y · (K⁻¹ ⊗ K)`. -/
theorem natE_kk_graded {Y : Module.End R (V R m ⊗[R] V R m)} (hY : GradeP m Y) :
    natE hsi m (kk s si m * Y) = rotL hsi m Y * kInvK hsi m := by
  refine ext_ent m fun ⟨y1, y2⟩ ⟨x1, x2⟩ => ?_
  rw [ent_mul]
  simp only [kInvK, ent_endOf, mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true,
    natE, ent_kk_mul hsi m, ent_rotL]
  by_cases hg : ((x1.rev : Fin (m + 1)) : ℕ) + y1 = x2 + y2.rev
  swap
  · rw [GradeP.ent_eq_zero m hY _ _ hg]; ring
  have hK : (Kw y1) * (Kw y2) = (Kw x1) * (Kw x2) := by
    refine Kw_mul_eq hsi m ?_
    simp only [val_rev_eq] at hg
    have := y1.isLt; have := y2.isLt; have := x1.isLt; have := x2.isLt
    omega
  have hrev := Kw_rev_mul hsi m x1
  have hsq := neg_one_pow_sq (R := R) m
  rw [capB_rev hsi m hu hfact x1, cupA_rev' hsi m y2]
  linear_combination (capB hsi m x1 * cupA hsi m y2.rev * ent Y (x1.rev, y1) (x2, y2.rev)
    * (Kw x1.rev)) * (((-1) ^ m) ^ 2 * (Kw x1.rev) * hK + (Kw x2) * ((-1) ^ m) ^ 2 * hrev
      + (Kw x2) * hsq)

end Loop

end QOU.Mass.QuantumSl2.Alg

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

variable {R : Type*} [CommRing R]

section Flip

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

/-- Swapping `s ↔ s⁻¹` in a van der Veen term: `vdv(s⁻¹; k, a, n) = (−1)^n s^{2n(n+1)} vdv(s; a, k, n)`. -/
theorem vdvRing_swap (hsi' : si * s = 1) (k a n : ℕ) :
    vdvRing hsi' k a n
      = (-1) ^ n * zpowOf s si hsi (2 * (n : ℤ) * (n + 1)) * vdvRing hsi a k n := by
  unfold vdvRing
  simp only [qfactOf_swap]
  rw [zpowOf_swap hsi hsi',
    show n + k = k + n from Nat.add_comm _ _, show a + n = n + a from Nat.add_comm _ _]
  have hz : zpowOf s si hsi (-(2 * (a : ℤ) * (a + n + 1) - 2 * k * (k + n + 1) - n * (n + 1)))
      = zpowOf s si hsi (2 * (n : ℤ) * (n + 1))
        * zpowOf s si hsi (2 * (k : ℤ) * (k + n + 1) - 2 * a * (a + n + 1) - n * (n + 1)) := by
    rw [← zpowOf_add]; congr 1; ring
  have hd : (si ^ 2 - s ^ 2) ^ n = (-1) ^ n * (s ^ 2 - si ^ 2) ^ n := by
    rw [← mul_pow]; congr 1; ring
  rw [hz, hd, add_comm k a]
  ring

/-- `c · λ_j = (−1)^n s^{2n(n+1)}` with `c = (−1)^m s^{m(m+2)}` and `n = m − j`. -/
theorem framing_twEig (j : ℕ) (hj : j ≤ m) :
    (-1) ^ m * zpowOf s si hsi ((m : ℤ) * (m + 2)) * twEig hsi m j
      = (-1) ^ (m - j) * zpowOf s si hsi (2 * ((m - j : ℕ) : ℤ) * ((m - j : ℕ) + 1)) := by
  have hK : ∏ i ∈ Finset.range j, kapInv (s ^ 2) (si ^ 2) m (j - 1 - i)
      = zpowOf s si hsi (2 * j * (j - 1) - 2 * j * m) := by
    rw [← prod_kapInv_range hsi m j (by omega),
      ← Finset.prod_range_reflect (fun i => kapInv (s ^ 2) (si ^ 2) m i) j]
  rw [twEig, hK]
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le hj
  rw [show j + n - j = n by omega]
  have hs : ((-1 : R) ^ (j + n)) * (-1) ^ j = (-1) ^ n := by
    rw [pow_add, mul_comm ((-1 : R) ^ j), mul_assoc, ← pow_add, ← two_mul, pow_mul, neg_one_sq,
      one_pow, mul_one]
  have hz : zpowOf s si hsi (((j + n : ℕ) : ℤ) * ((j + n : ℕ) + 2))
      * (zpowOf s si hsi (wt (j + n) j * wt (j + n) 0)
        * zpowOf s si hsi (2 * (j : ℤ) * (j - 1) - 2 * j * ((j + n : ℕ) : ℤ)))
      = zpowOf s si hsi (2 * (n : ℤ) * (n + 1)) := by
    rw [← zpowOf_add, ← zpowOf_add]; congr 1; unfold wt; push_cast; ring
  linear_combination (zpowOf s si hsi (((j + n : ℕ) : ℤ) * ((j + n : ℕ) + 2))
      * (zpowOf s si hsi (wt (j + n) j * wt (j + n) 0)
        * zpowOf s si hsi (2 * (j : ℤ) * (j - 1) - 2 * j * ((j + n : ℕ) : ℤ)))) * hs
    + (-1) ^ n * hz

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

include hsi in
theorem OnStr.eq {Y Z : Module.End R (V R m ⊗[R] V R m)} {ζ : ℕ → R}
    (hY : OnStr (s := s) (si := si) m Y ζ) (hZ : OnStr (s := s) (si := si) m Z ζ) : Y = Z := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  refine (strBasis hqi hu m (hint_2m m hu hfact)).ext fun x => ?_
  rw [strBasis_apply, strF, hY _ _ (Nat.lt_succ_iff.mp x.1.isLt),
    hZ _ _ (Nat.lt_succ_iff.mp x.1.isLt)]

theorem rCheck_onStr : OnStr (s := s) (si := si) m Ř (twEig hsi m) := fun j i hj =>
  rCheck_dF_pow_hwV hsi m hu hfact j i hj

/-- **Flipping a clasp**: `X̄ = (−1)^m s^{m(m+2)} Ř X`. -/
theorem claspXbar_eq_rCheck_mul_claspX :
    claspXbar hsi m
      = ((-1) ^ m * zpowOf s si hsi ((m : ℤ) * (m + 2))) • (Ř * claspX hsi m) := by
  have h := ((rCheck_onStr hsi m hu hfact).mul m (claspX_onStr hsi m hu hfact)).smul m
    ((-1) ^ m * zpowOf s si hsi ((m : ℤ) * (m + 2)))
  refine OnStr.eq hsi m hu hfact (claspXbar_onStr hsi m hu hfact) fun j i hj => ?_
  rw [h j i hj]
  congr 1
  have hsi' : si * s = 1 := by rw [mul_comm]; exact hsi
  beta_reduce
  rw [claspBarEig_eq hsi m hu hfact hsi' j hj, claspEig_eq hsi m hu hfact j hj, ← mul_assoc,
    framing_twEig hsi m j hj, Finset.mul_sum]
  refine Finset.sum_congr rfl fun c hc => ?_
  have := Finset.mem_range.mp hc
  rw [vdvRing_swap hsi hsi']

/-- **The two clasps commute**: both act by scalars on every string. -/
theorem claspX_comm_claspXbar : claspX hsi m * claspXbar hsi m = claspXbar hsi m * claspX hsi m := by
  have h1 := (claspX_onStr hsi m hu hfact).mul m (claspXbar_onStr hsi m hu hfact)
  have h2 := (claspXbar_onStr hsi m hu hfact).mul m (claspX_onStr hsi m hu hfact)
  refine OnStr.eq hsi m hu hfact h1 fun j i hj => ?_
  rw [h2 j i hj, mul_comm]

/-- **The flype.** Closing `Ř₂ (Ř⁻² ⊗ 1) Ř₂ (Ř⁻¹ ⊗ 1)` gives `c` times the belt–clasp trace:
`tr((K⊗K) X(Ř⁻²) Ř⁻¹) = (−1)^m s^{m(m+2)} tr((K⊗K) X(Ř²) · rot(Ř²))`. -/
theorem trace_flype :
    LinearMap.trace R _ (kk s si m * hookE hsi m (Ring.inverse Ř * Ring.inverse Ř) * Ring.inverse Ř)
      = ((-1) ^ m * zpowOf s si hsi ((m : ℤ) * (m + 2)))
        * LinearMap.trace R _ (kk s si m * hookE hsi m (Ř * Ř) * claspX hsi m) := by
  have hgi : GradeP m (Ring.inverse Ř * Ring.inverse Ř) :=
    (gradeP_rCheckInv hsi m hu hfact).mul m (gradeP_rCheckInv hsi m hu hfact)
  have hg : GradeP m (Ř * Ř) := (gradeP_rCheck hsi m).mul m (gradeP_rCheck hsi m)
  have hXb : rotL hsi m (Ring.inverse Ř * Ring.inverse Ř) = claspXbar hsi m := rfl
  have hX : rotL hsi m (Ř * Ř) = claspX hsi m := rfl
  have hL : LinearMap.trace R _ (kk s si m * hookE hsi m (Ring.inverse Ř * Ring.inverse Ř)
        * Ring.inverse Ř)
      = (-1) ^ m * LinearMap.trace R _ (claspXbar hsi m * (claspXbar hsi m * kInvK hsi m) * Ř) := by
    rw [show kk s si m * hookE hsi m (Ring.inverse Ř * Ring.inverse Ř) * Ring.inverse Ř
        = kk s si m * hookE hsi m (Ring.inverse Ř * Ring.inverse Ř) * rotL hsi m Ř by
          rw [rotL_rCheck_eq_inv hsi m hu hfact],
      trace_mul_rotL, natE_kk_hookE hsi m hu hfact, natE_kk_graded hsi m hu hfact hgi, hXb,
      smul_mul_assoc, LinearMap.map_smul, smul_eq_mul]
  have hR : LinearMap.trace R _ (kk s si m * hookE hsi m (Ř * Ř) * claspX hsi m)
      = (-1) ^ m * LinearMap.trace R _ (claspXbar hsi m * (claspX hsi m * kInvK hsi m) * (Ř * Ř)) := by
    rw [← hX, trace_mul_rotL, natE_kk_hookE hsi m hu hfact, natE_kk_graded hsi m hu hfact hg, hX,
      smul_mul_assoc, LinearMap.map_smul, smul_eq_mul]
  rw [hL, hR]
  nth_rewrite 1 [claspXbar_eq_rCheck_mul_claspX hsi m hu hfact]
  rw [smul_mul_assoc, smul_mul_assoc, LinearMap.map_smul, smul_eq_mul]
  have e1 : Ř * claspX hsi m * (claspXbar hsi m * kInvK hsi m) * Ř
      = Ř * (claspX hsi m * claspXbar hsi m * kInvK hsi m * Ř) := by simp only [mul_assoc]
  rw [e1, LinearMap.trace_mul_comm, claspX_comm_claspXbar hsi m hu hfact]
  have e2 : claspXbar hsi m * claspX hsi m * kInvK hsi m * Ř * Ř
      = claspXbar hsi m * (claspX hsi m * kInvK hsi m) * (Ř * Ř) := by simp only [mul_assoc]
  rw [e2]
  ring

end Flip

end QOU.Mass.QuantumSl2.Alg
