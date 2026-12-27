import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.SymCorner
import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRepBlockCorner

/-!
# Drinfeld–Kohno for `Sym^{k+1} ℂ²` at every point: the cabled R-matrix on the corner

Put `(ℂ²)^{⊗(k+1)}` at each of `m + 1` points; `q = e^{2πiκ}` is not a root of unity. Let `e` be the
normalised symmetriser of every block, which cuts out `V^{⊗(m+1)}` with `V = Sym^{k+1} ℂ²`, the
spin-`(k+1)/2` module, and let `P` be the product of the Jones–Wenzl projectors of the blocks for
Jimbo's Temperley–Lieb generators `q − Ř_i`, which cuts out `V_q^{⊗(m+1)}` for `U_q(𝔰𝔩₂)`.

**`kzSym_conj_cabledJimbo`**: the comparison `U` of `kzBlock_conj_cabledJimbo`, which carries
`e^{2πiκc(k+1)²} θ(σ_j)` to `Ř(blockCrossing j)` on the whole space, satisfies `U e U⁻¹ = P`
(`kzSymCorner_eq_pBlocks`), and for every `j`

* Jimbo's cabled crossing `Ř(blockCrossing j)`, the braiding of `(ℂ²)^{⊗(k+1)}` with itself
  carried by every strand of block `j` past every strand of block `j + 1`, commutes with `P`: it
  restricts to `V_q ⊗ V_q`, where it is the `R`-matrix of the spin-`(k+1)/2` module;
* `U · e^{2πiκc(k+1)²} θ(σ_j) e · U⁻¹ = Ř(blockCrossing j) P`.

So the KZ monodromy of the spin-`(k+1)/2` module at `m + 1` points (the block monodromy restricted
to the symmetric corner, rescaled by one scalar per crossing) is conjugate to the cabled Jimbo
braiding restricted to the Jones–Wenzl corner.

**Proof.** The block monodromy commutes with the symmetriser of every block
(`kzBraidRepBlock_comm_innerSym`). Conjugating by `U`, the cabled crossing commutes with
`U e U⁻¹ = P`, and `U (z θ(σ_j)) e U⁻¹ = Ř(blockCrossing j) U e U⁻¹`.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), Thm 1.2.8, §2.2.
-- Ref: [drinfeld1990] V. G. Drinfeld, Quasi-Hopf algebras, Leningrad Math. J. 1 (1990).

Archimedean step: T3 `kzSym_conj_cabledJimbo`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.KZ.FuchsianFormal QOU.MathlibExt.Braid QOU.HeckeTemperleyLieb.CableBraid
open QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl.QuantumGLRing
open HeckeTemperleyLieb.Sl3JimboTower RTL.JW HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

variable {m k : ℕ}

attribute [local instance] matNNormedRing matNNormedAlgebra

/-- **The spin-`(k+1)/2` KZ monodromy is conjugate to the cabled Jimbo braiding on the
Jones–Wenzl corner.** -/
theorem kzSym_conj_cabledJimbo (c κ : ℂ)
    (hκ : QOU.SchurWeyl.GenericParameter.NotRootOfUnity (qC κ)) {w : ℂ}
    (hw : w * (((k + 1).factorial ^ (m + 1) : ℕ) : ℂ) = 1) :
    ∃ U : (Module.End ℂ (Tensor ℂ 2 (len m k + 1)))ˣ,
      (U : Module.End ℂ (Tensor ℂ 2 (len m k + 1))) *
          endOf ℂ 2 (len m k + 1)
            (innerSymNorm (blockPermRep ℂ 2 m k) (algebraMap ℂ (MatN 2 (len m k)) w)) *
          ((U⁻¹ : (Module.End ℂ (Tensor ℂ 2 (len m k + 1)))ˣ) :
            Module.End ℂ (Tensor ℂ 2 (len m k + 1))) =
        pBlocks (qC κ + (qC κ)⁻¹) (cupTL (n := len m k) (qC κ) (qC κ)⁻¹) k (m + 1) ∧
      ∀ j : Fin m,
        (U : Module.End ℂ (Tensor ℂ 2 (len m k + 1))) *
            (Complex.exp (2 * κ * (Real.pi * Complex.I) * c) ^ ((k + 1) ^ 2) •
              (onTensor (kzBraidRepBlock (blockPermRep ℂ 2 m k) c κ) (σ j) :
                Module.End ℂ (Tensor ℂ 2 (len m k + 1)))) =
          onTensor (jimboBraid (d := 2) (mul_inv_cancel₀ (qC_ne_zero κ)) (len m k))
            (blockCrossing k j) * U ∧
        Commute (onTensor (jimboBraid (d := 2) (mul_inv_cancel₀ (qC_ne_zero κ)) (len m k))
            (blockCrossing k j) : Module.End ℂ (Tensor ℂ 2 (len m k + 1)))
          (pBlocks (qC κ + (qC κ)⁻¹) (cupTL (n := len m k) (qC κ) (qC κ)⁻¹) k (m + 1)) ∧
        (U : Module.End ℂ (Tensor ℂ 2 (len m k + 1))) *
            (Complex.exp (2 * κ * (Real.pi * Complex.I) * c) ^ ((k + 1) ^ 2) •
              ((onTensor (kzBraidRepBlock (blockPermRep ℂ 2 m k) c κ) (σ j) :
                Module.End ℂ (Tensor ℂ 2 (len m k + 1))) *
              endOf ℂ 2 (len m k + 1)
                (innerSymNorm (blockPermRep ℂ 2 m k) (algebraMap ℂ (MatN 2 (len m k)) w)))) *
            ((U⁻¹ : (Module.End ℂ (Tensor ℂ 2 (len m k + 1)))ˣ) :
              Module.End ℂ (Tensor ℂ 2 (len m k + 1))) =
          (onTensor (jimboBraid (d := 2) (mul_inv_cancel₀ (qC_ne_zero κ)) (len m k))
            (blockCrossing k j) : Module.End ℂ (Tensor ℂ 2 (len m k + 1))) *
          pBlocks (qC κ + (qC κ)⁻¹) (cupTL (n := len m k) (qC κ) (qC κ)⁻¹) k (m + 1) := by
  obtain ⟨U, hblk, -, hP⟩ := kzSymCorner_eq_pBlocks (m := m) (k := k) c κ hκ hw
  refine ⟨U, hP, fun j => ?_⟩
  set ρ := blockPermRep ℂ 2 m k
  set Uu : Module.End ℂ (Tensor ℂ 2 (len m k + 1)) := (U : Module.End ℂ (Tensor ℂ 2 (len m k + 1)))
  set Ui : Module.End ℂ (Tensor ℂ 2 (len m k + 1)) :=
    ((U⁻¹ : (Module.End ℂ (Tensor ℂ 2 (len m k + 1)))ˣ) : Module.End ℂ (Tensor ℂ 2 (len m k + 1)))
  set E := endOf ℂ 2 (len m k + 1) (innerSymNorm ρ (algebraMap ℂ (MatN 2 (len m k)) w))
  set Θ := (onTensor (kzBraidRepBlock ρ c κ) (σ j) : Module.End ℂ (Tensor ℂ 2 (len m k + 1)))
  set J := (onTensor (jimboBraid (d := 2) (mul_inv_cancel₀ (qC_ne_zero κ)) (len m k))
    (blockCrossing k j) : Module.End ℂ (Tensor ℂ 2 (len m k + 1)))
  set z := Complex.exp (2 * κ * (Real.pi * Complex.I) * c) ^ ((k + 1) ^ 2)
  have h : Uu * (z • Θ) = J * Uu := hblk j
  -- the block monodromy commutes with the normalised symmetriser
  have hΘE : Commute Θ E := by
    have hc' : Commute ((kzBraidRepBlock ρ c κ (σ j) : (MatN 2 (len m k))ˣ) : MatN 2 (len m k))
        (innerSymNorm ρ (algebraMap ℂ (MatN 2 (len m k)) w)) := by
      rw [innerSymNorm]
      exact (Algebra.commute_algebraMap_right w _).mul_right
        (kzBraidRepBlock_comm_innerSym ρ c κ (σ j)).symm
    exact hc'.map (endOf ℂ 2 (len m k + 1))
  have hUi : Ui * J = (z • Θ) * Ui := by
    rw [Units.eq_mul_inv_iff_mul_eq, mul_assoc, ← h, Units.inv_mul_cancel_left]
  have hrestr : Uu * (z • (Θ * E)) * Ui = J * (Uu * E * Ui) := by
    rw [← smul_mul_assoc, ← mul_assoc, h, mul_assoc, mul_assoc, mul_assoc]
  refine ⟨h, ?_, by rw [← hP]; exact hrestr⟩
  rw [← hP]
  show J * (Uu * E * Ui) = (Uu * E * Ui) * J
  calc J * (Uu * E * Ui) = Uu * (z • (Θ * E)) * Ui := hrestr.symm
    _ = Uu * (z • (E * Θ)) * Ui := by rw [hΘE.eq]
    _ = (Uu * E * Ui) * J := by
      rw [mul_assoc (Uu * E), hUi]
      simp only [smul_mul_assoc, mul_smul_comm, mul_assoc]

end KZHolonomy.Cabling
