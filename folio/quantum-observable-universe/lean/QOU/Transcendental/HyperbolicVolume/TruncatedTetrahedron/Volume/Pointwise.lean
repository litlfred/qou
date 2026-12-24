import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Pointwise.AeBd
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Pointwise.ApexFlat
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Pointwise.ApexLine
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Pointwise.ApexSwap
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Pointwise.D4EdgePt
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Pointwise.D4NeZero
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Pointwise.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Pointwise.Det4EqZeroOfPlane

/-!
# The truncated tetrahedron as a sum of signed cones

Let `K₀, …, K₃` be a basis of `ℝ × ℂ × ℝ`, the vertices of a tetrahedron, and `u i j = K i + s i j • K j`
a point of the edge from `i` to `j`. Off a set of volume zero, twice the signed indicator function of
the tetrahedron without its nearer corners, minus the indicator functions of the four prisms between
the nearer and the farther corners, is a sum of signed cones with one vertex anywhere and the other
three among the `u i j`. The vertices `K i` themselves do not occur in the sum.

The other steps are in the modules of `Pointwise/`, one theorem in each.

Archimedean step: T3 ae_surface_coneSign
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {K : Fin 4 → ℝ × ℂ × ℝ} {s : Fin 4 → Fin 4 → ℝ} {q : ℝ × ℂ × ℝ} {y : Fin 4 → ℝ}

/-- **The surface sum of the signed cones.** -/
theorem ae_surface_coneSign (hK : det4 K ≠ 0) (hs : ∀ i j, 0 < s i j)
    (hy : ∀ i, 0 < lin y (K i)) (hq : 0 < lin y q) : ∀ᵐ p ∂H3.vol,
    2 * (coneSign K p -
        (coneSign ![K 0, edgePt K s (0, 1), edgePt K s (0, 2), edgePt K s (0, 3)] p +
        coneSign ![K 1, edgePt K s (1, 0), edgePt K s (1, 3), edgePt K s (1, 2)] p +
        coneSign ![K 2, edgePt K s (2, 3), edgePt K s (2, 0), edgePt K s (2, 1)] p +
        coneSign ![K 3, edgePt K s (3, 2), edgePt K s (3, 1), edgePt K s (3, 0)] p)) -
      ((coneSign ![K 0, edgePt K s (1, 0), edgePt K s (2, 0), edgePt K s (3, 0)] p -
          coneSign ![K 0, edgePt K s (0, 1), edgePt K s (0, 2), edgePt K s (0, 3)] p) +
        (coneSign ![K 1, edgePt K s (0, 1), edgePt K s (3, 1), edgePt K s (2, 1)] p -
          coneSign ![K 1, edgePt K s (1, 0), edgePt K s (1, 3), edgePt K s (1, 2)] p) +
        (coneSign ![K 2, edgePt K s (3, 2), edgePt K s (0, 2), edgePt K s (1, 2)] p -
          coneSign ![K 2, edgePt K s (2, 3), edgePt K s (2, 0), edgePt K s (2, 1)] p) +
        (coneSign ![K 3, edgePt K s (2, 3), edgePt K s (1, 3), edgePt K s (0, 3)] p -
          coneSign ![K 3, edgePt K s (3, 2), edgePt K s (3, 1), edgePt K s (3, 0)] p)) =
      surface (fun a b c => coneSign ![q, edgePt K s a, edgePt K s b, edgePt K s c] p) ∧
    coneSign K p -
        (coneSign ![K 0, edgePt K s (0, 1), edgePt K s (0, 2), edgePt K s (0, 3)] p +
        coneSign ![K 1, edgePt K s (1, 0), edgePt K s (1, 3), edgePt K s (1, 2)] p +
        coneSign ![K 2, edgePt K s (2, 3), edgePt K s (2, 0), edgePt K s (2, 1)] p +
        coneSign ![K 3, edgePt K s (3, 2), edgePt K s (3, 1), edgePt K s (3, 0)] p) =
      outer (fun a b c => coneSign ![q, edgePt K s a, edgePt K s b, edgePt K s c] p) := by
  filter_upwards [ae_bd hs hy hq] with p hp
  have hV : ∀ i j k, d4 (K i) (K j) (K k) (K i) = 0 ∧ d4 (K i) (K j) (K k) (K j) = 0 ∧
      d4 (K i) (K j) (K k) (K k) = 0 := fun i j k => by
    refine ⟨?_, ?_, ?_⟩ <;> (unfold d4; ring)
  have hE : ∀ i j k a b, d4 (K i) (K j) (K k) (K a) = 0 → d4 (K i) (K j) (K k) (K b) = 0 →
      d4 (K i) (K j) (K k) (edgePt K s (a, b)) = 0 := fun i j k a b h h' => by
    rw [d4_edgePt, h, h']; ring
  have hhex : ∀ i j k : Fin 4, i ≠ j → i ≠ k → j ≠ k → hexagon (apex K s q p) (.inr (i, j))
      (.inr (j, i)) (.inr (j, k)) (.inr (k, j)) (.inr (k, i)) (.inr (i, k)) =
        apex K s q p (.inl i) (.inl j) (.inl k) - apex K s q p (.inl i) (.inr (i, j)) (.inr (i, k)) -
          apex K s q p (.inl j) (.inr (j, k)) (.inr (j, i)) -
          apex K s q p (.inl k) (.inr (k, i)) (.inr (k, j)) := fun i j k h1 h2 h3 => by
      obtain ⟨l, h⟩ := d4_ne_zero hK h1 h2 h3
      obtain ⟨v1, v2, v3⟩ := hV i j k
      exact hexagon_eq (apex_swap p) (apex_flat hp h) v1 v2 v3 (hE _ _ _ _ _ v1 v2)
        (hE _ _ _ _ _ v2 v1) (hE _ _ _ _ _ v2 v3) (hE _ _ _ _ _ v3 v2) (hE _ _ _ _ _ v3 v1)
        (hE _ _ _ _ _ v1 v3) (apex_line p i j).1 (apex_line p i j).2 (apex_line p i k).1
        (apex_line p i k).2 (apex_line p j k).1 (apex_line p j k).2
  have key' := outer_eq hhex (apex_swap p)
  have key := surface_eq hhex (fun i j k h1 h2 h3 => by
      obtain ⟨l, h⟩ := d4_ne_zero hK h1 h2 h3
      obtain ⟨v1, v2, v3⟩ := hV i j k
      exact quad_eq (apex_swap p) (apex_flat hp h) v1 (hE _ _ _ _ _ v1 v2)
        (hE _ _ _ _ _ v2 v1) (hE _ _ _ _ _ v3 v1) (hE _ _ _ _ _ v1 v3) (apex_line p i j).1
        (apex_line p i k).1) (apex_swap p)
  simp only [← hp] at key key'
  have hK4 : coneSign K p =
      coneSign ![pts K s (.inl 0), pts K s (.inl 1), pts K s (.inl 2), pts K s (.inl 3)] p := by
    congr 1; funext i; fin_cases i <;> rfl
  rw [hK4]
  exact ⟨key, key'⟩

end QOU.HyperbolicVolume.TruncatedTetrahedron
