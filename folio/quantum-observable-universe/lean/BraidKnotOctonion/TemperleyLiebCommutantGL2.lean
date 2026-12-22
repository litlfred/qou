/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.JimboKernelGeneric
import BraidKnotOctonion.QuantumGLGenericField

/-!
# Temperley–Lieb is the `U_q(gl_2)` commutant on `V^{⊗(m+1)}` at generic `q`

Bean `qou-voa6`.

Let `V = K²` and `V^{⊗(m+1)}` its tensor power (`QuantumGLRing.Tensor K 2 (m+1)`). Two results
are combined:

* quantum Schur–Weyl duality, Hecke side (`QuantumGLRing.range_rhoGL_eq_commutant_generic`):
  the image of `H_{m+1}(q)` under the Jimbo action `rhoGL` is the commutant of `E_i`, `F_i` and
  the Cartan elements of `U_q(gl_d)`;
* the kernel of the `d = 2` Jimbo action (`JimboKernelGeneric`): the action factors as
  `tlRep ∘ (H/rad ≃ TL) ∘ π` (`jimbo_eq_comp`), and the Temperley–Lieb representation `tlRep`
  is faithful (`tlRep_injective`).

The bridge is that at `d = 2` the `gl_d` braiding `Ř_a` (`TensorEmbedGL.strandBraid`) is, by
definition, the `sl_2` braiding of `TensorEmbed.strandBraid`; both actions are algebra maps out
of the same `SchurWeyl.Hecke`, so `rhoGL = endOf ∘ jimbo` (`rhoGL_two_eq`).

## Main results (sorry-free, standard axioms)

* `QOU.SchurWeyl.range_tlRepEnd_eq_centralizer`: the image of `TL_{m+1}(q + q⁻¹)` acting on
  `V^{⊗(m+1)}` is the centraliser of `uqGensCartan` (the `U_q(gl_2)` operators `E_1`, `F_1`
  and the Cartan elements).
* `QOU.SchurWeyl.tlEquivCommutantGL2`:
  `TL_{m+1}(q + q⁻¹) ≃ₐ[K] End_{U_q(gl_2)}(V^{⊗(m+1)})`, the commutant written as Mathlib's
  `Subalgebra.centralizer`, sending `e_i` to `tlRep (e_i)` read as an operator
  (`tlEquivCommutantGL2_apply`). `toSubmodule_centralizer_eq_commutant` identifies that
  subalgebra with `QuantumGLRing.commutant`.

Hypotheses: `K` a field of characteristic `0` and `q ∈ K` transcendental over `ℚ` (inherited
from the Hecke-side theorem); `q ≠ 0` and "not a root of unity" follow from it
(`ne_zero_of_transcendental`, `notRootOfUnity_of_transcendental`).

## Scope

What is formalised is the commutant of `U_q(gl_2)`. The commutant of `U_q(sl_2)` is the same
algebra, because the extra Cartan element `K_1 K_2` acts on `V^{⊗(m+1)}` as the scalar
`q^{m+1}`, so commuting with it is no condition; that remark is **not** formalised here.
An algebraic `q` that is not a root of unity is not covered (see `QuantumGLGenericField`).

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252 (the statement; the proof
-- here combines the two formal results above).
-/

namespace QOU.SchurWeyl

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebDimCatalan
open QOU.SchurWeyl.JimboActionKernel QOU.SchurWeyl.JimboKernelGeneric
open QOU.SchurWeyl.QuantumGL

variable {K : Type*} [Field K]

/-- At `d = 2` the `gl_d` braiding of strand `a` is the `sl_2` braiding. -/
theorem strandBraidGL_two_eq {R : Type*} [CommRing R] (q qi : R) {m : ℕ} (a : Fin m) :
    QOU.IwahoriHecke.TensorEmbedGL.strandBraid (d := 2) q qi a
      = QOU.IwahoriHecke.TensorEmbed.strandBraid q qi a := rfl

/-- **The bridge**: at `d = 2` the operator Jimbo action `rhoGL` is the matrix Jimbo action
`jimbo` read as operators through `endOf`. -/
theorem rhoGL_two_eq (q : K) (hq : q ≠ 0) (m : ℕ) :
    QuantumGLRing.rhoGL (d := 2) q q⁻¹ (mul_inv_cancel₀ hq) m
      = (QuantumGLRing.endOf K 2 (m + 1)).toAlgHom.comp (jimbo q hq m) := by
  apply Hecke.hom_ext
  intro i
  rw [QuantumGLRing.rhoGL_σ, AlgHom.comp_apply, jimbo_σ]
  rfl

/-- The `U_q(gl_2)` centraliser, as a submodule, is `QuantumGLRing.commutant`. -/
theorem toSubmodule_centralizer_eq_commutant (q : K) (m : ℕ) :
    Subalgebra.toSubmodule
        (Subalgebra.centralizer K (QuantumGLRing.uqGensCartan (d := 2) q q⁻¹ m))
      = QuantumGLRing.commutant (QuantumGLRing.uqGensCartan (d := 2) q q⁻¹ m) := by
  ext Y
  rw [QuantumGLRing.mem_commutant_iff_centralizer]
  rfl

/-- The Temperley–Lieb representation on `V^{⊗(m+1)}`, as operators. -/
noncomputable def tlRepEnd (q : K) (hq : q ≠ 0) (m : ℕ) :
    TLFin K (q + q⁻¹) m →ₐ[K] Module.End K (QuantumGLRing.Tensor K 2 (m + 1)) :=
  (QuantumGLRing.endOf K 2 (m + 1)).toAlgHom.comp (tlRep (R := K) q q⁻¹ m (mul_inv_cancel₀ hq))

variable [CharZero K]

theorem tlRepEnd_injective {q : K} (hq : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (m : ℕ) : Function.Injective (tlRepEnd q hq m) :=
  (QuantumGLRing.endOf K 2 (m + 1)).injective.comp (tlRep_injective hq hq2 m)

/-- The image of the Temperley–Lieb algebra equals the image of the Hecke algebra. -/
theorem range_tlRepEnd_eq_range_rhoGL {q : K} (hq : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ) :
    (tlRepEnd q hq m).range
      = (QuantumGLRing.rhoGL (d := 2) q q⁻¹ (mul_inv_cancel₀ hq) m).range := by
  have hsurj : Function.Surjective (heckeToTLGeneric hq hq2 m) := fun t => by
    obtain ⟨z, rfl⟩ := (traceQuotTLEquiv hq hq2 m).surjective t
    obtain ⟨x, rfl⟩ := proj_surjective hq hq2 m z
    exact ⟨x, rfl⟩
  have hcomp : QuantumGLRing.rhoGL (d := 2) q q⁻¹ (mul_inv_cancel₀ hq) m
      = (tlRepEnd q hq m).comp (heckeToTLGeneric hq hq2 m) := by
    rw [rhoGL_two_eq q hq m, jimbo_eq_comp hq hq2 m, tlRepEnd, AlgHom.comp_assoc]
  rw [hcomp, AlgHom.range_comp, (AlgHom.range_eq_top _).mpr hsurj, Algebra.map_top]

/-- **The Temperley–Lieb image is the `U_q(gl_2)` commutant** on `V^{⊗(m+1)}`, `V = K²`, for
`q` transcendental over `ℚ`. -/
theorem range_tlRepEnd_eq_centralizer (q : K) (h : Transcendental ℚ q) (m : ℕ) :
    (tlRepEnd q (ne_zero_of_transcendental h) m).range
      = Subalgebra.centralizer K (QuantumGLRing.uqGensCartan (d := 2) q q⁻¹ m) := by
  rw [range_tlRepEnd_eq_range_rhoGL (ne_zero_of_transcendental h)
    (notRootOfUnity_of_transcendental h) m]
  apply Subalgebra.toSubmodule_injective
  rw [toSubmodule_centralizer_eq_commutant, ← QuantumGLRing.range_rhoGL_eq_commutant_generic q h m]
  ext Y
  simp

/-- **`TL_{m+1}(q + q⁻¹) ≃ₐ[K] End_{U_q(gl_2)}(V^{⊗(m+1)})`** for `V = K²`, `K` a field of
characteristic `0` and `q` transcendental over `ℚ`. The map sends `t` to the operator
`tlRep t` (`tlEquivCommutantGL2_apply`). -/
noncomputable def tlEquivCommutantGL2 (q : K) (h : Transcendental ℚ q) (m : ℕ) :
    TLFin K (q + q⁻¹) m
      ≃ₐ[K] Subalgebra.centralizer K (QuantumGLRing.uqGensCartan (d := 2) q q⁻¹ m) :=
  (AlgEquiv.ofInjective (tlRepEnd q (ne_zero_of_transcendental h) m)
      (tlRepEnd_injective (ne_zero_of_transcendental h) (notRootOfUnity_of_transcendental h) m)).trans
    (Subalgebra.equivOfEq _ _ (range_tlRepEnd_eq_centralizer q h m))

@[simp] theorem tlEquivCommutantGL2_apply (q : K) (h : Transcendental ℚ q) (m : ℕ)
    (t : TLFin K (q + q⁻¹) m) :
    (tlEquivCommutantGL2 q h m t : Module.End K (QuantumGLRing.Tensor K 2 (m + 1)))
      = QuantumGLRing.endOf K 2 (m + 1)
          (tlRep (R := K) q q⁻¹ m (mul_inv_cancel₀ (ne_zero_of_transcendental h)) t) := rfl

end QOU.SchurWeyl
