import MathlibExt.LieCohomology.CasimirVanishing
import MathlibExt.LieCohomology.TraceFrameCurvature

-- Mathlib 2026: the commutator Lie structure on an associative ring is no longer global.
attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-!
# Matsushima's vanishing theorem for star algebras with trace frames

Let `A` be a star algebra over an ordered commutative ring `R` in which `2` is invertible, with a
trace form `τ`. Let `1 = ∑ u_v` be a decomposition into orthogonal central projections, such that the
factor of each `u_v` has a trace frame with constants `d_v` and `ε_v`. Let `P` be the self-adjoint
and `K` the skew-adjoint elements, and let `A` act on a module `W` with a positive definite form by
skew operators.

`IsTraceFrame.lie_eq_zero_of_casimir`: if `θ` is a `K`-equivariant `n`-form on `P` with values in `W`
that is killed by the Casimir operator of `τ(x y)`, and `4 n < d_v τ(u_v) + 2 ε_v` for every `v`, then
`A` kills all values of `θ`.

Reference: Y. Matsushima, *On Betti numbers of compact, locally symmetric Riemannian manifolds*,
Osaka Math. J. 14 (1962), 1–20.
-/

set_option autoImplicit false

namespace LieCohomology

open Finset

variable {R A W : Type*} [CommRing R] [Ring A] [StarRing A] [Algebra R A]

/-- The form `τ(x y)`. -/
def traceForm (τ : A →ₗ[R] R) : LinearMap.BilinForm R A := (LinearMap.mul R A).compr₂ τ

omit [StarRing A] in
theorem traceForm_apply (τ : A →ₗ[R] R) (x y : A) : traceForm τ x y = τ (x * y) := rfl

variable {ι : Type*} [Fintype ι] {μ σ β γ : ι → Type*} [∀ v, Fintype (μ v)] [∀ v, Fintype (σ v)]
variable [∀ v, DecidableEq (σ v)] [∀ v, Fintype (β v)] [∀ v, Fintype (γ v)]
variable {τ : A →ₗ[R] R} {u : ι → A} {m : ∀ v, μ v → A} {s : ∀ v, σ v → A} {i₀ : ∀ v, σ v}
variable {ε : ι → R} {K : LieSubalgebra R A} {P : Submodule R A}

theorem trace_mul_comm_of_sum (h : ∀ v, IsTraceFrame τ (u v) (m v) (s v) (i₀ v) (ε v))
    (hu : ∑ v, u v = 1) (x y : A) : τ (x * y) = τ (y * x) := by
  rcases isEmpty_or_nonempty ι with _ | ⟨⟨v⟩⟩
  · have h0 : ∀ z : A, z = 0 := fun z => by
      rw [← one_mul z, ← hu, univ_eq_empty, sum_empty, zero_mul]
    rw [h0 (x * y), h0 (y * x)]
  · exact (h v).trace_mul_comm x y

/-- The family put together from the factors. -/
theorem isCasimirFamily_sigma (h : ∀ v, IsTraceFrame τ (u v) (m v) (s v) (i₀ v) (ε v))
    (hu : ∑ v, u v = 1) (hK : ∀ x, x ∈ K ↔ star x = -x) (hP : ∀ x, x ∈ P ↔ star x = x)
    {e : ∀ v, β v → A} {y : ∀ v, γ v → A} (he : ∀ v, IsHermFrame τ (u v) (e v))
    (hy : ∀ v, IsSkewFrame τ (u v) (y v)) :
    IsCasimirFamily (traceForm τ) K P (fun a : Σ v, γ v => y a.1 a.2)
      fun b : Σ v, β v => e b.1 b.2 where
  symm := trace_mul_comm_of_sum h hu
  invariant a b c := by
    have h1 := trace_mul_comm_of_sum h hu b (a * c)
    rw [← mul_assoc, mul_assoc a] at h1
    rw [traceForm_apply, traceForm_apply, Ring.lie_def, Ring.lie_def, sub_mul, mul_sub, map_sub,
      map_sub, mul_assoc, h1]
  lie_KP a ha b hb := by
    rw [hK] at ha
    rw [hP] at hb ⊢
    rw [Ring.lie_def, star_sub, star_mul, star_mul, ha, hb]
    noncomm_ring
  lie_PP a ha b hb := by
    rw [hP] at ha hb
    rw [hK, Ring.lie_def, star_sub, star_mul, star_mul, ha, hb, neg_sub]
  mem_K a := (hK _).mpr ((hy _).star_eq _)
  mem_P b := (hP _).mpr ((he _).star_eq _)
  sum_P p hp := by
    rw [Fintype.sum_sigma]
    refine (sum_congr rfl fun v _ => (he v).frame p ((hP p).mp hp)).trans ?_
    rw [← sum_mul, hu, one_mul]
  sum_K k hk := by
    rw [Fintype.sum_sigma]
    refine (sum_congr rfl fun v _ => (hy v).frame k ((hK k).mp hk)).trans ?_
    rw [sum_neg_distrib, ← sum_mul, hu, one_mul]

variable [LinearOrder R] [IsStrictOrderedRing R]

omit [Fintype ι] in
theorem bracketBound_of_traceFrame {v : ι} (h : IsTraceFrame τ (u v) (m v) (s v) (i₀ v) (ε v))
    (hK : ∀ x, x ∈ K ↔ star x = -x) {e : β v → A} {y : γ v → A} (he : IsHermFrame τ (u v) e)
    (hy : IsSkewFrame τ (u v) y) :
    BracketBound K P (Fintype.card (σ v) * τ (u v) + 2 * ε v) y e := fun f _ hf =>
  (h.sum_bracket he (fun _ _ hab => mul_left_cancel₀ two_ne_zero hab) hy f fun z hz hc w =>
    (hf z ((hK z).mpr hz) (fun x _ => by rw [Ring.lie_def, hc, sub_self]) w).2).ge

variable [AddCommGroup W] [Module R W] {g : LinearMap.BilinForm R W}

theorem curvatureBound_of_traceFrame [DecidableEq ι]
    (h : ∀ v, IsTraceFrame τ (u v) (m v) (s v) (i₀ v) (ε v)) (ho : ∀ v w, v ≠ w → u v * u w = 0)
    {e : ∀ v, β v → A} (he : ∀ v, IsHermFrame τ (u v) (e v)) (hP : ∀ x, x ∈ P ↔ star x = x)
    (hpos : ∀ w, 0 ≤ g w w) (v : ι) :
    CurvatureBound (traceForm τ) g P (fun b : β v => ⟨e v b, (hP _).mpr ((he v).star_eq b)⟩)
      fun b : Σ v, β v => ⟨e b.1 b.2, (hP _).mpr ((he _).star_eq _)⟩ := fun D => by
  let p : ∀ v, β v → P := fun v b => ⟨e v b, (hP _).mpr ((he v).star_eq b)⟩
  have hz : ∀ {w w'} (b : β w) (b' : β w'), w ≠ w' → e w b * e w' b' = 0 := fun {w w'} b b' hw => by
    rw [← (he w).unit_mul, ← (he w').unit_mul, ← mul_assoc, mul_assoc (u w), ← (h w').unit_comm,
      ← mul_assoc (u w), ho w w' hw, zero_mul, zero_mul]
  have hp : ∀ b, ∑ a, τ (e v b * e v a) • p v a = p v b := fun b => Subtype.ext <| by
    rw [AddSubmonoidClass.coe_finset_sum]
    exact ((he v).frame _ ((he v).star_eq b)).trans ((he v).unit_mul b)
  have h1 := (h v).curvature_bound (he v) hpos (w := fun i => D (p v i.1) (p v i.2))
    (fun b z => by
      conv_rhs => beta_reduce; rw [← hp b, map_sum, LinearMap.sum_apply]
      exact sum_congr rfl fun a _ => by rw [map_smul, LinearMap.smul_apply])
    (fun b z => by
      conv_rhs => beta_reduce; rw [← hp z, map_sum]
      exact sum_congr rfl fun a _ => by rw [map_smul])
  -- only the place `v` contributes to the curvature
  have h2 : ∀ (a b : β v) (F : (Σ w, β w) → (Σ w, β w) → R),
      ∑ z, ∑ c, traceForm τ ⁅⁅e v a, e v b⁆, e z.1 z.2⁆ (e c.1 c.2) * F z c =
        ∑ z, ∑ c, τ (⁅⁅e v a, e v b⁆, e v z⁆ * e v c) * F ⟨v, z⟩ ⟨v, c⟩ := fun a b F => by
    rw [Fintype.sum_sigma, Fintype.sum_eq_single v fun w hw => sum_eq_zero fun z _ => ?_]
    · refine sum_congr rfl fun z _ => ?_
      rw [Fintype.sum_sigma, Fintype.sum_eq_single v fun w hw => sum_eq_zero fun c _ => ?_]
      · rfl
      · have : ⁅⁅e v a, e v b⁆, e v z⁆ * e w c = 0 := by
          simp only [Ring.lie_def, sub_mul, mul_sub, mul_assoc, hz _ _ hw.symm, mul_zero, sub_zero]
        rw [traceForm_apply, this, map_zero, zero_mul]
    · have : ⁅⁅e v a, e v b⁆, e w z⁆ = 0 := by
        simp only [Ring.lie_def, sub_mul, mul_sub, mul_assoc, hz _ _ hw.symm, mul_zero, sub_zero]
        simp only [← mul_assoc, hz _ _ hw, zero_mul, sub_zero]
      exact sum_eq_zero fun c _ => by rw [this, map_zero, LinearMap.zero_apply, zero_mul]
  have h3 : ∀ b, ∑ z, g (D (p v b) (p v z)) (D (p v b) (p v z)) ≤
      ∑ z : Σ w, β w, g (D (p v b) (p z.1 z.2)) (D (p v b) (p z.1 z.2)) := fun b => by
    rw [Fintype.sum_sigma]
    exact single_le_sum (f := fun w => ∑ z, g (D (p v b) (p w z)) (D (p v b) (p w z)))
      (fun w _ => sum_nonneg fun z _ => hpos _) (mem_univ v)
  have h4 := sum_le_sum fun b (_ : b ∈ univ) => h3 b
  rw [Fintype.sum_prod_type] at h1
  refine le_trans (by linarith) (h1.trans (le_of_eq ?_))
  rw [Fintype.sum_prod_type]
  refine Eq.trans ?_ (sum_congr rfl fun a _ => sum_congr rfl fun b _ => (h2 a b fun z c =>
    g (D (p v b) (p z.1 z.2)) (D (p v a) (p c.1 c.2))).symm)
  simp only [Fintype.sum_prod_type]
  rw [sum_congr rfl fun b _ => sum_comm, sum_comm]

variable [LieRingModule A W] [LieModule R A W]

/-- **Matsushima's vanishing theorem** for a star algebra. -/
theorem IsTraceFrame.lie_eq_zero_of_casimir [Invertible (2 : R)]
    (h : ∀ v, IsTraceFrame τ (u v) (m v) (s v) (i₀ v) (ε v)) (ho : ∀ v w, v ≠ w → u v * u w = 0)
    (hu : ∑ v, u v = 1) (hs : ∀ (r : R) (x : A), star (r • x) = r • star x)
    (hK : ∀ x, x ∈ K ↔ star x = -x) (hP : ∀ x, x ∈ P ↔ star x = x)
    (hskew : ∀ (x : A) u w, g ⁅x, u⁆ w = -g u ⁅x, w⁆) (hpos : ∀ w, 0 ≤ g w w)
    (hdef : ∀ w, g w w = 0 → w = 0) {α' β' : Type*} [Fintype α'] [Fintype β'] {y : α' → A}
    {e : β' → A} (hye : IsCasimirFamily (traceForm τ) K P y e) {n : ℕ} {θ : P [⋀^Fin n]→ₗ[R] W}
    (hθ : IsEquivariant K θ) (hn : ∀ v, 4 * (n : R) < Fintype.card (σ v) * τ (u v) + 2 * ε v)
    (hcas : ∀ v, casimir W (R := R) y e (θ v) = 0) (x : A) (v : Fin n → P) : ⁅x, θ v⁆ = 0 := by
  have : DecidableEq ι := (Fintype.equivFin ι).decidableEq
  have he := fun v => (h v).isHermFrame hs
  have hy := fun v => (h v).isSkewFrame hs
  have hf := isCasimirFamily_sigma h hu hK hP he hy
  have hx : x ∈ K.toSubmodule ⊔ P := by
    have : x = (⅟2 : R) • (x - star x) + (⅟2 : R) • (x + star x) := by
      rw [← smul_add, sub_add_add_cancel, ← two_smul R x, smul_smul, invOf_mul_self, one_smul]
    rw [this]
    refine add_mem (Submodule.mem_sup_left ?_) (Submodule.mem_sup_right ?_)
    · exact (hK _).mpr (by rw [hs, star_sub, star_star, ← smul_neg, neg_sub])
    · exact (hP _).mpr (by rw [hs, star_add, star_star, add_comm])
  exact LieCohomology.lie_eq_zero_of_casimir hf hskew hpos hdef hθ
    (fun v => bracketBound_of_traceFrame (h v) hK (he v) (hy v))
    (fun v => curvatureBound_of_traceFrame h ho he hP hpos v) hn
    (fun v => by rw [hf.casimir_eq hye]; exact hcas v) hx v

end LieCohomology
