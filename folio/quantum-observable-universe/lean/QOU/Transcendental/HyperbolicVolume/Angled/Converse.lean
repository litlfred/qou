import QOU.Core.GluingGauge
import QOU.Transcendental.HyperbolicVolume.Angled.Horospheres

/-!
# Solutions of the equations with matching face pairings give a complete metric

The converse direction of Futer–Guéritaud, Proposition 2.5, from face pairings in `SL(2, ℂ)` whose
holonomy around every edge is `1`. The edge equations give such pairings up to signs: the holonomy
around an edge is then `1` or `-1`. The choice of the signs is an assumption here.

Archimedean step: T3 conditions_of_pairing

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Proposition 2.5.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare
open QOU.Core.IdealGluingCycles QOU.Core.QuaternionPoincare QOU.Core.MobiusDivisionRing

/-- The face pairings `M` match the tetrahedra with angles `p` in standard position, and their
holonomy around every edge is `1`. -/
structure IsPairing {n : ℕ} (G : Gluing n) (p : Fin n × Fin 3 → ℝ) (M : Fin n → Fin 4 → SL2C) :
    Prop where
  partner : ∀ i k, M (G.partner i k).1 (G.partner i k).2 = (M i k)⁻¹
  vertex : ∀ i k m, m ≠ k → ∃ c : ℂ, (M i k).1.mulVec (stdVertexOf 1 0 (p (i, 0)) (p (i, 2)) m) =
    c • stdVertexOf 1 0 (p ((G.partner i k).1, 0)) (p ((G.partner i k).1, 2)) (G.perm i k m)
  edge : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 →
    cycleHol G (fun x => M x.1 x.2) φ (Function.minimalPeriod G.next φ) = 1

/-- **The completeness equations and matching pairings give a complete metric.** -/
theorem conditions_of_pairing {n : ℕ} [NeZero n] {G : Gluing n} (h : G.WellFormed)
    (hc : ∀ i j : Fin n, Relation.ReflTransGen (fun a b => ∃ k, (G.partner a k).1 = b) i j)
    {p : Fin n × Fin 3 → ℝ} (hp : IsAngled G Real.pi p) {M : Fin n → Fin 4 → SL2C}
    (hM : IsPairing G p M) (hH : CompletenessEquations G (shape p)) :
    ∃ D : PlacedIdealGluing n, D.toGluing = G ∧ D.angleOf = p ∧ D.Conditions := by
  obtain ⟨g, g1, g2⟩ := exists_gauge (i₀ := 0) h hM.partner (hc 0)
  let D : PlacedIdealGluing n :=
    { toGluing := G
      g := g
      t := fun _ => 0
      α := fun i => p (i, 0)
      β := fun i => p (i, 1)
      γ := fun i => p (i, 2)
      pair := regauge G M g
      V := fun i m => stdVertexOf (g i) 0 (p (i, 0)) (p (i, 2)) m }
  have hD : D.angleOf = p := by
    ext ⟨i, c⟩
    fin_cases c <;> rfl
  have hs : ∀ i, D.α i + D.β i + D.γ i = Real.pi := fun i => by
    rw [← hp.tet i, Fin.sum_univ_three]
  have hV : ∀ i m, ∃ κ : ℂ, κ ≠ 0 ∧ D.V i m = κ • D.stdVertex i m := fun i m =>
    ⟨1, one_ne_zero, (one_smul _ _).symm⟩
  have hg : ∀ (g : SL2C) α γ m, stdVertexOf g 0 α γ m = g.1.mulVec (stdVertexOf 1 0 α γ m) := by
    intro g α γ m
    simp [stdVertexOf]
  have act : ∀ (A B : SL2C) x, (A * B).1.mulVec x = A.1.mulVec (B.1.mulVec x) := by
    intro A B x
    obtain ⟨e1, e2, e3, e4⟩ := sl_mul_entries A B
    ext j
    fin_cases j
    · change (_ : Fin 2 → ℂ) 0 = (_ : Fin 2 → ℂ) 0
      rw [sl_mulVec_zero, sl_mulVec_zero, sl_mulVec_zero, sl_mulVec_one, e1, e2]
      ring
    · change (_ : Fin 2 → ℂ) 1 = (_ : Fin 2 → ℂ) 1
      rw [sl_mulVec_one, sl_mulVec_one, sl_mulVec_zero, sl_mulVec_one, e3, e4]
      ring
  have hP : ∀ i k m, m ≠ k → ∃ c : ℂ, (D.pair i k).1.mulVec (D.V i m) =
      c • D.V (D.partner i k).1 (D.perm i k m) := fun i k m hm => by
    obtain ⟨c, e⟩ := hM.vertex i k m hm
    refine ⟨c, ?_⟩
    have : regauge G M g i k * g i = g (G.partner i k).1 * M i k := by simp [regauge]
    change (regauge G M g i k).1.mulVec (stdVertexOf (g i) 0 _ _ m) =
      c • stdVertexOf (g (G.partner i k).1) 0 _ _ (G.perm i k m)
    rw [hg, hg (g (G.partner i k).1), ← act, this, act, e]
    ext j
    fin_cases j
    · change (_ : Fin 2 → ℂ) 0 = c * (_ : Fin 2 → ℂ) 0
      rw [sl_mulVec_zero, sl_mulVec_zero, Pi.smul_apply, Pi.smul_apply, smul_eq_mul, smul_eq_mul]
      ring
    · change (_ : Fin 2 → ℂ) 1 = c * (_ : Fin 2 → ℂ) 1
      rw [sl_mulVec_one, sl_mulVec_one, Pi.smul_apply, Pi.smul_apply, smul_eq_mul, smul_eq_mul]
      ring
  have hper : ∀ φ, 0 < Function.minimalPeriod G.next φ := minimalPeriod_pos h
  refine ⟨D, rfl, hD, ⟨h, fun i => hp.pos i 0, fun i => hp.pos i 1, fun i => hp.pos i 2, hs, hV,
    fun i k => ?_, hP, fun φ hφ => ⟨Function.minimalPeriod G.next φ, hper φ,
      Function.iterate_minimalPeriod, fun m h0 hm =>
        Function.not_isPeriodicPt_of_pos_of_lt_minimalPeriod h0.ne' hm, ?_, ?_⟩,
    exists_horospheres D h (fun i c => by rw [hD]; exact hp.pos i c) hs hV hP (by rwa [hD]),
    fun i => ⟨1, g1 i⟩, g2⟩⟩
  · change regauge G M g (G.partner i k).1 (G.partner i k).2 = (regauge G M g i k)⁻¹
    simp only [regauge, h.2.1, hM.partner]
    group
  · rw [hD]
    exact hp.edge φ hφ
  · change cycleHol G (fun x => regauge G M g x.1 x.2) φ _ = 1
    rw [cycleHol_regauge, hM.edge φ hφ, Function.iterate_minimalPeriod, mul_one, mul_inv_cancel]

end QOU.HyperbolicVolume.Angled
