import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.CableMonodromy
import QOU.Transcendental.MassTheory.KohnoAssemblyGL
import QOU.BraidsAndKnots.ClusterNonResonant
import HeckeTemperleyLieb.BraidRepTwist
import BraidKnotOctonion.JimboBraidRep

/-!
# Drinfeld–Kohno for tensor powers of the vector representation

Put the `𝔤𝔩_d`-module `(ℂ^d)^{⊗(k+1)}` at each of `m+1` points. The KZ equation for these modules has
the block residues `B(P,Q) = Σ_{i,j} (P_{(P,i),(Q,j)} − c)`, and its monodromy is the representation
`kzBraidRepBlock` of the braid group on `m+1` strands on `(ℂ^d)^{⊗(m+1)(k+1)}`.

**`kzBlock_conj_cabledJimbo`**: for every complex `κ` with `q = e^{2πiκ}` not a root of unity there is
one invertible `U` such that

* for every `j`, `U · e^{2πiκc(k+1)²} θ_B(σ_j) = Ř(blockCrossing j) · U`, where `Ř(blockCrossing j)` is Jimbo's
  R-matrix representation of the braid that carries block `j` past block `j+1`: the braiding of
  `(ℂ^d)^{⊗(k+1)}` with itself in the category of `U_q(𝔤𝔩_d)`-modules;
* for every block `a`, `U · e^{2πiκc} θ_a(σ_i) = Ř_{i,i+1} · U`, with `θ_a` the KZ monodromy of the
  strands of block `a` alone and `Ř_{i,i+1}` on the sites `i, i+1` of block `a`.

The second part identifies, with the same `U`, the Hecke algebra of each block on both sides, hence the
idempotents that cut out the submodules of `(ℂ^d)^{⊗(k+1)}`.

**Proof.** `exists_conj_cable` conjugates the block monodromy to the cabled monodromy of all
`(m+1)(k+1)` strands; its condition holds because the sums of transpositions have integer eigenvalues
(`nonResonant_clusterSum`). `kz_conj_jimboN_complex_σ` conjugates the monodromy of all strands to
Jimbo's representation, on every braid (`twist_intertwine`).

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), Thm 1.2.8, §2.2.
-- Ref: [drinfeld1990] V. G. Drinfeld, Quasi-Hopf algebras, Leningrad Math. J. 1 (1990).

Archimedean step: kzBlock_conj_cabledJimbo
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.KZ.FuchsianFormal QOU.MathlibExt.Braid QOU.HeckeTemperleyLieb.CableBraid
open QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly

variable {d m k : ℕ}

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- The permutations of the strands in blocks, acting on `(ℂ^d)^{⊗(m+1)(k+1)}`. -/
noncomputable def blockPermRep (d m k : ℕ) :
    Equiv.Perm (Fin (m + 1) × Fin (k + 1)) →* MatN d (len m k) where
  toFun π := permRepN (R := ℂ) (d := d) (k := (m + 1) * (k + 1)) (finProdFinEquiv.permCongr π)
  map_one' := (congrArg (permRepN (R := ℂ) (d := d) (k := (m + 1) * (k + 1)))
    (Equiv.ext fun x => finProdFinEquiv.apply_symm_apply x)).trans (map_one _)
  map_mul' π τ := (congrArg (permRepN (R := ℂ) (d := d) (k := (m + 1) * (k + 1)))
    (Equiv.ext fun x => by
      simp only [Equiv.permCongr_apply, Equiv.Perm.mul_apply, Equiv.symm_apply_apply])).trans
    (map_mul _ (finProdFinEquiv.permCongr π) (finProdFinEquiv.permCongr τ))

theorem strandRep_blockPermRep :
    strandRep (blockPermRep d m k) = permRepN (R := ℂ) (d := d) (k := (m + 1) * (k + 1)) :=
  MonoidHom.ext fun π => congrArg (permRepN (R := ℂ) (d := d) (k := (m + 1) * (k + 1)))
    (Equiv.ext fun x => by
      simp only [Equiv.permCongr_apply, Equiv.symm_symm, Equiv.apply_symm_apply])

theorem strands_blockPermRep (c : ℂ) :
    strands (fun x y => blockPermRep d m k (Equiv.swap x y) - algebraMap ℂ (MatN d (len m k)) c) =
      resid (permRepN (R := ℂ) (d := d) (k := (m + 1) * (k + 1))) c := by
  funext x y
  refine congrArg (· - algebraMap ℂ (MatN d (len m k)) c) ?_
  refine congrArg (permRepN (R := ℂ) (d := d) (k := (m + 1) * (k + 1))) (Equiv.ext fun z => ?_)
  rw [Equiv.permCongr_apply, ← finProdFinEquiv.injective.swap_apply]
  simp only [Equiv.apply_symm_apply]

theorem kzBraidRepOf_congr {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
    {P P' : Equiv.Perm (Fin (n + 1)) →* A} {Ω Ω' : Fin (n + 1) → Fin (n + 1) → A} (hP : P = P')
    (hΩ : Ω = Ω') (h1 : FourT Ω) (h1' : FourT Ω') (h2 : Equivariant P Ω) (h2' : Equivariant P' Ω')
    (κ : ℂ) : kzBraidRepOf h1 κ h2 = kzBraidRepOf h1' κ h2' := by
  subst hP hΩ; rfl

/-- **Drinfeld–Kohno for `(ℂ^d)^{⊗(k+1)}` at every point.** -/
theorem kzBlock_conj_cabledJimbo (c κ : ℂ) (hκ : QOU.SchurWeyl.GenericParameter.NotRootOfUnity (qC κ)) :
    ∃ U : (MatN d (len m k))ˣ,
      (∀ j : Fin m, (U : MatN d (len m k)) *
          (Complex.exp (2 * κ * (Real.pi * Complex.I) * c) ^ ((k + 1) ^ 2) •
            ((kzBraidRepBlock (blockPermRep d m k) c κ (σ j) : (MatN d (len m k))ˣ) :
              MatN d (len m k))) =
        ((jimboBraid (d := d) (mul_inv_cancel₀ (qC_ne_zero κ)) (len m k) (blockCrossing k j) :
          (MatN d (len m k))ˣ) : MatN d (len m k)) * U) ∧
      ∀ (a : Fin (m + 1)) (i : Fin k), (U : MatN d (len m k)) *
          (Complex.exp (2 * κ * (Real.pi * Complex.I) * c) •
            ((kzBraidRepOf (innerRes_fourT (permResid_pairFourT (blockPermRep d m k) c) a) κ
              (innerRes_equivariant (permResid_equivariant (blockPermRep d m k) c) a) (σ i) :
              (MatN d (len m k))ˣ) : MatN d (len m k))) =
        strandBraid (d := d) (qC κ) (qC κ)⁻¹ ⟨(k + 1) * a + i, inBlock_lt a i⟩ * U := by
  -- a rational coupling gives a root of unity
  have hirr : ∀ r : ℚ, (r : ℂ) ≠ κ := by
    rintro r rfl
    refine hκ r.den r.den_pos ?_
    have hd : (r.den : ℂ) ≠ 0 := Nat.cast_ne_zero.2 r.den_ne_zero
    have hr : (r : ℂ) * r.den = r.num := by
      rw [Rat.cast_def, div_mul_cancel₀ _ hd]
    rw [qC, ← Complex.exp_nat_mul, show (r.den : ℂ) * (2 * (r : ℂ) * (Real.pi * Complex.I)) =
      (r.num : ℂ) * (2 * Real.pi * Complex.I) by rw [← hr]; ring]
    exact Complex.exp_int_mul_two_pi_mul_I _
  obtain ⟨C, hC1, hC2⟩ := exists_conj_cable (permResid_pairFourT (blockPermRep d m k) c)
    (permResid_equivariant (blockPermRep d m k) c) κ
    (QOU.KZ.ClusterNonResonant.nonResonant_clusterSum (blockPermRep d m k) Prod.fst c κ hirr)
  obtain ⟨V, hV⟩ := kz_conj_jimboN_complex_σ (d := d) (m := len m k) c κ hκ
  set s : ℂˣ := Units.mk0 (Complex.exp (2 * κ * (Real.pi * Complex.I) * c)) (Complex.exp_ne_zero _)
    with hs
  set θ := kzBraidRepOf (m := len m k)
    (strands_fourT (permResid_pairFourT (blockPermRep d m k) c)) κ
    (strands_equivariant (permResid_equivariant (blockPermRep d m k) c)) with hθ
  have hkz : θ = kzBraidRep (permRepN (R := ℂ) (d := d) (k := (m + 1) * (k + 1))) κ c :=
    kzBraidRepOf_congr (n := len m k) strandRep_blockPermRep (strands_blockPermRep c) _
      (kzResidue_fourT _ c) _ (permResid_equivariant _ c) κ
  have hgen : ∀ j, (V : MatN d (len m k)) * ((s : ℂ) • ((θ (σ j) : (MatN d (len m k))ˣ) :
      MatN d (len m k))) = ((jimboBraid (d := d) (mul_inv_cancel₀ (qC_ne_zero κ)) (len m k) (σ j) :
        (MatN d (len m k))ˣ) : MatN d (len m k)) * V := fun j => by
    rw [jimboBraid_σ, hkz]; exact hV j
  have hall := twist_intertwine s V hgen
  have hstep : ∀ (β : BraidGroup (len m k)) (g : (MatN d (len m k))ˣ) (z : ℂ),
      θ β = C * g * C⁻¹ → ((s ^ (Multiplicative.toAdd (exponentSum _ β)) : ℂˣ) : ℂ) = z →
      ((V * C : (MatN d (len m k))ˣ) : MatN d (len m k)) * (z • (g : MatN d (len m k))) =
        ((jimboBraid (d := d) (mul_inv_cancel₀ (qC_ne_zero κ)) (len m k) β :
          (MatN d (len m k))ˣ) : MatN d (len m k)) * ((V * C : (MatN d (len m k))ˣ) :
          MatN d (len m k)) := fun β g z h hz => by
    have h1 := hall β
    rw [hz, h] at h1
    rw [Units.val_mul, ← mul_assoc, ← h1, Units.val_mul, Units.val_mul]
    simp only [mul_smul_comm, smul_mul_assoc, mul_assoc, Units.inv_mul, mul_one]
  refine ⟨V * C, fun j => ?_, fun a i => ?_⟩
  · refine hstep _ _ _ (hC1 j) ?_
    rw [exponentSum_blockCrossing, toAdd_ofAdd, zpow_natCast, Units.val_pow_eq_pow_val]
    rfl
  · refine (hstep _ _ _ (hC2 a i) ?_).trans ?_
    · rw [inBlock, exponentSum_gen (inBlock_lt a i), toAdd_ofAdd, zpow_one]; rfl
    · rw [inBlock, gen, dif_pos (inBlock_lt a i), jimboBraid_σ]

end KZHolonomy.Cabling
