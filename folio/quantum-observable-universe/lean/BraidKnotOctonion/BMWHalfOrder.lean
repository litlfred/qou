import BraidKnotOctonion.BMWVectorBase
import BraidKnotOctonion.BMWOperatorTower
import BraidKnotOctonion.TruncatedPolynomials

/-!
# Operators with zero closure over truncated polynomials

Over `ℚ[h]/(h^M)` let `e_i` be operators on `(K^N)^{⊗(n+2)}` that reduce to the undeformed cups and
caps at `h = 0`. If the closure of `f f*` is zero, for an operator `f` on the first factors and its
transpose `f*`, then `f` is a multiple of `h^j` for `2j ≤ M + 1` (`half_order`). At `h = 0` this is
positivity (`op_eq_zero_of_close`), and the general case follows by dividing by powers of `h`.
-/

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid

universe u v

section Transpose

variable {K : Type u} [CommRing K] {N n : ℕ}

lemma ext_coeff {x y : Module.End K (TPow K (Fin N → K) n)}
    (h : ∀ i l, coeffEnd K N n i l x = coeffEnd K N n i l y) : x = y :=
  (powBasis K N n).ext fun i => (powBasis K N n).ext_elem fun l => h i l

/-- The transpose for the standard form. -/
noncomputable def adjOp (x : Module.End K (TPow K (Fin N → K) n)) :
    Module.End K (TPow K (Fin N → K) n) :=
  (powBasis K N n).constr K fun i => ∑ l, coeffEnd K N n l i x • powBasis K N n l

lemma coeffEnd_adjOp (x : Module.End K (TPow K (Fin N → K) n)) (i l : Idx N n) :
    coeffEnd K N n i l (adjOp x) = coeffEnd K N n l i x := by
  change (powBasis K N n).repr (adjOp x (powBasis K N n i)) l = _
  rw [adjOp, Module.Basis.constr_basis, Module.Basis.repr_sum_self]

lemma form_basis_left (i : Idx N n) (v : TPow K (Fin N → K) n) :
    powForm (stdForm K N) n (powBasis K N n i) v = (powBasis K N n).repr v i := by
  conv_lhs => rw [← (powBasis K N n).sum_repr v]
  simp only [map_sum, map_smul, powForm_powBasis, smul_eq_mul, mul_ite, mul_one, mul_zero,
    Finset.sum_ite_eq, Finset.mem_univ, if_true]

lemma form_basis_right (v : TPow K (Fin N → K) n) (i : Idx N n) :
    powForm (stdForm K N) n v (powBasis K N n i) = (powBasis K N n).repr v i := by
  rw [(hasON_stdForm.pow n).symm, form_basis_left]

/-- The adjoint for the standard form is the transpose. -/
lemma eq_adjOp {a a' : Module.End K (TPow K (Fin N → K) n)}
    (h : Adj (powForm (stdForm K N) n) a a') : a' = adjOp a :=
  ext_coeff fun i l => by
    rw [coeffEnd_adjOp]
    have := h (powBasis K N n l) (powBasis K N n i)
    rw [form_basis_right, form_basis_left] at this
    exact this.symm

lemma adj_adjOp (a : Module.End K (TPow K (Fin N → K) n)) :
    Adj (powForm (stdForm K N) n) a (adjOp a) := by
  have key : (powForm (stdForm K N) n) ∘ₗ a =
      (LinearMap.lcomp K K (adjOp a)) ∘ₗ (powForm (stdForm K N) n) := by
    refine (powBasis K N n).ext fun i => (powBasis K N n).ext fun l => ?_
    change powForm _ n (a _) _ = powForm _ n _ (adjOp a _)
    rw [form_basis_right, form_basis_left]
    exact (coeffEnd_adjOp a l i).symm
  exact fun u v => LinearMap.congr_fun (LinearMap.congr_fun key u) v

lemma adjOp_smul (c : K) (x : Module.End K (TPow K (Fin N → K) n)) :
    adjOp (c • x) = c • adjOp x :=
  ext_coeff fun i l => by rw [coeffEnd_adjOp, map_smul, map_smul, coeffEnd_adjOp]

lemma liftEnd_adjOp {L : Type v} [CommRing L] (σ : K →+* L)
    (x : Module.End K (TPow K (Fin N → K) n)) :
    liftEnd σ N n (adjOp x) = adjOp (liftEnd σ N n x) :=
  ext_coeff fun i l => by
    rw [coeffEnd_adjOp, coeffEnd_liftEnd, coeffEnd_liftEnd, coeffEnd_adjOp]

end Transpose

section Up

variable (K : Type u) [CommRing K] (N p : ℕ)

/-- `f ↦ f ⊗ 1 ⊗ ⋯ ⊗ 1` from `p + 2` to `p + j + 2` factors. -/
noncomputable def up : (j : ℕ) →
    Module.End K (TPow K (Fin N → K) (p + 2)) →ₐ[K] Module.End K (TPow K (Fin N → K) (p + j + 2))
  | 0 => AlgHom.id K _
  | j + 1 => (ext1 (Fin N → K) (TPow K (Fin N → K) (p + j + 2))).comp (up j)

variable {K N p}

lemma up_strand (c : Module.End K ((Fin N → K) ⊗[K] (Fin N → K))) {i : ℕ} (hi : i ≤ p) :
    ∀ j, up K N p j (strand c p i) = strand c (p + j) i
  | 0 => rfl
  | j + 1 => by
    change ext1 (Fin N → K) (TPow K (Fin N → K) (p + j + 2)) (up K N p j (strand c p i)) =
      strand c (p + j + 1) i
    rw [strand_succ c (by omega), up_strand c hi j]

lemma up_mem : ∀ (j : ℕ) (f), up K N p j f ∈ firstOps K (Fin N → K) (p + j + 2) (p + 1)
  | 0, f => by rw [firstOps_top (by omega)]; trivial
  | j + 1, f => by
    have h := firstOps_succ (K := K) (V := Fin N → K) (n := p + j + 2) (k := p + 1) (by omega)
    change _ ∈ firstOps K (Fin N → K) (p + j + 2 + 1) (p + 1)
    rw [h]
    exact ⟨_, up_mem j f, rfl⟩

lemma liftEnd_up {L : Type v} [CommRing L] (σ : K →+* L) : ∀ (j : ℕ) (f),
    liftEnd σ N (p + j + 2) (up K N p j f) = up L N p j (liftEnd σ N (p + 2) f)
  | 0, _ => rfl
  | j + 1, f => (liftEnd_ext1 (σ := σ) (up K N p j f)).trans (by rw [liftEnd_up σ j f]; rfl)

lemma ext1_injective (hN : N ≠ 0) {W : Type u} [AddCommGroup W] [Module K W] :
    Function.Injective (ext1 (K := K) (Fin N → K) W) := by
  intro f g h
  refine LinearMap.ext fun w => ?_
  let i : Fin N := ⟨0, Nat.pos_of_ne_zero hN⟩
  let π : W ⊗[K] (Fin N → K) →ₗ[K] W :=
    (TensorProduct.rid K W).toLinearMap ∘ₗ (LinearMap.proj i : (Fin N → K) →ₗ[K] K).lTensor W
  have h1 := congrArg π (LinearMap.congr_fun h (w ⊗ₜ e i))
  have h2 (x : W) : π (x ⊗ₜ e i) = x := by
    have h3 : (Pi.basisFun K (Fin N) i) i = 1 := by simp
    exact (congrArg (· • x) h3).trans (one_smul K x)
  exact (h2 _).symm.trans (h1.trans (h2 _))

lemma up_injective (hN : N ≠ 0) : ∀ j, Function.Injective (up K N p j)
  | 0 => fun _ _ h => h
  | _ + 1 => (ext1_injective hN).comp (up_injective hN _)

lemma up_semidef [LinearOrder K] [IsStrictOrderedRing K] {f}
    (h : Semidef (powForm (stdForm K N) (p + 2)) f) :
    ∀ j, Semidef (powForm (stdForm K N) (p + j + 2)) (up K N p j f)
  | 0 => h
  | j + 1 => Semidef.ext1 hasON_stdForm (up_semidef h j)

end Up

section HalfOrder

variable {N p : ℕ} {t : VecType} (ht : t.Valid N) (hN : N ≠ 0)

include ht hN in
/-- **Positivity over `ℚ`**, for all operators on the first `p + 2` factors. -/
theorem op_eq_zero_of_close {j : ℕ} (hj : p + 2 < j) {f : Module.End ℚ (TPow ℚ (Fin N → ℚ) (p + 2))}
    (h : closeL (fun i : Fin (p + j + 1) => cupS ℚ t N (p + j) i) (p + 1) *
      up ℚ N p j (f * adjOp f) *
        closeR (fun i : Fin (p + j + 1) => cupS ℚ t N (p + j) i) (p + 1) = 0) : f = 0 := by
  have hb := t.isBMW ht (1 : ℚˣ)
  have hd (i : Fin N) : t.weight (1 : ℚˣ) i * t.weight (1 : ℚˣ) i.rev =
      Units.mk0 (t.sign : ℚ) (by cases t <;> norm_num [VecType.sign]) :=
    Units.ext (t.weight_mul_rev ht 1 i)
  let i₀ : Fin N := ⟨0, Nat.pos_of_ne_zero hN⟩
  have H := opTower hb hasON_stdForm (adj_capCup hd) (e i₀ ⊗ₜ e (Fin.rev i₀)) (by
      rw [capCup_apply, if_pos ⟨rfl, Fin.rev_rev i₀⟩]
      exact Units.ne_zero _) (p + j)
  have hpos := (hasON_stdForm (K := ℚ) (N := N)).pow (p + 2)
  have ha := adj_adjOp f
  have ha' : Adj (powForm (stdForm ℚ N) (p + 2)) (adjOp f) f := fun u v => by
    rw [hpos.symm, ← ha, hpos.symm]
  have nonneg (u) : 0 ≤ powForm (stdForm ℚ N) (p + 2) u u := by
    rcases eq_or_ne u 0 with rfl | hu
    · rw [map_zero]
    · exact (hpos.pos u hu).le
  have hs : Semidef (powForm (stdForm ℚ N) (p + 2)) (f * adjOp f) := by
    refine ⟨fun u v => ?_, Or.inl fun u => ?_⟩
    · rw [Module.End.mul_apply, Module.End.mul_apply, ha, ha']
    · rw [Module.End.mul_apply, ha]; exact nonneg _
  have h0 := H.eq_zero_of_close (k := p + 1) (by omega) (up_mem j _) (up_semidef hs j) h
  have h1 : f * adjOp f = 0 := up_injective hN j (h0.trans (map_zero _).symm)
  have h2 : adjOp f = 0 := LinearMap.ext fun u => by
    by_contra hne
    have h3 := hpos.pos _ hne
    rw [← ha, ← Module.End.mul_apply, h1, LinearMap.zero_apply, LinearMap.map_zero₂] at h3
    exact lt_irrefl _ h3
  exact ext_coeff fun i l => by rw [← coeffEnd_adjOp, h2, map_zero, map_zero]

include ht hN in
/-- **An operator with zero closure is divisible by half the order.** -/
theorem half_order {M : ℕ} (hM : M ≠ 0) {j : ℕ} (hj : p + 2 < j)
    {ε : Fin (p + j + 1) → Module.End (Trunc M) (TPow (Trunc M) (Fin N → Trunc M) (p + j + 2))}
    (hε : ∀ i, liftEnd (Trunc.res hM).toRingHom N (p + j + 2) (ε i) = cupS ℚ t N (p + j) i)
    {f : Module.End (Trunc M) (TPow (Trunc M) (Fin N → Trunc M) (p + 2))}
    (h : closeL ε (p + 1) * up (Trunc M) N p j (f * adjOp f) * closeR ε (p + 1) = 0) :
    ∀ a : ℕ, 2 * a ≤ M + 1 → ∃ y, f = Trunc.h M ^ a • y
  | 0, _ => ⟨f, by rw [pow_zero, one_smul]⟩
  | a + 1, ha => by
    obtain ⟨y, rfl⟩ := half_order hM hj hε h a (by omega)
    have h1 : (Trunc.h M ^ (2 * a)) • (closeL ε (p + 1) * up (Trunc M) N p j (y * adjOp y) *
        closeR ε (p + 1)) = 0 := by
      rw [← h, adjOp_smul, smul_mul_smul_comm, ← pow_add, ← two_mul, map_smul, mul_smul_comm,
        smul_mul_assoc]
    obtain ⟨x, hx⟩ := exists_smul_of_coeff (c := Trunc.h M) (x := closeL ε (p + 1) *
        up (Trunc M) N p j (y * adjOp y) * closeR ε (p + 1)) fun i l => by
      have h2 := congrArg (coeffEnd (Trunc M) N _ i l) h1
      rw [map_smul, map_zero, smul_eq_mul] at h2
      obtain ⟨w, hw⟩ := Trunc.dvd_of_pow_mul (by omega) h2
      exact ⟨Trunc.h M ^ (M - 2 * a - 1) * w, by
        rw [hw, ← mul_assoc, ← pow_succ']; congr 2; omega⟩
    let σ := (Trunc.res hM).toRingHom
    have hσ : σ (Trunc.h M) = 0 := Trunc.lift_h _
    have h3 := congrArg (liftEnd σ N (p + j + 2)) hx
    have hc : (fun i => liftEnd σ N (p + j + 2) (ε i)) =
        fun i : Fin (p + j + 1) => cupS ℚ t N (p + j) i := funext hε
    rw [liftEnd_smul, hσ, zero_smul, map_mul, map_mul, map_closeL, map_closeR, hc, liftEnd_up,
      map_mul, liftEnd_adjOp] at h3
    have h4 := op_eq_zero_of_close ht hN hj h3
    obtain ⟨y', hy'⟩ := exists_smul_of_coeff (c := Trunc.h M) (x := y) fun i l => by
      have h5 := congrArg (coeffEnd ℚ N _ i l) h4
      rw [coeffEnd_liftEnd, map_zero] at h5
      exact Trunc.dvd_of_res hM h5
    exact ⟨y', by rw [hy', smul_smul, ← pow_succ]⟩

end HalfOrder

end QOU.KohnoBCD.BMWTensor
