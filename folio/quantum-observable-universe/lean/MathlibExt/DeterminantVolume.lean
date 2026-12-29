import Mathlib.LinearAlgebra.ExteriorPower.Basic
import Mathlib.LinearAlgebra.Determinant

/-!
# The determinant as a volume form

`M` is a module over a commutative ring `R` with a basis of `n` elements.

* `volume_every_item`: the determinant of `n` vectors is alternating, so it factors through the `n`-th exterior power. The induced map
  `ε : Λⁿ M → R` is an isomorphism, a linear map `g` of `M` acts on it by `ε ∘ Λⁿ g = det(g) ε`, and `g` preserves `ε` exactly when
  `det(g) = 1`.
* `plane_every_item`: for `M = R²` the form is `B(v, w) = v₀ w₁ - v₁ w₀`. It is perfect, and the transpose of the map
  `φ : v ↦ B(v, ·)` is `-φ`.

*Proof.* An alternating map of `n` vectors is fixed by its value on the basis. So `v ↦ v₁ ∧ … ∧ vₙ` is `det(v)` times the product of the
basis, and `r ↦ r e₁ ∧ … ∧ eₙ` is the inverse of `ε`. ∎
-/

set_option autoImplicit false

namespace MathlibExt.DeterminantVolume

open Module exteriorPower

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] {n : ℕ}

/-- **The volume form of a basis.** -/
noncomputable def vol (b : Basis (Fin n) R M) : ⋀[R]^n M ≃ₗ[R] R :=
  LinearEquiv.ofLinear (alternatingMapLinearEquiv b.det) (LinearMap.toSpanSingleton R _ (ιMulti R n b))
    (LinearMap.ext_ring (by
      rw [LinearMap.comp_apply, LinearMap.toSpanSingleton_apply, one_smul, alternatingMapLinearEquiv_apply_ιMulti, b.det_self]; rfl))
    (linearMap_ext (b.ext_alternating fun v hv => by
      obtain ⟨σ, rfl⟩ : ∃ σ : Equiv.Perm (Fin n), v = σ := ⟨Equiv.ofBijective v (Finite.injective_iff_bijective.1 hv), rfl⟩
      change LinearMap.toSpanSingleton R _ (ιMulti R n b) (alternatingMapLinearEquiv b.det (ιMulti R n (b ∘ σ))) = ιMulti R n (b ∘ σ)
      rw [alternatingMapLinearEquiv_apply_ιMulti, AlternatingMap.map_perm, AlternatingMap.map_perm, b.det_self,
        LinearMap.toSpanSingleton_apply, smul_assoc, one_smul]))

theorem vol_ιMulti (b : Basis (Fin n) R M) (v : Fin n → M) : vol b (ιMulti R n v) = b.det v := alternatingMapLinearEquiv_apply_ιMulti ..

theorem vol_map (b : Basis (Fin n) R M) (g : M →ₗ[R] M) (y : ⋀[R]^n M) : vol b (exteriorPower.map n g y) = LinearMap.det g * vol b y := by
  have h : (vol b).toLinearMap ∘ₗ exteriorPower.map n g = LinearMap.det g • (vol b).toLinearMap := linearMap_ext (by
    ext v
    change vol b (exteriorPower.map n g (ιMulti R n v)) = LinearMap.det g * vol b (ιMulti R n v)
    rw [map_apply_ιMulti, vol_ιMulti, vol_ιMulti, b.det_comp])
  exact LinearMap.congr_fun h y

/-- **The determinant as a volume form, every item, over every commutative ring and in every rank.** -/
theorem volume_every_item (b : Basis (Fin n) R M) :
    ∃ ε : ⋀[R]^n M ≃ₗ[R] R, (∀ v, ε (ιMulti R n v) = b.det v) ∧
      (∀ ε' : ⋀[R]^n M →ₗ[R] R, (∀ v, ε' (ιMulti R n v) = b.det v) → ε' = ε) ∧
      (∀ (g : M →ₗ[R] M) (y : ⋀[R]^n M), ε (exteriorPower.map n g y) = LinearMap.det g * ε y) ∧
      ∀ g : M →ₗ[R] M, (∀ y, ε (exteriorPower.map n g y) = ε y) ↔ LinearMap.det g = 1 := by
  refine ⟨vol b, vol_ιMulti b, fun ε h => linearMap_ext (by ext v; exact (h v).trans (vol_ιMulti b v).symm), vol_map b,
    fun g => ⟨fun h => ?_, fun h y => ?_⟩⟩
  · have := h ((vol b).symm 1)
    rwa [vol_map, LinearEquiv.apply_symm_apply, mul_one] at this
  · rw [vol_map, h, one_mul]

/-- `v₀ w₁ - v₁ w₀`, as an alternating map. -/
def alt2 (R : Type*) [CommRing R] : (Fin 2 → R) [⋀^Fin 2]→ₗ[R] R where
  toFun v := v 0 0 * v 1 1 - v 0 1 * v 1 0
  map_update_add' {i} v a x y := by
    rw [Subsingleton.elim i (instDecidableEqFin 2)]
    fin_cases a <;> simp <;> ring
  map_update_smul' {i} v a c x := by
    rw [Subsingleton.elim i (instDecidableEqFin 2)]
    fin_cases a <;> simp <;> ring
  map_eq_zero_of_eq' v i j h hij := by
    have : v 0 = v 1 := by fin_cases i <;> fin_cases j <;> simp_all
    rw [this]; ring

theorem det_plane (v : Fin 2 → Fin 2 → R) : (Pi.basisFun R (Fin 2)).det v = v 0 0 * v 1 1 - v 0 1 * v 1 0 := by
  have h := AlternatingMap.congr_fun ((alt2 R).eq_smul_basis_det (Pi.basisFun R (Fin 2))) v
  have h1 : alt2 R (Pi.basisFun R (Fin 2)) = 1 := by change _ * _ - _ * _ = (1 : R); simp
  rw [h1, one_smul] at h
  exact h.symm

universe u

/-- **The volume form of the plane, every item, over every commutative ring.** -/
theorem plane_every_item (R : Type*) [CommRing R] :
    ∃ (B : (Fin 2 → R) →ₗ[R] (Fin 2 → R) →ₗ[R] R) (ε : ⋀[R]^2 (Fin 2 → R) ≃ₗ[R] R),
      (∀ v w, B v w = v 0 * w 1 - v 1 * w 0) ∧ (∀ v, B v v = 0) ∧ (∀ v w, B v w = -B w v) ∧
      -- `φ : v ↦ B(v, ·)` is an isomorphism, with transpose `-φ`
      Function.Bijective B ∧ B.flip = -B ∧
      -- the factorisation, and the maps that preserve it
      (∀ v, ε (ιMulti R 2 v) = B (v 0) (v 1)) ∧
      (∀ (g : (Fin 2 → R) →ₗ[R] (Fin 2 → R)) (y : ⋀[R]^2 (Fin 2 → R)), ε (exteriorPower.map 2 g y) = LinearMap.det g * ε y) ∧
      (∀ g : (Fin 2 → R) →ₗ[R] (Fin 2 → R),
        ((∀ v w, B (g v) (g w) = B v w) ↔ LinearMap.det g = 1) ∧ ((∀ y, ε (exteriorPower.map 2 g y) = ε y) ↔ LinearMap.det g = 1)) ∧
      -- a free module of any rank
      ∀ (M : Type u) [AddCommGroup M] [Module R M] (n : ℕ) (b : Basis (Fin n) R M),
        ∃ ε : ⋀[R]^n M ≃ₗ[R] R, (∀ v, ε (ιMulti R n v) = b.det v) ∧
          ∀ (g : M →ₗ[R] M) (y : ⋀[R]^n M), ε (exteriorPower.map n g y) = LinearMap.det g * ε y := by
  let B : (Fin 2 → R) →ₗ[R] (Fin 2 → R) →ₗ[R] R := LinearMap.mk₂ R (fun v w => v 0 * w 1 - v 1 * w 0)
    (fun u v w => by simp only [Pi.add_apply]; ring) (fun c v w => by simp only [Pi.smul_apply, smul_eq_mul]; ring)
    (fun u v w => by simp only [Pi.add_apply]; ring) (fun c v w => by simp only [Pi.smul_apply, smul_eq_mul]; ring)
  have hB : ∀ v w, B v w = v 0 * w 1 - v 1 * w 0 := fun _ _ => rfl
  obtain ⟨ε, h1, -, h3, h4⟩ := volume_every_item (Pi.basisFun R (Fin 2))
  have h1' : ∀ v, ε (ιMulti R 2 v) = B (v 0) (v 1) := fun v => by
    rw [h1, hB, det_plane]
  refine ⟨B, ε, hB, fun v => by rw [hB]; ring, fun v w => by rw [hB, hB]; ring, ⟨fun v w h => ?_, fun f => ?_⟩, ?_,
    h1', h3, fun g => ⟨?_, h4 g⟩, fun M _ _ n b => ⟨vol b, vol_ιMulti b, vol_map b⟩⟩
  · have k0 := LinearMap.congr_fun h (Pi.single 0 1)
    have k1 := LinearMap.congr_fun h (Pi.single 1 1)
    simp only [hB, Pi.single_eq_same, Pi.single_apply, one_ne_zero, zero_ne_one, if_false, mul_one, mul_zero, sub_zero, zero_sub] at k0 k1
    funext i; fin_cases i
    · exact k1
    · exact neg_injective k0
  · refine ⟨![f (Pi.single 1 1), -f (Pi.single 0 1)], LinearMap.pi_ext' fun i => LinearMap.ext_ring ?_⟩
    fin_cases i <;> simp [hB]
  · ext v w; simp [hB]; ring
  · constructor
    · intro h
      refine (h4 g).1 fun y => ?_
      have : ε.toLinearMap ∘ₗ exteriorPower.map 2 g = ε.toLinearMap := linearMap_ext (by
        ext v
        change ε (exteriorPower.map 2 g (ιMulti R 2 v)) = ε (ιMulti R 2 v)
        rw [map_apply_ιMulti, h1', h1']; exact h _ _)
      exact LinearMap.congr_fun this y
    · intro h v w
      have := h3 g (ιMulti R 2 ![v, w])
      rw [map_apply_ιMulti, h1', h1', h, one_mul] at this
      exact this

end MathlibExt.DeterminantVolume
