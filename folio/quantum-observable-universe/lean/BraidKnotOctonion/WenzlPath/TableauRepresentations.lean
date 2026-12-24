import BraidKnotOctonion.HeckeSemisimpleCriterion

/-!
# The splitting of the Hecke algebra by tableau operators with any couplings

`SeminormalScalars` are the scalars of an action of `H_{m+1}(q)` on tableaux,
`σ_i v_T = a(ρ) v_T + c(ρ) v_{s_i T}` with `ρ` the axial distance. The relations fix `a` and the
products `c(ρ) c(-ρ)`, and leave a choice of `c`: Hoefsmit's form has `c(ρ) = q⁻¹ + a(ρ)`, and the
orthogonal form has `c(ρ) = c(-ρ)`, which needs square roots.

For every choice whose couplings `c(ρ)`, `2 ≤ |ρ| ≤ m`, are units and whose Jucys–Murphy weights are
`q^{2x}`, with `q^{2x} - 1` a unit for `0 < |x| ≤ m + 1`, the product of the representations of all
shapes `λ ⊢ m + 1` is an isomorphism onto `∏_λ End(V_λ)` (`tabRepAll_bijective`). The case of
Hoefsmit's couplings is `SemisimpleCriterion.repAll_bijective`.

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace QOU.WenzlPath

open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral QOU.Mathlib QOU.SchurWeyl
open QOU.SchurWeyl.SemisimpleCriterion

variable {R : Type*} [CommRing R] {u : Rˣ} {m : ℕ} {D : SeminormalScalars R}

/-- What the couplings and the weights have to satisfy. -/
structure Good (u : Rˣ) (m : ℕ) (D : SeminormalScalars R) : Prop where
  bounded : D.Bounded m
  weight : ∀ x, D.e x = qpow2 u x
  coupling : ∀ x : ℤ, x ≠ 0 → x ≠ 1 → x ≠ -1 → x.natAbs ≤ m → IsUnit (D.c x)
  separated : SeparatedUpTo u (m + 1)

/-- The representation on the tableaux of shape `μ`. -/
noncomputable def tabRep (h : Good u m D) (μ : YoungDiagram) :
    Hecke R D.q D.qi m →ₐ[R] Module.End R (SeminormalGeneral.SYT μ (m + 1) → R) :=
  seminormalRepOfBounded μ m h.bounded le_rfl

theorem tabRep_σ (h : Good u m D) (μ : YoungDiagram) (i : Fin m) :
    tabRep h μ (Hecke.σ R D.q D.qi m i) = genLin D μ m i :=
  seminormalRepOfBounded_σ μ m h.bounded le_rfl i

/-- **The Jucys–Murphy elements act diagonally**, by `q^{2c}` with `c` the content. -/
theorem tabRep_qJM (h : Good u m D) (μ : YoungDiagram) :
    ∀ (k : ℕ) (hk : k < m + 1) (f : SeminormalGeneral.SYT μ (m + 1) → R) (T : SeminormalGeneral.SYT μ (m + 1)),
      tabRep h μ (qJM R D.q D.qi m k) f T = qpow2 u (cont (T.1 ⟨k, hk⟩).1) * f T
  | 0, hk, f, T => by
      rw [qJM_zero, map_one, T.2.cont_zero _ rfl]
      simp [qpow2]
  | k + 1, hk, f, T => by
      have hkm : k < m := by omega
      have ih : ∀ g : SeminormalGeneral.SYT μ (m + 1) → R,
          tabRep h μ (qJM R D.q D.qi m k) g = wt μ D ⟨k, by omega⟩ g :=
        fun g => funext fun S => by
          rw [tabRep_qJM h μ k (by omega) g S, ← h.weight]; rfl
      rw [qJM_succ R _ _ m hkm, map_mul, map_mul, tabRep_σ, Module.End.mul_apply,
        Module.End.mul_apply, ih]
      rw [← h.weight]
      exact congrFun (gen_wt_gen_of_bounded D h.bounded le_rfl
        (i := (⟨k, hkm⟩ : Fin m).castSucc) (j := (⟨k, hkm⟩ : Fin m).succ) (by simp) f) T

/-- The product of the representations of all shapes. -/
noncomputable def tabRepAll (h : Good u m D) :
    Hecke R D.q D.qi m →ₐ[R] Blocks R m :=
  Pi.algHom _ _ fun lam => tabRep h (partitionShape lam)

theorem tabRepAll_apply (h : Good u m D) (x : Hecke R D.q D.qi m)
    (lam : Nat.Partition (m + 1)) : tabRepAll h x lam = tabRep h (partitionShape lam) x := rfl

/-- The functions by which elements of `H` acting diagonally on all tableaux act. -/
def tabDiagAlg (h : Good u m D) :
    Subalgebra R ((Σ lam : Nat.Partition (m + 1), SeminormalGeneral.SYT (partitionShape lam) (m + 1)) → R) where
  carrier := {d | ∃ x, ∀ lam f T, tabRepAll h x lam f T = d ⟨lam, T⟩ * f T}
  mul_mem' := by
    rintro d e ⟨x, hx⟩ ⟨y, hy⟩
    refine ⟨x * y, fun lam f T => ?_⟩
    rw [map_mul, Pi.mul_apply, Module.End.mul_apply, hx, hy, Pi.mul_apply, mul_assoc]
  add_mem' := by
    rintro d e ⟨x, hx⟩ ⟨y, hy⟩
    refine ⟨x + y, fun lam f T => ?_⟩
    rw [map_add, Pi.add_apply, LinearMap.add_apply, Pi.add_apply, hx, hy, Pi.add_apply, add_mul]
  algebraMap_mem' := fun r => ⟨algebraMap R _ r, fun lam f T => by
    rw [AlgHom.commutes, Pi.algebraMap_apply, Module.algebraMap_end_apply, Pi.smul_apply]
    simp⟩

/-- **The projection to each `v_T` is in the image of `H`.** -/
theorem tab_single_elem_self_mem (h : Good u m D) (lam : Nat.Partition (m + 1))
    (T : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) :
    (Pi.single lam (elem T T) : Blocks R m) ∈ (tabRepAll h).range := by
  have hmem := single_mem_of_separating (tabDiagAlg h) (fun U V hUV => ?_) ⟨lam, T⟩
  · obtain ⟨x, hx⟩ := hmem
    refine ⟨x, funext fun nu => LinearMap.ext fun f => funext fun S => ?_⟩
    refine (hx nu f S).trans ?_
    by_cases hn : nu = lam
    · subst hn
      rw [Pi.single_eq_same, elem_apply]
      by_cases hS : S = T
      · subst hS; simp
      · rw [Pi.single_eq_of_ne hS, Pi.single_eq_of_ne (fun he => hS (by simpa using he)), zero_mul]
    · rw [Pi.single_eq_of_ne hn, Pi.single_eq_of_ne (fun he => hn (congrArg Sigma.fst he)), zero_mul]
      rfl
  · obtain ⟨k, hk0, hkn⟩ := exists_cont_ne U.2.2 V.2.2
      (exists_cell_ne partitionShape_injective hUV)
    refine ⟨fun W => qpow2 u (cont (W.2.1 k).1),
      ⟨qJM R _ _ m k, fun lam f T => tabRep_qJM h _ k k.isLt f T⟩, ?_⟩
    have e : qpow2 u (cont (U.2.1 k).1) - qpow2 u (cont (V.2.1 k).1)
        = qpow2 u (cont (V.2.1 k).1)
          * (qpow2 u (cont (U.2.1 k).1 - cont (V.2.1 k).1) - 1) := by
      rw [mul_sub, ← qpow2_add, mul_one]; congr 2; ring
    show IsUnit (qpow2 u (cont (U.2.1 k).1) - qpow2 u (cont (V.2.1 k).1))
    rw [e]
    exact (Units.isUnit _).mul (h.separated _ hk0 hkn)

/-- **Every elementary operator of every block is in the image of `H`.** -/
theorem tab_single_elem_mem (h : Good u m D) (lam : Nat.Partition (m + 1))
    (T T' : QOU.Mathlib.StandardYoungTableau (partitionShape lam)) :
    (Pi.single lam (elem (SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam) T')
      (SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam) T)) : Blocks R m)
      ∈ (tabRepAll h).range := by
  have hN := partitionShape_card_succ lam
  induction syt_swapStep_connected T T' with
  | refl => exact tab_single_elem_self_mem h lam _
  | @tail b c _ hbc ih =>
    obtain ⟨k, hk, hkn, hadm, rfl⟩ := hbc
    obtain ⟨i, rfl⟩ : ∃ i : Fin m, k = (i : ℕ) + 1 := ⟨⟨k - 1, by omega⟩, by simp; omega⟩
    set B := SeminormalBridge.sytEquivFilling hN b with hB
    set C := SeminormalBridge.sytEquivFilling hN
      (TableauCells.swapTableau b ((i : ℕ) + 1) hk hkn hadm) with hC
    set t := SeminormalBridge.sytEquivFilling hN T
    have hCB : C.1 = B.1 ∘ Equiv.swap i.castSucc i.succ :=
      SeminormalBridge.sytEquivFilling_swapTableau hN b i hadm
    have hBC : C.1 ∘ Equiv.swap i.castSucc i.succ = B.1 := by rw [hCB, comp_swap_swap]
    have hij : ((i.succ : Fin (m + 1)) : ℕ) = (i.castSucc : Fin (m + 1)) + 1 := by simp
    have hstd : IsStd (partitionShape lam) (m + 1) (B.1 ∘ Equiv.swap i.castSucc i.succ) :=
      hCB ▸ C.2
    obtain ⟨-, -, hr1, hr2⟩ := SeminormalBridge.rho_ne_of_isStd_swap B.2 hij hstd
    have hne : C ≠ B := by
      intro he
      have h1 := congrFun hCB i.castSucc
      rw [he, Function.comp_apply, Equiv.swap_apply_left] at h1
      have := congrArg Fin.val (B.2.injective h1)
      omega
    have hrho : -rho C.1 i.castSucc i.succ = rho B.1 i.castSucc i.succ := by
      rw [hCB, rho_comp, Equiv.swap_apply_left, Equiv.swap_apply_right]; unfold rho; ring
    set M := tabRepAll h (Hecke.σ R D.q D.qi m i) with hM
    have hentry : M lam (Pi.single B 1) C
        = D.c (rho B.1 i.castSucc i.succ) := by
      rw [hM, tabRepAll_apply, tabRep_σ, genLin_apply]
      have hs : IsStd (partitionShape lam) (m + 1) (C.1 ∘ Equiv.swap i.castSucc i.succ) :=
        hBC.symm ▸ B.2
      have hB' : (⟨_, hs⟩ : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) = B := Subtype.ext hBC
      simp only [gen]
      rw [dif_pos hs, hB', Pi.single_eq_of_ne hne, Pi.single_eq_same, mul_zero, zero_add, mul_one,
        hrho]
    have hunit : IsUnit (M lam (Pi.single B 1) C) := by
      rw [hentry]
      exact h.coupling _ (B.2.rho_ne_zero hij) hr1 hr2 (B.2.natAbs_rho_le le_rfl _ _)
    have hstep : (Pi.single lam (elem C C) : Blocks R m) * M * Pi.single lam (elem B t)
        = M lam (Pi.single B 1) C • Pi.single lam (elem C t) := by
      funext nu
      by_cases hn : nu = lam
      · subst hn
        simp only [Pi.mul_apply, Pi.smul_apply, Pi.single_eq_same]
        exact elem_mul_mul_elem _ _ _ _
      · simp only [Pi.mul_apply, Pi.smul_apply, Pi.single_eq_of_ne hn, zero_mul, smul_zero]
    have hmem := mul_mem (mul_mem (tab_single_elem_self_mem h lam C) ⟨_, hM.symm⟩) ih
    rw [hstep] at hmem
    have := Subalgebra.smul_mem _ hmem (Ring.inverse (M lam (Pi.single B 1) C))
    rwa [smul_smul, Ring.inverse_mul_cancel _ hunit, one_smul] at this

/-- **`H → ∏_λ End(V_λ)` is onto.** -/
theorem tabRepAll_surjective (h : Good u m D) : Function.Surjective (tabRepAll h) := by
  intro M
  have hM : M ∈ (tabRepAll h).range := by
    rw [← Finset.univ_sum_single M]
    refine sum_mem fun lam _ => ?_
    have e : ∀ φ, (Pi.single lam φ : Blocks R m) = LinearMap.single R _ lam φ := fun _ => rfl
    rw [e, eq_sum_elem (M lam), map_sum]
    refine sum_mem fun c _ => ?_
    rw [map_sum]
    refine sum_mem fun t _ => ?_
    rw [map_smul]
    refine Subalgebra.smul_mem _ ?_ _
    have := tab_single_elem_mem h lam
      ((SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam)).symm t)
      ((SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam)).symm c)
    rwa [Equiv.apply_symm_apply, Equiv.apply_symm_apply] at this
  obtain ⟨x, hx⟩ := hM
  exact ⟨x, hx⟩

theorem tabRepAll_bijective (h : Good u m D) : Function.Bijective (tabRepAll h) := by
  have hsurj := tabRepAll_surjective h
  refine ⟨?_, hsurj⟩
  rcases subsingleton_or_nontrivial R with hR | hR
  · haveI := Module.subsingleton R (Hecke R D.q D.qi m)
    exact fun x y _ => Subsingleton.elim x y
  set φ := Fintype.linearCombination R
    (HeckeCoset.cosetFam (K := R) (q := D.q) (qi := D.qi) m) with hφ
  have hφs : Function.Surjective φ := by
    rw [← LinearMap.range_eq_top, hφ, Fintype.range_linearCombination,
      HeckeCoset.span_cosetFam_eq_top]
  have hrank : Module.finrank R (Blocks R m)
      = Module.finrank R (HeckeCoset.cosetIndex m → R) := by
    rw [SemisimpleCriterion.finrank_blocks, Module.finrank_fintype_fun_eq_card, HeckeCoset.card_cosetIndex]
  set e := LinearEquiv.ofFinrankEq _ _ hrank
  set g := e.toLinearMap ∘ₗ (tabRepAll h).toLinearMap ∘ₗ φ with hg
  have hgs : Function.Surjective g := by
    rw [hg, LinearMap.coe_comp, LinearMap.coe_comp]
    exact e.surjective.comp (hsurj.comp hφs)
  have hgi := OrzechProperty.injective_of_surjective_endomorphism g hgs
  intro x y hxy
  obtain ⟨a, rfl⟩ := hφs x
  obtain ⟨b, rfl⟩ := hφs y
  have : g a = g b := by
    simp only [hg, LinearMap.coe_comp, Function.comp_apply, AlgHom.toLinearMap_apply, hxy]
  rw [hgi this]


end QOU.WenzlPath
