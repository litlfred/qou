import MathlibExt.LinkHolonomy
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.MeasureTheory.Measure.Haar.Basic
import Mathlib.Topology.ContinuousMap.Algebra
import Mathlib.Topology.ContinuousMap.Ordered

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The Haar integral over the links of a compact gauge group satisfies `CentreModel`

`G` is a compact group with a central copy of `ZMod p`. The observables are the continuous
functions on `E → G`, and the functional is the integral against Haar measure, which is
invariant under multiplying the links by any element. This is the one analytic input: a
positive invariant functional exists (`linkMean`), and it is the integral
(`linkIntegral_apply`). The rest is `PeelingAreaBound.CentreModel`, which is algebraic.

Archimedean step: T3 `linkIntegral_apply`

`haarModel`: a plaquette weight `f (hol)` with `a ≤ f ≤ (1 + x) a`, `a ≥ 0` constant, and a
continuous `χ` with `|χ| ≤ D` whose sum over each coset of the central `ZMod p` vanishes, form a
`CentreModel`.
-/

namespace QOU.Transcendental.Confinement.CompactGaugeHaarModel

open MeasureTheory PeelingAreaBound Finset

variable {P E G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  {p : ℕ} [Fact p.Prime]

instance (X : Type*) [TopologicalSpace X] : IsOrderedRing C(X, ℝ) where
  add_le_add_left _ _ h c x := add_le_add_left (h x) (c x)
  zero_le_one _ := zero_le_one
  mul_le_mul_of_nonneg_left _ _ _ h hc x := mul_le_mul_of_nonneg_left (h x) (hc x)
  mul_le_mul_of_nonneg_right _ _ _ h hc x := mul_le_mul_of_nonneg_right (h x) (hc x)

/-- A continuous function of the holonomy along `w`. -/
def ofHol (f : C(G, ℝ)) (w : List (E × Bool)) : C(E → G, ℝ) :=
  ⟨fun U => f (hol w U), f.continuous.comp (by
    unfold hol
    refine continuous_list_prod w fun s _ => ?_
    split_ifs
    · exact continuous_apply s.1
    · exact (continuous_apply s.1).inv)⟩

/-- Left multiplication of the links by `V`, on observables. -/
def shift (V : E → G) : C(E → G, ℝ) →+* C(E → G, ℝ) where
  toFun f := ⟨fun U => f (V * U), f.continuous.comp (continuous_const.mul continuous_id)⟩
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl

/-- A normalised positive functional on the link observables, invariant under left
multiplication of the links. -/
structure LinkMean (E G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] where
  /-- the functional -/
  mean : C(E → G, ℝ) →+ ℝ
  nonneg : ∀ f, 0 ≤ f → 0 ≤ mean f
  smul : ∀ (k : ℝ) (f), mean (algebraMap ℝ C(E → G, ℝ) k * f) = k * mean f
  one : mean 1 = 1
  shift_eq : ∀ (V : E → G) (f), mean (shift V f) = mean f

/-- Haar measure on the link variables, normalised to total mass 1. -/
noncomputable def linkHaar (E G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] : @Measure (E → G) (borel (E → G)) :=
  letI := borel (E → G); haveI : BorelSpace (E → G) := ⟨rfl⟩
  Measure.haarMeasure ⊤

/-- The mean given by integration against Haar measure. -/
noncomputable def linkMean (E G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] : LinkMean E G :=
  letI := borel (E → G); haveI : BorelSpace (E → G) := ⟨rfl⟩
  haveI : IsFiniteMeasure (linkHaar E G) := inferInstanceAs (IsFiniteMeasure (Measure.haarMeasure ⊤))
  haveI : (linkHaar E G).IsMulLeftInvariant :=
    inferInstanceAs ((Measure.haarMeasure ⊤).IsMulLeftInvariant)
  { mean :=
      { toFun := fun f => ∫ U, f U ∂(linkHaar E G)
        map_zero' := by simp
        map_add' := fun f g => integral_add
          (f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
          (g.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)) }
    nonneg := fun f hf => integral_nonneg fun U => hf U
    smul := fun k f => integral_const_mul k fun U => f U
    one := by
      have h : linkHaar E G Set.univ = 1 := Measure.haarMeasure_self (K₀ := ⊤)
      change ∫ _, (1 : ℝ) ∂(linkHaar E G) = 1
      rw [integral_const, smul_eq_mul, mul_one, Measure.real, h, ENNReal.toReal_one]
    shift_eq := fun V f => integral_mul_left_eq_self (fun U => f U) V }

/-- The integral over the links. -/
noncomputable def linkIntegral (E G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] : C(E → G, ℝ) →+ ℝ := (linkMean E G).mean

/-- `linkIntegral` is the integral against product Haar measure. -/
theorem linkIntegral_apply [CompactSpace G] (f : C(E → G, ℝ)) :
    letI := borel (E → G)
    linkIntegral E G f = ∫ U, f U ∂(linkHaar E G) := rfl

/-- **The lattice gauge theory of a compact group is a `CentreModel`.** -/
noncomputable def haarModel [CompactSpace G] [DecidableEq P] [Fintype P] [DecidableEq E] (z : CentralHom p G)
    (word : P → List (E × Bool)) (wC : List (E × Bool)) (f χ : C(G, ℝ)) {a x D : ℝ} (ha : 0 ≤ a)
    (hlow : ∀ g, a ≤ f g) (hup : ∀ g, f g ≤ (1 + x) * a) (hD : ∀ g, |χ g| ≤ D)
    (hsum : ∀ g, ∑ v : ZMod p, χ (z.φ v * g) = 0) :
    CentreModel (fun q => wch p (word q)) (wch p wC) (linkIntegral E G)
      (fun _ => algebraMap ℝ C(E → G, ℝ) a)
      (fun q => ofHol f (word q) - algebraMap ℝ C(E → G, ℝ) a) (ofHol χ wC) x D where
  I_nonneg := (linkMean E G).nonneg
  I_smul := (linkMean E G).smul
  a_nonneg _ _ := ha
  r_nonneg q U := sub_nonneg.2 (hlow _)
  r_le q U := by
    change f (hol (word q) U) - a ≤ x * a
    linarith [hup (hol (word q) U)]
  D_nonneg := (abs_nonneg _).trans (hD 1)
  W_le U := (abs_le.1 (hD _)).2
  neg_le_W U := (abs_le.1 (hD _)).1
  τ c := shift fun e => z.φ (c e)
  I_τ _ _ := (linkMean E G).shift_eq _ _
  τ_a _ _ := rfl
  τ_r c q hc := by
    ext U
    have hs (f' : C(G, ℝ)) (w : List (E × Bool)) (c : E → ZMod p) :
        shift (fun e => z.φ (c e)) (ofHol f' w) U = f' (z.φ (pair c (wch p w)) * hol w U) := by
      rw [← hol_central]; rfl
    rw [map_sub, ContinuousMap.sub_apply, hs, hc, z.map_zero, one_mul]
    rfl
  τ_W c hc := by
    ext U
    have hs (f' : C(G, ℝ)) (w : List (E × Bool)) (c : E → ZMod p) :
        shift (fun e => z.φ (c e)) (ofHol f' w) U = f' (z.φ (pair c (wch p w)) * hol w U) := by
      rw [← hol_central]; rfl
    rw [ContinuousMap.sum_apply, ContinuousMap.zero_apply, ← hsum (hol wC U)]
    refine Fintype.sum_equiv (Equiv.mulRight₀ (pair c (wch p wC)) hc) _ _ fun j => ?_
    rw [hs, CentreModel.pair_mul]
    rfl

end QOU.Transcendental.Confinement.CompactGaugeHaarModel
