import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Multilinear.Basis
/-!
# A diagonal charge on the volume form

An additive charge with the weights `c` on the lines of `Rⁿ` acts on the volume form by the sum
of the weights. This is what it means for a charge to preserve a volume form: the Leibniz rule on the
top exterior power gives `0`.
-/

set_option autoImplicit false

namespace MathlibExt.VolumeCharge

variable {R : Type*} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]

/-- **Leibniz rule on the top form**: `∑ᵢ vol(v₁, …, D vᵢ, …, vₙ) = (∑ c) vol(v)` for
`D = diag c`. -/
theorem volume_charge (c : n → R) (v : n → n → R) :
    ∑ i, (Pi.basisFun R n).det (Function.update v i (fun k => c k * v i k)) =
      (∑ k, c k) * (Pi.basisFun R n).det v := by
  let D : (n → R) →ₗ[R] (n → R) := LinearMap.pi fun k => c k • LinearMap.proj k
  let vol : MultilinearMap R (fun _ : n => n → R) R := (Pi.basisFun R n).det.toMultilinearMap
  let L : MultilinearMap R (fun _ : n => n → R) R :=
    ∑ i, vol.compLinearMap fun j => if j = i then D else LinearMap.id
  have hL : ∀ w, L w = ∑ i, vol (Function.update w i (fun k => c k * w i k)) := fun w => by
    simp only [L, MultilinearMap.sum_apply, MultilinearMap.compLinearMap_apply]
    refine Finset.sum_congr rfl fun i _ => congrArg vol (funext fun j => ?_)
    by_cases h : j = i
    · subst h; funext k; simp [D]
    · simp [h]
  have key : L = (∑ k, c k) • vol := by
    refine Module.Basis.ext_multilinear (fun _ => Pi.basisFun R n) fun s => ?_
    rw [hL, MultilinearMap.smul_apply, smul_eq_mul]
    have e : ∀ i, (Function.update (fun j => Pi.basisFun R n (s j)) i
        (fun k => c k * Pi.basisFun R n (s i) k)) =
        Function.update (fun j => Pi.basisFun R n (s j)) i (c (s i) • Pi.basisFun R n (s i)) :=
      fun i => by
        congr 1; funext k
        by_cases h : k = s i
        · subst h; simp
        · simp [Pi.basisFun_apply, h]
    simp only [e, MultilinearMap.map_update_smul, Function.update_eq_self, smul_eq_mul]
    rw [← Finset.sum_mul]
    by_cases hs : Function.Injective s
    · rw [(Finite.injective_iff_bijective.1 hs).sum_comp c]
    · have : vol (fun j => Pi.basisFun R n (s j)) = 0 := by
        simp only [Function.Injective, not_forall] at hs
        obtain ⟨a, b, hab, hne⟩ := hs
        exact (Pi.basisFun R n).det.map_eq_zero_of_eq _ (by simp only [hab]) hne
      rw [this, mul_zero, mul_zero]
  have := congrArg (fun f => f v) key
  simp only [hL, MultilinearMap.smul_apply, smul_eq_mul] at this
  exact this

/-- The charge preserves the volume form exactly when its weights sum to `0`. -/
theorem volume_preserved_iff (c : n → R) :
    (∀ v : n → n → R,
      ∑ i, (Pi.basisFun R n).det (Function.update v i (fun k => c k * v i k)) = 0) ↔
      ∑ k, c k = 0 := by
  refine ⟨fun h => ?_, fun h v => by rw [volume_charge, h, zero_mul]⟩
  have e := (volume_charge c fun i => Pi.basisFun R n i).symm.trans (h fun i => Pi.basisFun R n i)
  have d : (Pi.basisFun R n).det (fun i => Pi.basisFun R n i) = 1 := Module.Basis.det_self _
  rwa [d, mul_one] at e

/-- A charge `c`, the same on three lines, preserves `Λ³` exactly when `3 c = 0`. -/
theorem colour_preserved_iff (c : R) :
    (∀ v : Fin 3 → Fin 3 → R,
      ∑ i, (Pi.basisFun R (Fin 3)).det (Function.update v i (fun k => c * v i k)) = 0) ↔
      3 * c = 0 := by
  rw [volume_preserved_iff fun _ => c]; simp

/-- The weights `h + 3y`, `-h + 3y` on `V` and `-2y` on the three lines of `W*` preserve the joint
form `Λ⁵(V ⊕ W*)`. -/
theorem joint_preserved (h y : R) (c : Fin 2 ⊕ Fin 3 → R) (h0 : c (.inl 0) = h + 3 * y)
    (h1 : c (.inl 1) = -h + 3 * y) (hW : ∀ j, c (.inr j) = -2 * y)
    (v : Fin 2 ⊕ Fin 3 → Fin 2 ⊕ Fin 3 → R) :
    ∑ i, (Pi.basisFun R (Fin 2 ⊕ Fin 3)).det (Function.update v i (fun k => c k * v i k)) = 0 := by
  have hc : ∑ k, c k = 0 := by
    rw [Fintype.sum_sum_type, Fin.sum_univ_two, Fin.sum_univ_three, h0, h1, hW, hW, hW]; ring
  rw [volume_charge, hc, zero_mul]

end MathlibExt.VolumeCharge
