import HeckeTemperleyLieb.CableBraidBlocks

/-!
# Intertwiners of braid group representations, up to a scalar per crossing

* `twist_intertwine`: if `U` satisfies `U (s θ(σ_j)) = θ'(σ_j) U` for every generator, then
  `U (s^{e(β)} θ(β)) = θ'(β) U` for every braid `β`, with `e(β)` the exponent sum.
* `exponentSum_blockCrossing`: the crossing of two blocks of `k+1` strands has `(k+1)²` crossings.

Any commutative ring of scalars and any algebra.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.CableBraid

open QOU.MathlibExt.Braid

section Twist

variable {n : ℕ} {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A]

/-- The representation `β ↦ s^{e(β)} θ(β)`. -/
def twist (s : Kˣ) (θ : BraidGroup n →* Aˣ) : BraidGroup n →* Aˣ where
  toFun β := Units.map (algebraMap K A : K →* A) (s ^ (Multiplicative.toAdd (exponentSum n β))) * θ β
  map_one' := by simp
  map_mul' β γ := by
    have hc : ∀ (u : Kˣ) (v : Aˣ), Units.map (algebraMap K A : K →* A) u * v =
        v * Units.map (algebraMap K A : K →* A) u := fun u v =>
      Units.ext (Algebra.commutes (u : K) (v : A))
    rw [map_mul (exponentSum n), map_mul θ, toAdd_mul, zpow_add, map_mul, mul_assoc, ← mul_assoc _ (θ β),
      hc _ (θ β)]
    simp only [mul_assoc]

theorem twist_val (s : Kˣ) (θ : BraidGroup n →* Aˣ) (β : BraidGroup n) :
    (twist s θ β : A) = ((s ^ (Multiplicative.toAdd (exponentSum n β)) : Kˣ) : K) • (θ β : A) := by
  rw [Algebra.smul_def]; rfl

/-- **An intertwiner of the generators intertwines every braid.** -/
theorem twist_intertwine {θ θ' : BraidGroup n →* Aˣ} (s : Kˣ) (U : Aˣ)
    (h : ∀ j, (U : A) * ((s : K) • (θ (σ j) : A)) = (θ' (σ j) : A) * U) (β : BraidGroup n) :
    (U : A) * (((s ^ (Multiplicative.toAdd (exponentSum n β)) : Kˣ) : K) • (θ β : A)) =
      (θ' β : A) * U := by
  have e : (MulAut.conj U).toMonoidHom.comp (twist s θ) = θ' := by
    refine PresentedGroup.ext fun j => Units.ext ?_
    show (U : A) * (twist s θ (σ j) : A) * ((U⁻¹ : Aˣ) : A) = (θ' (σ j) : A)
    rw [twist_val, exponentSum_σ, toAdd_ofAdd, zpow_one, h, mul_assoc, Units.mul_inv, mul_one]
  rw [← twist_val, ← e]
  show _ = (U : A) * (twist s θ β : A) * ((U⁻¹ : Aˣ) : A) * U
  rw [mul_assoc _ _ (U : A), Units.inv_mul, mul_one]

end Twist

variable {L m k : ℕ}

theorem exponentSum_gen {i : ℕ} (h : i < L) :
    exponentSum L (gen L i) = Multiplicative.ofAdd 1 := by
  rw [gen, dif_pos h, exponentSum_σ]

theorem exponentSum_cableH (s : ℕ) : ∀ m, s + m < L →
    exponentSum L (cableH L s m) = Multiplicative.ofAdd ((m : ℤ) + 1)
  | 0, h => by rw [cableH, exponentSum_gen (show s < L by omega)]; simp
  | m + 1, h => by
    rw [cableH, map_mul, exponentSum_gen (by omega), exponentSum_cableH s m (by omega), ← ofAdd_add]
    congr 1; push_cast; ring

theorem exponentSum_cableC (s m : ℕ) : ∀ n, s + n + m < L →
    exponentSum L (cableC L s n m) = Multiplicative.ofAdd (((n : ℤ) + 1) * (m + 1))
  | 0, h => by rw [cableC, exponentSum_cableH s m (by omega)]; simp
  | n + 1, h => by
    rw [cableC, map_mul, exponentSum_cableC s m n (by omega), exponentSum_cableH _ m (by omega),
      ← ofAdd_add]
    congr 1; push_cast; ring

/-- Two blocks of `k+1` strands cross in `(k+1)²` crossings. -/
theorem exponentSum_blockCrossing (j : Fin m) :
    exponentSum (len m k) (blockCrossing k j) = Multiplicative.ofAdd (((k + 1) ^ 2 : ℕ) : ℤ) := by
  rw [blockCrossing, exponentSum_cableC _ _ _ (blockCrossing_lt j)]
  congr 1; push_cast; ring

end QOU.HeckeTemperleyLieb.CableBraid
