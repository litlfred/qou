import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection

/-!
# The image of a section under a motion

Let `Φ p = A p • p` be a diffeomorphism of `ℍ³` that commutes with `Γ`, where `A` is a smooth map to `SL(2, ℂ)`. Then `A` carries a section
that turns around closed curves to a section that turns around the images of the curves.

Archimedean step: T1 TurnSection.exists_move
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Core.SlTwoEntries
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

/-- **The image of a section under a motion.** -/
theorem TurnSection.exists_move {Γ : Subgroup SL2C} (S : TurnSection Γ) {A : (Fin 3 → ℝ) → SL2C}
    {Φ : OpenPartialHomeomorph (Fin 3 → ℝ) (Fin 3 → ℝ)} (hs : Φ.source = upperHalfSpace) (ht : Φ.target = upperHalfSpace)
    (hA : ∀ p ∈ upperHalfSpace, ∀ i j, ContDiffAt ℝ 2 (fun q => A q i j) p)
    (hAΓ : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, A (γ • p) = γ * A p * γ⁻¹) (hΦ : ∀ p ∈ upperHalfSpace, Φ p = A p • p)
    (hΦs : ∀ p ∈ upperHalfSpace, ContDiffAt ℝ 2 Φ p) (hdet : ∀ p ∈ upperHalfSpace, 0 < (fderiv ℝ Φ p).det) :
    ∃ S₁ : TurnSection Γ, S₁.link = Φ '' S.link ∧ ∀ p ∈ upperHalfSpace, S₁.s (Φ p) = A p * S.s p := by
  have hU : ∀ {p}, p ∈ upperHalfSpace → p ∈ Φ.source := fun hp => hs.symm ▸ hp
  have hM : ∀ {p}, p ∈ upperHalfSpace → Φ p ∈ upperHalfSpace := fun hp => ht ▸ Φ.map_source (hU hp)
  have hU' : ∀ {p}, p ∈ upperHalfSpace → p ∈ Φ.target := fun hp => ht.symm ▸ hp
  have hM' : ∀ {p}, p ∈ upperHalfSpace → Φ.symm p ∈ upperHalfSpace := fun hp => hs ▸ Φ.map_target (hU' hp)
  have hγU : ∀ (γ : SL2C) {p}, p ∈ upperHalfSpace → γ • p ∈ upperHalfSpace := fun γ p hp => (mobiusSMul_mem_iff γ p).2 hp
  have hΦΓ : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, Φ (γ • p) = γ • Φ p := fun γ hγ p hp => by
    rw [hΦ _ (hγU γ hp), hΦ p hp, hAΓ γ hγ p hp, mul_smul, mul_smul, inv_smul_smul]
  have hinj : ∀ {p q}, p ∈ upperHalfSpace → q ∈ upperHalfSpace → Φ p = Φ q → p = q := fun hp hq e => Φ.injOn (hU hp) (hU hq) e
  have hsymm : ∀ p ∈ upperHalfSpace, Φ.symm (Φ p) = p := fun p hp => Φ.left_inv (hU hp)
  have hsymm' : ∀ p ∈ upperHalfSpace, Φ (Φ.symm p) = p := fun p hp => Φ.right_inv (hU' hp)
  have hsymmΓ : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, Φ.symm (γ • p) = γ • Φ.symm p := fun γ hγ p hp =>
    hinj (hM' (hγU γ hp)) (hγU γ (hM' hp)) (by rw [hsymm' _ (hγU γ hp), hΦΓ γ hγ _ (hM' hp), hsymm' p hp])
  have hpt : ∀ g : SL2C, g • origin ∈ upperHalfSpace := TurnSection.point_mem
  have hE : ∀ j x, (A (S.E j x • origin) * S.E j x) • origin = Φ (S.E j x • origin) := fun j x => by rw [mul_smul, hΦ _ (hpt _)]
  have hlink : ∀ p, p ∈ Φ '' S.link ↔ ∃ j x, ∃ γ ∈ Γ, p = γ • ((A (S.E j x • origin) * S.E j x) • origin) := fun p => by
    simp only [hE]
    constructor
    · rintro ⟨q, hq, rfl⟩
      obtain ⟨j, x, γ, hγ, rfl⟩ := (S.mem_link q).1 hq
      exact ⟨j, x, γ, hγ, hΦΓ γ hγ _ (hpt _)⟩
    · rintro ⟨j, x, γ, hγ, rfl⟩
      exact ⟨_, (S.mem_link _).2 ⟨j, x, γ, hγ, rfl⟩, hΦΓ γ hγ _ (hpt _)⟩
  have hmem : ∀ p ∈ upperHalfSpace, Φ.symm p ∈ S.link → p ∈ Φ '' S.link := fun p hp h => ⟨_, h, hsymm' p hp⟩
  refine ⟨{ r := S.r
            E := fun j x => A (S.E j x • origin) * S.E j x
            smooth := fun j a b => ?_
            deck := S.deck
            deck_mem := S.deck_mem
            closed := fun j x => ?_
            embedded := fun j k x y γ hγ e => ?_
            s := fun p => A (Φ.symm p) * S.s (Φ.symm p)
            link := Φ '' S.link
            mem_link := hlink
            base := fun p hp => ?_
            lift := fun p hp => ?_
            equivariant := fun γ hγ p hp => ?_
            chart := fun j x => ?_ }, rfl, fun p hp => ?_⟩
  · have h1 : ∀ i k, ContDiff ℝ 2 fun x => A (S.E j x • origin) i k := fun i k => contDiff_iff_contDiffAt.2 fun x =>
      ContDiffAt.comp (g := fun q => A q i k) x (hA _ (hpt _) i k) (contDiff_smul_origin (S.smooth j)).contDiffAt
    simp only [mul_entry]
    exact ((h1 a 0).mul (S.smooth j 0 b)).add ((h1 a 1).mul (S.smooth j 1 b))
  · have e1 : S.E j (x + 1) • origin = S.deck j • (S.E j x • origin) := S.point_add_one j x
    show SameFrame (A (S.E j (x + 1) • origin) * S.E j (x + 1)) (S.deck j * (A (S.E j x • origin) * S.E j x))
    have e2 := (S.closed j x).mul_left (A (S.deck j • (S.E j x • origin)))
    rw [e1]
    rw [hAΓ _ (S.deck_mem j) _ (hpt _)] at e2 ⊢
    rwa [show S.deck j * A (S.E j x • origin) * (S.deck j)⁻¹ * (S.deck j * S.E j x) = S.deck j * (A (S.E j x • origin) * S.E j x) by group] at e2
  · simp only [hE] at e
    rw [← hΦΓ γ hγ _ (hpt _)] at e
    exact S.embedded j k x y γ hγ (hinj (hγU γ (hpt _)) (hpt _) e)
  · show (A (Φ.symm p) * S.s (Φ.symm p)) • origin = p
    rw [mul_smul, S.base _ (hM' hp), ← hΦ _ (hM' hp), hsymm' p hp]
  · have h1 := hM' hp.1
    obtain ⟨β, hβ⟩ := S.lift (Φ.symm p) ⟨h1, fun h => hp.2 (hmem p hp.1 h)⟩
    have h2 : ContDiffAt ℝ 2 Φ.symm p := by
      have h3 := ((hΦs _ h1).differentiableAt (by norm_num)).hasFDerivAt
      have h4 : (fderiv ℝ Φ (Φ.symm p)).det ≠ 0 := (hdet _ h1).ne'
      exact Φ.contDiffAt_symm (f₀' := (fderiv ℝ Φ (Φ.symm p)).toContinuousLinearEquivOfDetNeZero h4) (hU' hp.1) (by simpa using h3) (hΦs _ h1)
    refine ⟨fun q => A (Φ.symm q) * β (Φ.symm q), fun i j => ?_, ?_⟩
    · have h5 : ∀ i k, ContDiffAt ℝ 2 (fun q => A (Φ.symm q) i k) p := fun i k => ContDiffAt.comp (g := fun q => A q i k) p (hA _ h1 i k) h2
      have h6 : ∀ i k, ContDiffAt ℝ 2 (fun q => β (Φ.symm q) i k) p := fun i k => ContDiffAt.comp (g := fun q => β q i k) p (hβ.contDiffAt i k) h2
      simp only [mul_entry]
      exact ((h5 i 0).mul (h6 0 j)).add ((h5 i 1).mul (h6 1 j))
    · filter_upwards [h2.continuousAt.eventually hβ.same] with q hq using hq.mul_left _
  · have h1 := hM' hp.1
    show SameFrame (A (Φ.symm (γ • p)) * S.s (Φ.symm (γ • p))) (γ * (A (Φ.symm p) * S.s (Φ.symm p)))
    rw [hsymmΓ γ hγ p hp.1, hAΓ γ hγ _ h1]
    have h2 := (S.equivariant γ hγ (Φ.symm p) ⟨h1, fun h => hp.2 (hmem p hp.1 h)⟩).mul_left (γ * A (Φ.symm p) * γ⁻¹)
    rwa [show γ * A (Φ.symm p) * γ⁻¹ * (γ * S.s (Φ.symm p)) = γ * (A (Φ.symm p) * S.s (Φ.symm p)) by group] at h2
  · obtain ⟨C⟩ := S.chart j x
    have hC : ∀ y ∈ (C.Ψ.trans Φ).source, y ∈ C.Ψ.source := fun y hy => hy.1
    have hCU : ∀ y ∈ C.Ψ.source, C.Ψ y ∈ upperHalfSpace := fun y hy => C.target (C.Ψ.map_source hy)
    have hCs : ∀ y ∈ C.Ψ.source, ContDiffAt ℝ 2 C.Ψ y := fun y hy => C.smooth.contDiffAt (C.Ψ.open_source.mem_nhds hy)
    have hsy : ∀ y ∈ C.Ψ.source, Φ.symm (Φ (C.Ψ y)) = C.Ψ y := fun y hy => hsymm _ (hCU y hy)
    refine ⟨{ Ψ := C.Ψ.trans Φ
              mem := ⟨C.mem, hU (hCU _ C.mem)⟩
              smooth := fun y hy => ((hΦs _ (hCU y hy.1)).comp y (hCs y hy.1)).contDiffWithinAt
              det_pos := fun y hy => ?_
              target := fun p hp => ht ▸ hp.1
              axis := fun y hy => ?_
              b := fun y => A (C.Ψ y) * C.b y
              b_smooth := fun i k y hy => ?_
              base := fun y hy => ?_
              curve := fun x hx => ?_
              turn := fun y hy h0 => ?_ }⟩
    · have h1 : fderiv ℝ (C.Ψ.trans Φ) y = (fderiv ℝ Φ (C.Ψ y)).comp (fderiv ℝ C.Ψ y) :=
        fderiv_comp y ((hΦs _ (hCU y hy.1)).differentiableAt (by norm_num)) ((hCs y hy.1).differentiableAt (by norm_num))
      rw [h1]
      have h2 : ((fderiv ℝ Φ (C.Ψ y)).comp (fderiv ℝ C.Ψ y)).det = (fderiv ℝ Φ (C.Ψ y)).det * (fderiv ℝ C.Ψ y).det := LinearMap.det_comp _ _
      rw [h2]
      exact mul_pos (hdet _ (hCU y hy.1)) (C.det_pos y hy.1)
    · refine Iff.trans ⟨?_, fun h => ⟨_, h, rfl⟩⟩ (C.axis y hy.1)
      rintro ⟨q, hq, e⟩
      have h1 : q = C.Ψ y := hinj (S.link_subset hq) (hCU y hy.1) e
      show C.Ψ y ∈ S.link
      exact h1 ▸ hq
    · have h5 : ∀ i k, ContDiffAt ℝ 2 (fun q => A (C.Ψ q) i k) y := fun i k =>
        ContDiffAt.comp (g := fun q => A q i k) y (hA _ (hCU y hy.1) i k) (hCs y hy.1)
      have h6 : ∀ i k, ContDiffAt ℝ 2 (fun q => C.b q i k) y := fun i k => (C.b_smooth i k).contDiffAt (C.Ψ.open_source.mem_nhds hy.1)
      simp only [mul_entry]
      exact (((h5 i 0).mul (h6 0 k)).add ((h5 i 1).mul (h6 1 k))).contDiffWithinAt
    · show (A (C.Ψ y) * C.b y) • origin = Φ (C.Ψ y)
      rw [mul_smul, C.base y hy.1, hΦ _ (hCU y hy.1)]
    · have h1 := C.curve x hx.1
      have h2 : C.Ψ ![x, 0, 0] = S.E j x • origin := by
        rw [← C.base _ hx.1]
        rcases h1 with e | e
        · rw [e]
        · rw [e, neg_smul_origin]
      show SameFrame (A (C.Ψ ![x, 0, 0]) * C.b ![x, 0, 0]) _
      rw [h2]
      exact h1.mul_left _
    · obtain ⟨u, hu, h1⟩ := C.turn y hy.1 h0
      refine ⟨u, hu, ?_⟩
      show SameFrame (A (Φ.symm (Φ (C.Ψ y))) * S.s (Φ.symm (Φ (C.Ψ y)))) (A (C.Ψ y) * C.b y * rotation u)
      rw [hsy y hy.1, mul_assoc]
      exact h1.mul_left _
  · show A (Φ.symm (Φ p)) * S.s (Φ.symm (Φ p)) = _
    rw [hsymm p hp]

end QOU.HyperbolicVolume.Neumann
