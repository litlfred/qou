import QOU.Transcendental.MassTheory.KohnoAssemblyGL

/-!
# Intertwiners of the KZ monodromy and Jimbo's representation

`IsKZJimbo c κ V`: `V` carries the KZ monodromy on `(ℂ^d)^{⊗(k+1)}` to `e^{−2πiκc}` times Jimbo's braiding, on every
generator. `isKZJimbo_iff` moves the scalar to the other side.

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160.

Archimedean step: T3 `isKZJimbo_iff`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {d : ℕ}

/-- The factor `e^{−2πiκc}` of every crossing. -/
noncomputable def shiftC (c κ : ℂ) : ℂ := (Complex.exp (2 * κ * (Real.pi * Complex.I) * c))⁻¹

/-- `V` intertwines the monodromy of the KZ equation with residues `P_{ab} − c` on `(ℂ^d)^{⊗(k+1)}` and Jimbo's
representation, multiplied by `e^{−2πiκc}` on every crossing. -/
def IsKZJimbo (c κ : ℂ) {k : ℕ} (V : (MatN d k)ˣ) : Prop := ∀ i : Fin k,
  (V : MatN d k) * ((kzBraidRep permRepN κ c (σ i) : (MatN d k)ˣ) : MatN d k) =
    (shiftC c κ • strandBraid (d := d) (qC κ) (qC κ)⁻¹ i) * V

theorem isKZJimbo_iff {c κ : ℂ} {k : ℕ} {V : (MatN d k)ˣ} : IsKZJimbo c κ V ↔ ∀ i : Fin k,
    (V : MatN d k) * (Complex.exp (2 * κ * (Real.pi * Complex.I) * c) •
      ((kzBraidRep permRepN κ c (σ i) : (MatN d k)ˣ) : MatN d k)) =
        strandBraid (d := d) (qC κ) (qC κ)⁻¹ i * V := forall_congr' fun i => by
  have hne := Complex.exp_ne_zero (2 * κ * (Real.pi * Complex.I) * c)
  constructor
  · intro h
    rw [mul_smul_comm, h, shiftC, smul_mul_assoc, smul_smul, mul_inv_cancel₀ hne, one_smul]
  · intro h
    rw [smul_mul_assoc, ← h, mul_smul_comm, shiftC, smul_smul, inv_mul_cancel₀ hne, one_smul]

end KZHolonomy.Cabling
