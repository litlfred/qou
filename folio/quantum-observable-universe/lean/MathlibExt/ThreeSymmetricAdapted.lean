import MathlibExt.ThreeSymmetricEinstein

/-!
# Adapted bases exist

A nearly Kähler structure `(g, J)` of real dimension 6 that is not Kähler has an adapted basis at
each point: a unitary basis `e₀, e₁, e₂, J e₀, J e₁, J e₂` with `P e₀ e₁ = μ e₂`, `P e₁ e₂ = μ e₀`,
`P e₂ e₀ = μ e₁` and `μ > 0` (`exists_isAdapted`). Here `P x y = (∇_x J) y`. The other files of this
series take such a basis (`IsAdapted`) as a hypothesis.

The proof takes a unit vector `e₀`, a unit vector `e₁` orthogonal to `e₀` and `J e₀`, and a unit
vector `z` orthogonal to these and to `J e₁`. The vector `P e₀ e₁` lies in the plane of `z` and
`J z`, and `e₂` is the unit vector in its direction. If `P e₀ e₁` were zero, then `P` would be zero.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Section 2.
-/

namespace MathlibExt.ThreeSymmetric

open Module

variable {V : Type*} [AddCommGroup V] [Module ℝ V] {g : LinearMap.BilinForm ℝ V}
  {J : Module.End ℝ V} {P : V →ₗ[ℝ] V →ₗ[ℝ] V}

/-- A unit vector orthogonal to fewer vectors than the dimension. -/
theorem exists_unit_orth [FiniteDimensional ℝ V] (hpos : ∀ x, x ≠ 0 → 0 < g x x) {m : ℕ}
    (u : Fin m → V) (hm : m < finrank ℝ V) : ∃ z, g z z = 1 ∧ ∀ i, g (u i) z = 0 := by
  have hk := LinearMap.ker_ne_bot_of_finrank_lt (f := LinearMap.pi fun i => g (u i))
    (by rwa [finrank_fin_fun])
  obtain ⟨z, hz, hz0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hk
  have h1 := hpos z hz0
  refine ⟨(√(g z z))⁻¹ • z, ?_, fun i => ?_⟩
  · rw [map_smul, map_smul, LinearMap.smul_apply, smul_eq_mul, smul_eq_mul, ← mul_assoc, ← mul_inv,
      Real.mul_self_sqrt h1.le, inv_mul_cancel₀ h1.ne']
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
    ∃ b : Basis (Fin 3 ⊕ Fin 3) ℝ V, IsAdapted g J P (g (P (e 0) (e 1)) (e 2)) b := by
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
  refine ⟨b, fun i => ?_, fun s t => ?_, ?_, ?_, ?_⟩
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
  have JJ : ∀ x y, g (J x) (J y) = g x y := fun x y => by rw [hgJ, hJ, map_neg, neg_neg]
  obtain ⟨x, hx, -⟩ := exists_unit_orth hpos ![] (by omega)
  obtain ⟨y, hy, hy'⟩ := exists_unit_orth hpos ![x, J x] (by omega)
  obtain ⟨z, hz, hz'⟩ := exists_unit_orth hpos ![x, J x, y, J y] (by omega)
  have y0 : g x y = 0 := hy' 0
  have y1 : g (J x) y = 0 := hy' 1
  have a0 : g x z = 0 := hz' 0
  have a1 : g (J x) z = 0 := hz' 1
  have a2 : g y z = 0 := hz' 2
  have a3 : g (J y) z = 0 := hz' 3
  have flipJ : ∀ {u v}, g (J u) v = 0 → g u (J v) = 0 := fun {u v} h => by
    rw [hgJ] at h; linarith
  obtain ⟨α, hα⟩ : ∃ α, g (P x y) z = α := ⟨_, rfl⟩
  obtain ⟨β, hβ⟩ : ∃ β, g (P x y) (J z) = β := ⟨_, rfl⟩
  by_cases h0 : α ^ 2 + β ^ 2 = 0
  · -- then `P` is zero
    have α0 : α = 0 := by nlinarith [sq_nonneg α, sq_nonneg β]
    have β0 : β = 0 := by nlinarith [sq_nonneg α, sq_nonneg β]
    obtain ⟨b, hb⟩ := isAdapted_of_frame hsymm hJ hgJ hP hPJ hPg h6 (e := ![x, y, z])
      (fun i => by fin_cases i <;> assumption) y0 y1 a0 a1 a2 a3 (hβ.trans β0)
    refine (hP0 ?_).elim
    have hP' : ∀ u v, P u v = 0 := fun u v => by
      by_contra hne
      have k := cross_cross hb hJ hgJ hP (fun w => (self_eq_neg ℝ V).1 (hP w w)) hPJ u u v
      rw [show g (P (![x, y, z] 0) (![x, y, z] 1)) (![x, y, z] 2) = 0 from hα.trans α0, sq,
        zero_mul, zero_smul] at k
      have k2 := hPg u (P u v) v
      rw [k, map_zero, LinearMap.zero_apply] at k2
      have := hpos _ hne
      linarith
    exact LinearMap.ext₂ hP'
  · have hq : 0 < α ^ 2 + β ^ 2 := lt_of_le_of_ne (by positivity) (Ne.symm h0)
    obtain ⟨μ, hμ, hμ2⟩ : ∃ μ, 0 < μ ∧ μ ^ 2 = α ^ 2 + β ^ 2 :=
      ⟨√(α ^ 2 + β ^ 2), Real.sqrt_pos.2 hq, Real.sq_sqrt hq.le⟩
    have hi : μ⁻¹ * μ = 1 := inv_mul_cancel₀ hμ.ne'
    let t := μ⁻¹ • (α • z + β • J z)
    have ht : ∀ u, g u z = 0 → g u (J z) = 0 → g u t = 0 := fun u h1 h2 => by
      simp [t, h1, h2]
    have htt : g t t = 1 := by
      simp only [t, map_smul, map_add, LinearMap.smul_apply, LinearMap.add_apply, smul_eq_mul, hz,
        JJ, s0, hsymm (J z) z]
      linear_combination (-μ⁻¹ ^ 2) * hμ2 + (μ⁻¹ * μ + 1) * hi
    have hJt : J t = μ⁻¹ • (α • J z - β • z) := by
      simp only [t, map_smul, map_add, hJ]; module
    obtain ⟨b, hb⟩ := isAdapted_of_frame hsymm hJ hgJ hP hPJ hPg h6 (e := ![x, y, t])
      (fun i => by fin_cases i <;> assumption) y0 y1 (ht _ a0 (flipJ a1))
      (ht _ a1 ((JJ x z).trans a0)) (ht _ a2 (flipJ a3)) (ht _ a3 ((JJ y z).trans a2)) (by
        change g (P x y) (J t) = 0
        rw [hJt]
        simp only [map_smul, map_sub, smul_eq_mul, hα, hβ]; ring)
    refine ⟨μ, hμ, b, ?_⟩
    convert hb using 1
    change μ = g (P x y) t
    simp only [t, map_smul, map_add, smul_eq_mul, hα, hβ]
    linear_combination μ⁻¹ * hμ2 - μ * hi

end MathlibExt.ThreeSymmetric
