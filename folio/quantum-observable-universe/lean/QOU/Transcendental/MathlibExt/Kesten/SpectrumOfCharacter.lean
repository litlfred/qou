import QOU.Transcendental.MathlibExt.Kesten.AlmostInvariant
import Mathlib.Analysis.InnerProductSpace.StarOrder

/-!
# Banica, Theorem 6.1: amenability and the spectrum of the character

Let `u` be a unitary corepresentation of dimension `n` whose coefficients generate `A`, and let `X` be the
spectrum of `Re χ(u)` in the reduced C*-algebra `A_red`.

(i) `X ⊆ [-n, n]`.
(ii) `A` is amenable if and only if `n ∈ X`.

It is also amenable exactly when the counit is bounded by the reduced norm (`Coamenable`).

The character need not be self-adjoint and no hypothesis on the Haar state is used. For (i), and for "if" in
(ii), a real number `z` with `|z ‖x‖² - Re ⟨x, χ(u) x⟩| ≥ δ ‖x‖²` for all `x` is not in `X`. So `n ∈ X`
gives almost invariant vectors, and `norm_le_norm_lam` applies. For "only if", amenability bounds the
counit `ε` by the reduced norm. If `b (n - Re χ(u)) = 1` in `A_red`, approximate `b` by `a` in `A`: then
`1 = ε(1 - a (n - Re χ(u))) ≤ ‖1 - a (n - Re χ(u))‖ → 0`.

Archimedean step: T3 amenable_iff_mem_spectrum

-- Ref: [banica1998-quantum-subfactors] Theorem 6.1 (G. Skandalis).
-/

set_option autoImplicit false

open Finset Coalgebra MathlibExt.CompactQuantum

namespace MathlibExt.CompactQuantumGroup

open PositiveHaarAlgebra

universe u v w

variable {A : Type u} [Ring A] [StarRing A] [Bialgebra ℂ A] [StarModule ℂ A]
variable {G : CompactQuantumGroup.{u, v, w} A}

/-- **Banica 1998, Theorem 6.1 (Skandalis).** The spectrum of `Re χ(u)` in the reduced C*-algebra is in
`[-n, n]`, and the quantum group is amenable exactly when `n` is in it. The last part says that this is also the definition through the counit that
`PositiveHaarAlgebra.banica` uses.

Cited result: arxiv-math-9804015v2#theorem:6.1 -/
theorem amenable_iff_mem_spectrum (V : G.GNS) {ι : Type w} [Fintype ι] [DecidableEq ι]
    {u : UnitaryCorep ℂ A ι} (hu : Generates u) :
    spectrum ℂ (V.toRed (reChar u.toCorep)) ⊆
      (fun t : ℝ => (t : ℂ)) '' Set.Icc (-(Fintype.card ι : ℝ)) (Fintype.card ι) ∧
    (V.Amenable ↔ (Fintype.card ι : ℂ) ∈ spectrum ℂ (V.toRed (reChar u.toCorep))) ∧
    (V.Amenable ↔ G.Coamenable) := by
  haveI := G.nontrivial
  have hvec : ∀ x, ‖V.vec x‖ ^ 2 = G.nsq x := fun x => by
    rw [← inner_self_eq_norm_sq (𝕜 := ℂ), V.inner_vec]; rfl
  set T := reChar u.toCorep with hT
  -- the form of `Re χ` on the coefficients
  have form : ∀ y, (inner ℂ (V.lam T (V.vec y)) (V.vec y)).re = G.re y (u.character * y) := by
    intro y
    rw [V.lam_vec, V.inner_vec]
    show G.re (T * y) y = _
    have h2 : T = algebraMap ℝ ℂ 2⁻¹ • (u.character + star u.character) := by
      rw [hT, reChar]; simp
    rw [h2, smul_mul_assoc, re_rsmul_left, add_mul, re_add_left, G.re_mul_left (star _), star_star,
      G.re_comm (u.character * y)]
    ring
  have form_le : ∀ y, |G.re y (u.character * y)| ≤ Fintype.card ι * G.nsq y := by
    intro y
    rw [Corep.character, sum_mul, re_sum_right]
    refine (abs_sum_le_sum_abs _ _).trans ?_
    rw [← nsmul_eq_mul, ← card_univ]
    refine sum_le_card_nsmul _ _ _ fun i _ => ?_
    have h1 : G.nsq (u.mat i i * y) ≤ G.nsq y := by
      rw [← G.sum_nsq_mat u i y]
      exact single_le_sum (f := fun k => G.nsq (u.mat k i * y)) (fun _ _ => G.nsq_nonneg _)
        (mem_univ i)
    have h0 := G.nsq_nonneg y
    refine abs_le_of_sq_le_sq ((G.re_sq_le _ _).trans ?_) h0
    nlinarith
  -- the spectrum in `A_red` is the spectrum on `L²`
  have perm : ∀ (a : A), spectrum ℂ (V.toRed a) = spectrum ℂ (V.lam a) := by
    intro a
    haveI : IsClosed (V.Red : Set (V.H →L[ℂ] V.H)) := StarSubalgebra.isClosed_topologicalClosure _
    exact StarSubalgebra.spectrum_eq (S := V.Red)
  -- a bound of the form makes `z - Re χ` invertible
  have unit : ∀ (z : ℝ) {δ : ℝ} (_ : 0 < δ)
      (_ : ∀ y, δ * G.nsq y ≤ |z * G.nsq y - G.re y (u.character * y)|),
      IsUnit (algebraMap ℂ (V.H →L[ℂ] V.H) z - V.lam T) := by
    intro z δ hδ h
    refine ContinuousLinearMap.isUnit_of_forall_le_norm_inner_map _ (c := ⟨δ, hδ.le⟩) hδ fun x => ?_
    refine V.dense.induction_on x (isClosed_le (by fun_prop) (by fun_prop)) fun y => ?_
    refine le_trans ?_ (Complex.abs_re_le_norm _)
    rw [ContinuousLinearMap.sub_apply, inner_sub_left, Complex.sub_re, form,
      Algebra.algebraMap_eq_smul_one, ContinuousLinearMap.smul_apply, ContinuousLinearMap.one_apply,
      inner_smul_left, V.inner_vec, Complex.conj_ofReal, Complex.re_ofReal_mul, hvec, mul_comm]
    exact h y
  have hsa : IsSelfAdjoint (V.lam T) := by
    show star (V.lam _) = _
    rw [← map_star]
    congr 1
    simp [hT, reChar, star_smul, add_comm]
  have hstar : ∀ a, counit (R := ℂ) (star a) = star (counit (R := ℂ) a) :=
    counit_star hu fun x hx => by
      obtain ⟨i, j, rfl⟩ := hx
      rw [counit_star_mat, u.counit_mat]; split_ifs <;> simp
  -- amenability bounds the counit by the reduced norm
  have ce : V.Amenable → ∀ a, ‖counit (R := ℂ) a‖ ≤ ‖V.lam a‖ := by
    intro ha a
    haveI : Nontrivial V.H := by
      refine ⟨V.vec 1, 0, fun h0 => ?_⟩
      have := hvec 1
      rw [h0, norm_zero] at this
      exact (G.haar_pos 1 one_ne_zero).ne ((zero_pow two_ne_zero).symm.trans this)
    let π : A →⋆ₐ[ℂ] (V.H →L[ℂ] V.H) :=
      { (Algebra.ofId ℂ (V.H →L[ℂ] V.H)).comp (Bialgebra.counitAlgHom ℂ A) with
        map_star' := fun a => by
          show algebraMap ℂ (V.H →L[ℂ] V.H) (counit (R := ℂ) (star a))
            = star (algebraMap ℂ (V.H →L[ℂ] V.H) (counit (R := ℂ) a))
          rw [hstar, algebraMap_star_comm] }
    have h1 := ha V.H π a
    rwa [show π a = algebraMap ℂ (V.H →L[ℂ] V.H) (counit (R := ℂ) a) from rfl, norm_algebraMap']
      at h1
  -- (ii), only if: then `n - Re χ` has no inverse in `A_red`
  have mem : (∀ a, ‖counit (R := ℂ) a‖ ≤ ‖V.lam a‖) →
      (Fintype.card ι : ℂ) ∈ spectrum ℂ (V.toRed T) := by
    intro h
    intro hz
    obtain ⟨b, hb⟩ := hz.exists_left_inv
    have hb' : (b : V.H →L[ℂ] V.H) * V.lam (algebraMap ℂ A (Fintype.card ι) - T) = 1 := by
      have := congrArg (Subtype.val) hb
      rw [map_sub, AlgHomClass.commutes]
      exact this
    set c := algebraMap ℂ A (Fintype.card ι) - T
    have hc : counit (R := ℂ) c = 0 := by
      simp only [c, hT, reChar, map_sub, map_smul, map_add, hstar, u.counit_character,
        Bialgebra.counit_algebraMap, star_natCast, smul_eq_mul]
      ring
    obtain ⟨y, hy, hyb⟩ := Metric.mem_closure_iff.1 b.2 (1 / (‖V.lam c‖ + 1)) (by positivity)
    obtain ⟨a, rfl⟩ := hy
    have h1 := h (1 - a * c)
    rw [map_sub, Bialgebra.counit_mul, hc, mul_zero, sub_zero, Bialgebra.counit_one, norm_one, map_sub,
      map_one, map_mul, ← hb', ← sub_mul] at h1
    have h2 := h1.trans (norm_mul_le _ _)
    rw [dist_eq_norm] at hyb
    have h3 : 0 ≤ ‖V.lam c‖ := norm_nonneg _
    have h4 : ‖(b : V.H →L[ℂ] V.H) - V.lam a‖ * ‖V.lam c‖ ≤ 1 / (‖V.lam c‖ + 1) * ‖V.lam c‖ :=
      mul_le_mul_of_nonneg_right hyb.le h3
    have h5 : 1 / (‖V.lam c‖ + 1) * ‖V.lam c‖ < 1 := by
      rw [one_div_mul_eq_div, div_lt_one (by positivity)]; linarith
    exact absurd (h2.trans h4) (not_le.2 h5)
  -- (ii), if: almost invariant vectors
  have amen : (Fintype.card ι : ℂ) ∈ spectrum ℂ (V.toRed T) → V.Amenable := by
    intro hz H _ _ _ π a
    refine norm_le_norm_lam V hu (fun δ hδ => ?_) π a
    by_contra hn
    push_neg at hn
    rw [perm] at hz
    refine hz ?_
    have := unit (Fintype.card ι) hδ fun y => ?_
    · rwa [Complex.ofReal_natCast] at this
    · by_cases hy : y = 0
      · simp [hy, nsq, re]
      · exact (hn y hy).le.trans (le_abs_self _)
  refine ⟨fun z hz => ?_, ⟨fun ha => mem (ce ha), amen⟩, fun ha a C hC => ?_,
    fun h => amen (mem fun a => ?_)⟩
  -- (i)
  · rw [perm] at hz
    have h1 : z = z.re := IsSelfAdjoint.mem_spectrum_eq_re hsa hz
    refine ⟨z.re, ?_, h1.symm⟩
    by_contra hn
    rw [h1] at hz
    have h3 : (Fintype.card ι : ℝ) < |z.re| := by
      rw [Set.mem_Icc, ← abs_le, not_le] at hn; exact hn
    refine hz (unit z.re (sub_pos.2 h3) fun y => ?_)
    have h4 := abs_sub_abs_le_abs_sub (z.re * G.nsq y) (G.re y (u.character * y))
    rw [abs_mul, abs_of_nonneg (G.nsq_nonneg y)] at h4
    have h5 := form_le y
    linarith
  -- the form with the counit
  · have hC0 : 0 ≤ C :=
      nonneg_of_mul_nonneg_left ((G.nsq_nonneg _).trans (hC 1)) (G.haar_pos 1 one_ne_zero)
    have h1 : ‖V.lam a‖ ≤ √C := by
      refine ContinuousLinearMap.opNorm_le_bound _ (Real.sqrt_nonneg _) fun x => ?_
      refine V.dense.induction_on x (isClosed_le (by fun_prop) (by fun_prop)) fun y => ?_
      refine le_of_sq_le_sq ?_ (by positivity)
      rw [V.lam_vec, mul_pow, Real.sq_sqrt hC0, hvec, hvec]
      exact hC y
    rw [normSq_eq]
    calc _ ≤ √C ^ 2 := pow_le_pow_left₀ (norm_nonneg _) ((ce ha a).trans h1) 2
      _ = C := Real.sq_sqrt hC0
  · refine le_of_sq_le_sq ((normSq_eq _).symm.trans_le (h a (‖V.lam a‖ ^ 2) fun x => ?_)) (norm_nonneg _)
    rw [← hvec, ← hvec, ← mul_pow, ← V.lam_vec]
    exact pow_le_pow_left₀ (norm_nonneg _) (ContinuousLinearMap.le_opNorm _ _) 2

end MathlibExt.CompactQuantumGroup
