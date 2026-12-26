import QOU.Core.HyperbolicVolume.TruncatedRel
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn

/-!
# Schläfli's formula for the boundary sum

The points `z (i, j)` are the ideal points of the edge lines of a moving truncated tetrahedron with
the face planes `P l`. The derivative of the sum over the boundary triangles is
`κ ∑ₑ (g i j + g j i) αₑ'`, where `α` are the dihedral angles, the numbers `g` compare the nearer
with the farther triangles, and `κ = ±1` is the orientation.

Archimedean step: T3 hasDerivAt_surface

-- Ref: [milnor1994] J. Milnor, The Schläfli differential equality.
-/

set_option autoImplicit false

open QOU.FluidDynamics Filter Topology ComplexConjugate QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume.IdealSchlafli

open TruncatedChain

theorem hasDerivAt_surface {z : Fin 4 × Fin 4 → ℝ → ℂ} {z' : Fin 4 × Fin 4 → ℂ}
    {P : Fin 4 → ℝ → ℝ × ℂ × ℝ} {n : Fin 4 → Fin 4 × Fin 4 → ℂ} {α : Fin 4 → Fin 4 → ℝ → ℝ}
    {α' g : Fin 4 → Fin 4 → ℝ} {κ t : ℝ} (hκ : κ ^ 2 = 1)
    (hz : ∀ a, a.1 ≠ a.2 → HasDerivAt (z a) (z' a) t)
    (hn : ∀ l a, a.1 ≠ a.2 → l ≠ a.1 → l ≠ a.2 →
      HasDerivAt (fun s => nu (P l s) (z a s)) (n l a) t)
    (hα : ∀ i j, i ≠ j → HasDerivAt (α i j) (α' i j) t) (hα' : ∀ i j, α' i j = α' j i)
    (h1 : ∀ l, ∀ᶠ s in 𝓝 t, Bf (P l s) (P l s) = -1)
    (hP : ∀ l a, a.1 ≠ a.2 → l ≠ a.1 → l ≠ a.2 →
      ∀ᶠ s in 𝓝 t, Bf (P l s) (liftB (some (z a s))) = 0)
    (hang : ∀ i j, i ≠ j → ∀ᶠ s in 𝓝 t, nu (P (oth i j).1 s) (z (i, j) s) *
      conj (nu (P (oth i j).2 s) (z (i, j) s)) = -(Real.cos (α i j s) : ℂ) +
        Complex.I * ((κ * par i j) * Real.sin (α i j s) : ℝ))
    (hd : ∀ a b, a.1 ≠ a.2 → b.1 ≠ b.2 → a ≠ b → z a t ≠ z b t)
    (hg : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → logDist (z (i, j) t) (z (i, k) t) =
      logDist (z (j, i) t) (z (k, i) t) + g i j + g i k) :
    HasDerivAt (fun s => surface fun a b c => blochD ((z c s - z a s) / (z b s - z a s)))
      (κ * (α' 0 1 * (g 0 1 + g 1 0) + α' 0 2 * (g 0 2 + g 2 0) + α' 0 3 * (g 0 3 + g 3 0) +
        α' 1 2 * (g 1 2 + g 2 1) + α' 1 3 * (g 1 3 + g 3 1) + α' 2 3 * (g 2 3 + g 3 2))) t := by
  have hoth : ∀ i j : Fin 4, i ≠ j → (oth i j).1 ≠ i ∧ (oth i j).1 ≠ j ∧ (oth i j).2 ≠ i ∧
      (oth i j).2 ≠ j := by decide
  have hpar : ∀ i j : Fin 4, i ≠ j → (par i j : ℝ) = 1 ∨ (par i j : ℝ) = -1 := by
    intro i j h
    fin_cases i <;> fin_cases j <;> first | exact absurd rfl h | exact Or.inl rfl | exact Or.inr rfl
  have key := surface_faceTerm (L := fun a b => logDist (z a t) (z b t))
    (Θ := fun a b => turn (z a t) (z b t) (z' a) (z' b))
    (φ := fun l a => (n l a / nu (P l t) (z a t)).im / 2) (e := fun i j => κ * α' i j / 2) (g := g)
    (fun a b => by simp only [logDist, norm_sub_rev])
    (fun l a b hab ⟨h2, h3, h4, h5, h6, h7⟩ => turn_eq_of_plane (hz a h2) (hz b h3)
      (hn l a h2 h4 h5) (hn l b h3 h6 h7) (h1 l) (hP l a h2 h4 h5) (hP l b h3 h6 h7)
      (hd a b h2 h3 hab))
    (fun i j hij => by
      obtain ⟨o1, o2, o3, o4⟩ := hoth i j hij
      have hsq : (κ * par i j) ^ 2 = 1 := by
        rcases hpar i j hij with h | h <;> rw [h] <;> linarith
      have := im_div_sub_im_div (hn _ (i, j) hij o1 o2) (hn _ (i, j) hij o3 o4) (hα i j hij) hsq
        (nu_mul_conj_self (h1 _).self_of_nhds (hP _ (i, j) hij o3 o4).self_of_nhds) (hang i j hij)
      linarith)
    (fun i j => by simp only [hα' i j]) hg
  have hR := surface_rel (R := fun (f : ℝ → ℝ) (d : ℝ) => HasDerivAt f (-d) t)
    (fun h h' => (HasDerivAt.add h h').congr_deriv (neg_add _ _).symm) (fun h => HasDerivAt.neg h)
    (T := fun a b c s => blochD ((z c s - z a s) / (z b s - z a s)))
    (t := fun a b c => faceTerm (logDist (z a t) (z b t)) (logDist (z b t) (z c t)) (logDist (z c t) (z a t))
      (turn (z a t) (z b t) (z' a) (z' b)) (turn (z b t) (z c t) (z' b) (z' c))
      (turn (z c t) (z a t) (z' c) (z' a)))
    (fun a b c ⟨ha, hb, hc, h1, h2, h3⟩ => hasDerivAt_blochD_triangle (hz a ha) (hz b hb) (hz c hc)
      (hd a b ha hb h1) (hd b c hb hc h2) (hd c a hc ha h3))
  beta_reduce at hR key
  rw [key] at hR
  exact hR.congr_deriv (by ring)

end QOU.HyperbolicVolume.IdealSchlafli
