import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GhostMonodromy
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzBlockAlg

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

So one operator `U` cuts out, at each point, any submodule of any tensor power, of different degrees at different points.

*Proof.* As for `kzBlock_conj_alg`, with the monodromy of `ghost_kz_conj` for the single strands. The collision is
non-resonant (`Sites.sRes_nonResonant`). In one cluster the monodromy and the projections `realE` generate all operators
`x` on `(ℂ^d)^{⊗r}`, because the monodromy on the first `r` strands is the one on `(ℂ^d)^{⊗r}`, which generates
`End_{𝔤𝔩_d}` (`kzAlg_eq`). ∎

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987), Thm 1.2.8, §2.2.
-- Ref: [drinfeld1990] V. G. Drinfeld, Quasi-Hopf algebras, Leningrad Math. J. 1 (1990).

Archimedean step: T3 `ghost_inner_eq`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands

variable {d m k : ℕ} (c : ℂ)

attribute [local instance] matNNormedRing matNNormedAlgebra

/-- The projections onto the real words, for strands numbered by blocks. -/
noncomputable def realPair (d m k : ℕ) (x : Fin (m + 1) × Fin (k + 1)) : MatN (d + 1) (len m k) :=
  realN d (len m k) (finProdFinEquiv x)

theorem sites_realPair : Sites (blockPermRep (d + 1) m k) (realPair d m k) where
  idem x := sites_realN.idem _
  comm x y := sites_realN.comm _ _
  perm π x := (sites_realN.perm _ _).trans (by
    change realN d (len m k) (finProdFinEquiv (π (finProdFinEquiv.symm (finProdFinEquiv x)))) * _ = _
    rw [Equiv.symm_apply_apply]; rfl)

/-- The residues of the strands, numbered by blocks. -/
noncomputable def pairRes (d m k : ℕ) (c : ℂ) := sRes (blockPermRep (d + 1) m k) (realPair d m k) c

theorem pairRes_equivariant : Equivariant (blockPermRep (d + 1) m k) (pairRes d m k c) :=
  sites_realPair.sRes_equivariant c

theorem pairRes_fourT : PairFourT (pairRes d m k c) := sites_realPair.sRes_pairFourT c

/-- **The KZ monodromy of `m+1` points with the module `M = U^{⊗(k+1)}` at each.** -/
noncomputable def clusterKZ (d m k : ℕ) (c κ : ℂ) : BraidGroup m →* (MatN (d + 1) (len m k))ˣ :=
  kzBraidRepOf (blockSum_fourT (pairRes_fourT c)) κ (blockSum_equivariant (pairRes_equivariant c))

theorem strands_pairRes : strands (pairRes d m k c) = ghostRes d (len m k) c := by
  funext x y
  change (permRepN (finProdFinEquiv.permCongr (Equiv.swap (finProdFinEquiv.symm x) (finProdFinEquiv.symm y))) :
    MatN (d + 1) (len m k)) * (realN d _ (finProdFinEquiv (finProdFinEquiv.symm x)) *
      realN d _ (finProdFinEquiv (finProdFinEquiv.symm y))) - c • (realN d _ (finProdFinEquiv (finProdFinEquiv.symm x)) *
        realN d _ (finProdFinEquiv (finProdFinEquiv.symm y))) = _
  rw [Equiv.apply_symm_apply, Equiv.apply_symm_apply]
  refine congrArg (· * _ - _) (congrArg permRepN ?_)
  rw [Equiv.permCongr_def, Equiv.symm_trans_swap_trans, Equiv.apply_symm_apply, Equiv.apply_symm_apply]

theorem onBlock_realN (a : Fin (m + 1)) (s : Fin (k + 1)) :
    onBlock (d + 1) m k a (realN d k s) = realN d (len m k) (blockSites m k a s) :=
  (endOf ℂ (d + 1) (len m k + 1)).injective (by
    rw [onBlock, endOf_siteHom, endOf_realN, endOf_realN, siteEnd_realE])

/-- The monodromy of the strands of block `a` is the monodromy on `M`, acting on block `a`. -/
theorem ghost_inner_eq (κ : ℂ) (a : Fin (m + 1)) (β : BraidGroup k) :
    ((kzBraidRepOf (innerRes_fourT (pairRes_fourT (d := d) (m := m) (k := k) c) a) κ
      (innerRes_equivariant (pairRes_equivariant c) a) β : (MatN (d + 1) (len m k))ˣ) : MatN (d + 1) (len m k)) =
        onBlock (d + 1) m k a ((ghostKZ d k c κ β : (MatN (d + 1) k)ˣ) : MatN (d + 1) k) := by
  refine kzBraidRepOf_map (onBlock (d + 1) m k a) (onBlock (d + 1) m k a).toLinearMap.continuous_of_finiteDimensional
    (fun s t => ?_) (fun τ => ?_) (ghostRes_fourT c) _ (ghostRes_equivariant c) _ κ β
  · change (permRepN (finProdFinEquiv.permCongr (Equiv.swap (a, s) (a, t))) : MatN (d + 1) (len m k)) *
      (realN d _ (blockSites m k a s) * realN d _ (blockSites m k a t)) -
        c • (realN d _ (blockSites m k a s) * realN d _ (blockSites m k a t)) =
      onBlock (d + 1) m k a (permRepN (Equiv.swap s t) * (realN d k s * realN d k t) - c • (realN d k s * realN d k t))
    rw [map_sub, map_smul, map_mul, map_mul, onBlock_perm, onBlock_realN, onBlock_realN, innerPermAt_swap]
    rfl
  · rw [onBlock_perm]
    exact congrArg permRepN (Equiv.ext fun x => by
      change finProdFinEquiv (finProdFinEquiv.symm (innerPermAt a τ (finProdFinEquiv (finProdFinEquiv.symm x)))) = _
      rw [Equiv.apply_symm_apply, Equiv.apply_symm_apply])

/-- Conjugation by a unit. -/
noncomputable def conjBy {A : Type*} [Ring A] [Algebra ℂ A] (U : Aˣ) : A ≃ₐ[ℂ] A :=
  MulSemiringAction.toAlgEquiv ℂ A (ConjAct.toConjAct U)

theorem conjBy_eq_iff {A : Type*} [Ring A] [Algebra ℂ A] (U : Aˣ) {x y : A} : conjBy U x = y ↔ (U : A) * x = y * U := by
  rw [show conjBy U x = U * x * ↑U⁻¹ from ConjAct.units_smul_def _ _]
  exact Units.mul_inv_eq_iff_eq_mul U

/-- On the first `r+1` strands, the monodromy on `M` is the monodromy on `(ℂ^d)^{⊗(r+1)}`. -/
theorem ghostKZ_first {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) {r : ℕ} (h : r ≤ k) (i : Fin r)
    (φ : Tensor ℂ d (r + 1)) :
    endOf ℂ (d + 1) (k + 1) (ghostKZ d k c κ (σ (Fin.castLE h i)) : (MatN (d + 1) k)ˣ) (inn ℂ (firstSites h) φ) =
      inn ℂ (firstSites h) (endOf ℂ d (r + 1) (kzBraidRep permRepN κ c (σ i) : (MatN d r)ˣ) φ) := by
  choose V hV using fun r => exists_isKZJimbo hκ c d r
  obtain ⟨W, hW, -, hW'⟩ := ghost_kz_conj V hV k
  have hinj : Function.Injective (W : Module.End ℂ (Tensor ℂ (d + 1) (k + 1))) := fun x y hxy => by
    have := congrArg ((W⁻¹ : (Module.End ℂ (Tensor ℂ (d + 1) (k + 1)))ˣ) : Module.End ℂ (Tensor ℂ (d + 1) (k + 1))) hxy
    rwa [← Module.End.mul_apply, ← Module.End.mul_apply, Units.inv_mul] at this
  refine hinj ?_
  have h1 := LinearMap.congr_fun (hW (Fin.castLE h i)) (inn ℂ (firstSites h) φ)
  rw [Module.End.mul_apply, Module.End.mul_apply, hW'] at h1
  rw [h1, hW', gBraid_inn_real (firstSites h) _ _ _ (i := i) rfl rfl, braidEnd, ← map_smul,
    ← Module.End.mul_apply, ← Module.End.mul_apply, ← map_mul, ← map_mul, hV r i]

/-- **In one cluster.** Two algebra maps on `End(M)` that agree on the monodromy and on the projections `realE` agree on
every `x ∈ End_{𝔤𝔩_d}((ℂ^d)^{⊗(r+1)})`. -/
theorem eq_on_cut [NeZero d] {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) {A : Type*} [Ring A] [Algebra ℂ A]
    {f g : Module.End ℂ (Tensor ℂ (d + 1) (k + 1)) →ₐ[ℂ] A}
    (h1 : ∀ i, f (endOf ℂ (d + 1) (k + 1) (ghostKZ d k c κ (σ i) : (MatN (d + 1) k)ˣ)) =
      g (endOf ℂ (d + 1) (k + 1) (ghostKZ d k c κ (σ i) : (MatN (d + 1) k)ˣ)))
    (h2 : ∀ x, f (realE ℂ d x) = g (realE ℂ d x)) {r : ℕ} (h : r ≤ k) {x : MatN d r} (hx : x ∈ flipAlg d r) :
    f (cut (firstSites h) (endOf ℂ d (r + 1) x)) = g (cut (firstSites h) (endOf ℂ d (r + 1) x)) := by
  have hone : f (cut (firstSites h) (1 : Module.End ℂ (Tensor ℂ d (r + 1)))) =
      g (cut (firstSites h) (1 : Module.End ℂ (Tensor ℂ d (r + 1)))) := by
    have : Set.EqOn f g (Algebra.adjoin ℂ (Set.range (realE (n := k + 1) ℂ d))) :=
      AlgHom.eqOn_adjoin_iff.2 (by rintro _ ⟨x, rfl⟩; exact h2 x)
    exact this (cut_one_mem _)
  rw [← kzAlg_eq κ c hκ] at hx
  induction hx using Algebra.adjoin_induction with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx
    rw [← mul_one (endOf ℂ d (r + 1) _), ← mul_cut _ (ghostKZ_first c hκ h i), map_mul, map_mul, h1, hone]
  | algebraMap c =>
    rw [AlgEquiv.commutes, Algebra.algebraMap_eq_smul_one, map_smul, map_smul, map_smul, hone]
  | add x y _ _ hx hy => rw [map_add, map_add, map_add, map_add, hx, hy]
  | mul x y _ _ hx hy => rw [map_mul, cut_mul, map_mul, map_mul, hx, hy]

/-- An operator on `M`, acting at the point `a`. -/
noncomputable abbrev atPoint (d m k : ℕ) (a : Fin (m + 1)) :
    Module.End ℂ (Tensor ℂ (d + 1) (k + 1)) →ₐ[ℂ] Module.End ℂ (Tensor ℂ (d + 1) (len m k + 1)) :=
  siteEnd (blockSites m k a)

variable {c} in
/-- The collision of the clusters is non-resonant. -/
theorem nonResonant_pairRes {κ : ℂ} (hc : ∃ r : ℚ, (r : ℂ) = c) (hκ : GenericParameter.NotRootOfUnity (qC κ)) :
    QOU.KZ.FuchsianFormal.NonResonant (κ • clusterSum Prod.fst (pairRes d m k c)) := by
  obtain ⟨c, rfl⟩ := hc
  refine sites_realPair.sRes_nonResonant Prod.fst κ (c : ℂ)
    ((AddMonoidHom.mulLeft κ).comp (algebraMap ℚ ℂ).toAddMonoidHom).range ⟨1, by simp⟩ ⟨c, rfl⟩ ?_
  rintro n _ ⟨r, rfl⟩ hn
  refine isUnit_iff_ne_zero.2 fun h0 => ?_
  have h1 : (n : ℂ) = κ * r := sub_eq_zero.1 h0
  have hn' : (n : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hn.ne'
  have hu := isUnit_sub_of_notRoot hκ (n * r.den) r.num (Nat.mul_pos hn r.den_pos)
  refine hu.ne_zero ?_
  rw [Nat.cast_mul, h1, mul_assoc, ← Rat.cast_natCast (α := ℂ) r.den, ← Rat.cast_mul, Rat.mul_den_eq_num, Rat.cast_intCast,
    mul_comm, sub_self]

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
      ∀ (a : Fin (m + 1)) (r : ℕ) (h : r ≤ k), ∀ x ∈ flipAlg d r,
        (U : Module.End ℂ (Tensor ℂ (d + 1) (len m k + 1))) *
            atPoint d m k a (cut (firstSites h) (endOf ℂ d (r + 1) x)) =
          atPoint d m k a (cut (firstSites h) (endOf ℂ d (r + 1) (conj (V r) x))) * U := by
  let E := endOf ℂ (d + 1) (len m k + 1)
  obtain ⟨C, hC1, hC2, hC3⟩ := exists_conj_cable (pairRes_fourT (d := d) (m := m) (k := k) c) (pairRes_equivariant c) κ
    (nonResonant_pairRes hc hκ)
  have hkz : kzBraidRepOf (m := len m k) (strands_fourT (pairRes_fourT c)) κ (strands_equivariant (pairRes_equivariant c)) =
      ghostKZ d (len m k) c κ :=
    kzBraidRepOf_congr (n := len m k) (strandRep_pairRep _) (strands_pairRes c) _ (ghostRes_fourT c) _ (ghostRes_equivariant c) κ
  rw [hkz] at hC1 hC2
  obtain ⟨W, hW1, hW2, -⟩ := ghost_kz_conj V hV (len m k)
  obtain ⟨Wb, hWb1, hWb2, hWb3⟩ := ghost_kz_conj V hV k
  let CE : (Module.End ℂ (Tensor ℂ (d + 1) (len m k + 1)))ˣ := Units.map (E : _ →* _) C
  have hCE : (CE : Module.End ℂ (Tensor ℂ (d + 1) (len m k + 1))) = E C := rfl
  have hUr : ∀ x, Commute ((W * CE : (Module.End ℂ (Tensor ℂ (d + 1) (len m k + 1)))ˣ) :
      Module.End ℂ (Tensor ℂ (d + 1) (len m k + 1))) (realE ℂ d x) := fun x => by
    rw [Units.val_mul]
    refine (hW2 x).mul_left ?_
    have := hC3 (realN d (len m k) x) fun y z => by
      have h := (sites_realPair (d := d) (m := m) (k := k)).commute_sRes c y z (finProdFinEquiv.symm x)
      rwa [realPair, Equiv.apply_symm_apply] at h
    have h2 := congrArg E this.eq
    rw [map_mul, map_mul] at h2
    rw [← endOf_realN]
    exact h2.symm
  refine ⟨W * CE, fun ρ hρ j => ?_, hUr, fun a r h x hx => ?_⟩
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
      (f := (conjBy (W * CE)).toAlgHom.comp (atPoint d m k a)) (g := (atPoint d m k a).comp (conjBy Wb).toAlgHom)
      (fun i => (conjBy_eq_iff _).2 ?_) (fun s => (conjBy_eq_iff _).2 ?_) h hx
    · have h1 := (conjBy_eq_iff _).1 key
      refine h1.trans (congrArg (fun y => atPoint d m k a y * _) ((conjBy_eq_iff _).2 ?_))
      have h2 : Commute (Wb : Module.End ℂ (Tensor ℂ (d + 1) (k + 1))) (cut (firstSites h) 1) :=
        commute_cut_one _ hWb2
      rw [mul_cut _ (hWb3 r h), ← map_mul, ← mul_one (endOf ℂ d (r + 1) (conj (V r) x)), cut_mul, mul_assoc, ← h2.eq,
        mul_cut _ (hWb3 r h), mul_one, ← cut_mul, ← map_mul, conj_mul]
    · change ((W * CE : (Module.End ℂ _)ˣ) : Module.End ℂ _) * atPoint d m k a _ = atPoint d m k a (conjBy Wb _) * _
      rw [show conjBy Wb _ = _ from (conjBy_eq_iff _).2 (hWb1 i)]
      have hi := inBlock_lt (m := m) a i
      rw [siteEnd_gBraid (j := ⟨(k + 1) * a + i, hi⟩) (blockSites m k a) _ _ _
        (Fin.ext (by simp [blockSites, finProdFinEquiv, add_comm]))
        (Fin.ext (by simp [blockSites, finProdFinEquiv]; ring)), ← endOf_siteHom]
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
      exact h5
    · change ((W * CE : (Module.End ℂ _)ˣ) : Module.End ℂ _) * atPoint d m k a _ = atPoint d m k a (conjBy Wb _) * _
      rw [show conjBy Wb _ = _ from (conjBy_eq_iff _).2 (hWb2 s), atPoint, siteEnd_realE]
      exact hUr _

end KZHolonomy.Cabling
