import HeckeTemperleyLieb.BraidHeckeFactor
import HeckeTemperleyLieb.BraidedStrandAction
import HeckeTemperleyLieb.HeckeCarrierInstancesAndFormalDischarge

/-!
# Pulling a Hecke representation back along a map to the braid group

Let `β : Π →* B_{m+1}` be a homomorphism of groups and let `f` be a representation of the
Hecke algebra `H_{m+1}(q)` on an algebra `A`. For a family of `m + 1` points that depends on a
parameter, `Π` is the fundamental group of the parameter space and `β` is the motion of the points;
a flat bundle on the parameter space is the same as a representation of `Π`.

* `toHecke` is the homomorphism `B_{m+1} → H_{m+1}(q)ˣ` with `σ_j ↦ g_j`.
* `pullback f β : Π →* Aˣ` is the representation `γ ↦ f(g_{β γ})`. By definition it factors
  through the braid group and through the Hecke algebra.
* If `β γ = b σ_j b⁻¹`, the action of `γ` is a conjugate of `f(g_j)` (`pullback_conj`), so it
  satisfies `(T - q)(T + q⁻¹) = 0` (`pullback_quad`).
* If `f(g_j) = P(s_j)` for a representation `P` of the symmetric group, as for `q = 1`, then such
  a `γ` acts as the transposition of the points that `b` carries to positions `j, j+1`
  (`pullback_transposition`), and its square is `1` (`pullback_involution`).

Everything here is algebra over a commutative ring.

-- Ref: [jones1987] Jones, Ann. of Math. 126 (1987), 335-388, section 4: the Hecke algebra as a
--      quotient of the group algebra of the braid group.
-/

namespace QOU.Mass.BraidPullback

open QOU.MathlibExt.Braid QOU.SchurWeyl QOU.HeckeTemperleyLieb.BraidedStrandAction

variable {K : Type*} [CommRing K] {q qi : K} (hqi : q * qi = 1) {m : ℕ}

/-- The map `B_{m+1} → H_{m+1}(q)ˣ` with `σ_j ↦ g_j`. -/
noncomputable def toHecke (m : ℕ) : BraidGroup m →* (Hecke K q qi m)ˣ :=
  PresentedGroup.toGroup (f := Hecke.σUnit K q qi m hqi) (by
    rintro r (⟨i, j, hij, rfl⟩ | ⟨i, hi, rfl⟩)
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
      exact Units.ext (Hecke.σ_commute K q qi m j i hij).symm
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [mul_inv_eq_one]
      exact Units.ext (Hecke.σ_braid K q qi m i hi))

theorem toHecke_σ (j : Fin m) :
    (toHecke hqi m (σ j) : Hecke K q qi m) = Hecke.σ K q qi m j :=
  congrArg Units.val (PresentedGroup.toGroup.of _)

variable {A : Type*} [Ring A] [Algebra K A] (f : Hecke K q qi m →ₐ[K] A)
variable {Γ : Type*} [Group Γ] (β : Γ →* BraidGroup m)

/-- **The pulled-back representation** `γ ↦ f(g_{β γ})`. -/
noncomputable def pullback : Γ →* Aˣ :=
  (Units.map (f : Hecke K q qi m →* A)).comp ((toHecke hqi m).comp β)

/-- It factors through the braid group and the Hecke algebra. -/
theorem pullback_apply (γ : Γ) :
    (pullback hqi f β γ : A) = f (toHecke hqi m (β γ)) := rfl

/-- A loop whose motion is conjugate to a half turn acts by a conjugate of `f(g_j)`. -/
theorem pullback_conj {γ : Γ} {b : BraidGroup m} {j : Fin m} (h : β γ = b * σ j * b⁻¹) :
    ∃ u : Aˣ, (pullback hqi f β γ : A) = u * f (Hecke.σ K q qi m j) * (u⁻¹ : Aˣ) := by
  refine ⟨Units.map (f : Hecke K q qi m →* A) (toHecke hqi m b), ?_⟩
  rw [← toHecke_σ hqi j, pullback_apply, h, map_mul, map_mul, map_inv, ← map_inv (Units.map (f : Hecke K q qi m →* A))]
  simp only [Units.val_mul, map_mul]
  rfl

include hqi in
/-- **The Hecke relation** `(T - q)(T + q⁻¹) = 0` for a conjugate `T` of `f(g_j)`. -/
theorem conj_quad {T : A} {u : Aˣ} {j : Fin m} (hu : T = u * f (Hecke.σ K q qi m j) * (u⁻¹ : Aˣ)) :
    (T - algebraMap K A q) * (T + algebraMap K A qi) = 0 := by
  have hs := congrArg f (Hecke.σ_quadratic_qou (K := K) (q := q) (qi := qi) (n := m) hqi j)
  rw [map_mul, map_add, map_smul, map_one] at hs
  set x := f (Hecke.σ K q qi m j) with hx
  have h0 : (x - algebraMap K A q) * (x + algebraMap K A qi) = 0 := by
    have hc := Algebra.commutes q x
    have hp : algebraMap K A q * algebraMap K A qi = 1 := by rw [← map_mul, hqi, map_one]
    rw [sub_mul, mul_add, mul_add, hs, hp, Algebra.smul_def, map_sub, sub_mul, ← Algebra.commutes qi]
    abel
  have e : ∀ r : K, (u : A) * algebraMap K A r * (u⁻¹ : Aˣ) = algebraMap K A r := fun r => by
    rw [← Algebra.commutes, mul_assoc, Units.mul_inv, mul_one]
  calc _ = (u : A) * (x - algebraMap K A q) * (u⁻¹ : Aˣ) *
        ((u : A) * (x + algebraMap K A qi) * (u⁻¹ : Aˣ)) := by
        have e1 : (u : A) * (x - algebraMap K A q) * (u⁻¹ : Aˣ) =
            (u : A) * x * (u⁻¹ : Aˣ) - algebraMap K A q := by rw [mul_sub, sub_mul, e]
        have e2 : (u : A) * (x + algebraMap K A qi) * (u⁻¹ : Aˣ) =
            (u : A) * x * (u⁻¹ : Aˣ) + algebraMap K A qi := by rw [mul_add, add_mul, e]
        rw [hu, e1, e2]
    _ = (u : A) * ((x - algebraMap K A q) * (x + algebraMap K A qi)) * (u⁻¹ : Aˣ) := by
        simp only [mul_assoc, Units.inv_mul_cancel_left]
    _ = 0 := by rw [h0, mul_zero, zero_mul]

/-- **The Hecke relation** for a loop whose motion is conjugate to a half turn. -/
theorem pullback_quad {γ : Γ} {b : BraidGroup m} {j : Fin m} (h : β γ = b * σ j * b⁻¹) :
    ((pullback hqi f β γ : A) - algebraMap K A q) *
      ((pullback hqi f β γ : A) + algebraMap K A qi) = 0 :=
  (pullback_conj hqi f β h).elim fun _ hu => conj_quad hqi f hu

variable (P : Equiv.Perm (Fin (m + 1)) →* A)

/-- If `f(g_j) = P(s_j)` for all `j`, the pulled-back representation is the permutation of the
points, seen through `P`. -/
theorem pullback_perm (hP : ∀ j : Fin m, f (Hecke.σ K q qi m j) = P (adjSwap j)) (γ : Γ) :
    (pullback hqi f β γ : A) = P (braidPerm m (β γ)) := by
  have key : (Units.map (f : Hecke K q qi m →* A)).comp (toHecke hqi m) =
      P.toHomUnits.comp (braidPerm m) := by
    refine PresentedGroup.ext fun j => Units.ext ?_
    change f (toHecke hqi m (σ j)) = P (braidPerm m (σ j))
    rw [toHecke_σ, hP, braidPerm_σ]; rfl
  exact congrArg Units.val (DFunLike.congr_fun key (β γ))

/-- **The value at `q = 1`.** A loop with motion `b σ_j b⁻¹` acts as the transposition of the two
points that meet. -/
theorem pullback_transposition (hP : ∀ j : Fin m, f (Hecke.σ K q qi m j) = P (adjSwap j))
    {γ : Γ} {b : BraidGroup m} {j : Fin m} (h : β γ = b * σ j * b⁻¹) :
    (pullback hqi f β γ : A) =
      P (Equiv.swap (braidPerm m b j.castSucc) (braidPerm m b j.succ)) := by
  have e : braidPerm m (b * σ j * b⁻¹) =
      Equiv.swap (braidPerm m b j.castSucc) (braidPerm m b j.succ) := by
    rw [map_mul, map_mul, map_inv, braidPerm_σ, Equiv.mul_swap_eq_swap_mul, mul_assoc,
      mul_inv_cancel, mul_one]
  rw [pullback_perm hqi f β P hP, h, e]

theorem pullback_involution (hP : ∀ j : Fin m, f (Hecke.σ K q qi m j) = P (adjSwap j))
    {γ : Γ} {b : BraidGroup m} {j : Fin m} (h : β γ = b * σ j * b⁻¹) :
    (pullback hqi f β γ : A) * (pullback hqi f β γ : A) = 1 := by
  rw [pullback_transposition hqi f β P hP h, ← map_mul, Equiv.swap_mul_self, map_one]

end QOU.Mass.BraidPullback

namespace QOU.Mass.RootHalfTurn

variable {G A : Type*} [Group G] [Monoid A] (ρ : G →* A)

/-- The image of a group element as a unit. -/
def permU (π : G) : Aˣ := ρ.toHomUnits π

@[simp] lemma permU_val (π : G) : (permU ρ π : A) = ρ π := rfl

lemma permU_mul (π τ : G) : permU ρ (π * τ) = permU ρ π * permU ρ τ := map_mul _ _ _

lemma permU_inv (π : G) : permU ρ π⁻¹ = (permU ρ π)⁻¹ := map_inv _ _

end QOU.Mass.RootHalfTurn
