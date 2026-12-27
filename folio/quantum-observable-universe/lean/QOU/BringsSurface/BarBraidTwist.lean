import HeckeTemperleyLieb.HeckeCarrierInstancesAndFormalDischarge

/-!
# The bar involution and the braid action commute only up to the mirror twist

On `H_n(K, q)` let the generator `σ_i` act by left multiplication, and let `bar` be the
semilinear ring map with `q ↦ q⁻¹` and `σ_i ↦ σ_i⁻¹`. Then `bar (σ_i x) = σ_i⁻¹ (bar x)`.
So the two actions commute exactly when `q = q⁻¹`.
-/

namespace QOU.BringsSurface.BarBraidTwist

open QOU.SchurWeyl HeckeTemperleyLieb.HeckeCarrierInstancesAndFormalDischarge

variable {K : Type*} [CommRing K] {q qi : K}

/-- The scalar `1` is not killed by a nonzero scalar: the character `σ_i ↦ q` detects it. -/
theorem smul_one_eq_zero {n : ℕ} {a : K}
    (h : a • (1 : Hecke K q qi n) = 0) : a = 0 := by
  have hquad : ∀ _ : Fin n, q * q = (q - qi) • q + (q * qi) • (1 : K) := fun _ => by
    simp only [smul_eq_mul]; ring
  let χ : Hecke K q qi n →ₐ[K] K :=
    Hecke.lift K q qi n (fun _ => q) hquad (fun _ _ => rfl) (fun _ _ _ => rfl)
  have := congrArg χ h
  simpa using this

/-- **The twisted rule.** `bar (σ_i x) = σ_i⁻¹ (bar x)`. -/
theorem bar_sigma_mul (hqi : q * qi = 1) (τ : K →+* K) (hq : τ q = qi) (hqi' : τ qi = q)
    (n : ℕ) (i : Fin n) (x : Hecke K q qi n) :
    heckeBarRingHom hqi τ hq hqi' n (Hecke.σ K q qi n i * x)
      = Hecke.σInv K q qi n i * heckeBarRingHom hqi τ hq hqi' n x := by
  rw [map_mul, hecke_bar_ring_hom_sigma]

/-- **Commutation fails.** The bar involution commutes with the action of one generator `σ_i`
if and only if `q = q⁻¹`. -/
theorem bar_commutes_iff (hqi : q * qi = 1) (τ : K →+* K) (hq : τ q = qi) (hqi' : τ qi = q)
    (n : ℕ) (i : Fin n) :
    (∀ x, heckeBarRingHom hqi τ hq hqi' n (Hecke.σ K q qi n i * x)
        = Hecke.σ K q qi n i * heckeBarRingHom hqi τ hq hqi' n x) ↔ q = qi := by
  have e : Hecke.σInv K q qi n i = Hecke.σ K q qi n i - (q - qi) • 1 := rfl
  constructor
  · intro h
    have h1 := h 1
    rw [bar_sigma_mul, map_one, mul_one, mul_one, e, sub_eq_self] at h1
    exact sub_eq_zero.1 (smul_one_eq_zero h1)
  · intro h x
    rw [bar_sigma_mul, e, sub_eq_zero.2 h, zero_smul, sub_zero]

end QOU.BringsSurface.BarBraidTwist
