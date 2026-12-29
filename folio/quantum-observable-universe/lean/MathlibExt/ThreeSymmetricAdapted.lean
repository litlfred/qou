import MathlibExt.ThreeSymmetricEinstein

/-!
# Adapted bases exist

A nearly Kähler structure `(g, J)` of real dimension 6 that is not Kähler has an adapted basis at
each point: a unitary basis `e₀, e₁, e₂, J e₀, J e₁, J e₂` with `P e₀ e₁ = μ e₂`, `P e₁ e₂ = μ e₀`,
`P e₂ e₀ = μ e₁` and `μ > 0` (`exists_isAdapted`). Here `P x y = (∇_x J) y`. The other files of this
series take such a basis (`IsAdapted`) as a hypothesis.

The proof takes a unit vector `e₀` and a unit vector `e₁` orthogonal to `e₀` and `J e₀`. The vector
`P e₀ e₁` is orthogonal to `e₀, J e₀, e₁, J e₁`, and `e₂` is the unit vector in its direction. If
`P e₀ e₁` were zero, then `P` would be zero.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Section 2.
-/

namespace MathlibExt.ThreeSymmetric

open Module

variable {V : Type*} [AddCommGroup V] [Module ℝ V] {g : LinearMap.BilinForm ℝ V}
  {J : Module.End ℝ V} {P : V →ₗ[ℝ] V →ₗ[ℝ] V}

/-- The inner product of a positive form. -/
@[reducible] def coreOfForm (B : LinearMap.BilinForm ℝ V) (hB : ∀ x y, B x y = B y x)
    (hpos : ∀ x, x ≠ 0 → 0 < B x x) : InnerProductSpace.Core ℝ V where
  inner x y := B x y
  conj_inner_symm x y := hB y x
  re_inner_nonneg x := by
    by_cases h : x = 0
    · simp [h]
    · exact (hpos x h).le
  add_left x y z := by simp
  smul_left x y r := by simp
  definite x h := by
    by_contra hx
    exact (hpos x hx).ne' h

/-- Every nonzero vector has a positive multiple of length one. -/
theorem exists_unit_smul (hB : ∀ x y, g x y = g y x) (hpos : ∀ x, x ≠ 0 → 0 < g x x) {x : V}
    (hx : x ≠ 0) : ∃ c : ℝ, 0 < c ∧ c * (c * g x x) = 1 := by
  letI := (coreOfForm g hB hpos).toNormedAddCommGroup
  letI := InnerProductSpace.ofCore (coreOfForm g hB hpos).toCore
  have h1 : ‖x‖ ≠ 0 := norm_ne_zero_iff.2 hx
  refine ⟨‖x‖⁻¹, inv_pos.2 (norm_pos_iff.2 hx), ?_⟩
  have h2 : g x x = ‖x‖ ^ 2 := real_inner_self_eq_norm_sq x
  rw [h2, sq, inv_mul_cancel_left₀ h1, inv_mul_cancel₀ h1]

/-- A unit vector orthogonal to fewer vectors than the dimension. -/
theorem exists_unit_orth [FiniteDimensional ℝ V] (hB : ∀ x y, g x y = g y x)
    (hpos : ∀ x, x ≠ 0 → 0 < g x x) {m : ℕ} (u : Fin m → V) (hm : m < finrank ℝ V) :
    ∃ z, g z z = 1 ∧ ∀ i, g (u i) z = 0 := by
  have hk := LinearMap.ker_ne_bot_of_finrank_lt (f := LinearMap.pi fun i => g (u i))
    (by rwa [finrank_fin_fun])
  obtain ⟨z, hz, hz0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hk
  obtain ⟨c, -, hc⟩ := exists_unit_smul hB hpos hz0
  refine ⟨c • z, ?_, fun i => ?_⟩
  · rw [map_smul, map_smul, LinearMap.smul_apply, smul_eq_mul, smul_eq_mul, hc]
  · have : g (u i) z = 0 := congrFun hz i
    rw [map_smul, this, smul_zero]

variable (hsymm : ∀ x y, g x y = g y x) (hJ : ∀ x, J (J x) = -x)
  (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hP : ∀ x y, P x y = -P y x)
  (hPJ : ∀ x y, P x (J y) = -J (P x y)) (hPg : ∀ x y z, g (P x y) z = -g (P x z) y)

include hsymm hJ hgJ hP hPJ hPg in
/-- A unitary frame in which `P e₀ e₁` has no component along `J e₂` is adapted. -/
theorem isAdapted_of_frame [FiniteDimensional ℝ V] (h6 : finrank ℝ V = 6) {e : Fin 3 → V}
    (h1 : ∀ i, g (e i) (e i) = 1) (h01 : g (e 0) (e 1) = 0) (h01' : g (J (e 0)) (e 1) = 0)
    (h02 : g (e 0) (e 2) = 0) (h02' : g (J (e 0)) (e 2) = 0) (h12 : g (e 1) (e 2) = 0)
    (h12' : g (J (e 1)) (e 2) = 0) (h0 : g (P (e 0) (e 1)) (J (e 2)) = 0) :
    ∃ b : Basis (Fin 3 ⊕ Fin 3) ℝ V, IsAdapted g J P (g (P (e 0) (e 1)) (e 2)) b ∧
      ∀ i, b (Sum.inl i) = e i := by
  have s0 : ∀ x, g x (J x) = 0 := fun x => by have := hgJ x x; rw [hsymm] at this; linarith
  have ee : ∀ i j, g (e i) (e j) = if i = j then 1 else 0 := fun i j => by
    fin_cases i <;> fin_cases j <;>
      simp [h1, h01, h02, h12, hsymm (e 1) (e 0), hsymm (e 2) (e 0), hsymm (e 2) (e 1)]
  have eJ : ∀ i j, g (e i) (J (e j)) = 0 := fun i j => by
    have k : ∀ x y, g (J x) y = 0 → g x (J y) = 0 ∧ g y (J x) = 0 := fun x y h =>
      ⟨by rw [hgJ] at h; linarith, by rw [hsymm, h]⟩
    fin_cases i <;> fin_cases j
    exacts [s0 _, (k _ _ h01').1, (k _ _ h02').1, (k _ _ h01').2, s0 _, (k _ _ h12').1,
      (k _ _ h02').2, (k _ _ h12').2, s0 _]
  have JJ : ∀ x y, g (J x) (J y) = g x y := fun x y => by rw [hgJ, hJ, map_neg, neg_neg]
  let v : Fin 3 ⊕ Fin 3 → V := Sum.elim e fun i => J (e i)
  have orth : ∀ s t, g (v s) (v t) = if s = t then 1 else 0 := by
    rintro (i | i) (j | j)
    · simpa [v] using ee i j
    · simpa [v] using eJ i j
    · simpa [v, hsymm (J (e i))] using eJ j i
    · simpa [v, JJ] using ee i j
  have hli : LinearIndependent ℝ v := by
    rw [Fintype.linearIndependent_iff]
    intro c hc s
    have := congrArg (g (v s)) hc
    rw [map_sum, map_zero, Finset.sum_eq_single s, map_smul, orth, if_pos rfl, smul_eq_mul,
      mul_one] at this
    · exact this
    · intro t _ ht
      rw [map_smul, orth, if_neg ht.symm, smul_zero]
    · exact fun h => (h (Finset.mem_univ _)).elim
  let b := basisOfLinearIndependentOfCardEqFinrank hli (by rw [h6]; rfl)
  have hb : ∀ s, b s = v s := fun s => by simp [b]
  -- a vector is known from its products with the frame
  have ext : ∀ x y, (∀ i, g x (e i) = g y (e i)) → (∀ i, g x (J (e i)) = g y (J (e i))) → x = y :=
    fun x y hx hy => by
      have k : ∀ s, g (b s) (x - y) = 0 := fun s => by
        rw [hb, map_sub, sub_eq_zero, hsymm _ x, hsymm _ y]
        rcases s with i | i
        · exact hx i
        · exact hy i
      have : x - y = 0 := by
        rw [← b.sum_repr (x - y)]
        refine Finset.sum_eq_zero fun s _ => ?_
        have h2 := k s
        rw [← b.sum_repr (x - y), map_sum, Finset.sum_eq_single s, map_smul, hb, orth, if_pos rfl,
          smul_eq_mul, mul_one] at h2
        · rw [h2, zero_smul]
        · intro t _ ht
          rw [map_smul, hb, hb, orth, if_neg ht.symm, smul_zero]
        · exact fun h => (h (Finset.mem_univ _)).elim
      exact sub_eq_zero.1 this
  -- the symmetries of `g (P x y) z`
  have cyc : ∀ x y z, g (P x y) z = g (P y z) x := fun x y z => by
    rw [hPg y z x, hP y x, map_neg, LinearMap.neg_apply, neg_neg]
  have tJ : ∀ x y z, g (P x y) (J z) = g (P x (J y)) z := fun x y z => by
    rw [hPJ, map_neg, LinearMap.neg_apply, hgJ, neg_neg]
  have z2 : ∀ x y, g (P x y) y = 0 := fun x y => by have := hPg x y y; linarith
  have z1 : ∀ x y, g (P x y) x = 0 := fun x y => by
    rw [hP, map_neg, LinearMap.neg_apply, z2, neg_zero]
  have z2' : ∀ x y, g (P x y) (J y) = 0 := fun x y => by
    have := hPg x y (J y); rw [← tJ] at this; linarith
  have z1' : ∀ x y, g (P x y) (J x) = 0 := fun x y => by
    rw [hP, map_neg, LinearMap.neg_apply, z2', neg_zero]
  obtain ⟨μ, hμ⟩ : ∃ μ, g (P (e 0) (e 1)) (e 2) = μ := ⟨_, rfl⟩
  have m1 : g (P (e 1) (e 2)) (e 0) = μ := by rw [← cyc, hμ]
  have m2 : g (P (e 2) (e 0)) (e 1) = μ := by rw [← cyc, m1]
  have n1 : g (P (e 1) (e 2)) (J (e 0)) = 0 := by rw [tJ, ← cyc, h0]
  have n2 : g (P (e 2) (e 0)) (J (e 1)) = 0 := by rw [tJ, ← cyc, n1]
  have bl : ∀ i, b (Sum.inl i) = e i := fun i => hb _
  refine ⟨b, ⟨fun i => ?_, fun s t => ?_, ?_, ?_, ?_⟩, bl⟩
  · rw [hb, hb]; rfl
  · rw [hb, hb, orth]
  · rw [bl, bl, bl, hμ]
    refine ext _ _ (fun i => ?_) fun i => ?_ <;> rw [map_smul, LinearMap.smul_apply] <;>
      fin_cases i <;> simp [ee, eJ, z1, z2, z1', z2', hμ, h0]
  · rw [bl, bl, bl, hμ]
    refine ext _ _ (fun i => ?_) fun i => ?_ <;> rw [map_smul, LinearMap.smul_apply] <;>
      fin_cases i <;> simp [ee, eJ, z1, z2, z1', z2', m1, n1]
  · rw [bl, bl, bl, hμ]
    refine ext _ _ (fun i => ?_) fun i => ?_ <;> rw [map_smul, LinearMap.smul_apply] <;>
      fin_cases i <;> simp [ee, eJ, z1, z2, z1', z2', m2, n2]

include hsymm hJ hgJ hP hPJ hPg in
/-- **A nearly Kähler structure of dimension 6 that is not Kähler has an adapted basis.** -/
theorem exists_isAdapted [FiniteDimensional ℝ V] (h6 : finrank ℝ V = 6)
    (hpos : ∀ x, x ≠ 0 → 0 < g x x) (hP0 : P ≠ 0) :
    ∃ μ : ℝ, 0 < μ ∧ ∃ b : Basis (Fin 3 ⊕ Fin 3) ℝ V, IsAdapted g J P μ b := by
  have s0 : ∀ x, g x (J x) = 0 := fun x => by have := hgJ x x; rw [hsymm] at this; linarith
  obtain ⟨x, hx, -⟩ := exists_unit_orth hsymm hpos ![] (by omega)
  obtain ⟨y, hy, hy'⟩ := exists_unit_orth hsymm hpos ![x, J x] (by omega)
  have y0 : g x y = 0 := hy' 0
  have y1 : g (J x) y = 0 := hy' 1
  by_cases h0 : P x y = 0
  · -- then `P` is zero
    obtain ⟨z, hz, hz'⟩ := exists_unit_orth hsymm hpos ![x, J x, y, J y] (by omega)
    obtain ⟨b, hb, -⟩ := isAdapted_of_frame hsymm hJ hgJ hP hPJ hPg h6 (e := ![x, y, z])
      (fun i => by fin_cases i <;> assumption) y0 y1 (hz' 0) (hz' 1) (hz' 2) (hz' 3)
      (by change g (P x y) (J z) = 0; rw [h0]; simp)
    refine (hP0 ?_).elim
    have hP' : ∀ u v, P u v = 0 := fun u v => by
      by_contra hne
      have k := cross_cross hb hJ hgJ hP (fun w => by
        have h2 : (2 : ℝ) • P w w = 0 := by
          rw [two_smul]; exact add_eq_zero_iff_eq_neg.2 (hP w w)
        exact (smul_eq_zero.1 h2).resolve_left two_ne_zero) hPJ u u v
      rw [show g (P (![x, y, z] 0) (![x, y, z] 1)) (![x, y, z] 2) = 0 by
        change g (P x y) z = 0; rw [h0]; simp, sq, zero_mul, zero_smul] at k
      have k2 := hPg u (P u v) v
      rw [k, map_zero, LinearMap.zero_apply] at k2
      have := hpos _ hne
      linarith
    exact LinearMap.ext₂ hP'
  · -- the third vector has the direction of `P x y`
    obtain ⟨c, hc, hc1⟩ := exists_unit_smul hsymm hpos h0
    have z2 : ∀ x y, g y (P x y) = 0 := fun x y => by
      have := hPg x y y; rw [hsymm] at this; linarith
    have z1 : ∀ x y, g x (P x y) = 0 := fun x y => by rw [hP, map_neg, z2, neg_zero]
    have z2' : ∀ x y, g (J y) (P x y) = 0 := fun x y => by
      have h1 := hPg x y (J y)
      have h2 := hgJ (P x y) y
      rw [hPJ, map_neg, LinearMap.neg_apply] at h1
      rw [hsymm]; linarith
    have z1' : ∀ x y, g (J x) (P x y) = 0 := fun x y => by rw [hP, map_neg, z2', neg_zero]
    obtain ⟨b, hb, -⟩ := isAdapted_of_frame hsymm hJ hgJ hP hPJ hPg h6 (e := ![x, y, c • P x y])
      (fun i => by
        fin_cases i
        · exact hx
        · exact hy
        · change g (c • P x y) (c • P x y) = 1
          rw [map_smul, map_smul, LinearMap.smul_apply, smul_eq_mul, smul_eq_mul, hc1]) y0 y1
      (by change g x (c • P x y) = 0; rw [map_smul, z1, smul_zero])
      (by change g (J x) (c • P x y) = 0; rw [map_smul, z1', smul_zero])
      (by change g y (c • P x y) = 0; rw [map_smul, z2, smul_zero])
      (by change g (J y) (c • P x y) = 0; rw [map_smul, z2', smul_zero])
      (by change g (P x y) (J (c • P x y)) = 0; rw [map_smul, map_smul, s0, smul_zero])
    refine ⟨_, ?_, b, hb⟩
    change 0 < g (P x y) (c • P x y)
    rw [map_smul]
    exact mul_pos hc (hpos _ h0)

end MathlibExt.ThreeSymmetric
