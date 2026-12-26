import BraidKnotOctonion.TensorEmbeddingGL
import QOU.Core.KohnoAssemblyGL
import HeckeTemperleyLieb.BraidGroup

/-!
# Jimbo's R-matrix as a representation of the braid group

`heckeBraid`: in any algebra over a commutative ring, elements `T_j` with `T_j² = z T_j + 1` that satisfy
the braid relations are units, `T_j⁻¹ = T_j − z`, and give a representation `σ_j ↦ T_j` of the braid
group.

`jimboBraid hq m` is the case `T_j = Ř_{j,j+1}(q)` on `(R^d)^{⊗(m+1)}`, `z = q − q'`, for `q q' = 1`: the
braid relation is `braidAt_braid`, far commutation `braidAt_commute`.

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoAssemblyGL

open QOU.IwahoriHecke.TensorEmbedGL QOU.MathlibExt.Braid

section General

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {m : ℕ} {T : Fin m → A} {z : R}

/-- A solution of `T² = z T + 1` as a unit. -/
def heckeUnit (hT : ∀ j, T j * T j = z • T j + 1) (j : Fin m) : Aˣ where
  val := T j
  inv := T j - z • 1
  val_inv := by rw [mul_sub, hT, mul_smul_comm, mul_one, add_sub_cancel_left]
  inv_val := by rw [sub_mul, hT, smul_mul_assoc, one_mul, add_sub_cancel_left]

theorem heckeUnit_relators (hT : ∀ j, T j * T j = z • T j + 1)
    (far : ∀ i j : Fin m, (i : ℕ) + 1 < j → T i * T j = T j * T i)
    (braid : ∀ (i : Fin m) (h : (i : ℕ) + 1 < m), T i * T ⟨i + 1, h⟩ * T i =
      T ⟨i + 1, h⟩ * T i * T ⟨i + 1, h⟩) :
    ∀ r ∈ braidRelators m, FreeGroup.lift (heckeUnit hT) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
    exact Units.ext (far i j hij)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one]
    exact Units.ext (braid i h)

/-- The representation `σ_j ↦ T_j` of the braid group. -/
def heckeBraid (hT : ∀ j, T j * T j = z • T j + 1)
    (far : ∀ i j : Fin m, (i : ℕ) + 1 < j → T i * T j = T j * T i)
    (braid : ∀ (i : Fin m) (h : (i : ℕ) + 1 < m), T i * T ⟨i + 1, h⟩ * T i =
      T ⟨i + 1, h⟩ * T i * T ⟨i + 1, h⟩) : BraidGroup m →* Aˣ :=
  PresentedGroup.toGroup (heckeUnit_relators hT far braid)

@[simp] theorem heckeBraid_σ (hT : ∀ j, T j * T j = z • T j + 1)
    (far : ∀ i j : Fin m, (i : ℕ) + 1 < j → T i * T j = T j * T i)
    (braid : ∀ (i : Fin m) (h : (i : ℕ) + 1 < m), T i * T ⟨i + 1, h⟩ * T i =
      T ⟨i + 1, h⟩ * T i * T ⟨i + 1, h⟩) (j : Fin m) :
    (heckeBraid hT far braid (σ j) : A) = T j :=
  congrArg Units.val (PresentedGroup.toGroup.of (heckeUnit_relators hT far braid) (x := j))

end General

variable {d : ℕ} {R : Type*} [CommRing R] {q qi : R}

/-- **Jimbo's braid representation** `σ_j ↦ Ř_{j,j+1}(q)` on `(R^d)^{⊗(m+1)}`. -/
def jimboBraid (hq : q * qi = 1) (m : ℕ) :=
  heckeBraid (T := strandBraid (d := d) (m := m) q qi) (z := q - qi)
    (fun j => by rw [strandBraidN_quad hq, hq, one_smul])
    (fun i j hij => braidAt_commute (R := R) (d := d) q qi (by simp [Fin.ext_iff])
      (by simp [Fin.ext_iff]) (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega)
      (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega))
    fun i h => by
      have e : (⟨(i : ℕ) + 1, h⟩ : Fin m).castSucc = i.succ := by simp [Fin.ext_iff]
      have := braidAt_braid (R := R) (d := d) q qi (i := i.castSucc) (j := i.succ)
        (k := (⟨(i : ℕ) + 1, h⟩ : Fin m).succ) (by simp [Fin.ext_iff])
        (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]) hq
      simp only [strandBraid, e]
      exact this

theorem jimboBraid_σ {m : ℕ} (hq : q * qi = 1) (j : Fin m) :
    (jimboBraid (d := d) hq m (σ j)).val = strandBraid q qi j :=
  heckeBraid_σ _ _ _ j

end QOU.Mass.KohnoAssemblyGL
