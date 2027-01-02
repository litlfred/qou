import MathlibExt.ThreeSymmetricClassification
import Mathlib.Algebra.Lie.TraceForm

/-!
# The reductive complement of the isotropy algebra

Let `𝔤` be a real Lie algebra that acts on a space with an invariant metric, transitively near a
point `o`, and let `π : 𝔤 → T` be the evaluation at `o` with values in the tangent space. The kernel
of `π` is the isotropy algebra `𝔥`. No complement of `𝔥` is given. This file constructs one.

* `trace_eq_add`: the trace of a map that preserves `ker π` is the sum of the traces on `ker π` and
  on `T`.
* `trace_sq_nonpos`: the square of a skew map has trace at most zero, and zero only for the zero
  map.
* `killing_neg`: the Killing form of `𝔤` is negative on the nonzero elements of `𝔥`, if `𝔥` acts
  faithfully on `T` by skew maps.
* `exists_isReductive`: the orthogonal complement of `𝔥` for the Killing form of `𝔤` is a
  complement that `𝔥` preserves.
* `exists_isNearlyKahlerPair`: the case of a nearly Kähler structure. The connection enters through
  the operators `N a = ∇ a*` at the point `o`, where `a*` is the vector field of `a`. They are
  determined by the metric, and they do not use a complement.

No compactness of the group or of the isotropy group is assumed. The usual proof averages over the
isotropy group, so it needs that this group is compact.
-/

namespace MathlibExt.ThreeSymmetric

open Module

section ring

variable {R L T : Type*} [CommRing R] [AddCommGroup L] [Module R L] [AddCommGroup T] [Module R T]

/-- **The trace is additive.** Here `f` preserves `ker π` and induces `f'` on `T`. -/
theorem trace_eq_add {κ τ : Type*} [Fintype κ] [Fintype τ] {π : L →ₗ[R] T} {s : T →ₗ[R] L}
    (hs : ∀ t, π (s t) = t) (b : Basis κ R (LinearMap.ker π)) (c : Basis τ R T)
    {f : L →ₗ[R] L} {k : LinearMap.ker π →ₗ[R] LinearMap.ker π} {f' : T →ₗ[R] T}
    (hk : ∀ x, (k x : L) = f x) (hf : ∀ x, π (f x) = f' (π x)) :
    LinearMap.trace R L f = LinearMap.trace R _ k + LinearMap.trace R T f' := by
  let e : L ≃ₗ[R] LinearMap.ker π × T :=
    { toFun := fun x => (⟨x - s (π x), by rw [LinearMap.mem_ker, map_sub, hs, sub_self]⟩, π x)
      map_add' := fun x y => Prod.ext (Subtype.ext (by
        change x + y - s (π (x + y)) = x - s (π x) + (y - s (π y))
        rw [map_add, map_add]; abel)) (map_add π x y)
      map_smul' := fun r x => Prod.ext (Subtype.ext (by
        change r • x - s (π (r • x)) = r • (x - s (π x))
        rw [map_smul, map_smul, smul_sub])) (map_smul π r x)
      invFun := fun p => p.1 + s p.2
      left_inv := fun x => sub_add_cancel _ _
      right_inv := fun p => by
        have h0 : π (p.1 : L) = 0 := p.1.2
        have h1 : π ((p.1 : L) + s p.2) = p.2 := by rw [map_add, h0, hs, zero_add]
        exact Prod.ext (Subtype.ext (by
          change (p.1 : L) + s p.2 - s (π ((p.1 : L) + s p.2)) = p.1
          rw [h1, add_sub_cancel_right])) h1 }
  have he1 : ∀ i, (b.prod c).map e.symm (Sum.inl i) = b i := fun i => by
    change (((b.prod c (Sum.inl i)).1 : LinearMap.ker π) : L) + s (b.prod c (Sum.inl i)).2 = b i
    rw [Basis.prod_apply_inl_fst, Basis.prod_apply_inl_snd, map_zero, add_zero]
  have he2 : ∀ i, (b.prod c).map e.symm (Sum.inr i) = s (c i) := fun i => by
    change (((b.prod c (Sum.inr i)).1 : LinearMap.ker π) : L) + s (b.prod c (Sum.inr i)).2 = s (c i)
    rw [Basis.prod_apply_inr_fst, Basis.prod_apply_inr_snd, Submodule.coe_zero, zero_add]
  rw [trace_eq_sum_coord ((b.prod c).map e.symm), Fintype.sum_sum_type, trace_eq_sum_coord b,
    trace_eq_sum_coord c]
  congr 1
  · refine Finset.sum_congr rfl fun i _ => ?_
    have h0 : π (b i : L) = 0 := (b i).2
    have h1 : (e (f (b i))).1 = k (b i) := Subtype.ext (by
      change f (b i) - s (π (f (b i))) = _
      rw [hf, h0, map_zero, map_zero, sub_zero, hk])
    rw [he1, ← h1]
    exact Basis.prod_repr_inl _ _ _ _
  · refine Finset.sum_congr rfl fun i _ => ?_
    have h1 : (e (f (s (c i)))).2 = f' (c i) := by
      change π (f (s (c i))) = _
      rw [hf, hs]
    rw [he2, ← h1]
    exact Basis.prod_repr_inr _ _ _ _

end ring

section real

variable {L T : Type*} [AddCommGroup T] [Module ℝ T] [FiniteDimensional ℝ T]

/-- The square of a skew map has trace at most zero, and zero only for the zero map. -/
theorem trace_sq_nonpos {B : LinearMap.BilinForm ℝ T} (hsymm : ∀ x y, B x y = B y x)
    (hpos : ∀ x, x ≠ 0 → 0 < B x x) {A : End ℝ T} (hA : ∀ x y, B (A x) y = -B x (A y)) :
    LinearMap.trace ℝ T (A * A) ≤ 0 ∧ (LinearMap.trace ℝ T (A * A) = 0 → A = 0) := by
  letI := InnerProductSpace.Core.toNormedAddCommGroup (cd := coreOfForm B hsymm hpos)
  letI := InnerProductSpace.ofCore (coreOfForm B hsymm hpos).toCore
  let b := stdOrthonormalBasis ℝ T
  have hi : ∀ x y : T, inner ℝ x y = B x y := fun x y => rfl
  have hn : ∀ x, 0 ≤ B x x := fun x => by
    by_cases h : x = 0
    · rw [h, map_zero]
    · exact (hpos x h).le
  have h1 : LinearMap.trace ℝ T (A * A) = -∑ i, B (A (b i)) (A (b i)) := by
    rw [trace_eq_sum_coord b.toBasis, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [OrthonormalBasis.coe_toBasis_repr_apply, OrthonormalBasis.repr_apply_apply, hi,
      OrthonormalBasis.coe_toBasis, Module.End.mul_apply, hA, neg_neg]
  rw [h1]
  refine ⟨neg_nonpos.mpr (Finset.sum_nonneg fun i _ => hn _), fun h => ?_⟩
  rw [neg_eq_zero, Finset.sum_eq_zero_iff_of_nonneg fun i _ => hn _] at h
  refine b.toBasis.ext fun i => ?_
  by_contra hne
  rw [OrthonormalBasis.coe_toBasis] at hne
  exact (hpos _ hne).ne' (h i (Finset.mem_univ i))

variable [LieRing L] [LieAlgebra ℝ L] {π : L →ₗ[ℝ] T} {s : T →ₗ[ℝ] L}
  {g : LinearMap.BilinForm ℝ T}

section isotropy

variable (hs : ∀ t, π (s t) = t) (hcl : ∀ a b, π a = 0 → π b = 0 → π ⁅a, b⁆ = 0)
include hs hcl

omit [FiniteDimensional ℝ T] in
theorem isotropyAction_eval {a : L} (ha : π a = 0) (x : L) :
    isotropyAction s π a (π x) = π ⁅a, x⁆ := by
  have h := hcl a (x - s (π x)) ha (by rw [map_sub, hs, sub_self])
  rw [lie_sub, map_sub, sub_eq_zero] at h
  exact h.symm

omit [FiniteDimensional ℝ T] in
theorem isotropyAction_lie {a b : L} (ha : π a = 0) (hb : π b = 0) :
    isotropyAction s π ⁅a, b⁆ = isotropyAction s π a * isotropyAction s π b -
      isotropyAction s π b * isotropyAction s π a := LinearMap.ext fun t => by
  obtain ⟨x, rfl⟩ : ∃ x, π x = t := ⟨s t, hs t⟩
  rw [LinearMap.sub_apply, Module.End.mul_apply, Module.End.mul_apply,
    isotropyAction_eval hs hcl (hcl a b ha hb), isotropyAction_eval hs hcl hb,
    isotropyAction_eval hs hcl ha, isotropyAction_eval hs hcl ha, isotropyAction_eval hs hcl hb,
    lie_lie, map_sub]

variable [FiniteDimensional ℝ L] (hsymm : ∀ x y, g x y = g y x) (hpos : ∀ x, x ≠ 0 → 0 < g x x)
  (hskew : ∀ a x y, π a = 0 → g (π ⁅a, x⁆) (π y) = -g (π x) (π ⁅a, y⁆))
  (hfaith : ∀ a, π a = 0 → (∀ x, π ⁅a, x⁆ = 0) → a = 0)
include hsymm hpos hskew hfaith

/-- **The Killing form is negative on the isotropy algebra.** -/
theorem killing_neg {a : L} (ha : π a = 0) (h0 : a ≠ 0) : killingForm ℝ L a a < 0 := by
  have ρskew : ∀ {a : L}, π a = 0 → ∀ x y,
      g (isotropyAction s π a x) y = -g x (isotropyAction s π a y) := fun {a} ha x y => by
    have := hskew a (s x) (s y) ha
    rwa [hs, hs] at this
  have ρzero : ∀ {a : L}, π a = 0 → isotropyAction s π a = 0 → a = 0 := fun {a} ha h =>
    hfaith a ha fun x => by rw [← isotropyAction_eval hs hcl ha, h, LinearMap.zero_apply]
  -- the action of `a` on the isotropy algebra
  let k : LinearMap.ker π →ₗ[ℝ] LinearMap.ker π :=
    (LieAlgebra.ad ℝ L a).restrict fun x hx => hcl a x ha hx
  -- the trace form of the isotropy representation, which `k` preserves
  let β : LinearMap.BilinForm ℝ (LinearMap.ker π) :=
    LinearMap.mk₂ ℝ (fun x y => -LinearMap.trace ℝ T
        (isotropyAction s π (x : L) * isotropyAction s π (y : L)))
      (fun x x' y => by
        beta_reduce; rw [Submodule.coe_add, map_add, add_mul, map_add, neg_add])
      (fun c x y => by
        beta_reduce; rw [Submodule.coe_smul, map_smul, smul_mul_assoc, map_smul, smul_neg])
      (fun x y y' => by
        beta_reduce; rw [Submodule.coe_add, map_add, mul_add, map_add, neg_add])
      fun c x y => by
        beta_reduce; rw [Submodule.coe_smul, map_smul, mul_smul_comm, map_smul, smul_neg]
  have hβ : ∀ x y, β x y = -LinearMap.trace ℝ T
      (isotropyAction s π (x : L) * isotropyAction s π (y : L)) := fun _ _ => rfl
  have h1 := (trace_sq_nonpos (B := β) (A := k)
    (fun x y => by rw [hβ, hβ, LinearMap.trace_mul_comm])
    (fun x hx => by
      obtain ⟨p, q⟩ := trace_sq_nonpos hsymm hpos (ρskew x.2)
      rw [hβ]
      refine neg_pos.mpr (lt_of_le_of_ne p fun h => hx (Subtype.ext (ρzero x.2 (q h)))))
    fun x y => by
      have e : ∀ x : LinearMap.ker π, ((k x : LinearMap.ker π) : L) = ⁅a, (x : L)⁆ := fun _ => rfl
      rw [hβ, hβ, e, e, isotropyAction_lie hs hcl ha x.2, isotropyAction_lie hs hcl ha y.2,
        sub_mul, mul_sub, map_sub, map_sub, mul_assoc, LinearMap.trace_mul_comm ℝ
        (isotropyAction s π a), mul_assoc, mul_assoc]
      ring).1
  obtain ⟨h2, h3⟩ := trace_sq_nonpos hsymm hpos (ρskew ha)
  have h4 : killingForm ℝ L a a = LinearMap.trace ℝ _ (k * k) +
      LinearMap.trace ℝ T (isotropyAction s π a * isotropyAction s π a) := by
    rw [killingForm_apply_apply]
    refine trace_eq_add hs (Module.finBasis ℝ _) (Module.finBasis ℝ T) (fun x => rfl) fun x => ?_
    rw [Module.End.mul_apply, isotropyAction_eval hs hcl ha, isotropyAction_eval hs hcl ha]
    rfl
  have h5 := lt_of_le_of_ne h2 fun h => h0 (ρzero ha (h3 h))
  linarith

/-- **An invariant complement of the isotropy algebra exists**: its orthogonal complement for the
Killing form. No compactness is assumed. -/
theorem exists_isReductive_of_section : ∃ ι : T →ₗ[ℝ] L, IsReductive ι π ∧
    ∀ t a, π a = 0 → killingForm ℝ L (ι t) a = 0 := by
  -- the Killing form on the isotropy algebra
  let K : LinearMap.ker π →ₗ[ℝ] Dual ℝ (LinearMap.ker π) :=
    (killingForm ℝ L).compl₁₂ (LinearMap.ker π).subtype (LinearMap.ker π).subtype
  have hK : Function.Injective K := (injective_iff_map_eq_zero K).mpr fun x hx => by
    by_contra h
    have h1 := killing_neg hs hcl hsymm hpos hskew hfaith x.2 fun e => h (Subtype.ext e)
    exact h1.ne (LinearMap.congr_fun hx x)
  let e := LinearEquiv.ofInjectiveOfFinrankEq K hK Subspace.dual_finrank_eq.symm
  let p : L →ₗ[ℝ] LinearMap.ker π :=
    e.symm.toLinearMap ∘ₗ (killingForm ℝ L).compl₁₂ LinearMap.id (LinearMap.ker π).subtype
  have hp : ∀ x a, π a = 0 → killingForm ℝ L (p x : L) a = killingForm ℝ L x a :=
    fun x a ha => LinearMap.congr_fun (e.apply_symm_apply
      ((killingForm ℝ L).compl₁₂ LinearMap.id (LinearMap.ker π).subtype x)) ⟨a, ha⟩
  obtain ⟨ι, h1, h2⟩ : ∃ ι : T →ₗ[ℝ] L, (∀ t, π (ι t) = t) ∧
      ∀ t a, π a = 0 → killingForm ℝ L (ι t) a = 0 := by
    refine ⟨s - (LinearMap.ker π).subtype ∘ₗ p ∘ₗ s, fun t => ?_, fun t a ha => ?_⟩
    · change π (s t - (p (s t) : L)) = t
      rw [map_sub, hs, show π (p (s t) : L) = 0 from (p (s t)).2, sub_zero]
    · change killingForm ℝ L (s t - (p (s t) : L)) a = 0
      rw [map_sub, LinearMap.sub_apply, hp _ _ ha, sub_self]
  refine ⟨ι, ⟨h1, hcl, fun a x ha => ?_⟩, h2⟩
  -- the difference is in the isotropy algebra and orthogonal to it
  by_contra hne
  have h3 : π (ι (π ⁅a, ι x⁆) - ⁅a, ι x⁆) = 0 := by rw [map_sub, h1, sub_self]
  have h4 : ∀ u d, π d = 0 → killingForm ℝ L (ι u - ⁅a, ι x⁆) d = 0 := fun u d hd => by
    rw [map_sub, LinearMap.sub_apply, h2 _ _ hd, zero_sub, neg_eq_zero, killingForm,
      LieModule.traceForm_apply_lie_apply', neg_eq_zero]
    exact h2 x _ (hcl a d ha hd)
  exact (killing_neg hs hcl hsymm hpos hskew hfaith h3 (sub_ne_zero.mpr hne)).ne (h4 _ _ h3)

end isotropy

/-- The same, for a surjective evaluation map. -/
theorem exists_isReductive [FiniteDimensional ℝ L] (hπ : Function.Surjective π)
    (hcl : ∀ a b, π a = 0 → π b = 0 → π ⁅a, b⁆ = 0) (hsymm : ∀ x y, g x y = g y x)
    (hpos : ∀ x, x ≠ 0 → 0 < g x x)
    (hskew : ∀ a x y, π a = 0 → g (π ⁅a, x⁆) (π y) = -g (π x) (π ⁅a, y⁆))
    (hfaith : ∀ a, π a = 0 → (∀ x, π ⁅a, x⁆ = 0) → a = 0) :
    ∃ ι : T →ₗ[ℝ] L, IsReductive ι π := by
  obtain ⟨s, hs⟩ := π.exists_rightInverse_of_surjective (LinearMap.range_eq_top.mpr hπ)
  obtain ⟨ι, h, -⟩ := exists_isReductive_of_section (s := s) (LinearMap.congr_fun hs) hcl hsymm hpos
    hskew hfaith
  exact ⟨ι, h⟩

/-- **A nearly Kähler pair from the action at one point.** The operators `N a` are `∇ a*` at the
point `o`, for the vector field `a*` of `a`. They are skew because `a*` preserves the metric, and
`torsion` says that `∇` has no torsion. The derivative of `J` in the direction `π a` is
`(N a) J - J (N a)`, because `a*` preserves `J`. -/
theorem exists_isNearlyKahlerPair [FiniteDimensional ℝ L] {J : End ℝ T} {N : L →ₗ[ℝ] End ℝ T}
    (hπ : Function.Surjective π) (hsymm : ∀ x y, g x y = g y x) (hpos : ∀ x, x ≠ 0 → 0 < g x x)
    (hsq : ∀ x, J (J x) = -x) (hJ : ∀ x y, g (J x) y = -g x (J y))
    (torsion : ∀ a b, N a (π b) - N b (π a) = π ⁅a, b⁆)
    (hN : ∀ a x y, g (N a x) y = -g x (N a y))
    (hNJ : ∀ a, π a = 0 → ∀ x, N a (J x) = J (N a x))
    (hfaith : ∀ a, π a = 0 → (∀ x, π ⁅a, x⁆ = 0) → a = 0)
    (nearly : ∀ a, N a (J (π a)) = J (N a (π a))) (strict : ¬ ∀ a x, N a (J x) = J (N a x)) :
    ∃ ι : T →ₗ[ℝ] L, IsNearlyKahlerPair g J (N ∘ₗ ι) ι π := by
  have h0 : ∀ {a}, π a = 0 → ∀ b, π ⁅a, b⁆ = N a (π b) := fun {a} ha b => by
    rw [← torsion, ha, map_zero, sub_zero]
  obtain ⟨ι, hι⟩ := exists_isReductive hπ (fun a b ha hb => by rw [h0 ha, hb, map_zero]) hsymm hpos
    (fun a x y ha => by rw [h0 ha, h0 ha, hN]) hfaith
  refine ⟨ι, ⟨⟨hι, fun x y => ?_, fun a x y ha => ?_, fun a x ha => ?_⟩, fun a ha h => ?_, hsymm,
    hpos, hsq, hJ, fun x => hN _, fun x => ?_, fun h => strict fun a x => ?_⟩⟩
  · have := torsion (ι x) (ι y)
    rwa [hι.proj, hι.proj] at this
  · rw [h0 ha, h0 ha, hι.proj, hι.proj, hN]
  · rw [h0 ha, h0 ha, hι.proj, hι.proj, hNJ a ha]
  · refine hfaith a ha fun x => ?_
    have := h (π x)
    rwa [h0 ha, hι.proj, ← h0 ha] at this
  · have := nearly (ι x)
    rwa [hι.proj] at this
  · have h1 := h (π a) x
    have h2 := hNJ (a - ι (π a)) (by rw [map_sub, hι.proj, sub_self]) x
    change N (ι (π a)) (J x) = J (N (ι (π a)) x) at h1
    rw [map_sub, LinearMap.sub_apply, LinearMap.sub_apply, h1, map_sub] at h2
    exact sub_left_injective h2

end real

end MathlibExt.ThreeSymmetric
