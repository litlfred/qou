import MathlibExt.KoszulPair.NoPairingStrand

/-!
# A quantum strand has one state, and N1 is a condition on its loop

Let the braiding of `Y`, seen through a faithful linear monoidal functor `F`, be the crossing of quantum `SU(k)` in a
basis, `k ≥ 1`, and let `q² - 1` be no zero divisor of the ring.

* `SlidesPast`, `off_diagonal`, `diagonal`: a matrix that slides past the crossing has `(q - 1) g b i = 0` for `b ≠ i`
  and `(q² - 1) (g i i - g j j) = 0`.
* `endomorphism_scalar`: every endomorphism of `Y` is a scalar, by naturality of the braiding.
* `one_state`: for a dual `D` of `Y`, every state of `Y ⊗ D` is a multiple of `loopState`.
* `hiddenFree_iff`: if the closing map is no monomorphism and the loop has the value `d`, then N1 (no hidden
  symmetry) holds exactly if `d` is no zero divisor.
-/

set_option autoImplicit false

universe w v u

namespace MathlibExt.KoszulPair

open Finset

variable {R : Type*} [CommRing R] {k : ℕ} {q r : Rˣ} {g : Fin k → Fin k → R}

/-- The matrix `g`, applied to the strand that goes over, slides past the crossing. -/
def SlidesPast (q r : Rˣ) (g : Fin k → Fin k → R) : Prop := ∀ i j a b,
  ∑ s, g s i * crossing q r s j a b = ∑ t, crossing q r i j a t * g b t

theorem SlidesPast.off_diagonal (h : SlidesPast q r g) {b i : Fin k} (hb : b ≠ i) : ((q : R) - 1) * g b i = 0 := by
  have h1 := h i i i b
  rw [sum_eq_single b (fun s _ hs => by simp [crossing, hs.symm, hb]) (by simp),
    sum_eq_single i (fun s _ hs => by simp [crossing, hs]) (by simp)] at h1
  simp [crossing, hb] at h1
  have hr : (r : R) * (r⁻¹ : Rˣ) = 1 := Units.mul_inv r
  linear_combination (-((r⁻¹ : Rˣ) : R)) * h1 - ((q : R) - 1) * g b i * hr

theorem SlidesPast.diagonal (h : SlidesPast q r g) (i j : Fin k) : ((q : R) ^ 2 - 1) * (g i i - g j j) = 0 := by
  have hr : (r : R) * (r⁻¹ : Rˣ) = 1 := Units.mul_inv r
  have hq : (q : R) * (q⁻¹ : Rˣ) = 1 := Units.mul_inv q
  have key : ∀ i j : Fin k, i < j → ((q : R) ^ 2 - 1) * (g i i - g j j) = 0 := by
    intro i j hl
    have h1 := h i j i j
    rw [sum_eq_single i (fun s _ hs => by simp [crossing, hs.symm, hl.ne]) (by simp),
      sum_eq_single j (fun s _ hs => by simp [crossing, hs, hl.ne]) (by simp)] at h1
    have e : crossing q r i j i j = (r * (q - (q⁻¹ : Rˣ)) : R) := by simp [crossing, hl, hl.ne]
    rw [e] at h1
    linear_combination (q : R) * ((r⁻¹ : Rˣ) : R) * h1 - (q : R) * (q - (q⁻¹ : Rˣ)) * (g i i - g j j) * hr +
      (g i i - g j j) * hq
  rcases lt_trichotomy i j with hl | rfl | hl
  · exact key i j hl
  · rw [sub_self, mul_zero]
  · linear_combination -key j i hl

end MathlibExt.KoszulPair

namespace MathlibExt.Noether

open CategoryTheory MonoidalCategory TensorProduct Module KoszulPair

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  (F : C ⥤ ModuleCat.{w} R) [F.Monoidal] {Y D : C} {k : ℕ} (x : Basis (Fin k) R (F.obj Y)) {q r : Rˣ}

theorem slide_fibre (f : Y ⟶ Y) :
    F.map f ▷ F.obj Y ≫ fibreCrossing F Y = fibreCrossing F Y ≫ F.obj Y ◁ F.map f := by
  have h := congrArg (fun g => Functor.LaxMonoidal.μ F Y Y ≫ F.map g ≫ Functor.OplaxMonoidal.δ F Y Y)
    (BraidedCategory.braiding_naturality_left f Y)
  simp only [F.map_comp, Functor.Monoidal.map_whiskerLeft, Functor.Monoidal.map_whiskerRight, Category.assoc,
    Functor.Monoidal.μ_δ_assoc, Functor.Monoidal.μ_δ, Category.comp_id] at h
  simpa only [fibreCrossing, Category.assoc] using h

/-- The matrix of an endomorphism slides past the crossing. -/
theorem slidesPast_of_endomorphism
    (hB : ∀ i j, (fibreCrossing F Y).hom (x i ⊗ₜ x j) = ∑ a, ∑ b, (crossing q r i j a b : R) • (x a ⊗ₜ[R] x b))
    (f : Y ⟶ Y) : SlidesPast q r fun b i => x.repr ((F.map f).hom (x i)) b := by
  have hf : ∀ i, (F.map f).hom (x i) = ∑ s, x.repr ((F.map f).hom (x i)) s • x s := fun i => (x.sum_repr _).symm
  generalize hg : (fun b i => x.repr ((F.map f).hom (x i)) b) = g
  have hf' : ∀ i, (F.map f).hom (x i) = ∑ s, g s i • x s := fun i => by rw [← hg]; exact hf i
  intro i j a b
  have h1 : (fibreCrossing F Y).hom ((F.map f).hom (x i) ⊗ₜ[R] x j) =
      (F.map f).hom.lTensor (F.obj Y) ((fibreCrossing F Y).hom (x i ⊗ₜ[R] x j)) :=
    LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (slide_fibre F f)) (x i ⊗ₜ[R] x j)
  have h2 := congrArg (fun z => (x.tensorProduct x).repr z (a, b)) h1
  simp only [hf', hB, sum_tmul, ← smul_tmul', map_sum, map_smul, LinearMap.lTensor_tmul, tmul_sum, tmul_smul,
    Finsupp.coe_finsetSum, Finset.sum_apply, Finsupp.smul_apply, Basis.tensorProduct_repr_tmul_apply, Basis.repr_self,
    Finsupp.single_apply, smul_eq_mul] at h2
  simpa [Finset.mul_sum, mul_ite, ite_and, eq_comm] using h2

variable [Preadditive C] [Linear R C] [F.Additive] [F.Linear R] [F.Faithful]

omit [F.Additive] in
/-- **Every endomorphism of the strand is a scalar.** -/
theorem endomorphism_scalar (hk : 1 ≤ k) (hq : ∀ c : R, ((q : R) ^ 2 - 1) * c = 0 → c = 0)
    (hB : ∀ i j, (fibreCrossing F Y).hom (x i ⊗ₜ x j) = ∑ a, ∑ b, (crossing q r i j a b : R) • (x a ⊗ₜ[R] x b))
    (f : Y ⟶ Y) : ∃ c : R, f = c • 𝟙 Y := by
  have h := slidesPast_of_endomorphism F x hB f
  refine ⟨x.repr ((F.map f).hom (x ⟨0, hk⟩)) ⟨0, hk⟩, F.map_injective (ModuleCat.hom_ext (x.ext fun i => ?_))⟩
  rw [F.map_smul, F.map_id]
  refine x.repr.injective (Finsupp.ext fun b => ?_)
  change x.repr ((F.map f).hom (x i)) b =
    x.repr (x.repr ((F.map f).hom (x ⟨0, hk⟩)) ⟨0, hk⟩ • x i) b
  rw [map_smul, Finsupp.smul_apply, Basis.repr_self, Finsupp.single_apply, smul_eq_mul]
  by_cases hb : i = b
  · subst hb
    rw [ite_eq_left rfl, mul_one]
    exact sub_eq_zero.1 (hq _ (h.diagonal i ⟨0, hk⟩))
  · rw [ite_eq_right hb, mul_zero]
    refine hq _ ?_
    have := h.off_diagonal (Ne.symm hb)
    linear_combination ((q : R) + 1) * this

/-- The state of `Y ⊗ D` that opens a loop: the state of the dual pair, with its strands crossed. -/
def loopState (p : ExactPairing D Y) : 𝟙_ C ⟶ Y ⊗ D := p.coevaluation ≫ (β_ Y D).inv

omit [F.Additive] in
/-- **One state**: every state of `Y ⊗ D` is a multiple of the state of the loop. -/
theorem one_state [MonoidalPreadditive C] [MonoidalLinear R C] (hk : 1 ≤ k)
    (hq : ∀ c : R, ((q : R) ^ 2 - 1) * c = 0 → c = 0)
    (hB : ∀ i j, (fibreCrossing F Y).hom (x i ⊗ₜ x j) = ∑ a, ∑ b, (crossing q r i j a b : R) • (x a ⊗ₜ[R] x b))
    (p : ExactPairing D Y) (s : 𝟙_ C ⟶ Y ⊗ D) : ∃ c : R, s = c • loopState p := by
  let t : 𝟙_ C ⟶ D ⊗ Y := s ≫ (β_ Y D).hom
  obtain ⟨c, hc⟩ := endomorphism_scalar F x hk hq hB
    ((ρ_ Y).inv ≫ Y ◁ t ≫ (α_ Y D Y).inv ≫ p.evaluation ▷ Y ≫ (λ_ Y).hom)
  have back : ∀ u : 𝟙_ C ⟶ D ⊗ Y, u = p.coevaluation ≫
      D ◁ ((ρ_ Y).inv ≫ Y ◁ u ≫ (α_ Y D Y).inv ≫ p.evaluation ▷ Y ≫ (λ_ Y).hom) := by
    intro u
    symm
    calc _ = 𝟙 _ ⊗≫ (p.coevaluation ▷ 𝟙_ C ≫ (D ⊗ Y) ◁ u) ⊗≫ D ◁ p.evaluation ▷ Y ⊗≫ 𝟙 _ := by monoidal
      _ = 𝟙 _ ⊗≫ u ⊗≫ (p.coevaluation ▷ D ⊗≫ D ◁ p.evaluation) ▷ Y ⊗≫ 𝟙 _ := by
        rw [← whisker_exchange]; monoidal
      _ = u := by rw [ExactPairing.evaluation_coevaluation'']; monoidal
  have ht : t = c • p.coevaluation := by
    rw [back t, hc, MonoidalLinear.whiskerLeft_smul, whiskerLeft_id, Linear.comp_smul, Category.comp_id]
  refine ⟨c, ?_⟩
  rw [loopState, ← Linear.smul_comp, ← ht]
  simp [t]

include x in
omit [MonoidalCategory C] [BraidedCategory C] [F.Monoidal] [F.Additive] [F.Faithful] in
/-- No scalar but zero annihilates the strand. -/
theorem scalar_eq_zero [F.PreservesZeroMorphisms] (hk : 1 ≤ k) {c : R} (h : c • 𝟙 Y = 0) : c = 0 := by
  have h1 := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (congrArg F.map h)) (x ⟨0, hk⟩)
  rw [F.map_smul, F.map_id, F.map_zero] at h1
  have h2 : c • x ⟨0, hk⟩ = 0 := h1
  have h3 := congrArg (fun z => x.repr z ⟨0, hk⟩) h2
  simpa using h3

/-- **No hidden symmetry (N1)** for a quantum strand is a condition on the value `d` of the loop. -/
theorem hiddenFree_iff [MonoidalPreadditive C] [MonoidalLinear R C] (hk : 1 ≤ k)
    (hq : ∀ c : R, ((q : R) ^ 2 - 1) * c = 0 → c = 0)
    (hB : ∀ i j, (fibreCrossing F Y).hom (x i ⊗ₜ x j) = ∑ a, ∑ b, (crossing q r i j a b : R) • (x a ⊗ₜ[R] x b))
    (p : ExactPairing D Y) (hm : ¬ Mono p.evaluation) {d : R} (hd : loopState p ≫ p.evaluation = d • 𝟙 (𝟙_ C)) :
    HiddenFree Y ↔ ∀ c : R, c * d = 0 → c = 0 := by
  have h1 : ∀ c : R, c • 𝟙 (𝟙_ C) = 0 → c = 0 := fun c h => scalar_eq_zero F x hk (by
    have h2 := congrArg (fun f => (ρ_ Y).inv ≫ Y ◁ f ≫ (ρ_ Y).hom) h
    simpa using h2)
  have h0 : ∀ c : R, c • loopState p = 0 → c = 0 := fun c h => scalar_eq_zero F x hk (by
    have h2 : c • p.coevaluation = 0 := by
      have h3 := congrArg (· ≫ (β_ Y D).hom) h
      simpa [loopState] using h3
    have h4 := congrArg (fun f => (ρ_ Y).inv ≫ Y ◁ f ≫ (α_ Y D Y).inv ≫ p.evaluation ▷ Y ≫ (λ_ Y).hom) h2
    simp only [MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul,
      MonoidalPreadditive.whiskerLeft_zero, Limits.zero_comp, Limits.comp_zero] at h4
    simpa [ExactPairing.evaluation_coevaluation_assoc] using h4)
  have key : ∀ c : R, (c • loopState p) ≫ p.evaluation = (c * d) • 𝟙 (𝟙_ C) := fun c => by
    rw [Linear.smul_comp, hd, smul_smul]
  constructor
  · rintro ⟨D', p', h, -⟩ c hc
    exact h0 c (noHiddenCharge_dual p' p h (c • loopState p) ((key c).trans (by rw [hc, zero_smul])))
  · refine fun h => ⟨D, p, fun s hs => ?_, hm⟩
    obtain ⟨c, rfl⟩ := one_state F x hk hq hB p s
    rw [h c (h1 _ ((key c).symm.trans hs)), zero_smul]

end MathlibExt.Noether
