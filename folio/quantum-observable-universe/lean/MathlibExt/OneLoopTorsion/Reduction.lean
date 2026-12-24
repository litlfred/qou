import MathlibExt.OneLoopTorsion.Pivot
import MathlibExt.OneLoopTorsion.LogDeriv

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
unit `x⁻¹` (`det_eq_mul_det_elim`) gives `x⁻¹` times the map with coefficients
`∂_j log G_i - ∂_x log G_i · x · ∂_j g · g⁻¹`. Differentiating `σ g · σ x = 1` gives
`∂'_j (σ x) = - σ x · σ (∂_j g) · σ g⁻¹`, so by the chain rule these coefficients map to
`∂'_j log σ G_i`.
-/

set_option autoImplicit false

namespace OneLoopTorsion

open LinearMap

variable {m k A B : Type*} [Fintype m] [CommRing k] [CommRing A] [CommRing B]
  [Algebra k A] [Algebra k B]

/-- Determinants commute with a change of ring: if `σ` carries the coefficients of `f` to those
of `f'`, it carries `det f` to `det f'`. -/
lemma map_det_eq_of_single [DecidableEq m] (σ : A →+* B) (f : (m → A) →ₗ[A] m → A)
    (f' : (m → B) →ₗ[B] m → B)
    (h : ∀ i j, σ (f (Pi.single j 1) i) = f' (Pi.single j 1) i) :
    σ (LinearMap.det f) = LinearMap.det f' := by
  rw [← det_toMatrix' f, ← det_toMatrix' f', RingHom.map_det]
  congr 1
  ext i j
  rw [toMatrix'_eq_single, ← h, ← toMatrix'_eq_single]
  rfl

/-- The logarithmic Jacobian of the equations `G_i` (for `i : m`) and one more equation `y`, in
the variables `j : m` and one more variable, whose derivation is `dx`. -/
def logJacLast (d : m → Derivation k A A) (dx : Derivation k A A) (G : m → Aˣ) (y : Aˣ) :
    ((m → A) × A) →ₗ[A] (m → A) × A :=
  ((logJac d G).coprod (toSpanSingleton A (m → A) fun i => logD dx (G i))).prod
    ((∑ j, logD (d j) y • proj j).coprod (logD dx y • LinearMap.id))

/-- **Garoufalidis–Yoon, Lemma 4.6 (ring form).** Let `x, g` be units of `A`, with
`∂_j x = 0` for the old variables `j : m`, `∂_x x = 1` and `∂_x g = 0`. Let `σ : A →+* B`
send `g x` to `1`, with derivations `∂'_j` of `B` obeying the chain rule. Then the image
under `σ` of the logarithmic Jacobian determinant of `(G, g x)` is `σ x⁻¹` times the
logarithmic Jacobian determinant of `σ G`. -/
theorem map_det_logJacLast [DecidableEq m] (d : m → Derivation k A A) (dx : Derivation k A A)
    (d' : m → Derivation k B B) (σ : A →+* B) (G : m → Aˣ) (x g : Aˣ)
    (hx : ∀ j, d j x = 0) (hxx : dx x = 1) (hg : dx g = 0) (hσ : σ (g * x : A) = 1)
    (hchain : ∀ a j, d' j (σ a) = σ (d j a) + σ (dx a) * d' j (σ x)) :
    σ (LinearMap.det (logJacLast d dx G (g * x))) =
      σ ↑x⁻¹ * LinearMap.det (logJac d' fun i => Units.map σ.toMonoidHom (G i)) := by
  have hu : logD dx (g * x) = ↑x⁻¹ := by
    rw [logD_mul, logD, logD, hg, hxx, zero_mul, zero_add, one_mul]
  have hlast : ∀ j, logD (d j) (g * x) = d j g * ↑g⁻¹ := fun j => by
    rw [logD_mul, logD, logD, hx, zero_mul, add_zero]
  rw [det_eq_mul_det_elim (logJacLast d dx G (g * x)) (LinearEquiv.smulOfUnit x⁻¹) fun w => by
    simp [logJacLast, hu, LinearEquiv.smulOfUnit, Units.smul_def], map_mul]
  congr 1
  · rw [det_ring]; simp [LinearEquiv.smulOfUnit, Units.smul_def]
  refine map_det_eq_of_single σ _ _ fun i j => ?_
  have h1 : σ (g : A) * σ (x : A) = 1 := by rw [← map_mul]; exact hσ
  -- `σ g · σ x = 1`, so `σ g⁻¹ = σ x`.
  have hσg : σ (↑g⁻¹ : A) = σ (x : A) := by
    calc σ (↑g⁻¹ : A) = σ (↑g⁻¹ : A) * (σ (g : A) * σ (x : A)) := by rw [h1, mul_one]
      _ = σ (↑g⁻¹ * (g : A)) * σ (x : A) := by rw [map_mul σ ↑g⁻¹]; ring
      _ = σ (x : A) := by rw [Units.inv_mul, map_one, one_mul]
  -- Differentiating `σ g · σ x = 1` gives `∂'_j σ x`.
  have hdx : d' j (σ x) = -(σ (x : A) * σ (x : A) * σ (d j (g : A))) := by
    have h2 := hchain (g : A) j
    rw [hg, map_zero, zero_mul, add_zero] at h2
    have h3 := congrArg (d' j) h1
    rw [Derivation.leibniz, Derivation.map_one_eq_zero, smul_eq_mul, smul_eq_mul, h2] at h3
    linear_combination σ (x : A) * h3 - d' j (σ x) * h1
  have hentry : elim (logJacLast d dx G (g * x)) (LinearEquiv.smulOfUnit x⁻¹) (Pi.single j 1) i =
      logD (d j) (G i) - x * (d j g * ↑g⁻¹) * logD dx (G i) := by
    simp [elim, logJacLast, logJac_single, hlast, LinearEquiv.smulOfUnit, Units.smul_def,
      Pi.single_apply]
  rw [hentry, logJac_single, logD]
  change _ = d' j (σ (G i)) * σ ↑(G i)⁻¹
  rw [hchain, hdx, logD, map_sub, map_mul, map_mul, map_mul, map_mul, map_mul, hσg]
  ring

end OneLoopTorsion
