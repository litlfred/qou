import QOU.Transcendental.MassTheory.KohnoThm128
import BraidKnotOctonion.HeckeIntertwiner
import BraidKnotOctonion.SiteReversal

/-!
# The conjugator by averaging, and what it intertwines

A step of `KohnoTypeAAll`, which has the overview.

Archimedean step: T2 conjugator_mul
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoThm128

open Complex Set Filter Topology
open QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.SiteReversal
open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.HeckeIntertwiner
open _root_.KZHolonomy QOU.Mass.KohnoAssemblyGL QOU.MathlibExt.Braid
open QOU.Mass.KohnoAssembly (qC qC_ne_zero qC_zero)

variable {d : ℕ}

/-- The conjugator `R Σ_w Ř(T_w) θ_κ(T_{w⁻¹})`, `R` the reversal of the basis. -/
noncomputable def conjugator (d N : ℕ) (κ : ℂ) : MatN d N :=
  revOp ℂ (N + 1) d
    * average (kzHeckeN (d := d) N (1 / (d : ℂ)) κ) (jimboRepN (qC κ) (qC_ne_zero κ) N)

/-- It carries the monodromy to Kohno's operators. -/
theorem conjugator_mul (d N : ℕ) (κ : ℂ) (j : Fin N) :
    conjugator d N κ * ((kzBraidRep (permRepN (R := ℂ) (d := d) (k := N + 1)) κ (1 / (d : ℂ))
          (σ j) : (MatN d N)ˣ) : MatN d N) =
        (scal d κ • Tsite N j (qK κ)) * conjugator d N κ := by
  have hq : (qK κ)⁻¹ = qC κ := by rw [qK, qC, ← Complex.exp_neg, neg_neg]
  have hq0 : qK κ ≠ 0 := Complex.exp_ne_zero _
  -- Kohno's matrix at two neighbouring sites is Jimbo's in the reversed basis
  have hT : Tsite (d := d) N j (qK κ)
      = qK κ • (strandBraid (d := d) (qC κ) (qC κ)⁻¹ j).submatrix (revAll _ d) (revAll _ d) := by
    rw [Tsite, kohnoT_eq_rCheckN hq0, embedPair_smul, hq, ← hq,
      inv_inv]
    exact congrArg _ (embedPair_rev _ _ _ _)
  have hs : scal d κ * qK κ * Complex.exp (2 * κ * (Real.pi * I) * (1 / (d : ℂ))) = 1 := by
    rw [scal, qK, ← Complex.exp_add, ← Complex.exp_add]
    convert Complex.exp_zero using 2
    ring
  have h := map_mul_average (mul_inv_cancel₀ (qC_ne_zero κ))
    (kzHeckeN (d := d) N (1 / (d : ℂ)) κ) (jimboRepN (qC κ) (qC_ne_zero κ) N)
    (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ N j)
  rw [kzHeckeN_σ, jimboRepN_σ, mul_smul_comm] at h
  rw [hT, conjugator, ← mul_assoc, smul_smul, smul_mul_assoc, ← revOp_mul_strandBraid,
    smul_mul_assoc, mul_assoc, mul_assoc, h, mul_smul_comm, smul_smul, hs, one_smul]

end QOU.Mass.KohnoThm128
