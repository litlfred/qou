import MathlibExt.DGBimodule.DehomFunctor
import MathlibExt.DGBimodule.DualOne
import MathlibExt.DGBimodule.FreeResolution
import MathlibExt.DGBimodule.RigidOne

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The free resolution at `t = 1`

`atOne_resolution`: a projective resolution of `L` as a graded bimodule, with a basis, gives a projective resolution of
`A = L / (z - 1)` as a bimodule.
-/

set_option autoImplicit false

open TensorProduct DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R L A : Type u} [CommRing R] [Ring L] [Algebra R L] [Ring A] [Algebra R A] {𝓛 : ℤ → Submodule R L} {z : L}
  {π : L →ₐ[R] A} (hS : IsPointOne 𝓛 z π)

include hS in
/-- A homogeneous element that is zero at `z = 1` is killed by a power of `z`. -/
theorem IsPointOne.exists_pow_mul_eq_zero {m : ℤ} {x : L} (hx : x ∈ 𝓛 m) (h : π x = 0) : ∃ k : ℕ, z ^ k * x = 0 := by
  obtain ⟨y, hy⟩ := (hS.ker x).1 h
  have hL := hS.graded.internal
  have h1 : ∀ g, proj hL g (z * y) = z * proj hL (g - 1) y := fun g =>
    LinearMap.congr_fun (hom_ext hL (f := proj hL g ∘ₗ LinearMap.mulLeft R z) (g := LinearMap.mulLeft R z ∘ₗ proj hL (g - 1))
      fun i y hy => by
        change proj hL g (z * y) = z * proj hL (g - 1) y
        have h2 : z * y ∈ 𝓛 (1 + i) := hS.graded.mul_mem hS.mem hy
        by_cases hi : i = g - 1
        · subst hi
          rw [proj_same hL hy, proj_same hL (by rwa [show 1 + (g - 1) = g by ring] at h2)]
        · rw [proj_ne hL hi hy, mul_zero, proj_ne hL (by omega) h2]) y
  have h2 : ∀ g, proj hL g x = z * proj hL (g - 1) y - proj hL g y := fun g => by rw [← h1, ← map_sub, ← hy]
  have h3 : ∀ (n : ℕ) (g : ℤ), g < n → g < m → proj hL g y = 0 := fun n => by
    induction n with
    | zero =>
      intro g hg _
      have := proj_mem hL g y
      rwa [hS.nonneg g (by simpa using hg), Submodule.mem_bot] at this
    | succ n ih =>
      intro g hg hgm
      have h4 := h2 g
      rw [proj_ne hL (by omega) hx, ih (g - 1) (by push_cast at hg; omega) (by omega), mul_zero, zero_sub] at h4
      exact neg_eq_zero.1 h4.symm
  have h4 : ∀ j : ℕ, proj hL (m + j) y = -(z ^ j * x) := fun j => by
    induction j with
    | zero =>
      have h5 := h2 m
      rw [proj_same hL hx, h3 m.toNat (m - 1) (by omega) (by omega), mul_zero, zero_sub] at h5
      rw [Nat.cast_zero, add_zero, pow_zero, one_mul, h5, neg_neg]
    | succ j ih =>
      have h5 := h2 (m + (j + 1 : ℕ))
      rw [proj_ne hL (by push_cast; omega) hx, show m + ((j + 1 : ℕ) : ℤ) - 1 = m + j by push_cast; ring, ih, eq_comm,
        sub_eq_zero] at h5
      rw [← h5, pow_succ', mul_assoc, mul_neg]
  obtain ⟨s, hs⟩ := exists_sum hL y
  obtain ⟨j, hj⟩ : ∃ j : ℕ, m + j ∉ s := by
    obtain ⟨N, hN⟩ := s.bddAbove
    refine ⟨(N - m + 1).toNat, fun h => ?_⟩
    have := hN h; omega
  refine ⟨j, neg_eq_zero.1 ((h4 j).symm.trans ?_)⟩
  rw [hs, map_sum]
  exact Finset.sum_eq_zero fun i hi => proj_ne hL (fun e : i = m + j => hj (e ▸ hi)) (proj_mem hL i y)

/-- The regular bimodule at `z = 1` is the regular bimodule. -/
theorem exists_reg_one : ∃ f : BiCpx.Hom (atOne hS (reg hS.graded)) (reg (triv_graded (R := R) (A := A))), f.IsQuasiIso := by
  let Φ : ℤ → (reg hS.graded).X →ₗ[R] (reg (triv_graded (R := R) (A := A))).X := fun _ => π.toLinearMap
  have h1 : IsFam (P := reg hS.graded) (M := reg (triv_graded (R := R) (A := A))) π (AlgHom.op π) Φ :=
    ⟨fun _ u x => map_mul π u (show L from x), fun _ q v _ x => map_mul π (show L from x) (unop v)⟩
  have h2 : FamDeg (P := reg hS.graded) (M := reg (triv_graded (R := R) (A := A))) Φ 0 := fun k p g x hx => by
    rw [add_zero]
    obtain ⟨rfl, -⟩ | rfl := mem_inZero hx
    · change _ ∈ inZero _ _
      rw [inZero_zero]; exact Submodule.mem_top
    · rw [map_zero]; exact zero_mem _
  obtain ⟨φ, hφ⟩ := exists_of_isFam (𝒜 := triv R A) (ℬ := opGr (triv R A)) hS hS.op h1
  have b1 := ofFam_bilin hS hS.op h1 hφ
  have b2 := ofFam_deg hS hS.op h2 hφ
  have hd : ∀ w, (atOne hS (reg hS.graded)).d w = 0 := fun w => by
    obtain ⟨x, rfl⟩ := dcls_surjective (𝒜 := triv R A) (ℬ := opGr (triv R A)) hS hS.op w
    rw [dcls_d]; exact map_zero _
  refine ⟨⟨φ, b1.left, b1.right, fun {i w} hw => by
    have := b2 i.1 w hw; rwa [add_zero] at this, fun w => by rw [hd, map_zero]; rfl⟩,
    BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i y _ _ => ?_) fun i w hw _ hz => ?_⟩
  · obtain ⟨x, hx⟩ := hS.surjective y
    exact ⟨kL hS (reg hS.graded) 0 x, hd _, 0, ((hφ 0 x).trans hx).symm.trans (add_zero _).symm⟩
  · obtain ⟨y, hy⟩ := hz
    refine ⟨0, ?_⟩
    rw [map_zero]
    obtain ⟨N, hN⟩ := exists_dcls hS hS.op hw
    obtain ⟨x, hx, rfl⟩ := hN N le_rfl
    have h3 : π x = 0 := by
      have : φ (dcls (triv R A) (opGr (triv R A)) hS hS.op x) = 0 := hy
      rw [← kp_even hS hS.op hx, hφ] at this; exact this
    refine (dcls_eq_zero hS hS.op hx).2 ?_
    obtain ⟨-, hx'⟩ | rfl := mem_inZero hx
    · obtain ⟨k, hk⟩ := hS.exists_pow_mul_eq_zero hx' h3
      refine ⟨k, ?_⟩
      rw [st_pow_eq]
      exact (smul_comm (z ^ k) (op z ^ k) x).trans ((congrArg (op z ^ k • ·) hk).trans (smul_zero _))
    · exact ⟨0, rfl⟩

variable {P : Bi 𝓛} {I : Type} {e : I → P.X} {c γ : I → ℤ}

/-- A complex with a basis has projective terms at `z = 1`. -/
theorem atOne_projective (he : IsBasis P e c γ) : IsProjective (atOne hS P) := by
  intro M N p hp hl hr hg φ h1 h2 h3
  have hφ : Bilin (X := atOne hS P) (Y := N) φ := ⟨h1, h2⟩
  have hD := isDehom_dehom (𝒜 := triv R A) (ℬ := opGr (triv R A)) hS hS.op P
  have h4 : ∀ i k, ∃ m ∈ M.gr (c i + 0, ()), p m = φ (kL hS P k (e i)) := fun i k => by
    rw [add_zero]
    have h6 : kL hS P k (e i) ∈ (atOne hS P).gr (c i, ()) := hD.kap_mem (i := (c i, γ i)) (he.mem i)
    have h5 : φ (kL hS P k (e i)) ∈ N.gr (c i, ()) := h3 _ _ h6
    obtain ⟨m, hm⟩ := hp (φ (kL hS P k (e i)))
    exact ⟨proj M.internal (c i, ()) m, proj_mem _ _ _, by rw [proj_comm M.internal N.internal p hg, hm, proj_same _ h5]⟩
  choose m hm1 hm2 using h4
  obtain ⟨Ψ, a1, a2, a3⟩ := he.exists_fam (πS := π) (πT := AlgHom.op π) (M := M) hS.op.graded m hm1
    (fun _ => Submodule.mem_top) (fun _ => Submodule.mem_top)
  obtain ⟨ψ, hψ⟩ := exists_of_isFam (𝒜 := triv R A) (ℬ := opGr (triv R A)) hS hS.op a1
  have b1 := ofFam_bilin hS hS.op a1 hψ
  have b2 := ofFam_deg hS hS.op a2 hψ
  refine ⟨ψ, b1.left, b1.right, fun i x hx => by have := b2 i.1 x hx; rwa [add_zero] at this, fun x => ?_⟩
  have key : (fun k => p ∘ₗ Ψ k) = fun k => φ ∘ₗ kL hS P k := he.fam_ext (πS := π) (πT := AlgHom.op π) (M := N)
    hS.op.graded.internal ⟨fun k u x => (congrArg p (a1.left k u x)).trans (hl _ _),
      fun k q v hv x => (congrArg p (a1.right k q v hv x)).trans (hr _ _)⟩ (isFam_kp hS hS.op hφ) fun k i => by
        rw [LinearMap.comp_apply, a3, hm2]; rfl
  refine LinearMap.congr_fun (kp_ext hS hS.op (f := p ∘ₗ ψ) (g := φ) fun _ k x _ => ?_) x
  exact (congrArg p (hψ k x)).trans (LinearMap.congr_fun (congrFun key k) x)

/-- **The resolution at `z = 1`.** -/
theorem atOne_resolution (hP : IsBimoduleResolution hS.graded P) (he : IsBasis P e c γ) :
    IsBimoduleResolution (triv_graded (R := R) (A := A)) (atOne hS P) where
  exists_hom := by
    obtain ⟨ρ, hρ⟩ := hP.exists_hom
    obtain ⟨f, hf⟩ := exists_reg_one hS
    exact ⟨f.comp (dehomMap hS hS.op ρ), hf.comp (dehomMap_isQuasiIso hS hS.op hρ)⟩
  nonpos p g hp := by
    rw [eq_bot_iff]
    intro y hy
    obtain ⟨N, hN⟩ := exists_dcls hS hS.op hy
    obtain ⟨x, hx, rfl⟩ := hN N le_rfl
    have hx : x ∈ P.gr (p, 2 * N) := hx
    rw [hP.nonpos p _ hp, Submodule.mem_bot] at hx
    rw [hx, map_zero]; exact zero_mem _
  projective := atOne_projective hS he

/-- The standard basis of a free complex. -/
theorem freeCpx_isBasis {S T : Type u} [Ring S] [Algebra R S] [Ring T] [Algebra R T] {𝒮 : ℤ → Submodule R S}
    {𝒯 : ℤ → Submodule R T} (hS : IsGradedAlg 𝒮) (hT : IsGradedAlg 𝒯) {I : Type} (c γ : I → ℤ) (w : I → FrI R S T I)
    (hw : ∀ i, w i ∈ freeGr 𝒮 𝒯 c γ (c i + 1, γ i)) (hww : ∀ i, ext w (w i) = 0) :
    IsBasis (freeCpx c γ hS.internal hT.internal hS.mul_mem hT.mul_mem w hw hww) (bas R S T) c γ := by
  have e : ext (R := R) (S := S) (T := T) (bas R S T (I := I)) = LinearMap.id := frI_ext fun i a b => by
    rw [ext_left, ext_right, ext_bas]; rfl
  exact ⟨fun i => bas_mem c γ hS.one_mem hT.one_mem i, by
    change Function.Bijective (ext (R := R) (S := S) (T := T) (bas R S T (I := I)))
    rw [e]; exact Function.bijective_id, fun j x hx => ⟨x, hx, LinearMap.congr_fun e x⟩⟩

/-- The statement for a given resolution with a basis. -/
theorem atOne_isRigid_of (hg : IsGradedAlg 𝓛) (hfin : ∀ p, {i | c i = p}.Finite) (hP : IsBimoduleResolution hg P)
    (he : IsBasis P e c γ) {X : Bi 𝓛} (hX : IsRigidDualizing hg X) :
    IsRigid (triv_graded (R := R) (A := A)) (shOne hS X) := by
  obtain ⟨hdual, F, hFb, hFf, hFX, P', hP', hXP'⟩ := hX
  have hXP := hXP'.trans (homOuter_qiso hg hP' hP F)
  have hD := isDehom_dehom (𝒜 := triv R A) (ℬ := opGr (triv R A)) hS hS.op F
  have hb := hD.bounded hFb
  have hf : Module.Flat R (atOne hS F).X := hD.flat
  obtain ⟨η, c1, c2, c3⟩ := exists_homotopy_resolution hg hP hS.mem hS.central
  obtain ⟨ρ, σ, t1, t2⟩ := exists_twists hS F
  have hk := kills_outer_inner F hg hdual hFb hFX hP hXP hS.mem hS.central
  refine ⟨shOne hS F, ?_, hf, (QIso.dehom hS hS.op hFX).shift (-1), atOne hS P, atOne_resolution hS hP he,
    ((QIso.dehom hS hS.op hXP).shift (-1)).trans (homOuter_one hS (e := e) (c := c) (γ := γ) (η := η) (ρ := ρ)
      (σ := σ) (ρ' := σ) (σ' := ρ) ⟨kL_isNormal hS F, kR_isNormal hS F, hf, hFf, he, hfin, hFb, hFb, hb, hb, t1, t2,
        fun _ => Submodule.mem_top, fun _ => Submodule.mem_top, c1, c2, c3, fun m g ψ h1 h2 h3 => ?_⟩)⟩
  · obtain ⟨n, hn⟩ := hb
    refine ⟨n + 1, fun p g hp => hn (p + -1) g ?_⟩
    rw [lt_abs] at hp ⊢; omega
  · obtain ⟨χ, a1, a2, a3⟩ := hk m g ψ h1 h2 fun x => sub_eq_zero.1 (LinearMap.congr_fun h3 x)
    refine ⟨χ, a1, a2, LinearMap.ext fun x => Eq.trans ?_ ((a3 x).trans ?_)⟩
    · refine LinearMap.congr_fun (ten_ext (f := outp F F z (op z) 1 - innp F F z (op z) 1) fun x y => ?_) (ψ x)
      rw [LinearMap.sub_apply, outp_tn, innp_tn, pow_one, pow_one]; rfl
    · rw [mapD_apply, eps_pred, neg_smul, sub_neg_eq_add]; rfl

/-- **Rigid complexes at `z = 1`.** Let `L` be graded in nonnegative degrees, with part of degree zero equal to `R` and all
parts projective over `R`, let `z` be central of degree one, and let `L` be noetherian on both sides. If `X` is a rigid
dualizing complex over `L`, then `X` at `z = 1`, shifted by `-1`, is rigid over `A = L / (z - 1)`. -/
theorem atOne_isRigid [IsNoetherianRing L] (h : IsConn 𝓛) (h' : IsConn (opGr 𝓛)) (hproj : ∀ n, Module.Projective R (𝓛 n))
    {X : Bi 𝓛} (hX : IsRigidDualizing h.graded X) : IsRigid (triv_graded (R := R) (A := A)) (shOne hS X) := by
  obtain ⟨I, c, γ, w, hw, hww, hfin, hP⟩ := exists_freeResolution h h' hproj
  exact atOne_isRigid_of hS h.graded hfin hP (freeCpx_isBasis h.graded h'.graded c γ w hw hww) hX

end MathlibExt.DGBimodule
