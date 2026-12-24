import BraidKnotOctonion.RowsBaseChange

/-!
# Change of rings for Lusztig's operators

`map_lusztigT`: a homomorphism of rings carries Lusztig's operator `T_i` on a weight module to the one on the image, if the quantum factorials are units.

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace QuantumWeight.QWt

open QOU.Mass.QuantumSl2 QOU.SchurWeyl.MatrixFock

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}

theorem map_lusztigT {A B 𝓔 𝓔' : Type*} [CommRing A] [CommRing B] [Ring 𝓔] [Algebra A 𝓔] [Ring 𝓔'] [Algebra B 𝓔'] {q : Aˣ} (φ : A →+* B) (f : 𝓔 →+* 𝓔')
    (hf : ∀ (c : A) x, f (c • x) = φ c • f x) (ρ : QWt q a d 𝓔) (N : ℕ) (i : I)
    (hu : ∀ r, IsUnit (qfactOf ((q ^ d i : Aˣ) : A) (((q ^ d i)⁻¹ : Aˣ) : A) r)) : f (ρ.lusztigT N i) = (ρ.map φ f hf).lusztigT N i := by
  rw [lusztigT, lusztigT, map_sum]
  refine Finset.sum_congr rfl fun μ _ => ?_
  rw [map_mul, map_wop φ f hf fun r _ => hu r, ← map_pow (Units.map φ.toMonoidHom), ← map_inv]
  rfl

theorem cast_lusztigT {A 𝓔 : Type*} [CommRing A] [Ring 𝓔] [Algebra A 𝓔] {q q' : Aˣ} (h : q = q') (ρ : QWt q a d 𝓔) (N : ℕ) (i : I) :
    (h ▸ ρ : QWt q' a d 𝓔).lusztigT N i = ρ.lusztigT N i := by subst h; rfl

end QuantumWeight.QWt
