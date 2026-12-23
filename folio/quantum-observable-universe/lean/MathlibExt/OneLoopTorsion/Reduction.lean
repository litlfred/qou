import MathlibExt.OneLoopTorsion.Pivot
import Mathlib.RingTheory.Derivation.Basic

/-!
# Removing one variable from a logarithmic Jacobian (Garoufalidis–Yoon, Lemma 4.6)

Garoufalidis–Yoon (arXiv 2411.03801, Lemma 4.6) remove a shape parameter `x` from the gluing
equations when one equation reads `g · x = 1` with `g` free of `x`: the Jacobian determinant of
the logarithms of the equations is `1/x` times the Jacobian determinant of the logarithms of the
equations after `x` is replaced by `1/g`.

This file proves the statement with no analysis. The logarithmic derivative `∂_j log G` is
`∂_j G · G⁻¹`, so only the equations `G_i` enter, as units of a commutative ring `A`. The partial
derivatives are derivations `∂_j` of `A` over a base ring `k`, with `∂_j x = 0` for the old
variables and `∂_x x = 1`. The substitution `x ↦ 1/g` is any ring map `σ : A →+* B` with
`σ (g x) = 1`, and the derivations `∂'_j` of `B` obey the chain rule
`∂'_j (σ a) = σ (∂_j a) + σ (∂_x a) · ∂'_j (σ x)`.

The proof: the last row of the logarithmic Jacobian is `(∂_j g · g⁻¹, x⁻¹)`, so a pivot on the
unit `x⁻¹` (`det_eq_mul_det_elim`) gives `x⁻¹` times the matrix with entries
`∂_j log G_i - ∂_x log G_i · x · ∂_j g · g⁻¹`. Differentiating `σ g · σ x = 1` gives
`∂'_j (σ x) = - σ x · σ (∂_j g) · σ g⁻¹`, so by the chain rule these entries map to
`∂'_j log σ G_i`.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open Matrix

variable {m k A B : Type*} [Fintype m] [DecidableEq m] [CommRing k] [CommRing A] [CommRing B]
  [Algebra k A] [Algebra k B]

/-- The logarithmic Jacobian `(∂_j G_i · G_i⁻¹)_{i,j}` of a family of units. -/
def logJac {n p R : Type*} [CommRing R] [Algebra k R] (d : p → Derivation k R R) (G : n → Rˣ) :
    Matrix n p R :=
  fun i j => d j (G i) * ↑(G i)⁻¹

/-- The family of equations `G_i` (for `i : m`) together with the last one, `g · x`. -/
def withLast (G : m → Aˣ) (gx : Aˣ) : m ⊕ Unit → Aˣ := Sum.elim G fun _ => gx

/-- **Garoufalidis–Yoon, Lemma 4.6 (ring form).** Let `x, g` be units of `A`, with
`∂_j x = 0` for the old variables `j : m`, `∂_x x = 1` and `∂_x g = 0`. Let `σ : A →+* B`
send `g x` to `1`, with derivations `∂'_j` of `B` obeying the chain rule. Then the image
under `σ` of the logarithmic Jacobian determinant of `(G, g x)` is `σ x⁻¹` times the
logarithmic Jacobian determinant of `σ G`. -/
theorem map_det_logJac_withLast (d : m ⊕ Unit → Derivation k A A) (d' : m → Derivation k B B)
    (σ : A →+* B) (G : m → Aˣ) (x g : Aˣ)
    (hx : ∀ j, d (Sum.inl j) x = 0) (hxx : d (Sum.inr ()) x = 1)
    (hg : d (Sum.inr ()) g = 0) (hσ : σ (g * x : A) = 1)
    (hchain : ∀ a j, d' j (σ a) = σ (d (Sum.inl j) a) + σ (d (Sum.inr ()) a) * d' j (σ x)) :
    σ (logJac d (withLast G (g * x))).det =
      σ ↑x⁻¹ * (logJac d' fun i => Units.map σ.toMonoidHom (G i)).det := by
  set L := logJac d (withLast G (g * x))
  have hu : L (Sum.inr ()) (Sum.inr ()) = ↑x⁻¹ := by
    simp only [L, logJac, withLast, Sum.elim_inr, Units.val_mul, Derivation.leibniz, hg, hxx,
      smul_eq_mul, mul_one]
    rw [mul_zero, add_zero, _root_.mul_inv_rev, Units.val_mul, mul_left_comm, Units.mul_inv,
      mul_one]
  rw [det_eq_mul_det_elim L x⁻¹ hu, map_mul, RingHom.map_det]
  congr 1
  -- `σ g · σ x = 1`, so `σ x⁻¹ = σ g` and `σ g⁻¹ = σ x`.
  have hσx : σ (↑x⁻¹ : A) = σ (g : A) := by
    have h1 : σ (g : A) * σ (x : A) = 1 := by rw [← map_mul]; exact hσ
    calc σ (↑x⁻¹ : A) = σ (↑x⁻¹ : A) * (σ (g : A) * σ (x : A)) := by rw [h1, mul_one]
      _ = σ (g : A) * σ ((x : A) * ↑x⁻¹) := by rw [map_mul σ (x : A)]; ring
      _ = σ (g : A) := by rw [Units.mul_inv, map_one, mul_one]
  have hσg : σ (↑g⁻¹ : A) = σ (x : A) := by
    have h1 : σ (g : A) * σ (x : A) = 1 := by rw [← map_mul]; exact hσ
    calc σ (↑g⁻¹ : A) = σ (↑g⁻¹ : A) * (σ (g : A) * σ (x : A)) := by rw [h1, mul_one]
      _ = σ ((g : A) * ↑g⁻¹) * σ (x : A) := by rw [map_mul σ (g : A)]; ring
      _ = σ (x : A) := by rw [Units.mul_inv, map_one, one_mul]
  -- Differentiating `σ g · σ x = 1`.
  have hdx : ∀ j, d' j (σ (x : A)) = -(σ (x : A) * σ (d (Sum.inl j) (g : A)) * σ (x : A)) := by
    intro j
    have h0 : d' j (σ (g : A) * σ (x : A)) = 0 := by
      rw [← map_mul, hσ]; exact (d' j).map_one_eq_zero
    rw [Derivation.leibniz, smul_eq_mul, smul_eq_mul, hchain (g : A) j, hg, map_zero,
      zero_mul, add_zero] at h0
    have h1 : σ (g : A) * σ (x : A) = 1 := by rw [← map_mul]; exact hσ
    have h2 : σ (x : A) * σ (g : A) = 1 := by rw [mul_comm]; exact h1
    calc d' j (σ (x : A)) = σ (x : A) * σ (g : A) * d' j (σ (x : A)) := by rw [h2, one_mul]
      _ = σ (x : A) * (σ (g : A) * d' j (σ (x : A)) + σ (x : A) * σ (d (Sum.inl j) (g : A)))
            - σ (x : A) * σ (d (Sum.inl j) (g : A)) * σ (x : A) := by ring
      _ = _ := by rw [h0, mul_zero, zero_sub]
  congr 1
  ext i j
  show σ (elim L x⁻¹ i j) = d' j (σ (G i : A)) * σ (↑(G i)⁻¹ : A)
  simp only [L, elim, logJac, withLast, Sum.elim_inl, Sum.elim_inr, map_sub, map_mul]
  rw [hchain, hdx j]
  have hlast : d (Sum.inl j) ((g : A) * x) = x * d (Sum.inl j) g := by
    rw [Derivation.leibniz, hx j, smul_zero, zero_add, smul_eq_mul]
  have h1 : σ (g : A) * σ (x : A) = 1 := by rw [← map_mul]; exact hσ
  rw [Units.val_mul, hlast, _root_.mul_inv_rev, Units.val_mul, inv_inv, map_mul, map_mul, hσx,
    hσg]
  linear_combination (-(σ (d (Sum.inr ()) (G i : A))) * σ (↑(G i)⁻¹ : A) * σ (x : A) *
    σ (x : A) * σ (d (Sum.inl j) (g : A))) * h1

end OneLoopTorsion
