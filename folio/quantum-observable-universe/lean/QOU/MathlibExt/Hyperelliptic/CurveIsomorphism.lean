import QOU.MathlibExt.Hyperelliptic.Iterate

/-!
# An automorphism over the line is a curve isomorphism

If `w² f = P` in `k(x)` with `f` squarefree and `deg P ≤ n ≤ deg f + 1`, then `w` is a
constant.  With `P = F(a x + b, c x + d)`, this makes an automorphism of `y² = f(x)` that
preserves `k(x)` an isomorphism `(M, e)` of the binary form `F`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

namespace RiemannRoch.Hyperelliptic

open Polynomial

variable {k : Type*} [Field k]

/-- **A square factor of a squarefree discriminant is constant.** -/
theorem const_of_sq_mul {f P : k[X]} (hf : f ≠ 0) (hsf : Squarefree f) {n : ℕ}
    (hP : P.natDegree ≤ n) (hn : n ≤ f.natDegree + 1) {w : RatFunc k}
    (hw : w ^ 2 * algebraMap k[X] (RatFunc k) f = algebraMap k[X] (RatFunc k) P) :
    ∃ e : k, w = algebraMap k (RatFunc k) e := by
  have hinj := IsFractionRing.injective k[X] (RatFunc k)
  have hden : algebraMap k[X] (RatFunc k) w.denom ≠ 0 := by
    rw [Ne, map_eq_zero_iff _ hinj]; exact w.denom_ne_zero
  have hw' : w.num ^ 2 * f = w.denom ^ 2 * P := by
    apply hinj
    rw [← RatFunc.num_div_denom w] at hw
    rw [div_pow] at hw
    field_simp at hw
    simpa [map_mul, map_pow] using hw
  have hdvd : w.denom ^ 2 ∣ f := by
    have h1 : w.denom ^ 2 ∣ w.num ^ 2 * f := ⟨P, hw'⟩
    exact (RatFunc.isCoprime_num_denom w).symm.pow.dvd_of_dvd_mul_left h1
  have hu : w.denom = 1 :=
    (RatFunc.monic_denom w).isUnit_iff.1 (hsf _ (by rwa [sq] at hdvd))
  rw [hu, one_pow, one_mul] at hw'
  by_cases h0 : w.num = 0
  · refine ⟨0, ?_⟩
    rw [← RatFunc.num_div_denom w, h0, map_zero, zero_div, map_zero]
  have hdeg : w.num.natDegree = 0 := by
    have := congrArg natDegree hw'
    rw [natDegree_mul (pow_ne_zero _ h0) hf, natDegree_pow] at this
    omega
  refine ⟨w.num.coeff 0, ?_⟩
  conv_lhs => rw [← RatFunc.num_div_denom w, hu, map_one, div_one,
    eq_C_of_natDegree_eq_zero hdeg, RatFunc.algebraMap_C]
  rfl

open BraidKnotOctonion.HyperellipticZ5

theorem natDegree_dehom_le {n : ℕ} {G : MvPolynomial (Fin 2) k} (hG : G.IsHomogeneous n) :
    (dehom G).natDegree ≤ n := by
  obtain ⟨c, rfl⟩ := exists_coeff hG
  rw [dehom_sum]
  refine natDegree_sum_le_of_forall_le _ _ fun i hi => ?_
  exact (natDegree_C_mul_X_pow_le _ _).trans (Nat.lt_succ_iff.1 (Finset.mem_range.1 hi))

variable {L : Type*} [Field L] [Algebra k L]

/-- `F(p/q, 1) q^n = F(p, q)` for a form of degree `n`. -/
theorem aeval_div {n : ℕ} {G : MvPolynomial (Fin 2) k} (hG : G.IsHomogeneous n) (p : L)
    {q : L} (hq : q ≠ 0) :
    MvPolynomial.aeval ![p / q, 1] G * q ^ n = MvPolynomial.aeval ![p, q] G := by
  obtain ⟨c, rfl⟩ := exists_coeff hG
  simp only [map_sum, map_mul, map_pow, MvPolynomial.aeval_C, MvPolynomial.aeval_X,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one, one_pow, mul_one,
    Finset.sum_mul]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hi' : i ≤ n := Nat.lt_succ_iff.1 (Finset.mem_range.1 hi)
  obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hi'
  rw [Nat.add_sub_cancel_left, div_pow, pow_add, div_eq_mul_inv]
  linear_combination ((algebraMap k L) (c i) * p ^ i * q ^ t) * mul_inv_cancel₀ (pow_ne_zero i hq)

/-- `φ (F(x, 1)) = F(φ x, 1)`. -/
theorem algHom_dehom (φ : k[X] →ₐ[k] L) (G : MvPolynomial (Fin 2) k) :
    φ (dehom G) = MvPolynomial.aeval ![φ X, 1] G := by
  rw [dehom, ← AlgHom.comp_apply, MvPolynomial.comp_aeval]
  congr 2
  ext i
  fin_cases i <;> simp

theorem dehom_subst (a b c d : k) (G : MvPolynomial (Fin 2) k) :
    dehom (subst a b c d G) = MvPolynomial.aeval ![C a * X + C b, C c * X + C d] G := by
  rw [subst, ← AlgHom.comp_apply, MvPolynomial.comp_aeval]
  congr 2
  ext i
  fin_cases i <;> simp [dehom, Polynomial.algebraMap_eq]


theorem algHom_aeval {L' : Type*} [CommRing L'] [Algebra k L'] (φ : k[X] →ₐ[k] L')
    (v : Fin 2 → k[X]) (G : MvPolynomial (Fin 2) k) :
    φ (MvPolynomial.aeval v G) = MvPolynomial.aeval (fun i => φ (v i)) G := by
  rw [← AlgHom.comp_apply, MvPolynomial.comp_aeval]

end RiemannRoch.Hyperelliptic

namespace RiemannRoch.Hyperelliptic

open Polynomial BraidKnotOctonion.HyperellipticZ5

variable {k : Type*} [Field k]

theorem isRational_X : IsRational k (RatFunc.X : RatFunc k) where
  trans := RatFunc.transcendental_X
  gen := by
    rw [eq_top_iff]
    intro u _
    rw [← RatFunc.num_div_denom u]
    have hm : ∀ p : k[X], algebraMap k[X] (RatFunc k) p ∈
        IntermediateField.adjoin k {(RatFunc.X : RatFunc k)} := fun p => by
      rw [← RatFunc.aeval_X_left_eq_algebraMap]
      exact IntermediateField.algebra_adjoin_le_adjoin k _
        (Polynomial.aeval_mem_adjoin_singleton k _)
    exact div_mem (hm _) (hm _)

variable {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]

theorem exists_decomp (hd : Module.finrank (RatFunc k) F = 2) {y : F}
    (hy : y ∉ Set.range (algebraMap (RatFunc k) F)) (z : F) :
    ∃ u v : RatFunc k, z = algebraMap (RatFunc k) F u + algebraMap (RatFunc k) F v * y := by
  obtain ⟨pb, hgen, hdim⟩ := exists_powerBasis_of_finrank_two hd hy
  let b := pb.basis.reindex (finCongr hdim)
  have hb : ∀ i, b i = y ^ (i : ℕ) := fun i => by
    simp [b, Module.Basis.reindex_apply, PowerBasis.coe_basis, hgen]
  refine ⟨b.repr z 0, b.repr z 1, ?_⟩
  conv_lhs => rw [← b.sum_repr z]
  rw [Fin.sum_univ_two, hb, hb]
  simp [Algebra.smul_def]


/-- **An automorphism of `y² = F(x, 1)` over the line is a curve isomorphism** `(M, e)` of
the binary form `F`, with `σ x = (a x + b)/(c x + d)` and `σ y = e y / (c x + d)^(g+1)`. -/
theorem exists_curveIso [DecidableEq k] (h2 : (2 : k) ≠ 0)
    (hd : Module.finrank (RatFunc k) F = 2) {y : F} {f : k[X]} (hf : f ≠ 0)
    (hsf : Squarefree f) (hy : y ^ 2 = algebraMap k[X] F f)
    (hyL : y ∉ Set.range (algebraMap (RatFunc k) F)) {g : ℕ} {G : MvPolynomial (Fin 2) k}
    (hG : G.IsHomogeneous (2 * g + 2)) (hGf : dehom G = f) (hn : 2 * g + 2 ≤ f.natDegree + 1)
    (σ : F ≃ₐ[k] F) (τ : RatFunc k ≃ₐ[k] RatFunc k)
    (hτ : ∀ u, σ (algebraMap (RatFunc k) F u) = algebraMap (RatFunc k) F (τ u)) :
    ∃ φ : CurveIso G G,
      algebraMap k F φ.c * algebraMap (RatFunc k) F RatFunc.X + algebraMap k F φ.d ≠ 0 ∧
      σ (algebraMap (RatFunc k) F RatFunc.X) *
          (algebraMap k F φ.c * algebraMap (RatFunc k) F RatFunc.X + algebraMap k F φ.d) =
        algebraMap k F φ.a * algebraMap (RatFunc k) F RatFunc.X + algebraMap k F φ.b ∧
      σ y * (algebraMap k F φ.c * algebraMap (RatFunc k) F RatFunc.X +
          algebraMap k F φ.d) ^ (g + 1) = algebraMap k F φ.e * y := by
  set L := RatFunc k
  have hinjF := (algebraMap L F).injective
  have hinjL := IsFractionRing.injective k[X] L
  obtain ⟨a, b, c, d, hdet, hq, hM⟩ := exists_mobius isRational_X τ
  set QL := algebraMap k L c * RatFunc.X + algebraMap k L d
  set PL := algebraMap k L a * RatFunc.X + algebraMap k L b
  set P := dehom (subst a b c d G)
  -- `τ f · Q^n = F(a x + b, c x + d)`
  have hτf : τ (algebraMap k[X] L f) * QL ^ (2 * g + 2) = algebraMap k[X] L P := by
    have e1 : τ (algebraMap k[X] L f) =
        ((τ : L →ₐ[k] L).comp (IsScalarTower.toAlgHom k k[X] L)) (dehom G) := by
      rw [hGf]; rfl
    rw [e1, algHom_dehom, AlgHom.comp_apply, IsScalarTower.toAlgHom_apply, RatFunc.algebraMap_X]
    (try simp only [AlgHom.coe_coe])
    erw [hM]; rw [aeval_div hG _ hq]
    have e2 : algebraMap k[X] L P = (IsScalarTower.toAlgHom k k[X] L) P := rfl
    rw [e2, show P = dehom (subst a b c d G) from rfl, dehom_subst, algHom_aeval]
    have hv : (fun i => (IsScalarTower.toAlgHom k k[X] L) (![C a * X + C b, C c * X + C d] i)) =
        ![PL, QL] := by
      funext i
      fin_cases i <;> simp [IsScalarTower.toAlgHom_apply, RatFunc.algebraMap_C, QL, PL] <;> rfl
    rw [hv]
  -- `σ y = v y`
  have hy0 : y ≠ 0 := fun h => hyL ⟨0, by rw [h, map_zero]⟩
  obtain ⟨u, v, huv⟩ := exists_decomp hd hyL (σ y)
  have hsq : σ y ^ 2 = algebraMap L F (τ (algebraMap k[X] L f)) := by
    rw [← map_pow, hy, IsScalarTower.algebraMap_apply k[X] L F, hτ]
  have h2F : (2 : F) ≠ 0 := by
    have := (_root_.map_ne_zero (algebraMap k F)).2 h2; rwa [map_ofNat] at this
  have h2L : (2 : L) ≠ 0 := by
    have := (_root_.map_ne_zero (algebraMap k L)).2 h2; rwa [map_ofNat] at this
  have hu : u = 0 := by
    by_contra hu
    have hv : v ≠ 0 := by
      intro hv
      rw [hv, map_zero, zero_mul, add_zero] at huv
      apply hyL
      refine ⟨τ.symm u, σ.injective ?_⟩
      rw [hτ, AlgEquiv.apply_symm_apply, huv]
    apply hyL
    refine ⟨(τ (algebraMap k[X] L f) - u ^ 2 - v ^ 2 * algebraMap k[X] L f) / (2 * u * v), ?_⟩
    have huv0 : algebraMap L F (2 * u * v) ≠ 0 :=
      (_root_.map_ne_zero _).2 (mul_ne_zero (mul_ne_zero h2L hu) hv)
    rw [map_div₀, div_eq_iff huv0]
    rw [huv] at hsq
    rw [IsScalarTower.algebraMap_apply k[X] L F] at hy
    simp only [map_sub, map_mul, map_pow, map_ofNat]
    linear_combination -hsq + algebraMap L F v ^ 2 * hy
  rw [hu, map_zero, zero_add] at huv
  -- `(v Q^(g+1))² f = P`
  have hQ0 : QL ≠ 0 := hq
  have hvf : (v * QL ^ (g + 1)) ^ 2 * algebraMap k[X] L f = algebraMap k[X] L P := by
    rw [← hτf]
    have : v ^ 2 * algebraMap k[X] L f = τ (algebraMap k[X] L f) := by
      apply hinjF
      rw [map_mul, map_pow, ← hsq, huv, IsScalarTower.algebraMap_apply k[X] L F] at *
      rw [← hy]; ring
    rw [← this]; ring
  obtain ⟨e, he⟩ := const_of_sq_mul hf hsf
    (natDegree_dehom_le (subst_isHomogeneous a b c d hG)) hn hvf
  have hP : P = C (e ^ 2) * f := by
    apply hinjL
    rw [← hvf, he, map_mul, ← map_pow, RatFunc.algebraMap_C]
    rfl
  have hsub : subst a b c d G = MvPolynomial.C (e ^ 2) * G := by
    refine eq_of_dehom_eq (subst_isHomogeneous a b c d hG) ?_ ?_
    · have := (MvPolynomial.isHomogeneous_C (Fin 2) (e ^ 2)).mul hG
      rwa [zero_add] at this
    · rw [show dehom (subst a b c d G) = P from rfl, hP, map_mul, hGf]; simp [dehom]
  have he0 : e ≠ 0 := by
    rintro rfl
    rw [map_zero, mul_eq_zero] at he
    rcases he with hv | hv
    · rw [hv, map_zero, zero_mul] at huv
      exact hy0 (σ.injective (by rw [huv, map_zero]))
    · exact hQ0 (pow_eq_zero_iff (by omega) |>.1 hv)
  have hQF : algebraMap k F c * algebraMap L F RatFunc.X + algebraMap k F d =
      algebraMap L F QL := by
    simp only [QL, map_add, map_mul, ← IsScalarTower.algebraMap_apply]
  have hPF : algebraMap k F a * algebraMap L F RatFunc.X + algebraMap k F b =
      algebraMap L F PL := by
    simp only [PL, map_add, map_mul, ← IsScalarTower.algebraMap_apply]
  refine ⟨⟨a, b, c, d, e, Ne.isUnit hdet, Ne.isUnit he0, hsub⟩, ?_, ?_, ?_⟩
  · show algebraMap k F c * algebraMap L F RatFunc.X + algebraMap k F d ≠ 0
    rw [hQF]; exact (_root_.map_ne_zero _).2 hQ0
  · show σ (algebraMap L F RatFunc.X) *
      (algebraMap k F c * algebraMap L F RatFunc.X + algebraMap k F d) =
      algebraMap k F a * algebraMap L F RatFunc.X + algebraMap k F b
    rw [hQF, hPF, hτ, hM, ← map_mul, div_mul_cancel₀ _ hQ0]
  · show σ y * (algebraMap k F c * algebraMap L F RatFunc.X + algebraMap k F d) ^ (g + 1) =
      algebraMap k F e * y
    rw [hQF, huv, IsScalarTower.algebraMap_apply k L F e, ← he]
    simp only [map_mul, map_pow]; ring

end RiemannRoch.Hyperelliptic
