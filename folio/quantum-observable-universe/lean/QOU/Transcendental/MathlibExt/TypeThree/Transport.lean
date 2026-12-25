import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# Moving weight with isometries

Let `M` be a `*`-algebra of operators on a Hilbert space and `ω` a vector. `Eig M ω c m` says that `m` is in `M` and
`⟨ω, m X ω⟩ = c ⟨ω, X m ω⟩` for all `X` in `M`. For the vector of a faithful normal state these are the eigenvectors of
the modular operator.

Let `(u, v)` run through finitely many pairs of isometries in `M` with `Eig M ω a u`, `Eig M ω b v`, such that
isometries with different places commute, also with the adjoints of each other (`IsPair`, `Indep`). For a projection
`e` in `M` that is near at `ω` to an operator which commutes with all of them, `norm_sq_le` bounds `‖e ω‖`
under the assumption that all the compressions `e v u* Q e` vanish, where `Q` is in the algebra that the projections
`u u*`, `v v*` generate. The bound tends to zero if the sum of the numbers `a` tends to infinity.
-/

set_option autoImplicit false

namespace TypeThree

open scoped ComplexConjugate InnerProductSpace

variable {K : Type*} [NormedAddCommGroup K] [InnerProductSpace ℂ K] [CompleteSpace K]

/-- `m` is an eigenvector for the functional `X ↦ ⟨ω, X ω⟩` on `M`. -/
def Eig (M : StarSubalgebra ℂ (K →L[ℂ] K)) (ω : K) (c : ℝ) (m : K →L[ℂ] K) : Prop :=
  m ∈ M ∧ ∀ X ∈ M, ⟪ω, (m * X) ω⟫_ℂ = c * ⟪ω, (X * m) ω⟫_ℂ

variable {M : StarSubalgebra ℂ (K →L[ℂ] K)} {ω : K} {a b c d : ℝ} {m n P Q R u v X e e' T : K →L[ℂ] K}

namespace Eig

theorem one : Eig M ω 1 1 := ⟨one_mem M, fun X _ => by simp⟩

theorem mul (hm : Eig M ω c m) (hn : Eig M ω d n) : Eig M ω (c * d) (m * n) :=
  ⟨mul_mem hm.1 hn.1, fun X hX => by
    rw [mul_assoc, hm.2 _ (mul_mem hn.1 hX), mul_assoc n, hn.2 _ (mul_mem hX hm.1), mul_assoc X]
    push_cast; ring⟩

theorem sub (hm : Eig M ω c m) (hn : Eig M ω c n) : Eig M ω c (m - n) :=
  ⟨sub_mem hm.1 hn.1, fun X hX => by
    rw [sub_mul, mul_sub, ContinuousLinearMap.sub_apply, ContinuousLinearMap.sub_apply, inner_sub_right,
      inner_sub_right, hm.2 X hX, hn.2 X hX]; ring⟩

theorem adj (hc : c ≠ 0) (hm : Eig M ω c m) : Eig M ω c⁻¹ (star m) :=
  ⟨star_mem hm.1, fun X hX => by
    have h1 := congrArg conj (hm.2 (star X) (star_mem hX))
    have h2 : ∀ Y : K →L[ℂ] K, conj ⟪ω, Y ω⟫_ℂ = ⟪ω, (star Y) ω⟫_ℂ := fun Y => by
      rw [inner_conj_symm, ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_right]
    rw [map_mul, h2, h2, Complex.conj_ofReal, star_mul, star_mul, star_star] at h1
    rw [h1, ← mul_assoc, ← Complex.ofReal_mul, inv_mul_cancel₀ hc, Complex.ofReal_one, one_mul]⟩

end Eig

/-- `‖X ω‖² = ⟨ω, X* X ω⟩`. -/
theorem norm_sq_apply (X : K →L[ℂ] K) (ω : K) : ((‖X ω‖ ^ 2 : ℝ) : ℂ) = ⟪ω, (star X * X) ω⟫_ℂ := by
  rw [ContinuousLinearMap.mul_apply, ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_right,
    inner_self_eq_norm_sq_to_K]
  push_cast; rfl

/-- An orthogonal projection, as an operator. -/
structure IsProj (P : K →L[ℂ] K) : Prop where
  sa : star P = P
  idem : P * P = P

theorem IsProj.compl (h : IsProj P) : IsProj (1 - P) :=
  ⟨by rw [star_sub, star_one, h.sa], by rw [mul_sub, sub_mul, sub_mul, h.idem]; simp⟩

theorem IsProj.mul (h : IsProj P) (h' : IsProj Q) (hc : Commute P Q) : IsProj (P * Q) :=
  ⟨by rw [star_mul, h.sa, h'.sa, hc.eq], by
    rw [mul_assoc, ← mul_assoc Q, ← hc.eq, mul_assoc, h'.idem, ← mul_assoc, h.idem]⟩

/-- The theorem of Pythagoras for a projection. -/
theorem IsProj.pythagoras (h : IsProj P) (x : K) : ‖x‖ ^ 2 = ‖P x‖ ^ 2 + ‖(1 - P) x‖ ^ 2 := by
  have h1 := norm_sq_apply P x
  have h2 := norm_sq_apply (1 - P) x
  have h3 := norm_sq_apply 1 x
  rw [h.sa, h.idem] at h1
  rw [h.compl.sa, h.compl.idem] at h2
  rw [star_one, one_mul] at h3
  have h4 : ⟪x, (1 : K →L[ℂ] K) x⟫_ℂ = ⟪x, P x⟫_ℂ + ⟪x, (1 - P) x⟫_ℂ := by
    rw [← inner_add_right, ← ContinuousLinearMap.add_apply, add_sub_cancel]
  rw [← h1, ← h2, ← h3] at h4
  exact_mod_cast h4

theorem IsProj.norm_le (h : IsProj P) (x : K) : ‖P x‖ ^ 2 ≤ ‖x‖ ^ 2 := by
  have := h.pythagoras x; have := sq_nonneg ‖(1 - P) x‖; linarith

/-- For a projection in the centralizer, `X ↦ ‖X ω‖²` is additive on the right. -/
theorem Eig.pythagoras (hP : Eig M ω 1 P) (h : IsProj P) (hX : X ∈ M) :
    ‖X ω‖ ^ 2 = ‖(X * P) ω‖ ^ 2 + ‖(X * (1 - P)) ω‖ ^ 2 := by
  have key : ∀ {R : K →L[ℂ] K}, Eig M ω 1 R → IsProj R → ((‖(X * R) ω‖ ^ 2 : ℝ) : ℂ) = ⟪ω, (star X * X * R) ω⟫_ℂ :=
    fun {R} hR hR' => by
      rw [norm_sq_apply, star_mul, hR'.sa, show R * star X * (X * R) = R * (star X * X * R) by simp only [mul_assoc],
        hR.2 _ (mul_mem (mul_mem (star_mem hX) hX) hR.1), Complex.ofReal_one, one_mul, mul_assoc _ R R, hR'.idem]
  have h1 := key hP h
  have h2 := key (Eig.one.sub hP) h.compl
  have h4 : ⟪ω, (star X * X) ω⟫_ℂ = ⟪ω, (star X * X * P) ω⟫_ℂ + ⟪ω, (star X * X * (1 - P)) ω⟫_ℂ := by
    rw [← inner_add_right, ← ContinuousLinearMap.add_apply, ← mul_add, add_sub_cancel, mul_one]
  rw [← h1, ← h2, ← norm_sq_apply] at h4
  exact_mod_cast h4

/-- Moving an eigenvector `x` past `X`: `‖X x ω‖² = c⁻¹ ‖X x x* ω‖²` if `x x*` is a projection. -/
theorem Eig.norm_mul (hc : c ≠ 0) (hx : Eig M ω c m) (hp : IsProj (m * star m)) (hX : X ∈ M) :
    ‖(X * m) ω‖ ^ 2 = c⁻¹ * ‖(X * (m * star m)) ω‖ ^ 2 := by
  have hs := hx.adj hc
  have hR : Eig M ω 1 (m * star m) := by have := hx.mul hs; rwa [mul_inv_cancel₀ hc] at this
  have hS := mul_mem (star_mem hX) hX
  have h1 : ((‖(X * m) ω‖ ^ 2 : ℝ) : ℂ) = (c⁻¹ : ℝ) * ⟪ω, (star X * X * (m * star m)) ω⟫_ℂ := by
    rw [norm_sq_apply, star_mul, show star m * star X * (X * m) = star m * (star X * X * m) by simp only [mul_assoc],
      hs.2 _ (mul_mem hS hx.1), mul_assoc _ m]
  have h2 : ((‖(X * (m * star m)) ω‖ ^ 2 : ℝ) : ℂ) = ⟪ω, (star X * X * (m * star m)) ω⟫_ℂ := by
    rw [norm_sq_apply, star_mul, hp.sa, show m * star m * star X * (X * (m * star m)) =
      (m * star m) * (star X * X * (m * star m)) by simp only [mul_assoc],
      hR.2 _ (mul_mem hS hR.1), Complex.ofReal_one, one_mul, mul_assoc _ (m * star m), hp.idem]
  rw [← h2] at h1
  exact_mod_cast h1

/-- A pair of isometries in `M` that commute, also with the adjoints of each other. The numbers `a`, `b` are their
eigenvalues, with quotients at most `C`. -/
structure IsPair (M : StarSubalgebra ℂ (K →L[ℂ] K)) (ω : K) (C : ℝ) (u v : K →L[ℂ] K) (a b : ℝ) : Prop where
  eu : Eig M ω a u
  ev : Eig M ω b v
  iu : star u * u = 1
  iv : star v * v = 1
  comm : Commute u v
  comm' : Commute (star u) v
  a0 : 0 < a
  b0 : 0 < b
  ab : a ≤ C * b
  ba : b ≤ C * a

/-- `u` commutes with `X` and with `X*`. -/
def Indep (u X : K →L[ℂ] K) : Prop := Commute u X ∧ Commute (star u) X

theorem Indep.mul {Y : K →L[ℂ] K} (h : Indep u X) (h' : Indep u Y) : Indep u (X * Y) :=
  ⟨h.1.mul_right h'.1, h.2.mul_right h'.2⟩

theorem Indep.one : Indep u 1 := ⟨Commute.one_right _, Commute.one_right _⟩

theorem Indep.sub {Y : K →L[ℂ] K} (h : Indep u X) (h' : Indep u Y) : Indep u (X - Y) :=
  ⟨h.1.sub_right h'.1, h.2.sub_right h'.2⟩

theorem Indep.adj (h : Indep u X) : Indep u (star X) :=
  ⟨by have := h.2.star_star; rwa [star_star] at this, h.1.star_star⟩

theorem isProj_range (h : star u * u = 1) : IsProj (u * star u) :=
  ⟨by rw [star_mul, star_star], by rw [mul_assoc, ← mul_assoc (star u), h, one_mul]⟩

theorem Indep.range (h : Indep u X) : Commute (u * star u) X := h.1.mul_left h.2

theorem IsPair.swap {C : ℝ} (hp : IsPair M ω C u v a b) : IsPair M ω C v u b a :=
  ⟨hp.ev, hp.eu, hp.iv, hp.iu, hp.comm.symm, by have := hp.comm'.star_star; rw [star_star] at this; exact this.symm,
    hp.b0, hp.a0, hp.ba, hp.ab⟩

section step

variable {C : ℝ} (hp : IsPair M ω C u v a b) (hQ : Eig M ω 1 Q) (hQ' : IsProj Q) (hu : Indep u Q) (hv : Indep v Q)
include hp

theorem IsPair.eu' : Eig M ω 1 (u * star u) := by
  have := hp.eu.mul (hp.eu.adj hp.a0.ne'); rwa [mul_inv_cancel₀ hp.a0.ne'] at this

theorem IsPair.ev' : Eig M ω 1 (v * star v) := by
  have := hp.ev.mul (hp.ev.adj hp.b0.ne'); rwa [mul_inv_cancel₀ hp.b0.ne'] at this

theorem IsPair.range_comm : Commute (u * star u) (v * star v) := by
  have h1 : Indep u v := ⟨hp.comm, hp.comm'⟩
  exact (h1.mul h1.adj).range

include hQ hQ' hu hv

/-- The next projection has the same properties. -/
theorem IsPair.next : Eig M ω 1 (Q * ((1 - u * star u) * (1 - v * star v))) ∧
    IsProj (Q * ((1 - u * star u) * (1 - v * star v))) := by
  have h1 := (Eig.one.sub hp.eu').mul (Eig.one.sub hp.ev')
  have h2 := hQ.mul h1
  rw [one_mul, one_mul] at h2
  refine ⟨h2, hQ'.mul ((isProj_range hp.iu).compl.mul (isProj_range hp.iv).compl ?_) ?_⟩
  · exact ((Commute.one_left _).sub_left ((Commute.one_right _).sub_right hp.range_comm))
  · exact ((Commute.one_right _).sub_right hu.range.symm).mul_right
      ((Commute.one_right _).sub_right hv.range.symm)

omit hQ in
/-- `x = v u* Q` has `x* x = u u* Q` and `x x* = v v* Q`. -/
theorem IsPair.move : star (v * star u * Q) * (v * star u * Q) = u * star u * Q ∧
    (v * star u * Q) * star (v * star u * Q) = v * star v * Q := by
  have e : star (v * star u * Q) = Q * (u * star v) := by rw [star_mul, star_mul, star_star, hQ'.sa]
  rw [e]
  constructor
  · calc Q * (u * star v) * (v * star u * Q) = Q * (u * (star v * v) * star u) * Q := by simp only [mul_assoc]
      _ = u * star u * (Q * Q) := by rw [hp.iv, mul_one, ← hu.range.eq, mul_assoc]
      _ = _ := by rw [hQ'.idem]
  · calc v * star u * Q * (Q * (u * star v)) = v * star u * ((Q * Q) * u) * star v := by simp only [mul_assoc]
      _ = v * (star u * u) * Q * star v := by rw [hQ'.idem, ← hu.1.eq]; simp only [mul_assoc]
      _ = _ := by rw [hp.iu, mul_one, mul_assoc, ← hv.2.eq, ← mul_assoc]

/-- The compression of one move. -/
theorem IsPair.bound_aux (hC : 0 < C) (he : e ∈ M) (he' : e' ∈ M) (hee : IsProj e) (hue : Indep u e') (hve : Indep v e')
    (hQe : Commute Q e') (h0 : e * (v * star u * Q) * e = 0) {Q' : K →L[ℂ] K}
    (hQ1 : Q' = Q * ((1 - u * star u) * (1 - v * star v))) :
    ‖(v * star u * Q) (e ω)‖ ^ 2 ≤ 2 * (C * (‖((e - e') * Q) ω‖ ^ 2 - ‖((e - e') * Q') ω‖ ^ 2) +
      (‖Q ((e - e') ω)‖ ^ 2 - ‖Q' ((e - e') ω)‖ ^ 2)) := by
  set x := v * star u * Q with hx
  set T := e - e' with hT
  have hTM : T ∈ M := sub_mem he he'
  obtain ⟨m1, m2⟩ := hp.move hQ' hu hv
  have hxe : Commute x e' := (hve.1.mul_left hue.2).mul_left hQe
  have hPu := isProj_range hp.iu
  have hPv := isProj_range hp.iv
  have hcQ' : Commute (1 - u * star u) (1 - v * star v) :=
    (Commute.one_left _).sub_left ((Commute.one_right _).sub_right hp.range_comm)
  -- the two error terms
  have s1 : ‖x (e ω)‖ ^ 2 ≤ 2 * (‖(T * x) ω‖ ^ 2 + ‖x (T ω)‖ ^ 2) := by
    have h1 : ((‖x (e ω)‖ ^ 2 : ℝ) : ℂ) = ⟪x (e ω), x (T ω) - (T * x) ω⟫_ℂ := by
      have h2 : ⟪x (e ω), e (x ω)⟫_ℂ = 0 := by
        have h3 := ContinuousLinearMap.adjoint_inner_left e (x ω) (x (e ω))
        rw [← ContinuousLinearMap.star_eq_adjoint, hee.sa] at h3
        rw [← h3, show e (x (e ω)) = (e * x * e) ω from rfl, h0, ContinuousLinearMap.zero_apply, inner_zero_left]
      have h4 : x (e ω) = (x (T ω) - (T * x) ω) + e (x ω) := by
        have h5 : x (e' ω) = e' (x ω) := DFunLike.congr_fun hxe.eq ω
        have h6 : x (T ω) = x (e ω) - x (e' ω) := map_sub x (e ω) (e' ω)
        have h7 : (T * x) ω = e (x ω) - e' (x ω) := rfl
        rw [h6, h7, h5]; abel
      calc ((‖x (e ω)‖ ^ 2 : ℝ) : ℂ) = ⟪x (e ω), x (e ω)⟫_ℂ := by rw [inner_self_eq_norm_sq_to_K]; push_cast; rfl
        _ = ⟪x (e ω), (x (T ω) - (T * x) ω) + e (x ω)⟫_ℂ := by rw [← h4]
        _ = _ := by rw [inner_add_right, h2, add_zero]
    have h6 : ‖x (e ω)‖ ^ 2 ≤ ‖x (e ω)‖ * (‖x (T ω)‖ + ‖(T * x) ω‖) := by
      have h7 := congrArg norm h1
      rw [Complex.norm_real, Real.norm_of_nonneg (sq_nonneg _)] at h7
      rw [h7]
      exact (norm_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_left (norm_sub_le _ _) (norm_nonneg _))
    nlinarith [sq_nonneg (‖x (T ω)‖ - ‖(T * x) ω‖), sq_nonneg (‖x (e ω)‖ - (‖x (T ω)‖ + ‖(T * x) ω‖)),
      norm_nonneg (x (e ω)), norm_nonneg (x (T ω)), norm_nonneg ((T * x) ω)]
  have s2 : ‖x (T ω)‖ ^ 2 ≤ ‖Q (T ω)‖ ^ 2 - ‖Q' (T ω)‖ ^ 2 := by
    have h1 : ‖x (T ω)‖ ^ 2 = ‖(u * star u) (Q (T ω))‖ ^ 2 := by
      have h2 := norm_sq_apply x (T ω)
      have h3 := norm_sq_apply (u * star u * Q) (T ω)
      have h4 := hPu.mul hQ' hu.range
      rw [m1] at h2
      rw [h4.sa, h4.idem, ← h2] at h3
      exact_mod_cast h3.symm
    have h5 := hPu.pythagoras (Q (T ω))
    have h6 := hPv.compl.norm_le ((1 - u * star u) (Q (T ω)))
    have h7 : (1 - v * star v) ((1 - u * star u) (Q (T ω))) = Q' (T ω) := by
      have : (1 - v * star v) * ((1 - u * star u) * Q) = Q' := by
        rw [hQ1, ← mul_assoc, ← hcQ'.eq]
        exact (((Commute.one_left _).sub_left hu.range).mul_left ((Commute.one_left _).sub_left hv.range)).eq
      rw [← this]; rfl
    rw [h7] at h6
    linarith
  have s3 : ‖(T * x) ω‖ ^ 2 ≤ C * (‖(T * Q) ω‖ ^ 2 - ‖(T * Q') ω‖ ^ 2) := by
    have hex : Eig M ω (b * a⁻¹ * 1) x := (hp.ev.mul (hp.eu.adj hp.a0.ne')).mul hQ
    have hc0 : b * a⁻¹ * 1 ≠ 0 := by have := hp.a0; have := hp.b0; positivity
    have h1 := hex.norm_mul hc0 (by rw [m2]; exact hPv.mul hQ' hv.range) hTM
    rw [m2] at h1
    have h2 : (b * a⁻¹ * 1)⁻¹ ≤ C := by
      rw [mul_one, mul_inv, inv_inv, inv_mul_le_iff₀ hp.b0, mul_comm b]; exact hp.ab
    have hTQ : T * Q ∈ M := mul_mem hTM hQ.1
    have h3 := hp.ev'.pythagoras hPv hTQ
    have h4 := (Eig.one.sub hp.eu').pythagoras hPu.compl (mul_mem hTQ (Eig.one.sub hp.ev').1)
    have h5 : T * Q * (v * star v) = T * (v * star v * Q) := by rw [mul_assoc, ← hv.range.eq]
    have h6 : T * Q * (1 - v * star v) * (1 - u * star u) = T * Q' := by
      rw [hQ1, mul_assoc, mul_assoc, hcQ'.eq]
    rw [h5] at h3
    rw [h6] at h4
    rw [h1]
    have h7 := sq_nonneg ‖(T * Q * (1 - v * star v) * (1 - (1 - u * star u))) ω‖
    exact (mul_le_mul_of_nonneg_right h2 (sq_nonneg _)).trans (mul_le_mul_of_nonneg_left (by linarith) hC.le)
  linarith

/-- One step: the part of `e ω` that is lost in the range of `u` or of `v`. -/
theorem IsPair.bound (hC : 0 < C) (he : e ∈ M) (he' : e' ∈ M) (hee : IsProj e) (hue : Indep u e') (hve : Indep v e')
    (hQe : Commute Q e') (h0 : e * (v * star u * Q) * e = 0) {Q' : K →L[ℂ] K}
    (hQ1 : Q' = Q * ((1 - u * star u) * (1 - v * star v))) :
    ‖Q (e ω)‖ ^ 2 - ‖Q' (e ω)‖ ^ 2 ≤ 4 * (C * (‖((e - e') * Q) ω‖ ^ 2 - ‖((e - e') * Q') ω‖ ^ 2) +
      (‖Q ((e - e') ω)‖ ^ 2 - ‖Q' ((e - e') ω)‖ ^ 2)) := by
  have hPu := isProj_range hp.iu
  have hPv := isProj_range hp.iv
  have hcQ' : Commute (1 - u * star u) (1 - v * star v) :=
    (Commute.one_left _).sub_left ((Commute.one_right _).sub_right hp.range_comm)
  have b1 := hp.bound_aux hQ hQ' hu hv hC he he' hee hue hve hQe h0 hQ1
  have h0' : e * (u * star v * Q) * e = 0 := by
    have h1 := congrArg star h0
    rw [star_zero, star_mul, star_mul, star_mul, star_mul, star_star, hee.sa, hQ'.sa] at h1
    rw [← h1, ← (hu.1.mul_left hv.2).eq, mul_assoc e]
  have b2 := hp.swap.bound_aux hQ hQ' hv hu hC he he' hee hve hue hQe h0' (Q' := Q') (by rw [hQ1, hcQ'.eq])
  -- the norms of the moved vectors
  have n1 : ‖(v * star u * Q) (e ω)‖ ^ 2 = ‖(u * star u) (Q (e ω))‖ ^ 2 := by
    have h2 := norm_sq_apply (v * star u * Q) (e ω)
    have h3 := norm_sq_apply (u * star u * Q) (e ω)
    have h4 := hPu.mul hQ' hu.range
    rw [(hp.move hQ' hu hv).1] at h2
    rw [h4.sa, h4.idem, ← h2] at h3
    exact_mod_cast h3.symm
  have n2 : ‖(u * star v * Q) (e ω)‖ ^ 2 = ‖(v * star v) (Q (e ω))‖ ^ 2 := by
    have h2 := norm_sq_apply (u * star v * Q) (e ω)
    have h3 := norm_sq_apply (v * star v * Q) (e ω)
    have h4 := hPv.mul hQ' hv.range
    rw [(hp.swap.move hQ' hv hu).1] at h2
    rw [h4.sa, h4.idem, ← h2] at h3
    exact_mod_cast h3.symm
  have p1 := hPu.pythagoras (Q (e ω))
  have p2 := hPv.pythagoras ((1 - u * star u) (Q (e ω)))
  have p3 : (1 - v * star v) ((1 - u * star u) (Q (e ω))) = Q' (e ω) := by
    have : (1 - v * star v) * ((1 - u * star u) * Q) = Q' := by
      rw [hQ1, ← mul_assoc, ← hcQ'.eq]
      exact (((Commute.one_left _).sub_left hu.range).mul_left ((Commute.one_left _).sub_left hv.range)).eq
    rw [← this]; rfl
  have p4 : ‖(v * star v) ((1 - u * star u) (Q (e ω)))‖ ^ 2 ≤ ‖(v * star v) (Q (e ω))‖ ^ 2 := by
    have : (v * star v) ((1 - u * star u) (Q (e ω))) = (1 - u * star u) ((v * star v) (Q (e ω))) :=
      DFunLike.congr_fun ((Commute.one_right _).sub_right hp.range_comm.symm).eq (Q (e ω))
    rw [this]; exact hPu.compl.norm_le _
  rw [p3] at p2
  linarith

omit hQ' hv in
/-- The norm of the next projection at `ω`. -/
theorem IsPair.norm_next {Q' : K →L[ℂ] K} (hQ1 : Q' = Q * ((1 - u * star u) * (1 - v * star v))) :
    ‖Q' ω‖ ^ 2 ≤ Real.exp (-a) * ‖Q ω‖ ^ 2 := by
  have hPu := isProj_range hp.iu
  have h1 := hp.eu.norm_mul hp.a0.ne' hPu hQ.1
  have h2 : ‖(Q * u) ω‖ ^ 2 = ‖Q ω‖ ^ 2 := by
    have h3 := norm_sq_apply u (Q ω)
    have h4 := norm_sq_apply 1 (Q ω)
    rw [hp.iu] at h3
    rw [star_one, one_mul, ← h3] at h4
    rw [← hu.1.eq]
    exact_mod_cast h4.symm
  rw [h2] at h1
  have h5 : ‖(Q * (u * star u)) ω‖ ^ 2 = a * ‖Q ω‖ ^ 2 := by
    rw [h1, mul_inv_cancel_left₀ hp.a0.ne']
  have h6 := hp.eu'.pythagoras hPu hQ.1
  have h7 := (Eig.one.sub hp.ev').pythagoras (isProj_range hp.iv).compl (mul_mem hQ.1 (Eig.one.sub hp.eu').1)
  rw [mul_assoc Q, ← hQ1] at h7
  have h8 := sq_nonneg ‖(Q * (1 - u * star u) * (1 - (1 - v * star v))) ω‖
  have h9 := Real.add_one_le_exp (-a)
  nlinarith [sq_nonneg ‖Q ω‖]

end step

/-- All the pairs of the list. An entry is `(u, v, a, b)`. -/
structure IsFamily (M : StarSubalgebra ℂ (K →L[ℂ] K)) (ω : K) (C : ℝ) (e' : K →L[ℂ] K)
    (F : Subalgebra ℂ (K →L[ℂ] K)) (l : List ((K →L[ℂ] K) × (K →L[ℂ] K) × ℝ × ℝ)) : Prop where
  pair : ∀ t ∈ l, IsPair M ω C t.1 t.2.1 t.2.2.1 t.2.2.2
  near : ∀ t ∈ l, Indep t.1 e' ∧ Indep t.2.1 e'
  fix : ∀ t ∈ l, t.1 * star t.1 ∈ F ∧ t.2.1 * star t.2.1 ∈ F
  indep : l.Pairwise fun t t' => (Indep t.1 t'.1 ∧ Indep t.1 t'.2.1) ∧ Indep t.2.1 t'.1 ∧ Indep t.2.1 t'.2.1

/-- The estimate for all the pairs. -/
theorem exists_projection {C : ℝ} (hC : 0 < C) (he : e ∈ M) (he' : e' ∈ M) (hee : IsProj e) {F : Subalgebra ℂ (K →L[ℂ] K)}
    (l : List ((K →L[ℂ] K) × (K →L[ℂ] K) × ℝ × ℝ)) (hl : IsFamily M ω C e' F l)
    (h0 : ∀ t ∈ l, ∀ Q ∈ F, e * (t.2.1 * star t.1 * Q) * e = 0) :
    ∃ Q, Eig M ω 1 Q ∧ IsProj Q ∧ Commute Q e' ∧ Q ∈ F ∧
      (∀ w, (∀ t ∈ l, Indep w t.1 ∧ Indep w t.2.1) → Indep w Q) ∧
      ‖Q ω‖ ^ 2 ≤ Real.exp (-(l.map fun t => t.2.2.1).sum) * ‖ω‖ ^ 2 ∧
      ‖e ω‖ ^ 2 - ‖Q (e ω)‖ ^ 2 ≤ 4 * (C * (‖(e - e') ω‖ ^ 2 - ‖((e - e') * Q) ω‖ ^ 2) +
        (‖(e - e') ω‖ ^ 2 - ‖Q ((e - e') ω)‖ ^ 2)) := by
  induction l with
  | nil =>
    refine ⟨1, Eig.one, ⟨star_one _, mul_one _⟩, Commute.one_left _, one_mem F, fun _ _ => Indep.one, ?_, ?_⟩
    · simp
    · simp
  | cons t l ih =>
    obtain ⟨hi1, hi2⟩ := List.pairwise_cons.1 hl.indep
    obtain ⟨Q, q1, q2, q3, q4, q5, q6, q7⟩ := ih
      ⟨fun t ht => hl.pair t (List.mem_cons_of_mem _ ht), fun t ht => hl.near t (List.mem_cons_of_mem _ ht),
        fun t ht => hl.fix t (List.mem_cons_of_mem _ ht), hi2⟩ fun t ht => h0 t (List.mem_cons_of_mem _ ht)
    have ht : t ∈ t :: l := List.mem_cons_self
    have hp := hl.pair t ht
    have hu : Indep t.1 Q := q5 _ fun t' ht' => (hi1 t' ht').1
    have hv : Indep t.2.1 Q := q5 _ fun t' ht' => (hi1 t' ht').2
    obtain ⟨hue, hve⟩ := hl.near t ht
    obtain ⟨n1, n2⟩ := hp.next q1 q2 hu hv
    have b1 := hp.bound q1 q2 hu hv hC he he' hee hue hve q3 (h0 t ht Q q4) rfl
    have b2 := hp.norm_next q1 hu rfl
    refine ⟨_, n1, n2, ?_, ?_, fun w hw => ?_, ?_, ?_⟩
    · exact q3.mul_left (((Commute.one_left _).sub_left hue.range).mul_left ((Commute.one_left _).sub_left hve.range))
    · obtain ⟨f1, f2⟩ := hl.fix t ht
      exact mul_mem q4 (mul_mem (sub_mem (one_mem F) f1) (sub_mem (one_mem F) f2))
    · obtain ⟨w1, w2⟩ := hw t ht
      exact (q5 w fun t' ht' => hw t' (List.mem_cons_of_mem _ ht')).mul
        ((Indep.one.sub (w1.mul w1.adj)).mul (Indep.one.sub (w2.mul w2.adj)))
    · rw [List.map_cons, List.sum_cons, neg_add, Real.exp_add, mul_assoc]
      exact b2.trans (mul_le_mul_of_nonneg_left q6 (Real.exp_pos _).le)
    · linarith

/-- **The bound.** If all the compressions vanish, `e ω` is small. -/
theorem norm_sq_le {C : ℝ} (hC : 0 < C) (he : e ∈ M) (he' : e' ∈ M) (hee : IsProj e) {F : Subalgebra ℂ (K →L[ℂ] K)}
    (l : List ((K →L[ℂ] K) × (K →L[ℂ] K) × ℝ × ℝ)) (hl : IsFamily M ω C e' F l)
    (h0 : ∀ t ∈ l, ∀ Q ∈ F, e * (t.2.1 * star t.1 * Q) * e = 0) :
    ‖e ω‖ ^ 2 ≤ (4 * C + 6) * ‖(e - e') ω‖ ^ 2 +
      2 * (‖e'‖ ^ 2 * (Real.exp (-(l.map fun t => t.2.2.1).sum) * ‖ω‖ ^ 2)) := by
  obtain ⟨Q, q1, q2, q3, -, -, q6, q7⟩ := exists_projection hC he he' hee l hl h0
  have h1 : ‖Q (e ω)‖ ≤ ‖e'‖ * ‖Q ω‖ + ‖(e - e') ω‖ := by
    have h2 : Q (e ω) = e' (Q ω) + Q ((e - e') ω) := by
      have h3 : Q (e' ω) = e' (Q ω) := DFunLike.congr_fun q3.eq ω
      rw [← h3, ← map_add, ← ContinuousLinearMap.add_apply, add_sub_cancel]
    rw [h2]
    refine (norm_add_le _ _).trans (add_le_add (e'.le_opNorm _) ?_)
    exact (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).1 (q2.norm_le _)
  have h4 : ‖Q (e ω)‖ ^ 2 ≤ 2 * (‖e'‖ ^ 2 * ‖Q ω‖ ^ 2) + 2 * ‖(e - e') ω‖ ^ 2 := by
    have := pow_le_pow_left₀ (norm_nonneg _) h1 2
    nlinarith [sq_nonneg (‖e'‖ * ‖Q ω‖ - ‖(e - e') ω‖)]
  have h5 := mul_le_mul_of_nonneg_left q6 (sq_nonneg ‖e'‖)
  have h6 := mul_nonneg hC.le (sq_nonneg ‖((e - e') * Q) ω‖)
  have h7 := sq_nonneg ‖Q ((e - e') ω)‖
  linarith

end TypeThree
