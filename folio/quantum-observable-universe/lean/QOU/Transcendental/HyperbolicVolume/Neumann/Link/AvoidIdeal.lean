import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AvoidDirections
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.UnitaryPath
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.UnitaryOrigin
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnRight
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MoveCurves.DisjointCurves
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.Cutoff

/-!
# A section that avoids given ideal directions along curves

Archimedean step: T1 TurnSection.exists_avoid
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Core.SlTwoEntries
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

/-- **The section can avoid ideal points along curves.** Given countably many curves, invariant and covered by the translates of a compact part,
with a linear form for each curve, a section can be changed on a compact part modulo `Γ` so that its curves miss the given ones, and so that
the forms do not vanish on its second column along the given curves. -/
theorem TurnSection.exists_avoid {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (S : TurnSection Γ) {ι : Type*} [Countable ι]
    {c : ι → ℝ → Fin 3 → ℝ} (hc : ∀ k, ContDiff ℝ 1 (c k)) (hcu : ∀ k y, c k y ∈ upperHalfSpace) (hcΓ : ∀ γ : Γ, ∀ k y, ∃ k' y', γ • c k y = c k' y')
    {A : Set (Fin 3 → ℝ)} (hA : IsCompact A) (hAc : ∀ p ∈ A, ∃ k y, p = c k y) (hcA : ∀ k y, ∃ γ : Γ, γ • c k y ∈ A)
    {x : ι → Fin 2 → ℂ} (hx : ∀ k, x k ≠ 0) :
    ∃ S₁ : TurnSection Γ, (∀ k y, c k y ∉ S₁.link) ∧ (∀ k y, x k 0 * S₁.s (c k y) 0 1 + x k 1 * S₁.s (c k y) 1 1 ≠ 0) ∧
      ∃ K ⊆ upperHalfSpace, IsCompact K ∧ ∀ p ∈ upperHalfSpace, (∀ γ : Γ, γ • p ∉ K) → S₁.s p = S.s p := by
  obtain ⟨S₀, -, h1, K₀, hK₀, hK₀c, h2⟩ := S.exists_disjoint_curves h hfree hc (Z' := {p | ∃ k y, p = c k y}) (fun p => Iff.rfl) (by
    rintro γ p ⟨k, y, rfl⟩
    exact hcΓ γ k y)
  have hcl : ∀ k y, c k y ∈ upperHalfSpace \ S₀.link := fun k y => ⟨hcu k y, fun hl => disjoint_left.1 h1 hl ⟨k, y, rfl⟩⟩
  -- the forms in the frame of the section
  let r : ι → ℝ → Fin 2 → ℂ := fun k y j => x k 0 * S₀.s (c k y) 0 j + x k 1 * S₀.s (c k y) 1 j
  have hr0 : ∀ k y, r k y ≠ 0 := fun k y h0 => hx k (by
    have e0 : r k y 0 = 0 := congrFun h0 0
    have e1 : r k y 1 = 0 := congrFun h0 1
    have hd := sl_det (S₀.s (c k y))
    simp only [r] at e0 e1
    funext j
    fin_cases j
    · show x k 0 = 0
      linear_combination -x k 0 * hd + S₀.s (c k y) 1 1 * e0 - S₀.s (c k y) 1 0 * e1
    · show x k 1 = 0
      linear_combination -x k 1 * hd - S₀.s (c k y) 0 1 * e0 + S₀.s (c k y) 0 0 * e1)
  obtain ⟨a, b, hab, hne⟩ := exists_avoid_directions hr0 fun k y => by
    obtain ⟨β, hβ⟩ := S₀.lift _ (hcl k y)
    have hy : Tendsto (c k) (𝓝 y) (𝓝 (c k y)) := (hc k).continuous.continuousAt
    refine ⟨fun z j => x k 0 * β (c k z) 0 j + x k 1 * β (c k z) 1 j, ?_, ?_⟩
    · have h3 : ∀ᶠ q in 𝓝 (c k y), ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) q :=
        eventually_all.2 fun i => eventually_all.2 fun j => (hβ.contDiffAt i j).eventually (by decide)
      filter_upwards [hy.eventually h3] with z hz j
      have e : ∀ i, ContDiffAt ℝ 1 (fun z => β (c k z) i j) z := fun i =>
        ((hz i j).of_le one_le_two).comp z (hc k).contDiffAt
      exact (contDiffAt_const.mul (e 0)).add (contDiffAt_const.mul (e 1))
    · filter_upwards [hy.eventually hβ.same] with z hz
      refine hz.imp (fun e => funext fun j => ?_) fun e => funext fun j => ?_
      · simp only [r, e]
      · simp only [r, e, Pi.neg_apply]
        rw [show ∀ i, (-β (c k z)) i j = -β (c k z) i j from fun i => rfl, show (-β (c k z)) 1 j = -β (c k z) 1 j from rfl]
        ring
  obtain ⟨P, hPu, hPs, hP0, hP1⟩ := exists_unitary_path hab
  obtain ⟨η, hη, hηΓ, hη1, hη0, K, hK, -, hKO, hηK⟩ := exists_invariant_cutoff h hfree (O := upperHalfSpace \ S₀.link) hA (fun p hp => by
    obtain ⟨k, y, rfl⟩ := hAc p hp
    exact hcl k y) (S₀.isOpen_compl_link h) diff_subset fun γ p hp => ⟨(smul_mem_upperHalfSpace γ).2 hp.1, fun hl => hp.2 ((S₀.smul_mem_link γ p).1 hl)⟩
  obtain ⟨S₁, e1, e2⟩ := S₀.exists_turnRight (R := fun p => P (η p)) (fun p hp i j =>
      (hPs i j).contDiffAt.comp p (hη.contDiffAt (isOpen_upperHalfSpace.mem_nhds hp.1))) (fun p _ => (hPu _).smul_origin)
    (fun γ hγ p _ => congrArg P (hηΓ ⟨γ, hγ⟩ p)) fun p hp => by
      filter_upwards [hη0 p (S₀.link_subset hp) fun hO => hO.2 hp] with q hq
      rw [hq, hP0]
  refine ⟨S₁, fun k y => by rw [e1]; exact (hcl k y).2, fun k y => ?_, K₀ ∪ K, union_subset hK₀ (hKO.trans diff_subset), hK₀c.union hK, fun p hp hpK => ?_⟩
  · obtain ⟨γ, hγ⟩ := hcA k y
    have e3 : η (c k y) = 1 := by rw [← hηΓ γ]; exact (hη1 _ hγ).self_of_nhds
    have e4 := hne k y
    have e5 : x k 0 * S₁.s (c k y) 0 1 + x k 1 * S₁.s (c k y) 1 1 = r k y 0 * P 1 0 1 + r k y 1 * P 1 1 1 := by
      rw [e2, e3, mul_entry, mul_entry]; ring
    rw [e5]
    rcases hP1 with ⟨e6, e7⟩ | ⟨e6, e7⟩
    · rwa [e6, e7]
    · rw [e6, e7, mul_neg, mul_neg, ← neg_add]
      exact neg_ne_zero.2 e4
  · have e3 : η p = 0 := by
      by_contra e
      obtain ⟨γ, hγ⟩ := hηK p e
      exact hpK γ (Or.inr hγ)
    rw [e2, e3, hP0, mul_one]
    exact h2 p hp fun γ hγ => hpK γ (Or.inl hγ)

end QOU.HyperbolicVolume.Neumann
