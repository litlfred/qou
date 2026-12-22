import BraidKnotOctonion.TensorEmbeddingGL
import QOU.Core.KohnoAssemblyGL
import HeckeTemperleyLieb.BraidGroup

/-!
# Jimbo's R-matrix as a representation of the braid group

`jimboBraid hq m : BraidGroup m →* (End (R^d)^{⊗(m+1)})ˣ`, `σ_j ↦ Ř_{j,j+1}(q)`, for `q q' = 1` in a
commutative ring: the braid relation is `braidAt_braid`, far commutation `braidAt_commute`, and the
inverse of a generator is `Ř − (q − q')`.

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoAssemblyGL

open QOU.IwahoriHecke.TensorEmbedGL QOU.MathlibExt.Braid

variable {d m : ℕ} {R : Type*} [CommRing R] {q qi : R}

/-- The generator `Ř_{j,j+1}(q)` as a unit. -/
def strandUnit (hq : q * qi = 1) (j : Fin m) : (Matrix (Fin (m + 1) → Fin d) (Fin (m + 1) → Fin d) R)ˣ :=
  have h : strandBraid (d := d) q qi j * strandBraid q qi j =
      (q - qi) • strandBraid q qi j + 1 := by rw [strandBraidN_quad hq, hq, one_smul]
  { val := strandBraid q qi j
    inv := strandBraid q qi j - (q - qi) • 1
    val_inv := by rw [mul_sub, h, mul_smul_comm, mul_one, add_sub_cancel_left]
    inv_val := by rw [sub_mul, h, smul_mul_assoc, one_mul, add_sub_cancel_left] }

theorem strandUnit_relators (hq : q * qi = 1) :
    ∀ r ∈ braidRelators m, FreeGroup.lift (strandUnit (d := d) (m := m) hq) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
    refine Units.ext ?_
    exact braidAt_commute (R := R) (d := d) q qi (by simp [Fin.ext_iff]) (by simp [Fin.ext_iff])
      (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega)
      (by simp [Fin.ext_iff]; omega)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one]
    refine Units.ext ?_
    have e : (⟨(i : ℕ) + 1, h⟩ : Fin m).castSucc = i.succ := by simp [Fin.ext_iff]
    have := braidAt_braid (R := R) (d := d) q qi (i := i.castSucc) (j := i.succ)
      (k := (⟨(i : ℕ) + 1, h⟩ : Fin m).succ) (by simp [Fin.ext_iff])
      (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]) hq
    simp only [Units.val_mul, strandUnit, strandBraid, e]
    exact this

/-- **Jimbo's braid representation** `σ_j ↦ Ř_{j,j+1}(q)`. -/
def jimboBraid (hq : q * qi = 1) (m : ℕ) :
    BraidGroup m →* (Matrix (Fin (m + 1) → Fin d) (Fin (m + 1) → Fin d) R)ˣ :=
  PresentedGroup.toGroup (strandUnit_relators (d := d) (m := m) hq)

@[simp] theorem jimboBraid_σ (hq : q * qi = 1) (j : Fin m) :
    ((jimboBraid (d := d) hq m (σ j) : (Matrix (Fin (m + 1) → Fin d) (Fin (m + 1) → Fin d) R)ˣ) :
      Matrix (Fin (m + 1) → Fin d) (Fin (m + 1) → Fin d) R) = strandBraid q qi j :=
  congrArg Units.val (PresentedGroup.toGroup.of (strandUnit_relators (d := d) (m := m) hq) (x := j))

end QOU.Mass.KohnoAssemblyGL
