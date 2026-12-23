import QOU.Transcendental.MathlibExt.BostConnes.Faithful
import QOU.Transcendental.MathlibExt.BostConnes.GNSUnique

/-!
# A unique KMS state generates a factor

`exists_approx` is the density theorem of von Neumann for one vector: an operator that commutes with the commutant of
`π(A)` maps each vector `v` into the closure of `π(A) v`. Applied to two copies of the representation it gives
simultaneous approximation at two vectors (`exists_approx₂`).

Let `φ` be the only KMS_β state and `(π, ω)` its cyclic representation. A central self-adjoint element `T` of
`π(A)''` with `T ≥ 1` gives the KMS_β state `x ↦ ⟨ω, T π(x) ω⟩ / ⟨ω, T ω⟩`. It is `φ`, so `T` is a scalar
(`factor_of_unique`).

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Enveloping Env
open scoped ComplexOrder ComplexConjugate InnerProductSpace

section density

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A] {L : Type*} [NormedAddCommGroup L] [InnerProductSpace ℂ L]
  [CompleteSpace L]

/-- The closure of `ρ(A) f`. -/
noncomputable def orbitCl (ρ : A →⋆ₐ[ℂ] (L →L[ℂ] L)) (f : L) : Submodule ℂ L :=
  (LinearMap.range (orbitMap ρ f)).topologicalClosure

theorem orbitCl_invariant (ρ : A →⋆ₐ[ℂ] (L →L[ℂ] L)) (f : L) (a : A) {x : L} (hx : x ∈ orbitCl ρ f) :
    ρ a x ∈ orbitCl ρ f := by
  have h1 : Set.MapsTo (ρ a) (LinearMap.range (orbitMap ρ f) : Set L) (LinearMap.range (orbitMap ρ f) : Set L) := by
    rintro _ ⟨b, rfl⟩
    exact ⟨a * b, by show ρ (a * b) f = ρ a (ρ b f); rw [map_mul]; rfl⟩
  exact h1.closure (ρ a).continuous hx

theorem orbitCl_orthogonal (ρ : A →⋆ₐ[ℂ] (L →L[ℂ] L)) (f : L) (a : A) {x : L} (hx : x ∈ (orbitCl ρ f)ᗮ) :
    ρ a x ∈ (orbitCl ρ f)ᗮ := by
  rw [Submodule.mem_orthogonal] at hx ⊢
  intro u hu
  have h1 := hx _ (orbitCl_invariant ρ f (star a) hu)
  rwa [map_star, ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_left] at h1

/-- **The density theorem for one vector.** -/
theorem exists_approx (ρ : A →⋆ₐ[ℂ] (L →L[ℂ] L)) {X : L →L[ℂ] L}
    (hX : ∀ Y : L →L[ℂ] L, (∀ a, ρ a * Y = Y * ρ a) → X * Y = Y * X) (f : L) {ε : ℝ} (hε : 0 < ε) :
    ∃ a, ‖X f - ρ a f‖ < ε := by
  haveI : CompleteSpace (orbitCl ρ f) := (show IsClosed (orbitCl ρ f : Set L) from
    Submodule.isClosed_topologicalClosure _).completeSpace_coe
  set P := (orbitCl ρ f).starProjection with hP
  have h1 : ∀ a, ρ a * P = P * ρ a := fun a => ContinuousLinearMap.ext fun x => by
    show ρ a (P x) = P (ρ a x)
    have h2 : P (ρ a (P x)) = ρ a (P x) :=
      Submodule.starProjection_eq_self_iff.2 (orbitCl_invariant ρ f a (Submodule.starProjection_apply_mem _ x))
    have h3 : P (ρ a (x - P x)) = 0 := (Submodule.starProjection_apply_eq_zero_iff _).2
      (orbitCl_orthogonal ρ f a (Submodule.sub_starProjection_mem_orthogonal x))
    rw [map_sub, map_sub, h2, sub_eq_zero] at h3
    exact h3.symm
  have hf : P f = f := Submodule.starProjection_eq_self_iff.2
    (subset_closure ⟨1, by show ρ 1 f = f; rw [map_one]; rfl⟩)
  have h4 : X f ∈ orbitCl ρ f := by
    have h5 := DFunLike.congr_fun (hX P h1) f
    have h6 : X (P f) = P (X f) := h5
    rw [hf] at h6
    rw [h6]
    exact Submodule.starProjection_apply_mem _ _
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := Metric.mem_closure_iff.1 h4 ε hε
  exact ⟨a, by rwa [← dist_eq_norm]⟩

/-- **Simultaneous approximation at two vectors.** -/
theorem exists_approx₂ (ρ : A →⋆ₐ[ℂ] (L →L[ℂ] L)) {X : L →L[ℂ] L}
    (hX : ∀ Y : L →L[ℂ] L, (∀ a, ρ a * Y = Y * ρ a) → X * Y = Y * X) (v w : L) {ε : ℝ} (hε : 0 < ε) :
    ∃ a, ‖X v - ρ a v‖ < ε ∧ ‖X w - ρ a w‖ < ε := by
  have h1 : ∀ Y : Mult Bool L →L[ℂ] Mult Bool L, (∀ a, (ample Bool L).comp ρ a * Y = Y * (ample Bool L).comp ρ a) →
      ample Bool L X * Y = Y * ample Bool L X := fun Y hY => by
    refine ext_inc fun i x => lp.ext (funext fun j => ?_)
    have h2 := hX ((coord j).comp (Y.comp (inc i))) fun a => ContinuousLinearMap.ext fun x => by
      have h3 := congrArg (coord j) (DFunLike.congr_fun (hY a) (inc i x))
      show ρ a (coord j (Y (inc i x))) = coord j (Y (inc i (ρ a x)))
      rw [← ample_inc]
      exact h3
    have h4 := DFunLike.congr_fun h2 x
    show X (coord j (Y (inc i x))) = coord j (Y (ample Bool L X (inc i x)))
    rw [ample_inc]
    exact h4
  obtain ⟨a, ha⟩ := exists_approx ((ample Bool L).comp ρ) h1 (inc true v + inc false w) hε
  have h5 : ∀ i, ‖X ((inc true v + inc false w : Mult Bool L) i) - ρ a ((inc true v + inc false w : Mult Bool L) i)‖ < ε :=
    fun i => (lp.norm_apply_le_norm two_ne_zero
      (ample Bool L X (inc true v + inc false w) - (ample Bool L).comp ρ a (inc true v + inc false w)) i).trans_lt ha
  have ht : (inc true v + inc false w : Mult Bool L) true = v := by
    show inc true v true + inc false w true = v
    rw [inc_apply, inc_apply, if_pos rfl, if_neg (by decide), add_zero]
  have hf : (inc true v + inc false w : Mult Bool L) false = w := by
    show inc true v false + inc false w false = w
    rw [inc_apply, inc_apply, if_pos rfl, if_neg (by decide), zero_add]
  refine ⟨a, ?_, ?_⟩
  · have := h5 true; rwa [ht] at this
  · have := h5 false; rwa [hf] at this

/-- **The cyclic representation.** A vector `f` of a representation is cyclic for the restriction to the closure of its
orbit, with the same state. -/
theorem exists_cyclic (ρ : A →⋆ₐ[ℂ] (L →L[ℂ] L)) (f : L) : ∃ (K : Submodule ℂ L) (_ : CompleteSpace K)
    (π : A →⋆ₐ[ℂ] (K →L[ℂ] K)) (ω : K), (∀ x, inner ℂ ω (π x ω) = inner ℂ f (ρ x f)) ∧
      Dense (Set.range fun x => π x ω) := by
  haveI : CompleteSpace (orbitCl ρ f) := (show IsClosed (orbitCl ρ f : Set L) from
    Submodule.isClosed_topologicalClosure _).completeSpace_coe
  let R : A → (orbitCl ρ f →L[ℂ] orbitCl ρ f) := fun a =>
    ((ρ a).comp (orbitCl ρ f).subtypeL).codRestrict (orbitCl ρ f) fun x => orbitCl_invariant ρ f a x.2
  have hR : ∀ a x, ((R a x : orbitCl ρ f) : L) = ρ a x := fun _ _ => rfl
  let π : A →⋆ₐ[ℂ] (orbitCl ρ f →L[ℂ] orbitCl ρ f) :=
    { toFun := R
      map_one' := ContinuousLinearMap.ext fun x => Subtype.ext (by rw [hR, map_one]; rfl)
      map_mul' := fun a b => ContinuousLinearMap.ext fun x => Subtype.ext (by rw [hR, map_mul]; rfl)
      map_zero' := ContinuousLinearMap.ext fun x => Subtype.ext (by rw [hR, map_zero]; rfl)
      map_add' := fun a b => ContinuousLinearMap.ext fun x => Subtype.ext (by rw [hR, map_add]; rfl)
      commutes' := fun c => ContinuousLinearMap.ext fun x => Subtype.ext (by rw [hR, AlgHomClass.commutes]; rfl)
      map_star' := fun a => by
        rw [ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.eq_adjoint_iff]
        intro x y
        show inner ℂ (ρ (star a) x) (y : L) = inner ℂ (x : L) (ρ a y)
        rw [map_star, ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_left] }
  have hf : f ∈ orbitCl ρ f := subset_closure ⟨1, by show ρ 1 f = f; rw [map_one]; rfl⟩
  refine ⟨orbitCl ρ f, this, π, ⟨f, hf⟩, fun x => rfl, fun y => ?_⟩
  refine Metric.mem_closure_iff.2 fun ε hε => ?_
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := Metric.mem_closure_iff.1 y.2 ε hε
  exact ⟨_, ⟨a, rfl⟩, ha⟩

end density

section perturb

variable {A : Type*} [CStarAlgebra A] {K : Type*} [NormedAddCommGroup K] [InnerProductSpace ℂ K]
  [CompleteSpace K] {π : A →⋆ₐ[ℂ] (K →L[ℂ] K)} {T : K →L[ℂ] K}

/-- `⟨u, S(Xv)⟩` is close to `⟨u, S(Yv)⟩` if `Xv` is close to `Yv`. -/
theorem norm_inner_sub_le (u : K) (S : K →L[ℂ] K) {x y : K} {ε : ℝ} (h : ‖x - y‖ < ε) :
    ‖inner ℂ u (S x) - inner ℂ u (S y)‖ ≤ ‖u‖ * ‖S‖ * ε := by
  rw [← inner_sub_right, ← map_sub, mul_assoc]
  refine (norm_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_left ?_ (norm_nonneg _))
  exact (S.le_opNorm _).trans (mul_le_mul_of_nonneg_left h.le (norm_nonneg _))

/-- **The KMS relation passes to `x ↦ ⟨ω, T π(x) ω⟩`.** -/
theorem eigen_perturb (hT : ∀ a, π a * T = T * π a)
    (hT' : ∀ Y : K →L[ℂ] K, (∀ a, π a * Y = Y * π a) → T * Y = Y * T) {ω : K} {m : A} {c : ℂ}
    (h : ∀ x, inner ℂ ω (π (m * x) ω) = c * inner ℂ ω (π (x * m) ω)) (x : A) :
    inner ℂ ω (T (π (m * x) ω)) = c * inner ℂ ω (T (π (x * m) ω)) := by
  have hc : ∀ (a : A) v, T (π a v) = π a (T v) := fun a v => (DFunLike.congr_fun (hT a) v).symm
  have hm : ∀ (a b : A) v, π (a * b) v = π a (π b v) := fun a b v => by rw [map_mul]; rfl
  rw [hc, hm x m, hc]
  set D := ‖ω‖ * ‖π (m * x)‖ + ‖c‖ * (‖ω‖ * ‖π x‖) with hD
  have hD0 : 0 ≤ D := by positivity
  refine sub_eq_zero.1 (norm_le_zero_iff.1 (le_of_forall_pos_le_add fun ε hε => ?_))
  rw [zero_add]
  have hδ : 0 < ε / (D + 1) := by positivity
  obtain ⟨a, h1, h2⟩ := exists_approx₂ π hT' ω (π m ω) hδ
  set δ := ε / (D + 1)
  have h3 := norm_inner_sub_le ω (π (m * x)) h1
  have h4 := norm_inner_sub_le ω (π x) h2
  have h5 : inner ℂ ω (π (m * x) (π a ω)) = c * inner ℂ ω (π x (π a (π m ω))) := by
    rw [← hm, ← hm, ← hm, mul_assoc m x a, h]
  have h6 : inner ℂ ω (π (m * x) (T ω)) - c * inner ℂ ω (π x (T (π m ω))) =
      (inner ℂ ω (π (m * x) (T ω)) - inner ℂ ω (π (m * x) (π a ω))) -
        c * (inner ℂ ω (π x (T (π m ω))) - inner ℂ ω (π x (π a (π m ω)))) := by
    rw [h5]; ring
  rw [h6]
  have h7 : D * δ ≤ ε := by
    have h8 : (D + 1) * δ = ε := mul_div_cancel₀ _ (by positivity)
    linarith
  refine (norm_sub_le _ _).trans (le_trans ?_ h7)
  rw [norm_mul]
  refine (add_le_add h3 (mul_le_mul_of_nonneg_left h4 (norm_nonneg c))).trans_eq ?_
  rw [hD]; ring

/-- `x ↦ ⟨ω, T π(x) ω⟩`. -/
noncomputable def perturb (hc : Continuous π) (T : K →L[ℂ] K) (ω : K) : A →L[ℂ] ℂ :=
  (innerSL ℂ ω).comp (T.comp ((ContinuousLinearMap.apply ℂ K ω).comp ⟨π.toAlgHom.toLinearMap, hc⟩))

theorem perturb_apply (hc : Continuous π) (ω : K) (x : A) : perturb hc T ω x = inner ℂ ω (T (π x ω)) := rfl

theorem perturb_nonneg (hc : Continuous π) (hT : ∀ a, π a * T = T * π a) (hp : ∀ v, 0 ≤ inner ℂ v (T v)) (ω : K)
    (x : A) : 0 ≤ perturb hc T ω (star x * x) := by
  have h1 : T (π (star x * x) ω) = star (π x) (T (π x ω)) := by
    rw [map_mul, map_star]
    have h2 := DFunLike.congr_fun (hT (star x)) (π x ω)
    rw [map_star] at h2
    exact h2.symm
  rw [perturb_apply, h1, ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_right]
  exact hp _

/-- An operator in the commutant that is a multiple of the state is a scalar. -/
theorem eq_smul_of_perturb {ω : K} (hd : Dense (Set.range fun x => π x ω)) (hT : ∀ a, π a * T = T * π a) {t : ℂ}
    (h : ∀ x, inner ℂ ω (T (π x ω)) = t * inner ℂ ω (π x ω)) : T = t • 1 := by
  have hm : ∀ (a b : A) v, π (a * b) v = π a (π b v) := fun a b v => by rw [map_mul]; rfl
  have hd' : DenseRange fun x => π x ω := hd
  have h1 : ∀ x, T (π x ω) = t • π x ω := fun x => by
    refine ext_inner_left ℂ fun v => hd'.induction_on (p := fun v => inner ℂ v (T (π x ω)) = inner ℂ v (t • π x ω)) v
      (isClosed_eq (by fun_prop) (by fun_prop)) fun y => ?_
    have h2 := h (star y * x)
    have h3 : T (π (star y * x) ω) = star (π y) (T (π x ω)) := by
      rw [hm, map_star]
      have h2 := DFunLike.congr_fun (hT (star y)) (π x ω)
      rw [map_star] at h2
      exact h2.symm
    rw [h3, hm, map_star, ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_right,
      ContinuousLinearMap.adjoint_inner_right] at h2
    exact h2.trans (inner_smul_right _ _ _).symm
  refine ContinuousLinearMap.ext fun v => ?_
  exact hd'.induction_on (p := fun v => T v = t • v) v (isClosed_eq (by fun_prop) (by fun_prop)) h1

end perturb

section factor

variable {H : Type} [Ring H] [StarRing H] [Algebra ℚ H] [StarModule ℚ H] {μ : ℕ → H} {e : QmodZ → H}
  {hb : ∀ a : H, IsBdd a} {σ : ℝ → Env hb →⋆ₐ[ℂ] Env hb} {K : Type*} [NormedAddCommGroup K] [InnerProductSpace ℂ K]
  [CompleteSpace K] {π : Env hb →⋆ₐ[ℂ] (K →L[ℂ] K)} {T : K →L[ℂ] K} {β : ℝ} {φ : Env hb →L[ℂ] ℂ} {ω : K}

/-- A positive functional with the KMS relation on the monomials is a multiple of a KMS state. -/
theorem smul_mem_kms (hσ : IsEvolution hb μ e σ) (B : HeckeBasis μ e) (hβ : 0 < β) {ψ : Env hb →L[ℂ] ℂ}
    (hψ : ∀ x, 0 ≤ ψ (star x * x)) (h : ∀ (a b : ℕ) (_ : 0 < a) (_ : 0 < b) (γ : QmodZ) (x : Env hb),
      ψ (ι hb (mon μ e a b γ) * x) =
        (Real.exp (-(Real.log (a / b) * β)) : ℝ) * ψ (x * ι hb (mon μ e a b γ)))
    {t : ℝ} (ht : 0 < t) (h1 : ψ 1 = t) : ((t⁻¹ : ℝ) : ℂ) • ψ ∈ kmsStatesCStar σ β := by
  refine ⟨?_, fun x => ?_, fun x y => ?_⟩
  · show ((t⁻¹ : ℝ) : ℂ) * ψ 1 = 1
    rw [h1, ← Complex.ofReal_mul, inv_mul_cancel₀ ht.ne', Complex.ofReal_one]
  · exact mul_nonneg (Complex.zero_le_real.2 (inv_nonneg.2 ht.le)) (hψ x)
  · refine mem_of_mon B (joinsSub σ β _ x) (isClosed_joinsSub hβ.le x) (fun a b ha hb' γ => ?_) y
    refine exists_joins_eigen (fun t => hσ.mon t a b ha hb' γ) ?_
    show _ * ψ _ = _ * (_ * ψ _)
    rw [h a b ha hb' γ x]; ring

/-- The scalar case for a positive operator that is at least one. -/
theorem scalar_of_pos (hσ : IsEvolution hb μ e σ) (B : HeckeBasis μ e) (hβ : 0 < β) (hc : Continuous π)
    (hφ : φ ∈ kmsStatesCStar σ β) (hu : ∀ ψ ∈ kmsStatesCStar σ β, ψ = φ)
    (hω : ∀ x, φ x = inner ℂ ω (π x ω)) (hd : Dense (Set.range fun x => π x ω)) (hT : ∀ a, π a * T = T * π a)
    (hT' : ∀ Y : K →L[ℂ] K, (∀ a, π a * Y = Y * π a) → T * Y = Y * T) (hp : ∀ v, 0 ≤ inner ℂ v (T v))
    {t : ℝ} (ht : 0 < t) (h1 : inner ℂ ω (T ω) = t) : ∃ c : ℂ, T = c • 1 := by
  have h2 := hu _ (smul_mem_kms hσ B hβ (perturb_nonneg hc hT hp ω) (fun a b ha hb' γ x =>
    eigen_perturb hT hT' (fun x => by
      rw [← hω, ← hω]
      exact hφ.2.2.eigen hβ (fun t => hσ.mon t a b ha hb' γ) x) x) ht
    (by rw [perturb_apply, map_one]; exact h1))
  refine ⟨t, eq_smul_of_perturb hd hT fun x => ?_⟩
  have h3 : ((t⁻¹ : ℝ) : ℂ) * inner ℂ ω (T (π x ω)) = φ x := DFunLike.congr_fun h2 x
  rw [← hω, ← h3, ← mul_assoc, ← Complex.ofReal_mul, mul_inv_cancel₀ ht.ne', Complex.ofReal_one, one_mul]

/-- The scalar case for a self-adjoint operator. -/
theorem scalar_of_selfAdjoint (hσ : IsEvolution hb μ e σ) (B : HeckeBasis μ e) (hβ : 0 < β) (hc : Continuous π)
    (hφ : φ ∈ kmsStatesCStar σ β) (hu : ∀ ψ ∈ kmsStatesCStar σ β, ψ = φ)
    (hω : ∀ x, φ x = inner ℂ ω (π x ω)) (hd : Dense (Set.range fun x => π x ω)) (hT : ∀ a, π a * T = T * π a)
    (hT' : ∀ Y : K →L[ℂ] K, (∀ a, π a * Y = Y * π a) → T * Y = Y * T) (hs : star T = T) :
    ∃ c : ℂ, T = c • 1 := by
  have hω1 : ‖ω‖ = 1 := by
    have h1 := hω 1
    rw [hφ.1, map_one, ContinuousLinearMap.one_apply, inner_self_eq_norm_sq_to_K] at h1
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 (Complex.ofReal_injective (by
      rw [Complex.ofReal_pow, Complex.ofReal_one]; exact h1.symm))
  set r : ℝ := ‖T‖ + 1 with hr
  have hin : ∀ v, inner ℂ v ((T + (r : ℂ) • 1) v) = (((inner ℂ v (T v)).re + r * ‖v‖ ^ 2 : ℝ) : ℂ) := fun v => by
    have h1 : conj (inner ℂ v (T v)) = inner ℂ v (T v) := by
      rw [inner_conj_symm]
      conv_lhs => rw [← hs]
      rw [ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_left]
    show inner ℂ v (T v + (r : ℂ) • v) = _
    rw [inner_add_right, inner_smul_right, inner_self_eq_norm_sq_to_K, ← Complex.conj_eq_iff_re.1 h1]
    push_cast; rfl
  have hre : ∀ v, ‖v‖ ^ 2 ≤ (inner ℂ v (T v)).re + r * ‖v‖ ^ 2 := fun v => by
    have h1 : |(inner ℂ v (T v)).re| ≤ ‖v‖ * (‖T‖ * ‖v‖) := (Complex.abs_re_le_norm _).trans
      ((norm_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_left (T.le_opNorm v) (norm_nonneg _)))
    have h2 := (abs_le.1 h1).1
    rw [hr]; nlinarith
  obtain ⟨c, h⟩ := scalar_of_pos hσ B hβ hc hφ hu hω hd (T := T + (r : ℂ) • 1)
    (fun a => by rw [mul_add, add_mul, hT, mul_smul_comm, smul_mul_assoc, mul_one, one_mul])
    (fun Y hY => by rw [mul_add, add_mul, hT' Y hY, mul_smul_comm, smul_mul_assoc, mul_one, one_mul])
    (fun v => by rw [hin]; exact Complex.zero_le_real.2 ((sq_nonneg _).trans (hre v)))
    (t := (inner ℂ ω (T ω)).re + r * ‖ω‖ ^ 2)
    (by have := hre ω; rw [hω1] at this ⊢; linarith) (hin ω)
  exact ⟨c - r, by rw [sub_smul, ← h, add_sub_cancel_right]⟩

/-- **A unique KMS state generates a factor.** `π` is the cyclic representation of `φ`, and the centre of `π(A)''`
consists of the scalars. -/
theorem factor_of_unique (hσ : IsEvolution hb μ e σ) (B : HeckeBasis μ e) (hβ : 0 < β) (hc : Continuous π)
    (hφ : φ ∈ kmsStatesCStar σ β) (hu : ∀ ψ ∈ kmsStatesCStar σ β, ψ = φ)
    (hω : ∀ x, φ x = inner ℂ ω (π x ω)) (hd : Dense (Set.range fun x => π x ω)) (hT : ∀ a, π a * T = T * π a)
    (hT' : ∀ Y : K →L[ℂ] K, (∀ a, π a * Y = Y * π a) → T * Y = Y * T) : ∃ c : ℂ, T = c • 1 := by
  have hs : ∀ Y : K →L[ℂ] K, (∀ a, π a * Y = Y * π a) → ∀ a, π a * star Y = star Y * π a := fun Y hY a => by
    have h1 := congrArg star (hY (star a))
    rw [star_mul, star_mul, map_star, star_star] at h1
    exact h1.symm
  have hs' : ∀ Y : K →L[ℂ] K, (∀ a, π a * Y = Y * π a) → star T * Y = Y * star T := fun Y hY => by
    have h1 := congrArg star (hT' _ (hs Y hY))
    rw [star_mul, star_mul, star_star] at h1
    exact h1.symm
  obtain ⟨c, h1⟩ := scalar_of_selfAdjoint hσ B hβ hc hφ hu hω hd (T := T + star T)
    (fun a => by rw [mul_add, add_mul, hT, hs T hT])
    (fun Y hY => by rw [mul_add, add_mul, hT' Y hY, hs' Y hY]) (by rw [star_add, star_star, add_comm])
  obtain ⟨d, h2⟩ := scalar_of_selfAdjoint hσ B hβ hc hφ hu hω hd (T := Complex.I • (T - star T))
    (fun a => by rw [mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, hT, hs T hT])
    (fun Y hY => by rw [mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, hT' Y hY, hs' Y hY])
    (by
      rw [star_smul, star_sub, star_star]
      show conj Complex.I • _ = _
      rw [Complex.conj_I, neg_smul, ← smul_neg, neg_sub])
  refine ⟨2⁻¹ * (c - Complex.I * d), ?_⟩
  have h3 : T - star T = (-Complex.I * d) • (1 : K →L[ℂ] K) := by
    rw [mul_smul, ← h2, smul_smul, neg_mul, Complex.I_mul_I, neg_neg, one_smul]
  have h4 : (2 : ℂ) • T = (c - Complex.I * d) • (1 : K →L[ℂ] K) := by
    rw [sub_eq_add_neg, ← neg_mul, add_smul, ← h1, ← h3, two_smul]; abel
  rw [mul_smul, ← h4, smul_smul, inv_mul_cancel₀ two_ne_zero, one_smul]

/-- The same with the centre as a set. -/
theorem centre_of_unique (hσ : IsEvolution hb μ e σ) (B : HeckeBasis μ e) (hβ : 0 < β)
    (hφ : φ ∈ kmsStatesCStar σ β) (hu : ∀ ψ ∈ kmsStatesCStar σ β, ψ = φ)
    (hω : ∀ x, φ x = inner ℂ ω (π x ω)) (hd : Dense (Set.range fun x => π x ω)) :
    (Set.range π).centralizer.centralizer ∩ (Set.range π).centralizer = Set.range fun c : ℂ => c • 1 := by
  have hc : Continuous π := AddMonoidHomClass.continuous_of_bound π 1 fun y => by
    rw [one_mul]; exact NonUnitalStarAlgHom.norm_apply_le π y
  refine Set.Subset.antisymm (fun T hT => ?_) ?_
  · exact (factor_of_unique hσ B hβ hc hφ hu hω hd (T := T) (fun a => hT.2 _ ⟨a, rfl⟩) fun Y hY =>
      (hT.1 Y (by rintro _ ⟨a, rfl⟩; exact hY a)).symm).imp fun _ h => h.symm
  · rintro _ ⟨c, rfl⟩
    exact ⟨fun Y _ => by rw [mul_smul_comm, smul_mul_assoc, mul_one, one_mul],
      fun Y _ => by rw [mul_smul_comm, smul_mul_assoc, mul_one, one_mul]⟩

/-- A state of the C*-algebra has a cyclic representation. -/
theorem exists_gns {φ : Env hb →L[ℂ] ℂ} (h1 : φ 1 = 1) (hP : ∀ x, 0 ≤ φ (star x * x)) :
    ∃ (K : Submodule ℂ (Hil H)) (_ : CompleteSpace K) (π : Env hb →⋆ₐ[ℂ] (K →L[ℂ] K)) (ω : K),
      (∀ x, φ x = inner ℂ ω (π x ω)) ∧ Dense (Set.range fun x => π x ω) := by
  let s : States H := ⟨res φ, ⟨by rw [res_apply, map_one, h1], nonneg_res hP⟩⟩
  have h2 : φ = extState hb s := ext_of_ι hb fun a => (extState_ι hb s a).symm
  refine (exists_cyclic (Env hb).subtype (cyc s : Hil H)).imp fun K h => h.imp fun _ h => h.imp fun π h =>
    h.imp fun ω h => ⟨fun x => ?_, h.2⟩
  rw [h2, h.1]; rfl

end factor

end BostConnes
