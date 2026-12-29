import Mathlib.GroupTheory.QuotientGroup.Defs
import Mathlib.GroupTheory.Subgroup.Center
import Mathlib.Tactic.Group

/-!
# QOU.EightfoldWay.SelfDualProjectiveLift — a self-dual projective representation lifts

`ObstructionClassForcesComplexType` takes as hypotheses that duality negates the obstruction
class and that isomorphic representations have equal classes. `ObstructionH2` proves both for
classes of cocycles. This file proves the conclusion for representations themselves, with no
class carried as data.

Let `π : G → Q` be a surjective homomorphism whose kernel is central and of exponent three, and
let `φ` be an endomorphism of `G` that inverts the kernel, with `φ'` the endomorphism of `Q`
below it. For `G = SL₃(ℂ)` and `Q = PGL₃(ℂ)` the kernel is `μ₃` and `φ` is inverse-transpose.
If `ρ : Γ → Q` is self-dual, that is, conjugate to `φ' ∘ ρ`, then `ρ` lifts to a homomorphism
`Γ → G`.

**The proof.** Choose a set-theoretic lift `s` of `ρ`. Both `φ ∘ s` and a conjugate of `s` lift
`φ' ∘ ρ`, so they differ by central elements `z g`. The cocycle of `φ ∘ s` is the inverse of the
cocycle `c` of `s`, and the cocycle of the conjugate is `c`. So `c⁻¹ = c · ∂z`, and since `c³ = 1`
this reads `c = ∂z`. Dividing `s` by `z` gives the homomorphism.
-/

namespace QOU.Eightfold

variable {Γ G Q : Type*} [Group Γ] [Group G] [Group Q]

/-- **A self-dual projective representation lifts.** -/
-- Ref: [garoufalidis-goerner-zickert2015]
theorem exists_lift_of_selfDual (π : G →* Q) (hπ : Function.Surjective π)
    (hc : π.ker ≤ Subgroup.center G) (h3 : ∀ z ∈ π.ker, z ^ 3 = 1)
    (φ : G →* G) (φ' : Q →* Q) (hφ : ∀ x, π (φ x) = φ' (π x))
    (hinv : ∀ z ∈ π.ker, φ z = z⁻¹) (ρ : Γ →* Q)
    (hself : ∃ a : Q, ∀ g, φ' (ρ g) = a * ρ g * a⁻¹) :
    ∃ r : Γ →* G, π.comp r = ρ := by
  obtain ⟨a, ha⟩ := hself
  obtain ⟨b, rfl⟩ := hπ a
  choose s hs using fun g => hπ (ρ g)
  -- the central elements by which `φ ∘ s` and the conjugate of `s` differ
  have hz : ∀ g, φ (s g) * (b * s g * b⁻¹)⁻¹ ∈ π.ker := fun g => by
    rw [MonoidHom.mem_ker, map_mul, hφ, hs, ha]
    simp only [map_mul, map_inv, hs, mul_inv_cancel]
  have hd : ∀ g h, s g * s h * (s (g * h))⁻¹ ∈ π.ker := fun g h => by
    rw [MonoidHom.mem_ker]
    simp only [map_mul, map_inv, hs, mul_inv_cancel]
  have comm : ∀ z ∈ π.ker, ∀ x, x * z = z * x := fun z h x =>
    Subgroup.mem_center_iff.mp (hc h) x
  obtain ⟨z, hzd⟩ : ∃ z : Γ → G, ∀ g, z g = φ (s g) * (b * s g * b⁻¹)⁻¹ := ⟨_, fun _ => rfl⟩
  obtain ⟨c, hcd⟩ : ∃ c : Γ → Γ → G, ∀ g h, c g h = s g * s h * (s (g * h))⁻¹ :=
    ⟨_, fun _ _ => rfl⟩
  replace hz : ∀ g, z g ∈ π.ker := fun g => hzd g ▸ hz g
  replace hd : ∀ g h, c g h ∈ π.ker := fun g h => hcd g h ▸ hd g h
  have e1 : ∀ g, φ (s g) = z g * (b * s g * b⁻¹) := fun g => by rw [hzd]; group
  have e2 : ∀ g h, s g * s h = c g h * s (g * h) := fun g h => by rw [hcd]; group
  -- the two cocycles of `φ' ∘ ρ`, compared
  have key : ∀ g h, z g * z h * c g h = (c g h)⁻¹ * z (g * h) := fun g h => by
    have h1 : φ (s g) * φ (s h) = (c g h)⁻¹ * φ (s (g * h)) := by
      rw [← map_mul, e2, map_mul, hinv _ (hd g h)]
    rw [e1, e1, e1] at h1
    have h2 : z g * (b * s g * b⁻¹) * (z h * (b * s h * b⁻¹)) =
        z g * z h * c g h * (b * s (g * h) * b⁻¹) := by
      calc z g * (b * s g * b⁻¹) * (z h * (b * s h * b⁻¹))
          = z g * ((b * s g * b⁻¹) * z h) * (b * s h * b⁻¹) := by group
        _ = z g * z h * (b * (s g * s h) * b⁻¹) := by rw [comm _ (hz h)]; group
        _ = z g * z h * (b * c g h * s (g * h) * b⁻¹) := by rw [e2]; group
        _ = z g * z h * c g h * (b * s (g * h) * b⁻¹) := by rw [comm _ (hd g h) b]; group
    rw [h2, ← mul_assoc (c g h)⁻¹] at h1
    exact mul_right_cancel h1
  -- since `c³ = 1`, the cocycle is the coboundary of `z`
  have hc' : ∀ g h, z g * z h = c g h * z (g * h) := fun g h => by
    have h3' : (c g h)⁻¹ * (c g h)⁻¹ = c g h := by
      have := h3 _ (hd g h)
      rw [pow_succ, pow_two] at this
      rw [← mul_inv_rev]
      exact inv_eq_of_mul_eq_one_right this
    calc z g * z h = z g * z h * c g h * (c g h)⁻¹ := by group
      _ = (c g h)⁻¹ * (z (g * h) * (c g h)⁻¹) := by rw [key]; group
      _ = c g h * z (g * h) := by
        rw [comm _ (inv_mem (hd g h)), ← mul_assoc, h3']
  refine ⟨MonoidHom.mk' (fun g => (z g)⁻¹ * s g) fun g h => ?_, MonoidHom.ext fun g => ?_⟩
  · have hi := comm _ (inv_mem (hz h)) (s g)
    calc (z (g * h))⁻¹ * s (g * h)
        = (c g h * z (g * h))⁻¹ * (c g h * s (g * h)) := by
          rw [mul_inv_rev, mul_assoc, inv_mul_cancel_left]
      _ = (z g * z h)⁻¹ * (s g * s h) := by rw [hc', e2]
      _ = (z h * z g)⁻¹ * (s g * s h) := by rw [comm _ (hz h)]
      _ = (z g)⁻¹ * ((z h)⁻¹ * s g) * s h := by group
      _ = (z g)⁻¹ * s g * ((z h)⁻¹ * s h) := by rw [← hi]; group
  · change π ((z g)⁻¹ * s g) = ρ g
    rw [map_mul, map_inv, MonoidHom.mem_ker.mp (hz g), inv_one, one_mul, hs]

/-- **The form a search uses.** A projective representation that does not lift is not self-dual,
hence is of complex type. -/
theorem not_selfDual_of_no_lift (π : G →* Q) (hπ : Function.Surjective π)
    (hc : π.ker ≤ Subgroup.center G) (h3 : ∀ z ∈ π.ker, z ^ 3 = 1)
    (φ : G →* G) (φ' : Q →* Q) (hφ : ∀ x, π (φ x) = φ' (π x))
    (hinv : ∀ z ∈ π.ker, φ z = z⁻¹) (ρ : Γ →* Q) (hρ : ¬ ∃ r : Γ →* G, π.comp r = ρ) :
    ¬ ∃ a : Q, ∀ g, φ' (ρ g) = a * ρ g * a⁻¹ :=
  fun h => hρ (exists_lift_of_selfDual π hπ hc h3 φ φ' hφ hinv ρ h)

end QOU.Eightfold
