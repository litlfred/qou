import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.CabledJimbo
import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRepScalarExp
import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRepScalarExpRight
import MathlibExt.KZHolonomy.InnerSymResid
import BraidKnotOctonion.JimboCornerRank
import MathlibExt.IdemCorner

/-!
# Drinfeld–Kohno for `Sym^k ℂ²`: the symmetric corner is the block Jones–Wenzl projector

Put `(ℂ²)^{⊗(k+1)}` at each of `m + 1` points, and let `U` be the comparison of
`kzBlock_conj_cabledJimbo`, for `q = e^{2πiκ}` not a root of unity. Let `e` be the normalised
symmetriser of every block (`innerSymNorm`, with `w (k+1)!^{m+1} = 1`); it cuts out
`(Sym^{k+1} ℂ²)^{⊗(m+1)}`.

**`kzSymCorner_eq_pBlocks`**: the same `U` carries `e` to the product of the Jones–Wenzl projectors
of the blocks for Jimbo's Temperley–Lieb generators `q − Ř_i` (`RTL.JW.pBlocks`), which cuts out
the `U_q(𝔰𝔩₂)`-module `V_{(k+1)/2}^{⊗(m+1)}`. Here `U`, `e` and the projector are operators on
`(ℂ²)^{⊗(m+1)(k+1)}`. So the KZ monodromy on the spin-`(k+1)/2` corner is
conjugate to Jimbo's braiding on it.

**Proof.** On `e` every in-block residue `s_{xy} − c` acts as `1 − c` and every in-block
permutation trivially (`resid_mul_innerSymNorm`, `innerHom_mul_innerSymNorm`), so
`θ_a(σ_i) e = e^{2πiκ(1−c)} e`, on either side (`kzBraidRepOf_mul_eq_exp`,
`mul_kzBraidRepOf_eq_exp`). With the factor `e^{2πiκc}` of the comparison, `Ř_i U e U⁻¹ = q U e U⁻¹`
and on the right too: the in-block cups `q − Ř_i` kill `U e U⁻¹` on both sides. The
symmetrised sorted colourings, moved by `U`, are as many independent vectors in its range as
there are colourings sorted in every block (`exists_sorted_family`). `eq_pBlocks` then
identifies it (`conj_innerSymNorm_eq_pBlocks`, over any commutative ring). The Chebyshev numbers are units
because `q^j ≠ q^{−j}` for `j ≥ 1`.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), Thm 1.2.8, §2.2.
-- Ref: [drinfeld1990] V. G. Drinfeld, Quasi-Hopf algebras, Leningrad Math. J. 1 (1990).

Archimedean step: T3 `kzSymCorner_eq_pBlocks`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.KZ.FuchsianFormal QOU.MathlibExt.Braid QOU.HeckeTemperleyLieb.CableBraid
open QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl.QuantumGLRing
open HeckeTemperleyLieb.Sl3JimboTower RTL.JW HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

variable {m k : ℕ}

attribute [local instance] matNNormedRing matNNormedAlgebra

/-- **The symmetric corner is the block Jones–Wenzl projector**, under the Drinfeld–Kohno
comparison. -/
theorem kzSymCorner_eq_pBlocks (c κ : ℂ)
    (hκ : QOU.SchurWeyl.GenericParameter.NotRootOfUnity (qC κ)) {w : ℂ}
    (hw : w * (((k + 1).factorial ^ (m + 1) : ℕ) : ℂ) = 1) :
    ∃ U : (Module.End ℂ (Tensor ℂ 2 (len m k + 1)))ˣ,
      (∀ j : Fin m, (U : Module.End ℂ (Tensor ℂ 2 (len m k + 1))) *
          (Complex.exp (2 * κ * (Real.pi * Complex.I) * c) ^ ((k + 1) ^ 2) •
            (onTensor (kzBraidRepBlock (blockPermRep ℂ 2 m k) c κ) (σ j) :
              Module.End ℂ (Tensor ℂ 2 (len m k + 1)))) =
        onTensor (jimboBraid (d := 2) (mul_inv_cancel₀ (qC_ne_zero κ)) (len m k))
          (blockCrossing k j) * U) ∧
      (∀ (a : Fin (m + 1)) (i : Fin k), (U : Module.End ℂ (Tensor ℂ 2 (len m k + 1))) *
          (Complex.exp (2 * κ * (Real.pi * Complex.I) * c) •
            (onTensor (kzBraidRepOf
              (innerRes_fourT (permResid_pairFourT (blockPermRep ℂ 2 m k) c) a) κ
              (innerRes_equivariant (permResid_equivariant (blockPermRep ℂ 2 m k) c) a)) (σ i) :
              Module.End ℂ (Tensor ℂ 2 (len m k + 1)))) =
        braidEnd (d := 2) (qC κ) (qC κ)⁻¹ ⟨(k + 1) * a + i, inBlock_lt a i⟩ * U) ∧
      (U : Module.End ℂ (Tensor ℂ 2 (len m k + 1))) *
          endOf ℂ 2 (len m k + 1)
            (innerSymNorm (blockPermRep ℂ 2 m k) (algebraMap ℂ (MatN 2 (len m k)) w)) *
          ((U⁻¹ : (Module.End ℂ (Tensor ℂ 2 (len m k + 1)))ˣ) :
            Module.End ℂ (Tensor ℂ 2 (len m k + 1))) =
        pBlocks (qC κ + (qC κ)⁻¹) (cupTL (n := len m k) (qC κ) (qC κ)⁻¹) k (m + 1) := by
  obtain ⟨U, hblk, hin⟩ := kzBlock_conj_cabledJimbo (d := 2) (m := m) (k := k) c κ hκ
  refine ⟨U, hblk, hin, ?_⟩
  set ρ := blockPermRep ℂ 2 m k
  have hqi : qC κ * (qC κ)⁻¹ = 1 := mul_inv_cancel₀ (qC_ne_zero κ)
  have hscal : Complex.exp (2 * κ * (Real.pi * Complex.I) * c) *
      Complex.exp (2 * Real.pi * Complex.I * κ * (1 - c)) = qC κ := by
    rw [← Complex.exp_add, qC]; congr 1; ring
  have hq : ∀ j ≤ k, IsUnit (qC κ ^ (j + 1) - (qC κ)⁻¹ ^ (j + 1)) := by
    intro j _
    refine isUnit_iff_ne_zero.mpr fun h => ?_
    have h' : qC κ ^ (j + 1) = (qC κ)⁻¹ ^ (j + 1) := sub_eq_zero.mp h
    refine hκ (2 * (j + 1)) (by omega) ?_
    rw [two_mul, pow_add]
    nth_rewrite 2 [h']
    rw [← mul_pow, hqi, one_pow]
  -- on the corner every in-block generator of the monodromy is the scalar `e^{2πiκ(1−c)}`
  refine conj_innerSymNorm_eq_pBlocks hqi hq hw U rfl (fun a i g hg => ?_) (fun a i g hg => ?_)
  · obtain rfl : g = ⟨(k + 1) * a + i, inBlock_lt a i⟩ := Fin.ext hg
    refine (mul_conj_eq_smul (endOf ℂ 2 (len m k + 1)) (hin a i) (kzBraidRepOf_mul_eq_exp _ κ _ i
      (fun s t => resid_mul_innerSymNorm ρ w c a s t)
      (innerHom_mul_innerSymNorm ρ w a _))).trans ?_
    rw [hscal]
  · obtain rfl : g = ⟨(k + 1) * a + i, inBlock_lt a i⟩ := Fin.ext hg
    refine (conj_mul_eq_smul (endOf ℂ 2 (len m k + 1)) (hin a i) (mul_kzBraidRepOf_eq_exp _ κ _ i
      (fun s t => resid_mul_innerSymNorm ρ w c a s t)
      (fun s t => innerSymNorm_mul_resid ρ w c a s t) (innerHom_mul_innerSymNorm ρ w a _)
      (innerSymNorm_mul_innerHom ρ w a _))).trans ?_
    rw [hscal]

end KZHolonomy.Cabling
