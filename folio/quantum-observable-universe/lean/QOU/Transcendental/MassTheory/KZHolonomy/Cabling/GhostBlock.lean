import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.CableMonodromy
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzBraidRepOfCongr
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GhostInnerEq
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.EqOnCut
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.NonResonantPairRes

/-!
# Drinfeld–Kohno for clusters of different sizes

Put `M = U^{⊗(k+1)}`, `U = ℂ^d ⊕ ℂ`, at each of `m+1` points. It contains `(ℂ^d)^{⊗r}` for every `r ≤ k+1`: the words
whose first `r` letters are real and whose other letters are trivial.

The residues of the strands are `(P_{xy} − c) p_x p_y`, with `c` rational; `c = 1/d` gives the Casimir tensor of `𝔰𝔩_d`.

**`ghostBlock_conj`**: let `q = e^{2πiκ}` be not a root of unity, and for each `r` let `V_r` carry the KZ monodromy on
`(ℂ^d)^{⊗r}` to Jimbo's representation. One invertible `U` on `M^{⊗(m+1)}`

* carries the KZ monodromy of the `m+1` points to the cable crossings of the braiding `gBraid`;
* satisfies `U x_a = (V_r x V_r⁻¹)_a U` for every block `a`, every `r` and every `x ∈ End_{𝔤𝔩_d}((ℂ^d)^{⊗r})`, where
  `x_a` acts on `(ℂ^d)^{⊗r} ⊂ M` at the point `a`.

If the `V_r` preserve contents, `U` commutes with the number of letters `l`, for every `l`. So one operator `U` cuts out, at each point, any submodule of any tensor power, of different degrees at different points.

*Proof.* As for `kzBlock_conj_alg`, with the monodromy of `ghost_kz_conj` for the single strands. The collision is
non-resonant (`Sites.sRes_nonResonant`). In one cluster the monodromy and the projections `realE` generate all operators
`x` on `(ℂ^d)^{⊗r}`, because the monodromy on the first `r` strands is the one on `(ℂ^d)^{⊗r}`, which generates
`End_{𝔤𝔩_d}` (`kzAlg_eq`). ∎

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987), Thm 1.2.8, §2.2.
-- Ref: [drinfeld1990] V. G. Drinfeld, Quasi-Hopf algebras, Leningrad Math. J. 1 (1990).

Archimedean step: T3 `ghostBlock_conj`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {d m k : ℕ} (c : ℂ)

/-- **The KZ monodromy of `m+1` points with the module `M = U^{⊗(k+1)}` at each.** -/
noncomputable def clusterKZ (d m k : ℕ) (c κ : ℂ) : BraidGroup m →* (MatN (d + 1) (len m k))ˣ :=
  kzBraidRepOf (blockSum_fourT (pairRes_fourT c)) κ (blockSum_equivariant (pairRes_equivariant c))

/-- **Drinfeld–Kohno for clusters of different sizes.** -/
theorem ghostBlock_conj [NeZero d] {κ : ℂ} (hc : ∃ r : ℚ, (r : ℂ) = c) (hκ : GenericParameter.NotRootOfUnity (qC κ)) (V : ∀ r, (MatN d r)ˣ)
    (hV : ∀ r, IsKZJimbo c κ (V r)) (m k : ℕ) :
    ∃ U : (Module.End ℂ (Tensor ℂ (d + 1) (len m k + 1)))ˣ,
      (∀ ρ : BraidGroup (len m k) →* (Module.End ℂ (Tensor ℂ (d + 1) (len m k + 1)))ˣ,
        (∀ i, (ρ (σ i) : Module.End ℂ (Tensor ℂ (d + 1) (len m k + 1))) = gBraid (shiftC c κ) (qC κ) (qC κ)⁻¹ i) →
        ∀ j : Fin m, (U : Module.End ℂ (Tensor ℂ (d + 1) (len m k + 1))) *
            endOf ℂ (d + 1) (len m k + 1) (clusterKZ d m k c κ (σ j) : (MatN (d + 1) (len m k))ˣ) =
          ρ (blockCrossing k j) * U) ∧
      (∀ x, Commute (U : Module.End ℂ (Tensor ℂ (d + 1) (len m k + 1))) (realE ℂ d x)) ∧
      (∀ (a : Fin (m + 1)) (r : ℕ) (h : r ≤ k), ∀ x ∈ flipAlg ℂ d r,
        (U : Module.End ℂ (Tensor ℂ (d + 1) (len m k + 1))) *
            atPoint (d + 1) m k a (cut (firstSites h) (endOf ℂ d (r + 1) x)) =
          atPoint (d + 1) m k a (cut (firstSites h) (endOf ℂ d (r + 1) (conj ℂ (V r) x))) * U) ∧
      ((∀ r, (V r : MatN d r) ∈ contentAlg ℂ d r) → ∀ l : Fin d,
        Commute (U : Module.End ℂ (Tensor ℂ (d + 1) (len m k + 1))) (tot (len m k + 1) l.castSucc l.castSucc)) := by
  let E := endOf ℂ (d + 1) (len m k + 1)
  obtain ⟨C, hC1, hC2, hC3⟩ := exists_conj_cable (pairRes_fourT (d := d) (m := m) (k := k) c) (pairRes_equivariant c) κ
    (nonResonant_pairRes hc hκ)
  have hkz : kzBraidRepOf (m := len m k) (strands_fourT (pairRes_fourT c)) κ (strands_equivariant (pairRes_equivariant c)) =
      ghostKZ d (len m k) c κ :=
    kzBraidRepOf_congr (n := len m k) (strandRep_pairRep _) (strands_pairRes c) _ (ghostRes_fourT c) _ (ghostRes_equivariant c) κ
  rw [hkz] at hC1 hC2
  obtain ⟨W, hW1, hW2, -, hW4⟩ := ghost_kz_conj V hV (len m k)
  obtain ⟨Wb, hWb1, hWb2, hWb3, -⟩ := ghost_kz_conj V hV k
  let CE : (Module.End ℂ (Tensor ℂ (d + 1) (len m k + 1)))ˣ := Units.map (E : _ →* _) C
  have hCE : (CE : Module.End ℂ (Tensor ℂ (d + 1) (len m k + 1))) = E C := rfl
  have hUr : ∀ x, Commute ((W * CE : (Module.End ℂ (Tensor ℂ (d + 1) (len m k + 1)))ˣ) :
      Module.End ℂ (Tensor ℂ (d + 1) (len m k + 1))) (realE ℂ d x) := fun x => by
    rw [Units.val_mul]
    refine (hW2 x).mul_left ?_
    have := hC3 (realN ℂ d (len m k) x) fun y z => by
      have h := (sites_realPair (R := ℂ) (d := d) (m := m) (k := k)).commute_sRes c y z (finProdFinEquiv.symm x)
      rwa [realPair, Equiv.apply_symm_apply] at h
    have h2 := congrArg E this.eq
    rw [map_mul, map_mul] at h2
    rw [← endOf_realN]
    exact h2.symm
  refine ⟨W * CE, fun ρ hρ j => ?_, hUr, fun a r h x hx => ?_, fun hc l => ?_⟩
  · have hall : (MulAut.conj W).toMonoidHom.comp ((Units.map (E : _ →* _)).comp (ghostKZ d (len m k) c κ)) = ρ :=
      PresentedGroup.ext fun i => Units.ext (by
        change (W * E (ghostKZ d (len m k) c κ (σ i) : (MatN (d + 1) (len m k))ˣ) * ↑W⁻¹) = ρ (σ i)
        rw [hW1, Units.mul_inv_cancel_right, hρ])
    have h1 : W * Units.map (E : _ →* _) (ghostKZ d (len m k) c κ (blockCrossing k j)) * W⁻¹ = ρ (blockCrossing k j) :=
      DFunLike.congr_fun hall _
    rw [hC1 j, map_mul, map_mul, map_inv] at h1
    have h2 : W * CE * Units.map (E : _ →* _) (clusterKZ d m k c κ (σ j)) = ρ (blockCrossing k j) * (W * CE) := by
      rw [← h1]
      change _ = W * (CE * Units.map (E : _ →* _) (clusterKZ d m k c κ (σ j)) * CE⁻¹) * W⁻¹ * (W * CE)
      group
    exact congrArg Units.val h2
  · have key := eq_on_cut c hκ
      (f := (conj ℂ (W * CE)).toAlgHom.comp (atPoint (d + 1) m k a)) (g := (atPoint (d + 1) m k a).comp (conj ℂ Wb).toAlgHom)
      (fun i => (conj_eq_iff (R := ℂ) _).2 ?_) (fun s => (conj_eq_iff (R := ℂ) _).2 ?_) h hx
    · have h1 := (conj_eq_iff (R := ℂ) _).1 key
      refine h1.trans (congrArg (fun y => atPoint (d + 1) m k a y * _) ((conj_eq_iff (R := ℂ) _).2 ?_))
      have h2 : Commute (Wb : Module.End ℂ (Tensor ℂ (d + 1) (k + 1))) (cut (firstSites h) 1) :=
        commute_cut_one _ hWb2
      rw [mul_cut _ (hWb3 r h), ← map_mul, ← mul_one (endOf ℂ d (r + 1) (conj ℂ (V r) x)), cut_mul, mul_assoc, ← h2.eq,
        mul_cut _ (hWb3 r h), mul_one, ← cut_mul, ← map_mul, conj_mul]
    · change ((W * CE : (Module.End ℂ _)ˣ) : Module.End ℂ _) * atPoint (d + 1) m k a _ = atPoint (d + 1) m k a (conj ℂ Wb _) * _
      rw [show conj ℂ Wb _ = _ from (conj_eq_iff (R := ℂ) _).2 (hWb1 i)]
      have hi := inBlock_lt (m := m) a i
      rw [siteEnd_gBraid (j := ⟨(k + 1) * a + i, hi⟩) (blockSites m k a) _ _ _
        (Fin.ext (by simp [blockSites, finProdFinEquiv, add_comm]))
        (Fin.ext (by simp [blockSites, finProdFinEquiv]; ring))]
      have h2 := hC2 a i
      rw [inBlock, gen, dif_pos hi] at h2
      have h3 := hW1 ⟨(k + 1) * a + i, hi⟩
      rw [h2, Units.val_mul, Units.val_mul, ghost_inner_eq, map_mul, map_mul] at h3
      have h4 : endOf ℂ (d + 1) (len m k + 1) ((C⁻¹ : (MatN (d + 1) (len m k))ˣ) : MatN (d + 1) (len m k)) *
          endOf ℂ (d + 1) (len m k + 1) C = 1 := by
        rw [← map_mul, Units.inv_mul, map_one]
      have h5 := congrArg (· * endOf ℂ (d + 1) (len m k + 1) C) h3
      simp only [mul_assoc, h4, mul_one] at h5
      rw [Units.val_mul, hCE, mul_assoc]
      exact (congrArg (fun y => _ * (_ * y)) (endOf_siteHom (blockSites m k a) _).symm).trans h5
    · change ((W * CE : (Module.End ℂ _)ˣ) : Module.End ℂ _) * atPoint (d + 1) m k a _ = atPoint (d + 1) m k a (conj ℂ Wb _) * _
      rw [show conj ℂ Wb _ = _ from (conj_eq_iff (R := ℂ) _).2 (hWb2 s), atPoint, siteEnd_realE]
      exact hUr _
  · rw [Units.val_mul, hCE]
    refine (hW4 hc l).mul_left ?_
    have h2 := congrArg E (hC3 _ fun y z => commute_tot_pairRes c l.castSucc y z).eq
    rw [map_mul, map_mul, AlgEquiv.apply_symm_apply] at h2
    exact h2.symm

end KZHolonomy.Cabling
