import MathlibExt.InvariantsFromCharacter
import QOU.Core.BringSunsetCharacter
import QOU.Core.BringSunsetSchur
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Hausdorff
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.MetricSpace.IsometricSMul

/-!
# The selection rule for the triple integral on a surface (`prop:bring-spectral-sunset-selection`)

Bean `qou-vyjx`. The transcendental end of the selection rule: `C_{abc} = ∫ φ_a φ_b φ_c` over a
compact metric space on which `S₅` acts by isometries and which carries one more isometry `c`.

* `tripleIntegral`: `(u, v, w) ↦ ∫ u v w`, trilinear on continuous functions.
* `functionRep`: the action `(g · u)(x) = u(g⁻¹ x)` on continuous functions.
* `tripleIntegral_comp`: the triple integral is invariant under a measure-preserving map.
* `integralDatum`: the typed Schur datum of the triple integral. Both facts that
  `BringSunsetSchur.lean` assumes are proved: invariance of the integral here, and the absence of
  invariants for `N = 0` in `no_invariants_of_character`, for any domain of characteristic zero
  in which `120` is a unit.
* `bring_selection_integral`: **the selection rule**, for the two-dimensional Hausdorff measure,
  which on a Riemannian surface is the area up to a constant, and which every isometry preserves.

A type `t` is any finite-dimensional real representation whose character is row `t` of the
character table of `S₅`. The modes are assumed to be typed: each lies in the isotypic piece of its
type and is an eigenvector of the reflection. That a Laplace eigenbasis can be chosen so is not
proved here.

* `spectral_sunset_statement_integral`: the statement of the block, for the integral itself.
-/

namespace QOU.Transcendental.Brings.SunsetIntegral

open MeasureTheory Equiv MathlibExt.InvariantTrilinearSchur QOU.Brings.S5Char
  QOU.Brings.HarmonicTypes QOU.Brings.S5CharacterDerivation QOU.Brings.TripleSelection

section Character

variable {R : Type*} [CommRing R] [IsDomain R] [CharZero R]

/-- **`N = 0` means no invariants.** -/
theorem no_invariants_of_character {V₁ V₂ V₃ : Type*} [AddCommGroup V₁] [Module R V₁]
    [Module.Free R V₁] [Module.Finite R V₁] [AddCommGroup V₂] [Module R V₂]
    [Module.Free R V₂] [Module.Finite R V₂] [AddCommGroup V₃] [Module R V₃]
    [Module.Free R V₃] [Module.Finite R V₃]
    (ρ₁ : Representation R (Perm (Fin 5)) V₁) (ρ₂ : Representation R (Perm (Fin 5)) V₂)
    (ρ₃ : Representation R (Perm (Fin 5)) V₃)
    (hG : IsUnit (Fintype.card (Perm (Fin 5)) : R)) {a b c : Fin 7}
    (h₁ : ∀ g, LinearMap.trace R V₁ (ρ₁ g) = (irr a (classOf g) : R))
    (h₂ : ∀ g, LinearMap.trace R V₂ (ρ₂ g) = (irr b (classOf g) : R))
    (h₃ : ∀ g, LinearMap.trace R V₃ (ρ₃ g) = (irr c (classOf g) : R))
    (hN : tripleMult a b c = 0) :
    ∀ w ∈ (ρ₁.tprod (ρ₂.tprod ρ₃)).invariants, w = 0 := by
  refine MathlibExt.InvariantsFromCharacter.invariants_tprod_eq_zero ρ₁ ρ₂ ρ₃ hG ?_
  simp only [h₁, h₂, h₃]
  have := congrArg (Int.cast : ℤ → R) (QOU.Core.BringSunsetCharacter.sum_triple_character a b c)
  rw [hN, mul_zero, Int.cast_zero] at this
  rw [← this]
  push_cast
  rfl

end Character

noncomputable section

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X] [BorelSpace X]

theorem integrable_continuousMap (μ : Measure X) [IsFiniteMeasure μ] (u : C(X, ℝ)) :
    Integrable (fun x => u x) μ :=
  Integrable.of_bound u.continuous.measurable.aestronglyMeasurable ‖u‖
    (Filter.Eventually.of_forall u.norm_coe_le_norm)

/-- `u ↦ ∫ u`, linear on continuous functions. -/
def integralLinear (μ : Measure X) [IsFiniteMeasure μ] : C(X, ℝ) →ₗ[ℝ] ℝ where
  toFun u := ∫ x, u x ∂μ
  map_add' u v := integral_add (integrable_continuousMap μ u) (integrable_continuousMap μ v)
  map_smul' r u := integral_const_mul r _

/-- **The triple integral** `(u, v, w) ↦ ∫ u v w`. -/
def tripleIntegral (μ : Measure X) [IsFiniteMeasure μ] :
    C(X, ℝ) →ₗ[ℝ] C(X, ℝ) →ₗ[ℝ] C(X, ℝ) →ₗ[ℝ] ℝ :=
  ((LinearMap.mul ℝ C(X, ℝ)).compr₂ (LinearMap.mul ℝ C(X, ℝ))).compr₂
    (LinearMap.llcomp ℝ C(X, ℝ) C(X, ℝ) ℝ (integralLinear μ))

theorem tripleIntegral_apply (μ : Measure X) [IsFiniteMeasure μ] (u v w : C(X, ℝ)) :
    tripleIntegral μ u v w = ∫ x, u x * v x * w x ∂μ := rfl

/-- **The triple integral is invariant under a measure-preserving homeomorphism.** -/
theorem tripleIntegral_comp (μ : Measure X) [IsFiniteMeasure μ] (f : X ≃ₜ X)
    (hf : MeasurePreserving f μ μ) (u v w : C(X, ℝ)) :
    tripleIntegral μ (u.comp f) (v.comp f) (w.comp f) = tripleIntegral μ u v w :=
  hf.integral_comp f.measurableEmbedding fun x => u x * v x * w x

/-- Composition with a continuous map, linear on functions. -/
def compLinear (f : C(X, X)) : C(X, ℝ) →ₗ[ℝ] C(X, ℝ) where
  toFun u := u.comp f
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

variable {G : Type} [Group G] [MulAction G X] [ContinuousConstSMul G X]

/-- **The action on functions**, `(g · u)(x) = u(g⁻¹ x)`. -/
def functionRep (G : Type) [Group G] [MulAction G X] [ContinuousConstSMul G X] :
    Representation ℝ G C(X, ℝ) where
  toFun g := compLinear (Homeomorph.smul g⁻¹ : X ≃ₜ X)
  map_one' := by
    ext u x
    show u ((1 : G)⁻¹ • x) = u x
    rw [inv_one, one_smul]
  map_mul' g h := by
    ext u x
    show u ((g * h)⁻¹ • x) = u (h⁻¹ • g⁻¹ • x)
    rw [mul_inv_rev, mul_smul]

variable {Λ : Type} [MulAction (Perm (Fin 5)) X] [ContinuousConstSMul (Perm (Fin 5)) X]

/-- The data of typed modes on `X`: representations of `S₅` with the seven rows of the character
table as characters, and functions of given types and reflection parities. -/
structure TypedModes (X Λ : Type) [TopologicalSpace X] [CompactSpace X]
    [MulAction (Perm (Fin 5)) X] [ContinuousConstSMul (Perm (Fin 5)) X] (c : X ≃ₜ X) where
  V : Fin 7 → Type
  [addV : ∀ t, AddCommGroup (V t)]
  [modV : ∀ t, Module ℝ (V t)]
  [finV : ∀ t, Module.Finite ℝ (V t)]
  ρV : ∀ t, Representation ℝ (Perm (Fin 5)) (V t)
  /-- The character of type `t` is row `t` of the table. -/
  character : ∀ t g, LinearMap.trace ℝ (V t) (ρV t g) = (irr t (classOf g) : ℝ)
  type : Λ → Fin 7
  parity : Λ → Bool
  φ : Λ → C(X, ℝ)
  mem_isotypic : ∀ a, φ a ∈ isotypic (ρV (type a)) (functionRep (X := X) (Perm (Fin 5)))
  reflection : ∀ a x, φ a (c x) = (sign (parity a) : ℝ) * φ a x

attribute [instance] TypedModes.addV TypedModes.modV TypedModes.finV

/-- **The typed Schur datum of the triple integral**, with nothing about the integral or the
invariants assumed. -/
def integralDatum (μ : Measure X) [IsFiniteMeasure μ] (c : X ≃ₜ X) (hc : MeasurePreserving c μ μ)
    (hS : ∀ g : Perm (Fin 5), MeasurePreserving (fun x : X => g • x) μ μ)
    (D : TypedModes X Λ c) : SchurTypedDatum (Fin 7) Λ ℝ (Perm (Fin 5)) tripleMult where
  M := C(X, ℝ)
  V := D.V
  ρV := D.ρV
  ρ := functionRep (Perm (Fin 5))
  refl := compLinear c
  T := tripleIntegral μ
  card_unit := isUnit_iff_ne_zero.2 (Nat.cast_ne_zero.2 Fintype.card_ne_zero)
  two_unit := isUnit_iff_ne_zero.2 two_ne_zero
  invariant g u v w := tripleIntegral_comp μ (Homeomorph.smul g⁻¹) (hS g⁻¹) u v w
  refl_invariant u v w := tripleIntegral_comp μ c hc u v w
  type := D.type
  parity := D.parity
  φ := D.φ
  mem_isotypic := D.mem_isotypic
  refl_eigen a := by ext x; exact D.reflection a x
  no_invariants ta tb tc hN :=
    no_invariants_of_character (D.ρV ta) (D.ρV tb) (D.ρV tc)
      (isUnit_iff_ne_zero.2 (Nat.cast_ne_zero.2 Fintype.card_ne_zero))
      (D.character ta) (D.character tb) (D.character tc) hN

end

noncomputable section Isometry

variable {X : Type} [MetricSpace X] [CompactSpace X] [MeasurableSpace X] [BorelSpace X]
  [MulAction (Perm (Fin 5)) X] [IsIsometricSMul (Perm (Fin 5)) X] {Λ : Type}

/-- **The selection rule for the triple integral.** Let `S₅` act by isometries on a compact metric
space `X` of finite area, let `c` be an isometry of `X`, and let `φ_a` be typed modes. Then
`∫ φ_a φ_b φ_c = 0` unless `N ≠ 0` on the three types and an even number of the modes are odd. -/
theorem bring_selection_integral [IsFiniteMeasure (μH[2] : Measure X)] (c : X ≃ᵢ X)
    (D : TypedModes X Λ c.toHomeomorph) (i j k : Λ)
    (h : allowedParity (D.type i) (D.type j) (D.type k) (D.parity i) (D.parity j) (D.parity k)
      = false) : ∫ x, D.φ i x * D.φ j x * D.φ k x ∂(μH[2] : Measure X) = 0 :=
  QOU.Core.BringSunsetSchur.bring_selection
    (integralDatum (μH[2] : Measure X) c.toHomeomorph (c.measurePreserving_hausdorffMeasure 2)
      (fun g => (IsometryEquiv.constSMul g).measurePreserving_hausdorffMeasure 2) D) i j k h

/-- **`prop:bring-spectral-sunset-selection`, for the integral itself.** Let `S₅` act by isometries
on a compact metric space `X` of finite area, let `c` be an isometry, and let `φ_a` be typed modes.
Then the selection rule holds for `C_{abc} = ∫ φ_a φ_b φ_c`; on every finite cut, with any real
weights, the sunset is the sum over allowed typed triples and regroups by type with every
forbidden partial sunset zero; and the counts of allowed triples are `572` and `143`. -/
theorem spectral_sunset_statement_integral [DecidableEq Λ] [IsFiniteMeasure (μH[2] : Measure X)]
    (c : X ≃ᵢ X) (D : TypedModes X Λ c.toHomeomorph) :
    (∀ i j k, allowedParity (D.type i) (D.type j) (D.type k) (D.parity i) (D.parity j) (D.parity k)
        = false → ∫ x, D.φ i x * D.φ j x * D.φ k x ∂(μH[2] : Measure X) = 0)
    ∧ (∀ (cut : Finset Λ) (w : Λ → ℝ),
      let S := QOU.Core.BringSunsetSchur.toTypedCut
        (integralDatum (μH[2] : Measure X) c.toHomeomorph (c.measurePreserving_hausdorffMeasure 2)
          (fun g => (IsometryEquiv.constSMul g).measurePreserving_hausdorffMeasure 2) D) cut w
      S.sunset = ∑ a ∈ cut, ∑ b ∈ cut, ∑ c ∈ cut, (if S.allowed a b c then S.term a b c else 0)
      ∧ S.sunset = ∑ ta : Fin 7 × Bool, ∑ tb : Fin 7 × Bool, ∑ tc : Fin 7 × Bool,
          S.partial ta.1 tb.1 tc.1 ta.2 tb.2 tc.2
      ∧ ∀ (ta tb tc : Fin 7) (pa pb pc : Bool), allowedParity ta tb tc pa pb pc = false →
          S.partial ta tb tc pa pb pc = 0)
    ∧ ((triples.flatMap fun t => [false, true].flatMap fun pa => [false, true].flatMap fun pb =>
        [false, true].map fun pc => allowedParity t.1 t.2.1 t.2.2 pa pb pc).filter id).length = 572
    ∧ ((triples.filter (fun t => tripleMult t.1 t.2.1 t.2.2 = 0)).length = 200
        ∧ triples.length = 343)
    ∧ (∀ a b c : Fin 7, 0 ≤ tripleMult a b c ∧ tripleMult a b c ≤ 2)
    ∧ tripleMult 3 3 3 = 0 :=
  have h := QOU.Core.BringSunsetSchur.spectral_sunset_statement_of_schur
    (Λ := Λ) (R := ℝ) (G := Perm (Fin 5))
  ⟨bring_selection_integral c D, fun cut w => (h.1 _ cut w).2, h.2⟩

end Isometry

end QOU.Transcendental.Brings.SunsetIntegral
