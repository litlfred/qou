import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.Algebra.Module.Projective

/-!
# Hopf trace formula for a three-term cochain complex

Stage S1 of the `H¹` bridge (`qou-w8es`, audit `docs/audits/2026-12-14-s5-genus-four-signature.md`,
Addendum 1).

Over a field `K`, let `C⁰ →d₀ C¹ →d₁ C²` be a cochain complex (`d₁ ∘ d₀ = 0`) of
finite-dimensional spaces, with endomorphisms `gᵢ` commuting with the differentials. Then

  `tr g₀ − tr g₁ + tr g₂ = tr (g on H⁰) − tr (g on H¹) + tr (g on H²)`,

with `H⁰ = ker d₀`, `H¹ = ker d₁ / im d₀`, `H² = C² / im d₁`.

The pinned Mathlib has neither the additivity of the trace on an invariant subspace nor the Hopf
trace formula, so both are proved here. The additivity uses a retraction onto the subspace and a
section of the quotient map, and the cyclicity of the trace (`LinearMap.trace_comp_comm'`).

-- Ref: [hatcher2002] A. Hatcher, Algebraic Topology, Thm 2C.3 (Hopf trace formula).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

namespace QOU.BringsSurface.HopfTraceThreeTerm

open LinearMap Submodule Module

variable {K : Type*} [Field K]

section Additivity

variable {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]

/-- Traces agree across a linear equivalence that intertwines the two maps. -/
theorem trace_eq_of_intertwine {N : Type*} [AddCommGroup N] [Module K N] [FiniteDimensional K N]
    (e : V ≃ₗ[K] N) (f : V →ₗ[K] V) (g : N →ₗ[K] N)
    (h : ∀ v, e (f v) = g (e v)) : trace K V f = trace K N g := by
  rw [← trace_conj' f e]
  congr 1
  ext n
  simp only [LinearEquiv.conj_apply, coe_comp, LinearEquiv.coe_coe, Function.comp_apply]
  rw [h, LinearEquiv.apply_symm_apply]

/-- **Additivity of the trace on an invariant subspace.** -/
theorem trace_eq_restrict_add_mapQ (f : V →ₗ[K] V) (p : Submodule K V)
    (hp : p ≤ p.comap f) :
    trace K V f = trace K p (f.restrict (fun x hx => (hp hx : f x ∈ p))) + trace K (V ⧸ p) (p.mapQ p f hp) := by
  obtain ⟨r, hr⟩ := p.subtype.exists_leftInverse_of_injective p.ker_subtype
  obtain ⟨s₀, hs₀⟩ := LinearMap.exists_rightInverse_of_surjective p.mkQ p.range_mkQ
  have hr' : ∀ x : p, r x = x := fun x => LinearMap.congr_fun hr x
  have hs₀' : ∀ y : V ⧸ p, p.mkQ (s₀ y) = y := fun y => LinearMap.congr_fun hs₀ y
  set e : V →ₗ[K] V := p.subtype ∘ₗ r with he
  set s : (V ⧸ p) →ₗ[K] V := (LinearMap.id - e) ∘ₗ s₀ with hs
  -- the two idempotents add up to the identity
  have hsplit : e + s ∘ₗ p.mkQ = LinearMap.id := by
    ext v
    have hmem : s₀ (p.mkQ v) - v ∈ p := by
      rw [← Submodule.Quotient.mk_eq_zero, Submodule.Quotient.mk_sub]
      exact sub_eq_zero.mpr (hs₀' _)
    have hfix : e (s₀ (p.mkQ v) - v) = s₀ (p.mkQ v) - v := by
      simp only [he, coe_comp, coe_subtype, Function.comp_apply]
      exact congrArg Subtype.val (hr' ⟨_, hmem⟩)
    have hval : (e + s ∘ₗ p.mkQ) v = e v + (s₀ (p.mkQ v) - e (s₀ (p.mkQ v))) := rfl
    rw [hval, LinearMap.id_apply]
    rw [map_sub] at hfix
    rw [show e (s₀ (p.mkQ v)) = s₀ (p.mkQ v) - v + e v by rw [← hfix]; abel]
    abel
  -- restriction as a composite
  have hres : f.restrict (fun x hx => (hp hx : f x ∈ p)) = r ∘ₗ (f ∘ₗ p.subtype) := by
    ext x
    simp only [restrict_coe_apply, coe_comp, coe_subtype, Function.comp_apply]
    exact (congrArg Subtype.val (hr' ⟨f x, hp x.2⟩)).symm
  -- induced map on the quotient as a composite
  have hquot : p.mapQ p f hp = p.mkQ ∘ₗ (f ∘ₗ s) := by
    ext v
    simp only [coe_comp, Function.comp_apply, mkQ_apply, mapQ_apply]
    have hsv : s (p.mkQ v) - v ∈ p := by
      rw [← Submodule.Quotient.mk_eq_zero, Submodule.Quotient.mk_sub]
      have : p.mkQ (s (p.mkQ v)) = p.mkQ v := by
        simp only [hs, coe_comp, Function.comp_apply, sub_apply, id_apply, map_sub, he,
          coe_subtype, hs₀']
        have : p.mkQ ((r (s₀ (p.mkQ v)) : V)) = 0 := (Submodule.Quotient.mk_eq_zero p).mpr (r _).2
        rw [this, sub_zero]
      exact sub_eq_zero.mpr this
    rw [eq_comm, Submodule.Quotient.eq]
    have := hp hsv
    simpa [map_sub] using this
  rw [hres, hquot, trace_comp_comm' (f ∘ₗ p.subtype) r, trace_comp_comm' (f ∘ₗ s) p.mkQ,
    ← map_add, comp_assoc, comp_assoc, ← comp_add, hsplit, comp_id]

end Additivity

section Hopf

variable {C₀ C₁ C₂ : Type*} [AddCommGroup C₀] [Module K C₀] [FiniteDimensional K C₀]
  [AddCommGroup C₁] [Module K C₁] [FiniteDimensional K C₁]
  [AddCommGroup C₂] [Module K C₂] [FiniteDimensional K C₂]
  (d₀ : C₀ →ₗ[K] C₁) (d₁ : C₁ →ₗ[K] C₂)
  (g₀ : C₀ →ₗ[K] C₀) (g₁ : C₁ →ₗ[K] C₁) (g₂ : C₂ →ₗ[K] C₂)

/-- `H¹ = ker d₁ / im d₀`, with `im d₀` seen inside `ker d₁`. -/
abbrev B1 : Submodule K (ker d₁) := (range d₀).comap (ker d₁).subtype

theorem ker_invariant (h₁ : ∀ x, d₁ (g₁ x) = g₂ (d₁ x)) :
    ker d₁ ≤ (ker d₁).comap g₁ := fun x hx => by
  simp only [mem_comap, mem_ker] at hx ⊢; rw [h₁, hx, map_zero]

theorem range_invariant (h₀ : ∀ x, d₀ (g₀ x) = g₁ (d₀ x)) :
    range d₀ ≤ (range d₀).comap g₁ := by
  rintro _ ⟨x, rfl⟩; exact ⟨g₀ x, h₀ x⟩

/-- The action on `ker d₁`. -/
def gZ (h₁ : ∀ x, d₁ (g₁ x) = g₂ (d₁ x)) : ker d₁ →ₗ[K] ker d₁ :=
  g₁.restrict (fun x hx => (ker_invariant d₁ g₁ g₂ h₁ hx : g₁ x ∈ ker d₁))

theorem B1_invariant (h₀ : ∀ x, d₀ (g₀ x) = g₁ (d₀ x)) (h₁ : ∀ x, d₁ (g₁ x) = g₂ (d₁ x)) :
    B1 d₀ d₁ ≤ (B1 d₀ d₁).comap (gZ d₁ g₁ g₂ h₁) := fun x hx => by
  simp only [mem_comap, coe_subtype] at hx ⊢
  exact range_invariant d₀ g₀ g₁ h₀ hx

/-- The action on `H¹`. -/
def gH1 (h₀ : ∀ x, d₀ (g₀ x) = g₁ (d₀ x)) (h₁ : ∀ x, d₁ (g₁ x) = g₂ (d₁ x)) :
    (ker d₁ ⧸ B1 d₀ d₁) →ₗ[K] (ker d₁ ⧸ B1 d₀ d₁) :=
  (B1 d₀ d₁).mapQ (B1 d₀ d₁) (gZ d₁ g₁ g₂ h₁) (B1_invariant d₀ d₁ g₀ g₁ g₂ h₀ h₁)

/-- The action on `H⁰ = ker d₀`. -/
def gH0 (h₀ : ∀ x, d₀ (g₀ x) = g₁ (d₀ x)) : ker d₀ →ₗ[K] ker d₀ :=
  g₀.restrict (fun x hx => (ker_invariant d₀ g₀ g₁ h₀ hx : g₀ x ∈ ker d₀))

/-- The action on `H² = C² / im d₁`. -/
def gH2 (h₁ : ∀ x, d₁ (g₁ x) = g₂ (d₁ x)) : (C₂ ⧸ range d₁) →ₗ[K] (C₂ ⧸ range d₁) :=
  (range d₁).mapQ (range d₁) g₂ (range_invariant d₁ g₁ g₂ h₁)

/-- Trace of the induced map on `C ⧸ ker d` equals the trace on `im d`. -/
theorem trace_quot_ker_eq_range {A B : Type*} [AddCommGroup A] [Module K A] [FiniteDimensional K A]
    [AddCommGroup B] [Module K B] [FiniteDimensional K B]
    (d : A →ₗ[K] B) (gA : A →ₗ[K] A) (gB : B →ₗ[K] B) (h : ∀ x, d (gA x) = gB (d x))
    (hk : ker d ≤ (ker d).comap gA) (hr : range d ≤ (range d).comap gB) :
    trace K (A ⧸ ker d) ((ker d).mapQ (ker d) gA hk) =
      trace K (range d) (gB.restrict (fun x hx => (hr hx : gB x ∈ range d))) := by
  refine trace_eq_of_intertwine d.quotKerEquivRange _ _ ?_
  intro v
  induction v using Submodule.Quotient.induction_on with
  | H x =>
    apply Subtype.ext
    simp [quotKerEquivRange_apply_mk, h]

/-- **Hopf trace formula, three terms.** -/
theorem hopf_trace (h01 : ∀ x, d₁ (d₀ x) = 0)
    (h₀ : ∀ x, d₀ (g₀ x) = g₁ (d₀ x)) (h₁ : ∀ x, d₁ (g₁ x) = g₂ (d₁ x)) :
    trace K C₀ g₀ - trace K C₁ g₁ + trace K C₂ g₂ =
      trace K (ker d₀) (gH0 d₀ g₀ g₁ h₀) - trace K (ker d₁ ⧸ B1 d₀ d₁) (gH1 d₀ d₁ g₀ g₁ g₂ h₀ h₁)
        + trace K (C₂ ⧸ range d₁) (gH2 d₁ g₁ g₂ h₁) := by
  have k0 := ker_invariant d₀ g₀ g₁ h₀
  have k1 := ker_invariant d₁ g₁ g₂ h₁
  have r0 := range_invariant d₀ g₀ g₁ h₀
  have r1 := range_invariant d₁ g₁ g₂ h₁
  -- `C⁰`
  have e0 := trace_eq_restrict_add_mapQ g₀ (ker d₀) k0
  rw [trace_quot_ker_eq_range d₀ g₀ g₁ h₀ k0 r0] at e0
  -- `C¹`
  have e1 := trace_eq_restrict_add_mapQ g₁ (ker d₁) k1
  rw [trace_quot_ker_eq_range d₁ g₁ g₂ h₁ k1 r1] at e1
  -- `ker d₁` splits as `im d₀` and `H¹`
  have e1' := trace_eq_restrict_add_mapQ (gZ d₁ g₁ g₂ h₁) (B1 d₀ d₁)
    (B1_invariant d₀ d₁ g₀ g₁ g₂ h₀ h₁)
  have hle : range d₀ ≤ ker d₁ := by rintro _ ⟨x, rfl⟩; exact h01 x
  have eB : trace K (B1 d₀ d₁) ((gZ d₁ g₁ g₂ h₁).restrict
      (fun x hx => (B1_invariant d₀ d₁ g₀ g₁ g₂ h₀ h₁ hx : _ ∈ B1 d₀ d₁))) =
      trace K (range d₀) (g₁.restrict (fun x hx => (r0 hx : g₁ x ∈ range d₀))) := by
    refine trace_eq_of_intertwine (comapSubtypeEquivOfLe hle) _ _ ?_
    intro v; apply Subtype.ext; rfl
  rw [eB] at e1'
  -- `C²`
  have e2 := trace_eq_restrict_add_mapQ g₂ (range d₁) r1
  have eZ : trace K (ker d₁) (gZ d₁ g₁ g₂ h₁) =
      trace K (ker d₁) (g₁.restrict (fun x hx => (k1 hx : g₁ x ∈ ker d₁))) := rfl
  unfold gH0 gH1 gH2
  rw [eZ] at e1'
  rw [e0, e1, e2, e1']
  ring

end Hopf

end QOU.BringsSurface.HopfTraceThreeTerm
