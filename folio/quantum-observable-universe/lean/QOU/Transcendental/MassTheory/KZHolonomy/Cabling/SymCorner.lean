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
the `U_q(𝔰𝔩₂)`-module `V_{(k+1)/2}^{⊗(m+1)}`. So the KZ monodromy on the spin-`(k+1)/2` corner is
conjugate to Jimbo's braiding on it.

**Proof.** On `e` every in-block residue `s_{xy} − c` acts as `1 − c` and every in-block
permutation trivially (`resid_mul_innerSymNorm`, `innerHom_mul_innerSymNorm`), so
`θ_a(σ_i) e = e^{2πiκ(1−c)} e`, on either side (`kzBraidRepOf_mul_eq_exp`,
`mul_kzBraidRepOf_eq_exp`). With the factor `e^{2πiκc}` of the comparison, `Ř_i U e U⁻¹ = q U e U⁻¹`
and on the right too: the in-block cups `q − Ř_i` kill `U e U⁻¹` on both sides. The
symmetrised sorted colourings, moved by `U`, are as many independent vectors in its range as
there are colourings sorted in every block (`exists_sorted_family`). `eq_pBlocks` then
identifies it. The Chebyshev numbers are units
because `q^j ≠ q^{−j}` for `j ≥ 1`.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), Thm 1.2.8, §2.2.
-- Ref: [drinfeld1990] V. G. Drinfeld, Quasi-Hopf algebras, Leningrad Math. J. 1 (1990).

Archimedean step: T3 `kzSymCorner_eq_pBlocks`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.KZ.FuchsianFormal QOU.MathlibExt.Braid QOU.HeckeTemperleyLieb.CableBraid
open QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open HeckeTemperleyLieb.Sl3JimboTower RTL.JW HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

variable {m k : ℕ}

attribute [local instance] matNNormedRing matNNormedAlgebra

/-- **The symmetric corner is the block Jones–Wenzl projector**, under the Drinfeld–Kohno
comparison. -/
theorem kzSymCorner_eq_pBlocks (c κ : ℂ)
    (hκ : QOU.SchurWeyl.GenericParameter.NotRootOfUnity (qC κ)) {w : ℂ}
    (hw : w * (((k + 1).factorial ^ (m + 1) : ℕ) : ℂ) = 1) :
    ∃ U : (MatN 2 (len m k))ˣ,
      (∀ j : Fin m, (U : MatN 2 (len m k)) *
          (Complex.exp (2 * κ * (Real.pi * Complex.I) * c) ^ ((k + 1) ^ 2) •
            ((kzBraidRepBlock (blockPermRep ℂ 2 m k) c κ (σ j) : (MatN 2 (len m k))ˣ) :
              MatN 2 (len m k))) =
        ((jimboBraid (d := 2) (mul_inv_cancel₀ (qC_ne_zero κ)) (len m k) (blockCrossing k j) :
          (MatN 2 (len m k))ˣ) : MatN 2 (len m k)) * U) ∧
      (∀ (a : Fin (m + 1)) (i : Fin k), (U : MatN 2 (len m k)) *
          (Complex.exp (2 * κ * (Real.pi * Complex.I) * c) •
            ((kzBraidRepOf (innerRes_fourT (permResid_pairFourT (blockPermRep ℂ 2 m k) c) a) κ
              (innerRes_equivariant (permResid_equivariant (blockPermRep ℂ 2 m k) c) a) (σ i) :
              (MatN 2 (len m k))ˣ) : MatN 2 (len m k))) =
        strandBraid (d := 2) (qC κ) (qC κ)⁻¹ ⟨(k + 1) * a + i, inBlock_lt a i⟩ * U) ∧
      toEnd ℂ (ColorConfig (len m k) 2) ((U : MatN 2 (len m k)) *
          innerSymNorm (blockPermRep ℂ 2 m k) (algebraMap ℂ (MatN 2 (len m k)) w) *
          ((U⁻¹ : (MatN 2 (len m k))ˣ) : MatN 2 (len m k))) =
        pBlocks (qC κ + (qC κ)⁻¹) (cupTL (n := len m k) (qC κ) (qC κ)⁻¹) k (m + 1) := by
  obtain ⟨U, hblk, hin⟩ := kzBlock_conj_cabledJimbo (d := 2) (m := m) (k := k) c κ hκ
  refine ⟨U, hblk, hin, ?_⟩
  set q := qC κ with hqdef
  have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ (qC_ne_zero κ)
  set ρ := blockPermRep ℂ 2 m k
  set e := innerSymNorm ρ (algebraMap ℂ (MatN 2 (len m k)) w) with hedef
  set Uu : MatN 2 (len m k) := (U : MatN 2 (len m k))
  set Ui : MatN 2 (len m k) := ((U⁻¹ : (MatN 2 (len m k))ˣ) : MatN 2 (len m k))
  set X := Uu * e * Ui with hXdef
  set s := Complex.exp (2 * κ * (Real.pi * Complex.I) * c)
  have hscal : s * Complex.exp (2 * Real.pi * Complex.I * κ * (1 - c)) = q := by
    rw [← Complex.exp_add, hqdef, qC]; congr 1; ring
  have he : IsIdempotentElem e :=
    isIdempotentElem_innerSymNorm ρ (by rw [← map_natCast (algebraMap ℂ (MatN 2 (len m k))),
      ← map_mul, hw, map_one])
  have hX : IsIdempotentElem X := he.conj U
  -- the in-block generators act on the corner by `q`
  have hθl : ∀ (a : Fin (m + 1)) (i : Fin k),
      ((kzBraidRepOf (innerRes_fourT (permResid_pairFourT ρ c) a) κ
        (innerRes_equivariant (permResid_equivariant ρ c) a) (σ i) : (MatN 2 (len m k))ˣ) :
          MatN 2 (len m k)) * e = Complex.exp (2 * Real.pi * Complex.I * κ * (1 - c)) • e :=
    fun a i => kzBraidRepOf_mul_eq_exp _ κ _ i (fun s t => resid_mul_innerSymNorm ρ w c a s t)
      (innerHom_mul_innerSymNorm ρ w a _)
  have hθr : ∀ (a : Fin (m + 1)) (i : Fin k),
      e * ((kzBraidRepOf (innerRes_fourT (permResid_pairFourT ρ c) a) κ
        (innerRes_equivariant (permResid_equivariant ρ c) a) (σ i) : (MatN 2 (len m k))ˣ) :
          MatN 2 (len m k)) = Complex.exp (2 * Real.pi * Complex.I * κ * (1 - c)) • e :=
    fun a i => mul_kzBraidRepOf_eq_exp _ κ _ i (fun s t => resid_mul_innerSymNorm ρ w c a s t)
      (fun s t => innerSymNorm_mul_resid ρ w c a s t) (innerHom_mul_innerSymNorm ρ w a _)
      (innerSymNorm_mul_innerHom ρ w a _)
  have hUi : Ui * Uu = 1 := Units.inv_mul U
  have hUu : Uu * Ui = 1 := Units.mul_inv U
  have hl : ∀ (a : Fin (m + 1)) (i : Fin k),
      strandBraid (d := 2) q q⁻¹ ⟨(k + 1) * a + i, inBlock_lt a i⟩ * X = q • X := by
    intro a i
    rw [hXdef, ← mul_assoc, ← mul_assoc, ← hin a i, mul_assoc Uu, smul_mul_assoc, hθl a i,
      smul_smul, hscal, mul_smul_comm, smul_mul_assoc]
  have hr : ∀ (a : Fin (m + 1)) (i : Fin k),
      X * strandBraid (d := 2) q q⁻¹ ⟨(k + 1) * a + i, inBlock_lt a i⟩ = q • X := by
    intro a i
    have h' : Ui * strandBraid (d := 2) q q⁻¹ ⟨(k + 1) * a + i, inBlock_lt a i⟩ =
        (s • ((kzBraidRepOf (innerRes_fourT (permResid_pairFourT ρ c) a) κ
          (innerRes_equivariant (permResid_equivariant ρ c) a) (σ i) : (MatN 2 (len m k))ˣ) :
            MatN 2 (len m k))) * Ui := by
      calc Ui * strandBraid (d := 2) q q⁻¹ ⟨(k + 1) * a + i, inBlock_lt a i⟩
          = Ui * (strandBraid (d := 2) q q⁻¹ ⟨(k + 1) * a + i, inBlock_lt a i⟩ * Uu) * Ui := by
            rw [mul_assoc, mul_assoc, hUu, mul_one]
        _ = _ := by rw [← hin a i, ← mul_assoc, hUi, one_mul]
    rw [hXdef, mul_assoc, mul_assoc, h', ← mul_assoc e, mul_smul_comm, hθr a i, smul_smul,
      hscal, smul_mul_assoc, mul_smul_comm, ← mul_assoc]
  -- the same on the linear maps
  set E := toEnd ℂ (ColorConfig (len m k) 2) X
  have hcup : ∀ a, a < m + 1 → ∀ i, 1 ≤ i → i ≤ k →
      ∃ g : Fin (len m k), a * (k + 1) + i = g.val + 1 ∧
        jEnd ℂ q q⁻¹ 2 g * E = q • E ∧ E * jEnd ℂ q q⁻¹ 2 g = q • E := by
    intro a ha i h1 h2
    refine ⟨⟨(k + 1) * a + (i - 1), inBlock_lt ⟨a, ha⟩ ⟨i - 1, by omega⟩⟩, by
      simp only; rw [Nat.mul_comm]; omega, ?_, ?_⟩
    · rw [← toEnd_strandBraid, ← map_mul, hl ⟨a, ha⟩ ⟨i - 1, by omega⟩, map_smul]
    · rw [← toEnd_strandBraid, ← map_mul, hr ⟨a, ha⟩ ⟨i - 1, by omega⟩, map_smul]
  have hKl : KillsLeft (cupTL (n := len m k) q q⁻¹) k (m + 1) E := by
    intro a ha i h1 h2
    obtain ⟨g, hg, hjl, -⟩ := hcup a ha i h1 h2
    rw [hg, cupTL_succ, cup, sub_mul, hjl, smul_mul_assoc, one_mul, sub_self]
  have hKr : KillsRight (cupTL (n := len m k) q q⁻¹) k (m + 1) E := by
    intro a ha i h1 h2
    obtain ⟨g, hg, -, hjr⟩ := hcup a ha i h1 h2
    rw [hg, cupTL_succ, cup, mul_sub, hjr, mul_smul_comm, mul_one, sub_self]
  -- independent vectors in the range: the symmetrised sorted colourings, moved by `U`
  set T := toEnd ℂ (ColorConfig (len m k) 2)
  have hw0 : IsUnit w := isUnit_of_mul_eq_one _ _ hw
  set A : Module.End ℂ (V ℂ (len m k) 2) := T Uu * T (algebraMap ℂ _ w)
  have hEeq : E = A * T (innerSym ρ) * T Ui := by
    simp only [E, A, T, hXdef, hedef, innerSymNorm, map_mul, mul_assoc]
  have hA : Function.Injective A := ((Module.End.isUnit_iff A).mp
    ((U.isUnit.map T).mul ((hw0.map (algebraMap ℂ (MatN 2 (len m k)))).map T))).1
  have hTUU : T Ui * T Uu = 1 := by rw [← map_mul, hUi, map_one]
  obtain ⟨v, hv, hli⟩ := exists_sorted_family (m := m) (k := k) ℂ
    (mem_nonZeroDivisors_of_ne_zero (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)))
  rw [← toEnd_innerSym_pairRep] at hv
  have hv' : ∀ i, A (v i) ∈ LinearMap.range E := by
    intro i
    obtain ⟨y, hy⟩ := hv i
    refine ⟨T Uu y, ?_⟩
    rw [hEeq, Module.End.mul_apply, ← Module.End.mul_apply (T Ui), hTUU, Module.End.one_apply,
      Module.End.mul_apply]
    exact congrArg A hy
  have hli' : LinearIndependent ℂ fun i => A (v i) :=
    hli.map' A (LinearMap.ker_eq_bot.mpr hA)
  have hrank : Fintype.card {c : ColorConfig (len m k) 2 // Sorted (inBlockGens (len m k) k) c} ≤
      (Finset.univ.filter fun c : Fin ((m + 1) * (k + 1)) → Fin 2 =>
        Sorted (inBlockGens ((m + 1) * k + m) k) c).card :=
    le_of_eq (Fintype.card_subtype _)
  have hEi : IsIdempotentElem E := by
    unfold IsIdempotentElem; rw [← map_mul, hX.eq]
  have hn : (m + 1) * (k + 1) = len m k + 1 := by unfold len; ring
  have hq : ∀ j ≤ k, IsUnit (q ^ (j + 1) - q⁻¹ ^ (j + 1)) := by
    intro j _
    refine isUnit_iff_ne_zero.mpr fun h => ?_
    have h' : q ^ (j + 1) = q⁻¹ ^ (j + 1) := sub_eq_zero.mp h
    refine hκ (2 * (j + 1)) (by omega) ?_
    rw [two_mul, pow_add]
    nth_rewrite 2 [h']
    rw [← mul_pow, hqi, one_pow]
  exact eq_pBlocks hqi hn hq hEi hKl hKr _ hv' hli' hrank

end KZHolonomy.Cabling
