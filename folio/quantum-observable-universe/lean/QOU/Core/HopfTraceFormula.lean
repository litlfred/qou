import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.FreeModule.Basic
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
import Mathlib.Algebra.Module.Projective

/-!
# Trace is additive over an invariant submodule and its quotient

Over a commutative ring `K`, let `f` be an endomorphism of a finite free module `V` preserving a
submodule `W`, with `W` and `V ⧸ W` finite free. Then
`tr f = tr (f|_W) + tr (f on V/W)` (`trace_eq_restrict_add_mapQ`).

Proof: `V ⧸ W` is free, hence projective, so the quotient map `π : V → V/W` has a linear section
`s`; the retraction `r = id − s ∘ π` lands in `W`, and `ι ∘ r + s ∘ π = id`. Then
`tr f = tr (ι ∘ (r ∘ f)) + tr (s ∘ (π ∘ f))`, and cyclicity turns the two terms into
`tr (r ∘ f ∘ ι) = tr (f|_W)` and `tr (π ∘ f ∘ s) = tr (f on V/W)`.

Over a field every hypothesis holds automatically, so the field statement is the special case.

Bean `qou-h0zz` (step 3, the Hopf trace formula); ring-first restatement for bean `qou-w8es`
(owner 2026-12-14, "Then restate. Not an exception."). Linear algebra; no analysis.
-/

namespace QOU.Core.TraceQuotient

open LinearMap Submodule

variable {K V : Type*} [CommRing K] [AddCommGroup V] [Module K V] [Module.Free K V] [Module.Finite K V]

/-- **Trace adds over an invariant subspace and its quotient.** -/
theorem trace_eq_restrict_add_mapQ (W : Submodule K V) [Module.Free K W] [Module.Finite K W]
    [Module.Free K (V ⧸ W)] [Module.Finite K (V ⧸ W)] (f : V →ₗ[K] V)
    (hf : W ≤ W.comap f) :
    trace K V f =
      trace K W (f.restrict (p := W) (q := W) (fun x hx => Submodule.mem_comap.mp (hf hx))) + trace K (V ⧸ W) (W.mapQ W f hf) := by
  obtain ⟨s, hs⟩ := Module.projective_lifting_property W.mkQ LinearMap.id W.mkQ_surjective
  have hsx : ∀ y, W.mkQ (s y) = y := fun y => by
    simpa using congrArg (fun g => g y) hs
  have hmem : ∀ x : V, x - s (W.mkQ x) ∈ W := fun x => by
    rw [← Submodule.Quotient.mk_eq_zero, Submodule.Quotient.mk_sub]
    have := hsx (W.mkQ x); simp only [mkQ_apply] at this ⊢; rw [this, sub_self]
  let r : V →ₗ[K] W :=
    (LinearMap.id - s ∘ₗ W.mkQ).codRestrict W (fun x => by simpa using hmem x)
  have hsplit : W.subtype ∘ₗ r + s ∘ₗ W.mkQ = LinearMap.id := by
    ext x; simp [r]
  have h1 : r ∘ₗ f ∘ₗ W.subtype = f.restrict (p := W) (q := W) (fun x hx => Submodule.mem_comap.mp (hf hx)) := by
    ext ⟨w, hw⟩
    have hfw : W.mkQ (f w) = 0 := by
      simpa [Submodule.Quotient.mk_eq_zero] using hf hw
    simp [r, hfw]
  have h2 : W.mkQ ∘ₗ f ∘ₗ s = W.mapQ W f hf := by
    refine LinearMap.ext fun y => ?_
    conv_rhs => rw [← hsx y]
    simp
  calc trace K V f = trace K V ((W.subtype ∘ₗ r + s ∘ₗ W.mkQ) ∘ₗ f) := by rw [hsplit]; rfl
    _ = trace K V (W.subtype ∘ₗ (r ∘ₗ f)) + trace K V (s ∘ₗ (W.mkQ ∘ₗ f)) := by
        rw [add_comp, map_add, comp_assoc, comp_assoc]
    _ = trace K W ((r ∘ₗ f) ∘ₗ W.subtype) + trace K (V ⧸ W) ((W.mkQ ∘ₗ f) ∘ₗ s) := by
        rw [trace_comp_comm' W.subtype, trace_comp_comm' s]
    _ = _ := by rw [comp_assoc, comp_assoc, h1, h2]

/-- Intertwined endomorphisms have the same trace (no freeness needed). -/
theorem trace_eq_of_intertwine {M N : Type*} [AddCommGroup M] [Module K M]
    [AddCommGroup N] [Module K N] (e : M ≃ₗ[K] N)
    (g : M →ₗ[K] M) (h : N →ₗ[K] N) (he : ∀ x, h (e x) = e (g x)) :
    trace K M g = trace K N h := by
  rw [← trace_conj' g e]
  congr 1
  refine LinearMap.ext fun y => ?_
  rw [LinearEquiv.conj_apply_apply, ← he, LinearEquiv.apply_symm_apply]

/-- **Pulling back along a permutation has trace the number of fixed points.** For a finite set
`X` and `e : Perm X`, the map `y ↦ y ∘ e` on `X → K` is the sum of the rank-one maps
`y ↦ y (e x) • δ_x`, and the trace of `y ↦ y (e x) • δ_x` is `δ_x (e x)`, which is `1` exactly
when `e x = x`. No basis or matrix is used. -/
theorem trace_funLeft {X : Type*} [Fintype X] [DecidableEq X] (e : Equiv.Perm X) :
    trace K (X → K) (LinearMap.funLeft K K e) =
      ((Finset.univ.filter (fun x => e x = x)).card : K) := by
  have hsum : LinearMap.funLeft K K e =
      ∑ x, (LinearMap.proj (R := K) (φ := fun _ : X => K) (e x)).smulRight
        (Pi.single x (1 : K)) := by
    apply LinearMap.ext; intro y; funext z
    simp only [LinearMap.funLeft_apply, Function.comp_apply, LinearMap.coeFn_sum,
      Finset.sum_apply, LinearMap.smulRight_apply, LinearMap.coe_proj, Function.eval,
      Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero,
      Finset.sum_ite_eq, Finset.mem_univ, if_true]
  rw [hsum, map_sum]
  simp only [LinearMap.trace_smulRight, LinearMap.coe_proj, Function.eval, Pi.single_apply]
  rw [Finset.sum_boole]

/-- **A permutation of cells has trace the number of fixed cells.** For a finite set `X` of
cells and `σ : Perm X`, the map `y ↦ y ∘ σ⁻¹` on `X → K` has trace `#{x | σ x = x}`. This is
why the chain-level characters `χ_{C_k}(g)` are fixed-cell counts. -/
theorem trace_funLeft_perm {X : Type*} [Fintype X] [DecidableEq X] (σ : Equiv.Perm X) :
    trace K (X → K) (LinearMap.funLeft K K σ.symm) =
      ((Finset.univ.filter (fun x => σ x = x)).card : K) := by
  rw [trace_funLeft]
  congr 2
  ext x
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Equiv.symm_apply_eq]
  exact eq_comm

end QOU.Core.TraceQuotient

/-!
# The Hopf trace formula for a two-step chain complex

`C₂ --d₂--> C₁ --d₁--> C₀` with `d₁ ∘ d₂ = 0`, and a chain map `(f₀, f₁, f₂)`. The homology is
`H₀ = C₀ / im d₁`, `H₁ = ker d₁ / im d₂`, `H₂ = ker d₂`. Then
`tr f₀ − tr f₁ + tr f₂ = tr (f on H₀) − tr (f on H₁) + tr (f on H₂)` (`hopf_trace`).

This is the algebraic content of the Hopf trace formula for a finite 2-dimensional cell complex,
such as the cell structure of Bring's surface used in `BringHarmonicTypes.lean`.
-/

namespace QOU.Core.HopfTrace

open LinearMap Submodule QOU.Core.TraceQuotient

variable {K C₀ C₁ C₂ : Type*} [CommRing K]
  [AddCommGroup C₀] [Module K C₀] [AddCommGroup C₁] [Module K C₁]
  [AddCommGroup C₂] [Module K C₂]

/-- A two-step chain complex with a chain endomorphism. -/
structure ChainEnd (K C₀ C₁ C₂ : Type*) [CommRing K]
    [AddCommGroup C₀] [Module K C₀] [AddCommGroup C₁] [Module K C₁]
    [AddCommGroup C₂] [Module K C₂] where
  d₁ : C₁ →ₗ[K] C₀
  d₂ : C₂ →ₗ[K] C₁
  dd : ∀ x, d₁ (d₂ x) = 0
  f₀ : C₀ →ₗ[K] C₀
  f₁ : C₁ →ₗ[K] C₁
  f₂ : C₂ →ₗ[K] C₂
  comm₁ : ∀ x, d₁ (f₁ x) = f₀ (d₁ x)
  comm₂ : ∀ x, d₂ (f₂ x) = f₁ (d₂ x)

namespace ChainEnd

variable (c : ChainEnd K C₀ C₁ C₂)

theorem range_d₁_inv : range c.d₁ ≤ (range c.d₁).comap c.f₀ := by
  rintro _ ⟨x, rfl⟩; exact ⟨c.f₁ x, c.comm₁ x⟩

theorem ker_d₁_inv : ker c.d₁ ≤ (ker c.d₁).comap c.f₁ := by
  intro x hx; simp only [mem_comap, mem_ker] at hx ⊢; rw [c.comm₁, hx, map_zero]

theorem range_d₂_inv : range c.d₂ ≤ (range c.d₂).comap c.f₁ := by
  rintro _ ⟨x, rfl⟩; exact ⟨c.f₂ x, c.comm₂ x⟩

theorem ker_d₂_inv : ker c.d₂ ≤ (ker c.d₂).comap c.f₂ := by
  intro x hx; simp only [mem_comap, mem_ker] at hx ⊢; rw [c.comm₂, hx, map_zero]

theorem range_d₂_le : range c.d₂ ≤ ker c.d₁ := by
  rintro _ ⟨x, rfl⟩; exact c.dd x

/-- Cycles in degree one. -/
abbrev Z₁ := ker c.d₁
/-- Boundaries in degree one, inside the cycles. -/
abbrev B₁ : Submodule K c.Z₁ := (range c.d₂).comap c.Z₁.subtype

/-- `f₁` on the cycles. -/
def fZ : c.Z₁ →ₗ[K] c.Z₁ :=
  c.f₁.restrict (p := c.Z₁) (q := c.Z₁) (fun x hx => mem_comap.mp (c.ker_d₁_inv hx))

theorem B₁_inv : c.B₁ ≤ c.B₁.comap c.fZ := by
  intro z hz
  simp only [mem_comap, Submodule.coe_subtype] at hz ⊢
  exact c.range_d₂_inv hz

/-- `f` on `H₀ = C₀ / im d₁`. -/
def h₀ : (C₀ ⧸ range c.d₁) →ₗ[K] (C₀ ⧸ range c.d₁) := (range c.d₁).mapQ _ c.f₀ c.range_d₁_inv
/-- `f` on `H₁ = ker d₁ / im d₂`. -/
def h₁ : (c.Z₁ ⧸ c.B₁) →ₗ[K] (c.Z₁ ⧸ c.B₁) := c.B₁.mapQ _ c.fZ c.B₁_inv
/-- `f` on `H₂ = ker d₂`. -/
def h₂ : ker c.d₂ →ₗ[K] ker c.d₂ :=
  c.f₂.restrict (p := ker c.d₂) (q := ker c.d₂) (fun x hx => mem_comap.mp (c.ker_d₂_inv hx))

/-- **Hopf trace formula** for a two-step complex over a commutative ring, when the boundaries
`im d₁`, the cycles `ker d₁`, `ker d₂`, the boundaries `B₁` and the homology `H₀`, `H₁` are finite
free (automatic over a field), with finite free chain groups. -/
theorem hopf_trace
    [Module.Free K C₀] [Module.Finite K C₀] [Module.Free K C₁] [Module.Finite K C₁]
    [Module.Free K C₂] [Module.Finite K C₂]
    [Module.Free K (range c.d₁)] [Module.Finite K (range c.d₁)]
    [Module.Free K (C₀ ⧸ range c.d₁)] [Module.Finite K (C₀ ⧸ range c.d₁)]
    [Module.Free K (ker c.d₁)] [Module.Finite K (ker c.d₁)]
    [Module.Free K (ker c.d₂)] [Module.Finite K (ker c.d₂)]
    [Module.Free K c.B₁] [Module.Finite K c.B₁]
    [Module.Free K (c.Z₁ ⧸ c.B₁)] [Module.Finite K (c.Z₁ ⧸ c.B₁)] :
    trace K C₀ c.f₀ - trace K C₁ c.f₁ + trace K C₂ c.f₂ =
      trace K _ c.h₀ - trace K _ c.h₁ + trace K _ c.h₂ := by
  -- the two remaining quotients are free through `C / ker d ≅ im d`
  haveI : Module.Free K (C₁ ⧸ ker c.d₁) := Module.Free.of_equiv c.d₁.quotKerEquivRange.symm
  haveI : Module.Finite K (C₁ ⧸ ker c.d₁) := Module.Finite.equiv c.d₁.quotKerEquivRange.symm
  have eB : (C₂ ⧸ ker c.d₂) ≃ₗ[K] c.B₁ :=
    c.d₂.quotKerEquivRange.trans (Submodule.comapSubtypeEquivOfLe c.range_d₂_le).symm
  haveI : Module.Free K (C₂ ⧸ ker c.d₂) := Module.Free.of_equiv eB.symm
  haveI : Module.Finite K (C₂ ⧸ ker c.d₂) := Module.Finite.equiv eB.symm
  -- split each chain group
  have e0 := trace_eq_restrict_add_mapQ (range c.d₁) c.f₀ c.range_d₁_inv
  have e1 := trace_eq_restrict_add_mapQ (ker c.d₁) c.f₁ c.ker_d₁_inv
  have e2 := trace_eq_restrict_add_mapQ (ker c.d₂) c.f₂ c.ker_d₂_inv
  have eZ := trace_eq_restrict_add_mapQ c.B₁ c.fZ c.B₁_inv
  -- C₁ / ker d₁ ≅ im d₁
  have i1 : trace K _ ((ker c.d₁).mapQ _ c.f₁ c.ker_d₁_inv) =
      trace K _ (c.f₀.restrict (p := range c.d₁) (q := range c.d₁)
        (fun x hx => mem_comap.mp (c.range_d₁_inv hx))) := by
    refine trace_eq_of_intertwine (c.d₁.quotKerEquivRange) _ _ fun x => ?_
    induction x using Submodule.Quotient.induction_on with
    | H y => apply Subtype.ext; simp [c.comm₁]
  -- C₂ / ker d₂ ≅ im d₂ ≅ B₁
  have i2 : trace K _ ((ker c.d₂).mapQ _ c.f₂ c.ker_d₂_inv) =
      trace K _ (c.fZ.restrict (p := c.B₁) (q := c.B₁)
        (fun x hx => mem_comap.mp (c.B₁_inv hx))) := by
    refine trace_eq_of_intertwine
      (c.d₂.quotKerEquivRange.trans (Submodule.comapSubtypeEquivOfLe c.range_d₂_le).symm)
      _ _ fun x => ?_
    induction x using Submodule.Quotient.induction_on with
    | H y => apply Subtype.ext; apply Subtype.ext; simp [fZ, c.comm₂]
  have hZ : trace K _ (c.f₁.restrict (p := ker c.d₁) (q := ker c.d₁)
      (fun x hx => mem_comap.mp (c.ker_d₁_inv hx))) = trace K _ c.fZ := rfl
  rw [e0, e1, e2, hZ, eZ, i1, i2]
  simp only [h₀, h₁, h₂]
  ring

end ChainEnd

end QOU.Core.HopfTrace
