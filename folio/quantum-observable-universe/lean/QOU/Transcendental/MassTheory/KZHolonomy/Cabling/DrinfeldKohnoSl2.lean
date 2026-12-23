import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ClusterRMatrix
import BraidKnotOctonion.Sl2ToWeightModule

/-!
# The Drinfeld–Kohno theorem for every finite-dimensional `𝔰𝔩₂`-module

Let `ρ` be any `𝔰𝔩₂`-module on `V = ℂ^D`, with operators `e, f, h`, and let `q = e^{2πiκ}` be not a root of unity.

**`drinfeld_kohno`**: there is one `U_q(𝔰𝔩₂)`-module `τ` on the same space `V`, with the same weight spaces, such
that for every `m` the monodromy representation of the KZ equation

  `dΦ = κ Σ_{a ≠ b} Ω_{ab} dz_a / (z_a − z_b) Φ`,  `Ω = ½ h ⊗ h + e ⊗ f + f ⊗ e`,

on `V^{⊗(m+1)}` is conjugate to the representation `σ_j ↦ P_j R_{j,j+1}` given by the universal R-matrix of `U_q(𝔰𝔩₂)`
on `τ`. No scalar factor is needed, and `V` need not be simple. `drinfeld_kohno_sl2` is the same for a module given with
its weight projections; every module has them (`Sl2Mod.Rep.toQWt`), because `h` is diagonalisable with integer
eigenvalues.

*Proof.* `V` is a sum of pieces, each cut out of a tensor power `(ℂ²)^{⊗r}` by an element `y` of the group algebra of
the symmetric group (`exists_pieces`). All these powers sit in one module `M = (V₁ ⊕ V₀)^{⊗(k+1)}`. One operator `U`
carries the monodromy on `M^{⊗(m+1)}` to the braiding of clusters of strands, and carries `y` at any point to a
conjugate `v y v⁻¹` in Jimbo's algebra (`ghostBlock_conj`). Such an element commutes with `U_q(𝔰𝔩₂)`, so it cuts a
module `τ` out of `M` (`corner`), on the space `V`. The braiding of the clusters is the R-matrix of `M`
(`map_blockCrossing`), and it restricts to the R-matrix of `τ` (`pt_pairR`). Glue `U` over the choices of a piece at
each point (`glued`). ∎

-- Ref: [kassel1995] C. Kassel, Quantum Groups, Thm XIX.4.1.
-- Ref: [drinfeld1990] V. G. Drinfeld, Quasi-Hopf algebras, Leningrad Math. J. 1 (1990).
-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987).

Archimedean step: T3 `drinfeld_kohno_sl2`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid QOU.HeckeTemperleyLieb.BraidedStrandAction
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.SiteFamily
open QOU.SchurWeyl.SymPowerModel QOU.SchurWeyl.ModulePieces QOU.SchurWeyl.WeightCorner QOU.SchurWeyl.CasimirSites
open QOU.SchurWeyl.ClusterAssembly QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QuantumWeight

variable {D m k p : ℕ}

/-- **The braiding `P_j R_{j,j+1}` of a `U_q(𝔰𝔩₂)`-module `τ` on `V^{⊗(m+1)}`.** -/
noncomputable def braidR {s si : ℂ} {hsi : s * si = 1} (τ : WtRep hsi (Module.End ℂ (Tensor ℂ D 1))) (N : ℕ) (j : Fin m) :
    Module.End ℂ (Tensor ℂ D (m + 1)) :=
  permE ℂ D (adjSwap j) * pairHom (one j.castSucc) (one j.succ) (disj_one (castSucc_ne_succ j)) (rmat τ τ N)

theorem braidR_eq_of_le {s si : ℂ} {hsi : s * si = 1} {τ : WtRep hsi (Module.End ℂ (Tensor ℂ D 1))} {N N' : ℕ}
    (h : τ.Nil N) (hN : N ≤ N') (j : Fin m) : braidR τ N' j = braidR τ N j := by
  rw [braidR, braidR, rmat_eq_of_le _ _ hN (Or.inl h.1)]

/-- The pieces of the quantum module in `M`: they are maps of `U_q(𝔰𝔩₂)`-modules, so they intertwine the braidings. -/
theorem braidR_pt {κ : ℂ} {τ : WtRep (sC_mul κ) (Module.End ℂ (Tensor ℂ D 1))} (N : ℕ) (j : Fin m)
    (I : Fin (m + 1) → (Tensor ℂ 3 (k + 1) →ₗ[ℂ] Tensor ℂ D 1))
    (hI : ∀ a, IsWtHom (powWt (ghostWt (sC_mul κ)) k) τ (I a)) :
    braidR τ N j ∘ₗ pt (blockSites m k) one I = pt (blockSites m k) one (fun a => I (adjSwap j a)) ∘ₗ
      ((permE ℂ 3 (outerPerm (k := k) (adjSwap j)) : Module.End ℂ (Tensor ℂ 3 (len m k + 1))) *
        clusterR κ N (castSucc_ne_succ j)) := by
  refine comp_square (pt_pairR (isSplit_blockSites m k) (isSplit_one _) I _ _ hI N) ?_
  refine (permE_pt (adjSwap j) (g' := adjSwap j) (fun a s => ?_) (fun a s => rfl) I).trans
    (by rw [adjSwap, Equiv.symm_swap]; rfl)
  change finProdFinEquiv (Equiv.prodCongr (adjSwap j) (Equiv.refl _) (finProdFinEquiv.symm (finProdFinEquiv (a, s)))) = _
  rw [Equiv.symm_apply_apply]; rfl

/-- The Drinfeld–Kohno theorem for a module of `𝔰𝔩₂` with its weight projections. -/
theorem drinfeld_kohno_sl2 (ρ : QWt (1 : ℂˣ) a1 (fun _ => 1) (Module.End ℂ (Tensor ℂ D 1))) {κ : ℂ}
    (hκ : GenericParameter.NotRootOfUnity (qC κ)) :
    ∃ τ : WtRep (sC_mul κ) (Module.End ℂ (Tensor ℂ D 1)), (∀ a : ℤ, τ.P a = ρ.P fun _ => a) ∧
      ∃ N, τ.Nil N ∧ ∀ m : ℕ, ∃ Φ : (Module.End ℂ (Tensor ℂ D (m + 1)))ˣ, ∀ j : Fin m,
        (Φ : Module.End ℂ (Tensor ℂ D (m + 1))) * endOf ℂ D (m + 1) (moduleKZ ρ κ m (σ j) : (MatN D m)ˣ) =
          braidR τ N j * Φ := by
  obtain ⟨p, P, horth, hsum⟩ := exists_pieces ρ
  let K := Finset.univ.sup fun s => (P s).r
  have hr : ∀ s, (P s).r ≤ K := fun s => Finset.le_sup (f := fun s => (P s).r) (Finset.mem_univ s)
  choose V hV hVc using fun r => exists_weight_isKZJimbo hκ (⅟2 : ℂ) 2 r
  choose x hx hxy using fun s => exists_flip (P s).mem
  -- `v_s`, and the pieces of the classical module and of the quantum module
  let v : ∀ s, Tensor ℂ 2 ((P s).r + 1) →ₗ[ℂ] Tensor ℂ 2 ((P s).r + 1) := fun s => endOf ℂ 2 ((P s).r + 1) (V (P s).r)
  let w : ∀ s, Tensor ℂ 2 ((P s).r + 1) →ₗ[ℂ] Tensor ℂ 2 ((P s).r + 1) := fun s =>
    endOf ℂ 2 ((P s).r + 1) (↑(V (P s).r)⁻¹ : MatN 2 (P s).r)
  have hvv : ∀ s, w s ∘ₗ v s = LinearMap.id := fun s => by
    change endOf ℂ 2 ((P s).r + 1) (↑(V (P s).r)⁻¹ : MatN 2 (P s).r) * endOf ℂ 2 ((P s).r + 1) (V (P s).r) = 1
    rw [← map_mul, Units.inv_mul, map_one]
  let J : Fin p → (Tensor ℂ D 1 →ₗ[ℂ] Tensor ℂ 3 (K + 1)) := fun s => inn ℂ (firstSites (hr s)) ∘ₗ (P s).J
  let I : Fin p → (Tensor ℂ 3 (K + 1) →ₗ[ℂ] Tensor ℂ D 1) := fun s => (P s).I ∘ₗ out ℂ (firstSites (hr s))
  let J' : Fin p → (Tensor ℂ D 1 →ₗ[ℂ] Tensor ℂ 3 (K + 1)) := fun s =>
    inn ℂ (firstSites (hr s)) ∘ₗ v s ∘ₗ (P s).J
  let I' : Fin p → (Tensor ℂ 3 (K + 1) →ₗ[ℂ] Tensor ℂ D 1) := fun s =>
    (P s).I ∘ₗ w s ∘ₗ out ℂ (firstSites (hr s))
  let y : Fin p → Module.End ℂ (Tensor ℂ 3 (K + 1)) := fun s => cut (firstSites (hr s)) (P s).y
  let z : Fin p → Module.End ℂ (Tensor ℂ 3 (K + 1)) := fun s =>
    cut (firstSites (hr s)) (endOf ℂ 2 ((P s).r + 1) (conj (V (P s).r) (x s)))
  have hoi : ∀ s, out ℂ (firstSites (hr s)) ∘ₗ inn (d := 2) ℂ (firstSites (hr s)) = LinearMap.id :=
    fun s => LinearMap.ext fun φ => out_inn _ φ
  have hIJ : ∑ s, I s ∘ₗ J s = LinearMap.id := by
    rw [← hsum]
    refine Finset.sum_congr rfl fun s _ => ?_
    change (P s).I ∘ₗ (out ℂ (firstSites (hr s)) ∘ₗ inn ℂ (firstSites (hr s))) ∘ₗ (P s).J = _
    rw [hoi, LinearMap.id_comp]
  have hyJ : ∀ s, y s ∘ₗ J s = J s := fun s => by
    change inn ℂ (firstSites (hr s)) ∘ₗ (P s).y ∘ₗ (out ℂ (firstSites (hr s)) ∘ₗ inn ℂ (firstSites (hr s))) ∘ₗ (P s).J = _
    rw [hoi, LinearMap.id_comp, (P s).yJ]
  have horth' : ∀ s t, s ≠ t → J' s ∘ₗ I' t = 0 := fun s t hst => by
    change inn ℂ (firstSites (hr s)) ∘ₗ v s ∘ₗ ((P s).J ∘ₗ (P t).I) ∘ₗ _ = 0
    rw [horth s t hst, LinearMap.zero_comp, LinearMap.comp_zero, LinearMap.comp_zero]
  have hz : ∀ s, J' s ∘ₗ I' s = z s := fun s => by
    change inn ℂ (firstSites (hr s)) ∘ₗ v s ∘ₗ ((P s).J ∘ₗ (P s).I) ∘ₗ
      w s ∘ₗ out ℂ (firstSites (hr s)) = z s
    rw [(P s).JI, ← hxy]
    change cut (firstSites (hr s)) (endOf ℂ 2 ((P s).r + 1) (V (P s).r) * (endOf ℂ 2 ((P s).r + 1) (x s) *
      endOf ℂ 2 ((P s).r + 1) (↑(V (P s).r)⁻¹ : MatN 2 (P s).r))) = _
    rw [← map_mul, ← map_mul, ← mul_assoc, ← conj_apply]
  have hsplit : Splits J' I' := by
    refine ⟨horth', ?_⟩
    rw [← hsum]
    refine Finset.sum_congr rfl fun s _ => ?_
    change (P s).I ∘ₗ w s ∘ₗ (out ℂ (firstSites (hr s)) ∘ₗ inn ℂ (firstSites (hr s))) ∘ₗ
      v s ∘ₗ (P s).J = _
    rw [hoi, LinearMap.id_comp, ← LinearMap.comp_assoc (P s).J, hvv, LinearMap.id_comp]
  -- the quantum module
  have hcom : ∀ s, Com (powWt (ghostWt (sC_mul κ)) K) (J' s ∘ₗ I' s) := fun s => by
    rw [hz]
    refine com_cut ?_ (isUnit_iff_ne_zero.2 (inv_ne_zero (show sC κ ≠ 0 from Complex.exp_ne_zero _))) _ (fun i => ?_) ?_
    · rw [sC_sq, sC_inv_sq]; exact isUnit_sub_inv (qC_ne κ) hκ
    · exact ⟨Fin.castLE (hr s) i, rfl, rfl⟩
    · rw [sC_sq, sC_inv_sq]; exact conj_mem hκ (hV _) (hx s)
  let τ := corner hsplit hcom
  obtain ⟨N, hN⟩ := τ.exists_nil
  refine ⟨τ, fun a => ?_, N, hN, fun m => ?_⟩
  · -- the weights
    change ∑ s, I' s ∘ₗ (powWt (ghostWt (sC_mul κ)) K).P a ∘ₗ J' s = _
    rw [powWt_P]
    have hs : ∀ s, I' s ∘ₗ pw lw a ∘ₗ J' s = ((P s).I ∘ₗ (P s).J) ∘ₗ ρ.P fun _ => a := fun s => by
      have h1 : (pw lw a : Module.End ℂ (Tensor ℂ 3 (K + 1))) ∘ₗ J' s = J' s ∘ₗ ρ.P fun _ => a := by
        have h2 : (pw w2 a : Module.End ℂ (Tensor ℂ 2 ((P s).r + 1))) ∘ₗ (P s).J = (P s).J ∘ₗ ρ.P fun _ => a :=
          LinearMap.ext fun u => ((P s).hJ.P (fun _ => a) u).symm
        have h3 : (pw w2 a : Module.End ℂ (Tensor ℂ 2 ((P s).r + 1))) ∘ₗ v s =
            v s ∘ₗ pw w2 a := (commute_pw (hVc (P s).r) w2 a).symm
        change (pw lw a ∘ₗ inn ℂ (firstSites (hr s))) ∘ₗ v s ∘ₗ (P s).J = _
        rw [← inn_pw, LinearMap.comp_assoc, ← LinearMap.comp_assoc (P s).J, h3, LinearMap.comp_assoc, h2]
        rfl
      have h4 : I' s ∘ₗ J' s = (P s).I ∘ₗ (P s).J := by
        change (P s).I ∘ₗ w s ∘ₗ (out ℂ (firstSites (hr s)) ∘ₗ inn ℂ (firstSites (hr s))) ∘ₗ
          v s ∘ₗ (P s).J = _
        rw [hoi, LinearMap.id_comp, ← LinearMap.comp_assoc (P s).J, hvv, LinearMap.id_comp]
      rw [h1, ← LinearMap.comp_assoc, h4]
    simp only [hs]
    rw [← sum_lcomp, hsum, LinearMap.id_comp]
  -- the conjugator
  obtain ⟨U, hU1, -, hU3⟩ := ghostBlock_conj (d := 2) (⅟2 : ℂ) ⟨1 / 2, by simp⟩ hκ V hV m K
  obtain ⟨R, hR⟩ := exists_gBraid_rep hκ 2 (len m K)
  choose Nr hNr using fun r => (powWt (ghostWt (sC_mul κ)) r).exists_nil
  let N' := (Finset.range (len m K + 1)).sup Nr + N + 1
  have hN' : ∀ r ≤ len m K, (powWt (ghostWt (sC_mul κ)) r).Nil N' := fun r h =>
    (hNr r).mono ((Finset.le_sup (f := Nr) (Finset.mem_range.2 (show r < len m K + 1 by omega))).trans (by omega))
  have hUy : ∀ (a : Fin (m + 1)) (s : Fin p), (U : Module.End ℂ (Tensor ℂ 3 (len m K + 1))) *
      siteEnd (blockSites m K a) (y s) = siteEnd (blockSites m K a) (z s) * U := fun a s => by
    have h := hU3 a (P s).r (hr s) (x s) (hx s)
    rwa [hxy] at h
  obtain ⟨Φ, hΦ⟩ := isUnit_glued (isSplit_one (m + 1)) (isSplit_blockSites m K) hIJ hyJ horth' hz U hUy
  refine ⟨Φ, fun j => ?_⟩
  rw [hΦ, ← braidR_eq_of_le hN (show N ≤ N' by omega) j]
  refine glued_semiconj (adjSwap j) (fun f => clusterKZ_pt (ρ := ρ) (fun a => J (f a)) (fun a => ?_) (fun a => ?_) κ j)
    (fun f => braidR_pt N' j (fun a => I' (f a)) fun a => isWtHom_I hsplit hcom (f a)) ?_
  · change inn ℂ _ ∘ₗ ((P (f a)).J ∘ₗ ρ.E 0) = _
    rw [show (P (f a)).J ∘ₗ ρ.E 0 = tot _ 0 1 ∘ₗ (P (f a)).J from LinearMap.ext ((P (f a)).hJ.E 0), ← LinearMap.comp_assoc,
      inn_tot]
    rfl
  · change inn ℂ _ ∘ₗ ((P (f a)).J ∘ₗ ρ.F 0) = _
    rw [show (P (f a)).J ∘ₗ ρ.F 0 = tot _ 1 0 ∘ₗ (P (f a)).J from LinearMap.ext ((P (f a)).hJ.F 0), ← LinearMap.comp_assoc,
      inn_tot]
    rfl
  · rw [hU1 R hR j, map_blockCrossing hκ hR (by omega) hN' j]

/-- The residues of `moduleKZ ρ.toQWt` are `½ h ⊗ h + e ⊗ f + f ⊗ e` for the operators `e, f, h` of `ρ`. -/
theorem cartan_toQWt (ρ : Sl2Mod.Rep ℂ (Tensor ℂ D 1)) : cartan ρ.toQWt = ρ.h := ρ.ef

/-- **The Drinfeld–Kohno theorem for every finite-dimensional `𝔰𝔩₂`-module.** If `q = e^{2πiκ}` is not a root of unity,
there is a `U_q(𝔰𝔩₂)`-module `τ` on `V` with the weight spaces of `ρ`, such that on every `V^{⊗(m+1)}` the KZ monodromy
is conjugate to the braiding `σ_j ↦ P_j R_{j,j+1}` of `τ`. -/
theorem drinfeld_kohno (ρ : Sl2Mod.Rep ℂ (Tensor ℂ D 1)) {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) :
    ∃ τ : WtRep (sC_mul κ) (Module.End ℂ (Tensor ℂ D 1)),
      (∀ (a : ℤ) (x : Tensor ℂ D 1), τ.P a x = x ↔ ρ.h x = (a : ℂ) • x) ∧
      ∃ N, τ.Nil N ∧ ∀ m : ℕ, ∃ Φ : (Module.End ℂ (Tensor ℂ D (m + 1)))ˣ, ∀ j : Fin m,
        (Φ : Module.End ℂ (Tensor ℂ D (m + 1))) * endOf ℂ D (m + 1) (moduleKZ ρ.toQWt κ m (σ j) : (MatN D m)ˣ) =
          braidR τ N j * Φ := by
  obtain ⟨τ, hτ, h⟩ := drinfeld_kohno_sl2 ρ.toQWt hκ
  refine ⟨τ, fun a x => ⟨fun hx => ?_, fun hx => ?_⟩, h⟩
  · rw [← hx, hτ]
    exact ρ.weightProj_mem _ _
  · rw [hτ]
    exact (ρ.weightProj_apply hx a).trans (if_pos rfl)

end KZHolonomy.Cabling
