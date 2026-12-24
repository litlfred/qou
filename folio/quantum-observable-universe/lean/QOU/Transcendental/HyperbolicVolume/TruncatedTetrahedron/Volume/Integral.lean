import QOU.Core.HyperbolicVolume.TruncatedRel
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Reflect

/-!
# The volume of a truncated tetrahedron is a sum over boundary triangles

Archimedean step: T3 two_mul_vol_eq_surface
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain TruncatedRegions

/-- `f` is integrable with integral `a`. -/
def HasInt (f : H3 → ℝ) (a : ℝ) : Prop := Integrable f H3.vol ∧ ∫ p, f p ∂H3.vol = a

theorem HasInt.add {f g : H3 → ℝ} {a b : ℝ} (hf : HasInt f a) (hg : HasInt g b) :
    HasInt (fun p => f p + g p) (a + b) :=
  ⟨hf.1.add hg.1, by rw [integral_add hf.1 hg.1, hf.2, hg.2]⟩

theorem HasInt.sub {f g : H3 → ℝ} {a b : ℝ} (hf : HasInt f a) (hg : HasInt g b) :
    HasInt (fun p => f p - g p) (a - b) :=
  ⟨hf.1.sub hg.1, by rw [integral_sub hf.1 hg.1, hf.2, hg.2]⟩

theorem HasInt.const_mul {f : H3 → ℝ} {a : ℝ} (r : ℝ) (hf : HasInt f a) :
    HasInt (fun p => r * f p) (r * a) :=
  ⟨hf.1.const_mul r, by rw [integral_const_mul, hf.2]⟩

theorem HasInt.neg {f : H3 → ℝ} {a : ℝ} (hf : HasInt f a) : HasInt (fun p => -f p) (-a) :=
  ⟨hf.1.neg, by rw [integral_neg, hf.2]⟩

variable {T : H3 → Fin 4 × Fin 4 → Fin 4 × Fin 4 → Fin 4 × Fin 4 → ℝ}
  {t : Fin 4 × Fin 4 → Fin 4 × Fin 4 → Fin 4 × Fin 4 → ℝ}

theorem hasInt_surface (h : ∀ a b c, a.1 ≠ a.2 ∧ b.1 ≠ b.2 ∧ c.1 ≠ c.2 ∧ a ≠ b ∧ b ≠ c ∧ c ≠ a →
    HasInt (fun p => T p a b c) (t a b c)) : HasInt (fun p => surface (T p)) (surface t) :=
  surface_rel (T := fun a b c p => T p a b c) HasInt.add HasInt.neg h

theorem hasInt_outer (h : ∀ a b c, a.1 ≠ a.2 ∧ b.1 ≠ b.2 ∧ c.1 ≠ c.2 ∧ a ≠ b ∧ b ≠ c ∧ c ≠ a →
    HasInt (fun p => T p a b c) (t a b c)) : HasInt (fun p => outer (T p)) (outer t) :=
  outer_rel (T := fun a b c p => T p a b c) HasInt.add HasInt.neg h

/-- The indicator function of a set of finite volume. -/
theorem hasInt_ite {P : H3 → Prop} [DecidablePred P] (hm : MeasurableSet {p | P p})
    (hfin : H3.vol {p | P p} ≠ ⊤) :
    HasInt (fun p => if P p then 1 else 0) (H3.vol {p | P p}).toReal := by
  have e : (fun p => if P p then (1 : ℝ) else 0) = {p | P p}.indicator 1 := by
    funext p
    by_cases h : P p
    · rw [if_pos h, Set.indicator_of_mem (show p ∈ {p | P p} from h)]; rfl
    · rw [if_neg h, Set.indicator_of_notMem (show p ∉ {p | P p} from h)]
  rw [e]
  exact ⟨(integrable_indicator_iff hm).2 (integrableOn_const hfin), integral_indicator_one hm⟩

variable {K : Fin 4 → ℝ × ℂ × ℝ} {w : Fin 4 → Fin 4 → ℝ} {s c r : Fin 4 → Fin 4 → ℝ}
  {q : ℝ × ℂ × ℝ} {y : Fin 4 → ℝ}

theorem two_mul_vol_eq_surface (hK : det4 K ≠ 0) (hs : ∀ i j, 0 < s i j)
    (hsym : ∀ i j, s i j = s j i) (hr : ∀ i j, r i j = (s i j)⁻¹) (hc : ∀ i j, 1 ≤ c i j)
    (hsc : ∀ i j, s i j ≤ c i j) (hcr : ∀ i j, c i j ≤ r i j)
    (hrc : ∀ i j, r i j = 2 * c i j - s i j) (hy : ∀ i, 0 < lin y (K i)) (hq : 0 < lin y q)
    (hw₁ : ∀ Y, Y = ∑ i, lin (w i) Y • K i)
    (hw : ∀ i j, lin (w i) (K j) = if j = i then 1 else 0)
    (h₁ : ∀ i, Bf (K i) (K i) = -1) (h₂ : ∀ i j, i ≠ j → Bf (K i) (K j) = c i j)
    (ht : ∀ a b c, a.1 ≠ a.2 ∧ b.1 ≠ b.2 ∧ c.1 ≠ c.2 ∧ a ≠ b ∧ b ≠ c ∧ c ≠ a →
      HasInt (fun p => coneSign ![q, edgePt K s a, edgePt K s b, edgePt K s c] p) (t a b c)) :
    H3.vol {p | (∀ i, 0 ≤ lin (w i) (liftH p)) ∧
      ∀ i, lin (w i) (liftH p) ≤ off c (fun j => lin (w j) (liftH p)) i} ≠ ⊤ ∧
    2 * ((SignType.sign (det4 K) : SignType) : ℝ) * (H3.vol {p | (∀ i, 0 ≤ lin (w i) (liftH p)) ∧
      ∀ i, lin (w i) (liftH p) ≤ off c (fun j => lin (w j) (liftH p)) i}).toReal = surface t := by
  set x : H3 → Fin 4 → ℝ := fun p j => lin (w j) (liftH p) with hx
  have hm : ∀ j, Measurable fun p => x p j := fun j =>
    (show Continuous (lin (w j)) by unfold lin; fun_prop).measurable.comp measurable_liftH
  have hmo : ∀ a : Fin 4 → Fin 4 → ℝ, ∀ i, Measurable fun p => off a (x p) i := fun a i => by
    unfold off
    refine Finset.measurable_sum _ fun j _ => ?_
    split_ifs
    · exact measurable_const
    · exact (hm j).const_mul _
  have hm0 : MeasurableSet {p | ∀ i, 0 ≤ x p i} := by
    rw [setOf_forall]; exact MeasurableSet.iInter fun i => measurableSet_le measurable_const (hm i)
  have mS : MeasurableSet {p | (∀ i, 0 ≤ x p i) ∧ ∀ i, x p i ≤ off c (x p) i} := by
    refine hm0.inter ?_
    show MeasurableSet {p | ∀ i, x p i ≤ off c (x p) i}
    rw [setOf_forall]; exact MeasurableSet.iInter fun i => measurableSet_le (hm i) (hmo c i)
  have mU : ∀ (a b : Fin 4 → Fin 4 → ℝ) i, MeasurableSet {p | (∀ j, 0 ≤ x p j) ∧
      off a (x p) i < x p i ∧ x p i < off b (x p) i} := fun a b i =>
    hm0.inter ((measurableSet_lt (hmo a i) (hm i)).inter (measurableSet_lt (hm i) (hmo b i)))
  have hae := ae_surface_eq hK hs hsym hr hc hsc hcr hy hq hw₁ hw
  have hε : |((SignType.sign (det4 K) : SignType) : ℝ)| = 1 := by
    rcases lt_or_gt_of_ne hK with h | h
    · rw [sign_neg h]; simp
    · rw [sign_pos h]; simp
  have hε2 : ((SignType.sign (det4 K) : SignType) : ℝ) * ((SignType.sign (det4 K) : SignType) : ℝ)
      = 1 := by rw [← abs_mul_abs_self, hε, one_mul]
  -- everything lies in a body of finite volume
  have hfin : ∀ P : H3 → Prop, MeasurableSet {p | P p} → (∀ p, P p → (∀ i, 0 ≤ x p i) ∧
      ((∀ i, x p i ≤ off c (x p) i) ∨
        ∃ i, x p i < off r (x p) i ∧ (off c (x p) i < x p i ∨ off s (x p) i < x p i))) →
      H3.vol {p | P p} ≠ ⊤ := by
    intro P hP h
    have hI := (hasInt_outer ht).1
    have hle : ∀ᵐ p ∂H3.vol, ‖{p | P p}.indicator (1 : H3 → ℝ) p‖ ≤
        ‖outer (fun a b c => coneSign ![q, edgePt K s a, edgePt K s b, edgePt K s c] p)‖ := by
      filter_upwards [hae, ae_ne_off hw r] with p hp h₃
      by_cases hpP : P p
      · obtain ⟨h0, h1⟩ := h p hpP
        have h2 := lt_off_of_region hc hcr (fun i j => (hs i j).le) (fun i j => by
          rw [hr, hsym, inv_mul_cancel₀ (hs j i).ne']) h0 h₃ h1
        have h3 := hp.2
        rw [h3, Finset.sum_eq_zero fun i _ => if_neg fun h => h2 i h.2, if_pos h0, sub_zero,
          mul_one, Real.norm_eq_abs, Real.norm_eq_abs, hε, Set.indicator_of_mem (show p ∈ {p | P p} from hpP)]
        simp
      · rw [Set.indicator_of_notMem (show p ∉ {p | P p} from hpP), norm_zero]; exact norm_nonneg _
    have := hI.mono (measurable_one.indicator hP).aestronglyMeasurable hle
    rw [integrable_indicator_iff hP] at this
    have h4 := (integrableOn_const_iff (C := (1 : ℝ))).1 this
    exact (h4.resolve_left (by simp)).ne
  have fS := hfin _ mS fun p h => ⟨h.1, Or.inl h.2⟩
  have hcr' : ∀ p, (∀ j, 0 ≤ x p j) → ∀ i, off c (x p) i ≤ off r (x p) i :=
    fun p h i => off_mono hcr h i
  have fU := fun i => hfin _ (mU c r i) fun p h => ⟨h.1, Or.inr ⟨i, h.2.2, Or.inl h.2.1⟩⟩
  have fL := fun i => hfin _ (mU s c i) fun p h =>
    ⟨h.1, Or.inr ⟨i, h.2.2.trans_le (hcr' p h.1 i), Or.inr h.2.1⟩⟩
  refine ⟨fS, ?_⟩
  have hvol := fun i => vol_prism_halves hw₁ hw h₁ h₂ hrc (fun i j => (hs i j).le)
    (fun i j => zero_le_one.trans (hc i j)) i
  have hD : ∀ i, HasInt (fun p => (if (∀ j, 0 ≤ x p j) ∧ off c (x p) i < x p i ∧
      x p i < off r (x p) i then (1 : ℝ) else 0) -
        if (∀ j, 0 ≤ x p j) ∧ off s (x p) i < x p i ∧ x p i < off c (x p) i then 1 else 0) 0 := by
    intro i
    have := (hasInt_ite (mU c r i) (fU i)).sub (hasInt_ite (mU s c i) (fL i))
    rwa [show H3.vol {p | (∀ j, 0 ≤ x p j) ∧ off c (x p) i < x p i ∧ x p i < off r (x p) i} =
      H3.vol {p | (∀ j, 0 ≤ x p j) ∧ off s (x p) i < x p i ∧ x p i < off c (x p) i} from hvol i,
      sub_self] at this
  have hsum : HasInt (fun p => ∑ i, ((if (∀ j, 0 ≤ x p j) ∧ off c (x p) i < x p i ∧
      x p i < off r (x p) i then (1 : ℝ) else 0) -
        if (∀ j, 0 ≤ x p j) ∧ off s (x p) i < x p i ∧ x p i < off c (x p) i then 1 else 0)) 0 := by
    have := (((hD 0).add (hD 1)).add (hD 2)).add (hD 3)
    simp only [add_zero] at this
    simpa only [Fin.sum_univ_four] using this
  have htot := (((hasInt_ite mS fS).const_mul 2).add hsum).const_mul
    ((SignType.sign (det4 K) : SignType) : ℝ)
  have hsurf := hasInt_surface ht
  have := integral_congr_ae (hae.mono fun p hp => hp.1)
  rw [hsurf.2] at this
  rw [this]
  have h5 := htot.2
  rw [add_zero] at h5
  exact (by ring : _ = _).trans h5.symm

end QOU.HyperbolicVolume.TruncatedTetrahedron
