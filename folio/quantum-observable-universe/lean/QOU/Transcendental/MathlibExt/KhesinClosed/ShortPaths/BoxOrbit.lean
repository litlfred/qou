import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.SquareSplit
import MathlibExt.CurvePieces.OrbitLoops

/-!
# The kernel integral over two unit orbits is a unit square of the orbit box

Along a flow the velocity of an orbit is the field. So the kernel integral over two orbits for unit
time, from `g_i x` and `g_j y`, is the integral of `K(g_s x, g_t y)(ξ, ξ)` over the square
`[i, i + 1] × [j, j + 1]` (`kI_orb`).

Archimedean step: T1 translation of the plane
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The square `[a.1, a.1 + 1] × [a.2, a.2 + 1]`. -/
def sq (a : ℝ × ℝ) : Set (ℝ × ℝ) := Icc a.1 (a.1 + 1) ×ˢ Icc a.2 (a.2 + 1)

lemma preimage_sq (a : ℝ × ℝ) : (· + a) ⁻¹' sq a = usq := by
  ext q
  simp only [sq, mem_preimage, mem_prod, mem_Icc, Prod.fst_add, Prod.snd_add]
  constructor
  · rintro ⟨⟨h1, h2⟩, h3, h4⟩; exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
  · rintro ⟨⟨h1, h2⟩, h3, h4⟩; exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩

/-- **Shifting the unit square.** -/
lemma shift_sq (f : ℝ × ℝ → ℝ) (a : ℝ × ℝ) :
    (IntegrableOn (fun q => f (q + a)) usq ↔ IntegrableOn f (sq a)) ∧
      ∫ q in usq, f (q + a) = ∫ q in sq a, f q := by
  have hp := measurePreserving_add_right (volume : Measure (ℝ × ℝ)) a
  have he := measurableEmbedding_addRight (G := ℝ × ℝ) a
  refine ⟨?_, ?_⟩
  · have := hp.integrableOn_comp_preimage he (f := f) (s := sq a)
    rwa [preimage_sq] at this
  · have := hp.setIntegral_preimage_emb he f (sq a)
    rwa [preimage_sq] at this

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The kernel on the field at two points. -/
def kp (K : Kernel I M) (ξ : Field I M) (p q : M) : ℝ := K p q (ξ p) (ξ q)

/-- The integrand of the orbit box. -/
def kbox (K : Kernel I M) (ξ : Field I M) (g : ℝ → M → M) (x y : M) (q : ℝ × ℝ) : ℝ :=
  kp K ξ (g q.1 x) (g q.2 y)

variable {ξ : Field I M} {g : ℝ → M → M}

lemma vel_flow (hf : IsFlow ξ g) (z : M) (t : ℝ) : vel (I := I) (fun s => g s z) t = ξ (g t z) := by
  unfold vel; rw [(hf.deriv z t).mfderiv]
  show (1 : ℝ →L[ℝ] ℝ) 1 • ξ (g t z) = ξ (g t z)
  rw [ContinuousLinearMap.one_apply, one_smul]

omit [TopologicalSpace M] in
lemma orb_one (z : M) : orb g 1 z = fun s => g s z := funext fun s => by simp [orb]

lemma kint_orb (K : Kernel I M) (hf : IsFlow ξ g) (z w : M) (q : ℝ × ℝ) :
    kint K (orb g 1 z) (orb g 1 w) q = kp K ξ (g q.1 z) (g q.2 w) := by
  rw [orb_one, orb_one, kint, vel_flow hf, vel_flow hf]; rfl

/-- **Two unit orbits give a square of the orbit box.** -/
lemma kI_orb (K : Kernel I M) (hf : IsFlow ξ g) (hadd : ∀ s t x, g (s + t) x = g s (g t x))
    (x y : M) (a : ℝ × ℝ) :
    (IntegrableOn (kint K (orb g 1 (g a.1 x)) (orb g 1 (g a.2 y))) usq ↔
        IntegrableOn (kbox K ξ g x y) (sq a)) ∧
      kI K (orb g 1 (g a.1 x)) (orb g 1 (g a.2 y)) = ∫ q in sq a, kbox K ξ g x y q := by
  have e : kint K (orb g 1 (g a.1 x)) (orb g 1 (g a.2 y)) = fun q => kbox K ξ g x y (q + a) := by
    funext q; rw [kint_orb K hf, kbox, Prod.fst_add, Prod.snd_add, hadd, hadd]
  rw [kI, e]
  exact shift_sq _ a

end

end MathlibExt.KhesinClosed
