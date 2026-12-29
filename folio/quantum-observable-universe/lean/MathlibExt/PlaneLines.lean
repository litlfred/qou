import MathlibExt.ConfigurationSequence
import MathlibExt.LineFaces

/-!
# Lines in a plane

Let `E` be a free module of rank `2` over a commutative ring `R`, let `C_n` be the alternating chains on
configurations of `n` lines in `E` and `Z_n` the cycles, and let `k` be a `ℚ`-algebra.

* `PlaneLines.bd_injective`: the boundary `H_q(GL(E); C_2) → H_q(GL(E); C_1)` is injective.
* `PlaneLines.exists_torus`: if `R` has many units, then the kernel of the threefold connecting map
  `H_3(GL(E); k) → H_0(GL(E); Z_3)` is the image of the homology of the diagonal matrices.
-/

open CategoryTheory AlternatingChains Config Submodule Module groupHomology KTheory LineConfiguration LineStabilizer
  LineHomology LineFaces LineDetection
open scoped Pointwise

universe u

namespace PlaneLines

local notation "GL" => LinearMap.GeneralLinearGroup

noncomputable section

theorem isUnit_natCast {k : Type*} [CommRing k] [Algebra ℚ k] {n : ℕ} (hn : n ≠ 0) : IsUnit (n : k) := by
  have := (IsUnit.mk0 (n : ℚ) (Nat.cast_ne_zero.2 hn)).map (algebraMap ℚ k)
  rwa [map_natCast] at this

theorem isUnit_two {k : Type*} [CommRing k] [Algebra ℚ k] : IsUnit (2 : k) := by
  exact_mod_cast isUnit_natCast (k := k) (n := 2) (by norm_num)

theorem addScalar_bijective (R E'' : Type u) [CommRing R] [AddCommGroup E''] [Module R E''] [Subsingleton E''] :
    Function.Bijective (addScalar R E'') := by
  constructor
  · intro x y h
    refine Prod.ext (Units.ext ?_) (Units.ext (LinearMap.ext fun v => Subsingleton.elim _ _))
    have h' := congrArg (fun g : GL R (R × E'') => (g • ((1, 0) : R × E'')).1) h
    change x.1 * (1 : R) = y.1 * (1 : R) at h'
    rwa [mul_one, mul_one] at h'
  · intro g
    have key (g : GL R (R × E'')) (v : R × E'') : (g • v).1 = (g • ((1, 0) : R × E'')).1 * v.1 := by
      have : v = v.1 • ((1, 0) : R × E'') := Prod.ext (mul_one _).symm (Subsingleton.elim _ _)
      conv_lhs => rw [this, smul_comm]
      exact mul_comm _ _
    have h (g : GL R (R × E'')) : (g • ((1, 0) : R × E'')).1 * (g⁻¹ • ((1, 0) : R × E'')).1 = 1 := by
      rw [← key, smul_inv_smul]
    refine ⟨(⟨_, _, h g, (mul_comm _ _).trans (h g)⟩, 1), Units.ext (LinearMap.ext fun v => ?_)⟩
    exact Prod.ext (key g v).symm (Subsingleton.elim _ _)

variable {R E E'' : Type u} [CommRing R] [AddCommGroup E] [Module R E] [AddCommGroup E''] [Module R E'']
  [Subsingleton E''] {N : ℕ} (k : Type u) [CommRing k] [Algebra ℚ k] [DecidableEq (GL R E)]
  (θ : ((Fin 2 → R) × E'') ≃ₗ[R] E) (hθ : frame θ ∈ (lines R E N).S 2)

theorem drop_one_bijective : Function.Bijective (drop R E'' (n := 1) 1) := by
  have h := addScalar_bijective R E''
  constructor
  · intro x y hxy
    have h₂ := h.1 (congrArg Prod.snd hxy)
    refine Prod.ext (funext fun i => ?_) (Prod.ext_iff.1 h₂).2
    fin_cases i
    · exact congrFun (congrArg Prod.fst hxy) 0
    · exact (Prod.ext_iff.1 h₂).1
  · intro y
    obtain ⟨x, hx⟩ := h.2 y.2
    refine ⟨(![y.1 0, x.1], x.2), Prod.ext (funext fun i => ?_) hx⟩
    fin_cases i
    rfl

include hθ in
/-- **The boundary `H_q(GL(E); C_2) → H_q(GL(E); C_1)` is injective.** -/
theorem bd_injective (hN : 2 ≤ N) (q : ℕ) :
    Function.Injective (hmap ((lines R E N).toZ k 1 ≫ (lines R E N).incl k 1) q) := by
  refine (injective_iff_map_eq_zero _).2 fun c hc => ?_
  obtain ⟨z, rfl⟩ := leviClass_surjective_of_subsingleton θ k hθ q (isUnit_natCast (by decide)) hN c
  let θ₁ := (insertEquiv R E'' (n := 1) 1).trans θ
  have hθ₁ : frame θ₁ ∈ (lines R E N).S 1 := by
    rw [frame_insert]; exact (lines R E N).face_mem _ hθ
  rw [bd_leviClass k q θ θ₁ hθ hθ₁, Fin.sum_univ_two] at hc
  have hd := congrArg (detect θ₁ k hθ₁ q (by omega)) hc
  have hdet (y) : detect θ₁ k hθ₁ q (by omega) (leviClass θ₁ k hθ₁ q y) = y := by
    rw [detect_leviClass, Fintype.sum_unique]
    have : permHom R (R × E'') (default : Equiv.Perm (Fin 1)) = MonoidHom.id _ :=
      MonoidHom.ext fun l => Prod.ext (funext fun i => congrArg l.1 (Subsingleton.elim _ _)) rfl
    rw [this, homologyMap_id, Subsingleton.elim (default : Equiv.Perm (Fin 1)) 1, Equiv.Perm.sign_one, one_smul]
  rw [map_add, map_smul, map_smul, hdet, hdet, map_zero] at hd
  simp only [Fin.val_zero, pow_zero, one_smul, Fin.val_one, pow_one, neg_smul] at hd
  have hs : (drop R E'' (n := 1) 1).comp (permHom R E'' (Equiv.swap 0 1)) = drop R E'' 0 :=
    MonoidHom.ext fun l => Prod.ext (funext fun i => by fin_cases i; rfl) rfl
  have hz : homologyMap k (permHom R E'' (Equiv.swap 0 1)) q z = z := by
    refine (homologyMap_equiv_bijective k (MulEquiv.ofBijective _ (drop_one_bijective (R := R) (E'' := E''))) q).1 ?_
    refine Eq.trans ?_ (add_neg_eq_zero.1 hd)
    rw [← homologyMap_comp]
    exact congrArg (homologyMap k · q z) hs
  refine eq_zero_of_neg k isUnit_two ?_
  have h := leviClass_perm θ k hθ q (Equiv.swap 0 1) (MonoidHom.id _) (permHom R E'' (Equiv.swap 0 1)) (fun _ => rfl) z
  rwa [hz, homologyMap_id, Equiv.Perm.sign_swap (by decide)] at h

variable (N) in
omit [Algebra ℚ k] [DecidableEq (GL R E)] in
/-- The boundary of the class of one line. -/
theorem toZ_classOf {E' : Type u} [AddCommGroup E'] [Module R E'] (θ : ((Fin 1 → R) × E') ≃ₗ[R] E)
    (hθ : frame θ ∈ (lines R E N).S 1) {x₀ : Fin 0 → Submodule R E} (hx₀ : x₀ ∈ (lines R E N).S 0) (q : ℕ) (z) :
    hmap ((lines R E N).toZ k 0) q (leviClass θ k hθ q z) = hmap (unit k hx₀) q (homologyMap k (levi θ) q z) := by
  have e₁ := groupHomology.map_comp (A := Rep.trivial k _ k) (B := (lines R E N).C k 1) (C := (lines R E N).Z k 0)
    (levi θ) (MonoidHom.id _) (classHom k (levi θ) hθ (levi_smul_frame θ)) ((lines R E N).toZ k 0) q
  have e₂ := groupHomology.map_comp (A := Rep.trivial k _ k) (B := Rep.trivial k _ k) (C := (lines R E N).Z k 0)
    (levi θ) (MonoidHom.id _) (𝟙 _) (unit k hx₀) q
  refine (congrArg (fun φ => φ.hom z) e₁).symm.trans (Eq.trans ?_ (congrArg (fun φ => φ.hom z) e₂))
  refine congrArg (fun φ => φ.hom z) (map_congr k (C := (lines R E N).Z k 0) (f := levi θ) q rfl _ _ (Subtype.ext ?_))
  change bd k ((1 : k) • wedge k (frame θ)) = (1 : k) • wedge k x₀
  rw [one_smul, one_smul, bd_wedge, Fin.sum_univ_one, wedge_zero, wedge_zero, Fin.val_zero, pow_zero, one_smul]

section Kernel

variable {E' : Type u} [AddCommGroup E'] [Module R E'] (θ₁ : ((Fin 1 → R) × E') ≃ₗ[R] E)

/-- **The kernel of the threefold connecting map** `H_3(GL(E); k) → H_0(GL(E); Z_3)` is the image of the
homology of the diagonal matrices. -/
theorem exists_torus [SSet.SplitChains k] [ManyUnits R] [DecidableEq R] [DecidableEq (E' →ₗ[R] (Fin 1 → R))]
    [DecidableEq (GL R E')] (h : (lines R E 2).GeneralPosition) {θ : ((Fin 2 → R) × E'') ≃ₗ[R] E}
    (hθ : frame θ ∈ (lines R E 2).S 2) (hθ₁ : frame θ₁ ∈ (lines R E 2).S 1)
    {y : Fin 3 → Submodule R E} (hy : y ∈ (lines R E 2).S 3)
    {x₀ : Fin 0 → Submodule R E} (hx₀ : x₀ ∈ (lines R E 2).S 0) (x : groupHomology (Rep.trivial k (GL R E) k) 3)
    (hx : con k h 2 0 (con k h 1 1 (con k h 0 2 (hmap (unit k hx₀) 3 x))) = 0) :
    ∃ t, homologyMap k (levi θ₁) 3 t = x := by
  have h₁ : con k h 1 1 (con k h 0 2 (hmap (unit k hx₀) 3 x)) = 0 := by
    obtain ⟨c, hc⟩ := exists_of_con_eq_zero h hx
    rw [← hc, eq_zero_succ k isUnit_two (isUnit_natCast (Nat.factorial_ne_zero _)) (by norm_num) hy 1 c, map_zero]
  obtain ⟨c, hc⟩ := exists_of_con_eq_zero h h₁
  have h₂ : c = 0 := by
    refine bd_injective k θ hθ le_rfl 2 ?_
    rw [map_zero, hmap_comp, hc, incl_con]
  rw [h₂, map_zero] at hc
  obtain ⟨c, hc'⟩ := exists_of_con_eq_zero h hc.symm
  obtain ⟨t, rfl⟩ := leviClass_surjective θ₁ k hθ₁ 3 (isUnit_natCast (Nat.factorial_ne_zero _)) (by norm_num) c
  exact ⟨t, (unit_bijective k hx₀ 3).1 ((toZ_classOf 2 k θ₁ hθ₁ hx₀ 3 t).symm.trans hc')⟩

end Kernel

end

end PlaneLines
