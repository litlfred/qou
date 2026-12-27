import MathlibExt.AbelianSecondHomology
import MathlibExt.ConfigurationSequence
import MathlibExt.HomologyConjugate
import MathlibExt.LineFaces
import MathlibExt.PlaneLines

/-!
# Generators of the homology of the general linear group in degree one

Let `R` be a commutative ring with many units, `k` a `ℚ`-algebra, and `E ≃ R ⊕ Rᵐ`.

* `LineGenerators.frame_mem`: the lines of a decomposition are in general position.
* `LineGenerators.toZ_leviClass`: the boundary of the class of one line is the class given by the block diagonal
  automorphisms.
* `LineGenerators.scalarOne_surjective`: `H_1(Rˣ; k) → H_1(GL(E); k)`, for the scalars on the first summand, is
  surjective.
-/

open CategoryTheory AlternatingChains Config Submodule Module groupHomology KTheory LineConfiguration LineStabilizer
  LineHomology
open scoped Pointwise

universe u

namespace LineGenerators

local notation "GL" => LinearMap.GeneralLinearGroup

noncomputable section

section Decidable

variable {R M M' : Type u} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup M'] [Module R M']
  {r : ℕ} (b : Basis (Fin r) R M)

/-- Linear maps from a free module of finite rank have decidable equality. -/
abbrev decidableEqHom [DecidableEq M'] : DecidableEq (M →ₗ[R] M') := fun f g =>
  decidable_of_iff (∀ i, f (b i) = g (b i)) ⟨fun h => b.ext h, fun h i => by rw [h]⟩

/-- Automorphisms of a free module of finite rank have decidable equality. -/
abbrev decidableEqGL [DecidableEq M] : DecidableEq (GL R M) := fun f g =>
  decidable_of_iff (∀ i, f.1 (b i) = g.1 (b i)) ⟨fun h => Units.ext (b.ext h), fun h i => by rw [h]⟩

end Decidable

variable {R E E' : Type u} [CommRing R] [AddCommGroup E] [Module R E] [AddCommGroup E'] [Module R E'] {n r N : ℕ}

/-- **The lines of a decomposition are in general position.** -/
theorem frame_mem (θ : ((Fin n → R) × E') ≃ₗ[R] E) (b : Basis (Fin r) R E') (hN : n + r = N) :
    frame θ ∈ (lines R E N).S n := by
  subst hN
  refine LineHomology.frame_mem θ (b := (((Pi.basisFun R (Fin n)).prod b).map θ).reindex finSumFinEquiv)
    (Fin.castAddEmb r) fun i => ?_
  have h : finSumFinEquiv.symm (Fin.castAddEmb r i) = Sum.inl i := finSumFinEquiv_symm_apply_castAdd i
  rw [Basis.reindex_apply, h, Basis.map_apply, Basis.prod_apply]
  change θ (Pi.single i 1, 0) = θ (Pi.basisFun R (Fin n) i, 0)
  rw [Pi.basisFun_apply]

theorem nil_mem (b : Basis (Fin N) R E) (x : Fin 0 → Submodule R E) : x ∈ (lines R E N).S 0 := by
  have h := span_basis_mem b (⟨fun i : Fin 0 => i.elim0, fun i => i.elim0⟩ : Fin 0 ↪ Fin N)
  rwa [Subsingleton.elim x _]

variable (k : Type u) [CommRing k]

/-- **The boundary of the class of one line.** -/
theorem toZ_leviClass (θ : ((Fin 1 → R) × E') ≃ₗ[R] E) (hθ : frame θ ∈ (lines R E N).S 1)
    {x₀ : Fin 0 → Submodule R E} (hx₀ : x₀ ∈ (lines R E N).S 0) (q : ℕ) (z) :
    hmap ((lines R E N).toZ k 0) q (leviClass θ k hθ q z) = hmap (unit k hx₀) q (homologyMap k (levi θ) q z) := by
  have e₁ := groupHomology.map_comp (A := Rep.trivial k ((Fin 1 → Rˣ) × GL R E') k) (B := (lines R E N).C k 1)
    (C := (lines R E N).Z k 0) (levi θ) (MonoidHom.id _) (classHom k (levi θ) hθ (levi_smul_frame θ))
    ((lines R E N).toZ k 0) q
  have e₂ := groupHomology.map_comp (A := Rep.trivial k ((Fin 1 → Rˣ) × GL R E') k) (B := Rep.trivial k (GL R E) k)
    (C := (lines R E N).Z k 0) (levi θ) (MonoidHom.id _) (𝟙 _) (unit k hx₀) q
  refine (congrArg (fun φ => φ.hom z) e₁).symm.trans (Eq.trans ?_ (congrArg (fun φ => φ.hom z) e₂))
  refine congrArg (fun φ => φ.hom z) (map_congr k (C := (lines R E N).Z k 0) q rfl _ _ (Subtype.ext ?_))
  change bd k ((1 : k) • wedge k (frame θ)) = (1 : k) • wedge k x₀
  rw [one_smul, one_smul, bd_wedge, Fin.sum_univ_one, Fin.val_zero, pow_zero, one_smul, wedge_zero, wedge_zero]

variable (R) in
/-- A decomposition of `Rᵃ⁺ᵇ`. -/
def split {a b c : ℕ} (h : a + b = c) : ((Fin a → R) × (Fin b → R)) ≃ₗ[R] (Fin c → R) :=
  (LinearEquiv.sumArrowLequivProdArrow (Fin a) (Fin b) R R).symm.trans
    (LinearEquiv.funCongrLeft R R (finSumFinEquiv.trans (finCongr h)).symm)

/-- The scalars on the first summand. -/
def scalarOne (θ : ((Fin 1 → R) × E') ≃ₗ[R] E) : Rˣ →* GL R E := (levi θ).comp
  { toFun := fun a => (fun _ => a, 1)
    map_one' := rfl
    map_mul' := fun _ _ => Prod.ext rfl (one_mul _).symm }

theorem scalarOne_smul (θ : ((Fin 1 → R) × E') ≃ₗ[R] E) (a : Rˣ) (x : (Fin 1 → R) × E') :
    scalarOne θ a • θ x = θ (fun i => a * x.1 i, x.2) := levi_smul θ _ x

variable [Algebra ℚ k] [ManyUnits R] [DecidableEq R]

/-- `H_0(GL(E); Z_1) = 0`. -/
theorem zero_eq_zero {m : ℕ} [DecidableEq (GL R E)] (θ : ((Fin 1 → R) × (Fin m → R)) ≃ₗ[R] E)
    (w : groupHomology ((lines R E (1 + m)).Z k 1) 0) : w = 0 := by
  have hg : (lines R E (1 + m)).GeneralPosition := generalPosition (by omega)
  obtain ⟨c, rfl⟩ := toZ_surjective_zero hg w
  suffices hc : c = 0 by rw [hc, map_zero]
  have h2 : IsUnit (2 : k) := PlaneLines.isUnit_two
  have hf (n : ℕ) : IsUnit (n.factorial : k) := PlaneLines.isUnit_natCast (Nat.factorial_ne_zero n)
  match m with
  | 0 =>
    obtain ⟨v, hv⟩ := hg 1 {frame θ} (Set.finite_singleton _) (by
      rintro _ rfl; exact frame_mem θ (Pi.basisFun R (Fin 0)) rfl)
    exact eq_zero_succ k h2 (hf 2) (by norm_num) (hv _ rfl) 0 c
  | m + 1 =>
    let θ₂ : ((Fin 2 → R) × (Fin m → R)) ≃ₗ[R] E :=
      ((split R (show 2 + m = 1 + (m + 1) by omega)).trans (split R rfl).symm).trans θ
    let _ := decidableEqGL (Pi.basisFun R (Fin m))
    let _ := decidableEqHom (M' := Fin 2 → R) (Pi.basisFun R (Fin m))
    exact eq_zero_of_lt (θ := θ₂) k h2 (hf 2) (by omega)
      (frame_mem θ₂ (Pi.basisFun R (Fin m)) (by omega)) (by omega) c

/-- `H_1(GL(E); k)` is generated by the block diagonal automorphisms. -/
theorem levi_surjective_one {m : ℕ} [DecidableEq (GL R E)] (θ : ((Fin 1 → R) × (Fin m → R)) ≃ₗ[R] E) :
    Function.Surjective (homologyMap k (levi θ) 1) := fun y => by
  let b : Basis (Fin (1 + m)) R E :=
    (((Pi.basisFun R (Fin 1)).prod (Pi.basisFun R (Fin m))).map θ).reindex finSumFinEquiv
  have hg : (lines R E (1 + m)).GeneralPosition := generalPosition (by omega)
  have hx₀ := nil_mem b fun i => i.elim0
  have hθ := frame_mem θ (Pi.basisFun R (Fin m)) rfl
  obtain ⟨c, hc⟩ := exists_of_con_eq_zero hg (zero_eq_zero k θ (con k hg 0 0 (hmap (unit k hx₀) 1 y)))
  let _ := decidableEqGL (Pi.basisFun R (Fin m))
  let _ := decidableEqHom (M' := Fin 1 → R) (Pi.basisFun R (Fin m))
  obtain ⟨z, rfl⟩ := leviClass_surjective θ k hθ 1
    (PlaneLines.isUnit_natCast (Nat.factorial_ne_zero 1)) (by omega) c
  exact ⟨z, (unit_bijective k hx₀ 1).1 ((toZ_leviClass k θ hθ hx₀ 1 z).symm.trans hc)⟩

omit [Algebra ℚ k] [DecidableEq R] [ManyUnits R] in
/-- A class of degree one is in the image if the group elements are. -/
theorem surjective_of_classOne {G H : Type u} [Group G] [Group H] (f : G →* H)
    (h : ∀ g : H, classOne k g 1 ∈ LinearMap.range (homologyMap k f 1)) : Function.Surjective (homologyMap k f 1) := by
  intro x
  change x ∈ LinearMap.range (homologyMap k f 1)
  induction x using classOne_induction with
  | zero => exact zero_mem _
  | add x y hx hy => exact add_mem hx hy
  | cls g c => rw [AbelianHomology.classOne_eq_smul]; exact Submodule.smul_mem _ _ (h g)

/-- **`H_1(GL(E); k)` is generated by the scalars on the first summand.** -/
theorem scalarOne_surjective (m : ℕ) : ∀ {E : Type u} [AddCommGroup E] [Module R E]
    (θ : ((Fin 1 → R) × (Fin m → R)) ≃ₗ[R] E), Function.Surjective (homologyMap k (scalarOne θ) 1) := by
  induction m with
  | zero =>
    intro E _ _ θ
    let b : Basis (Fin (1 + 0)) R E :=
      (((Pi.basisFun R (Fin 1)).prod (Pi.basisFun R (Fin 0))).map θ).reindex finSumFinEquiv
    let _ : DecidableEq E := θ.symm.injective.decidableEq
    let _ := decidableEqGL b
    intro y
    obtain ⟨z, rfl⟩ := levi_surjective_one k θ y
    obtain ⟨z, rfl⟩ := surjective_of_classOne k (G := Rˣ) (H := (Fin 1 → Rˣ) × GL R (Fin 0 → R))
      { toFun := fun a => (fun _ => a, 1), map_one' := rfl, map_mul' := fun _ _ => Prod.ext rfl (one_mul _).symm }
      (fun g => ⟨classOne k (g.1 0) 1, (homologyMap_classOne k _ _ _).trans (congrArg (classOne k · 1)
        (Prod.ext (funext fun i => congrArg g.1 (Subsingleton.elim _ _))
          (Units.ext (LinearMap.ext fun _ => Subsingleton.elim _ _))))⟩) z
    exact ⟨z, homologyMap_comp k _ _ 1 z⟩
  | succ m ih =>
    intro E _ _ θ
    let b : Basis (Fin (1 + (m + 1))) R E :=
      (((Pi.basisFun R (Fin 1)).prod (Pi.basisFun R (Fin (m + 1)))).map θ).reindex finSumFinEquiv
    let _ : DecidableEq E := θ.symm.injective.decidableEq
    let _ := decidableEqGL b
    let θ' : ((Fin 1 → R) × (Fin m → R)) ≃ₗ[R] (Fin (m + 1) → R) := split R (Nat.add_comm 1 m)
    refine surjective_of_classOne k _ fun g => ?_
    obtain ⟨z, hz⟩ := levi_surjective_one k θ (classOne k g 1)
    rw [← hz]
    clear hz
    induction z using classOne_induction with
    | zero => rw [map_zero]; exact zero_mem _
    | add x y hx hy => rw [map_add]; exact add_mem hx hy
    | cls g c =>
      rw [homologyMap_classOne, AbelianHomology.classOne_eq_smul]
      refine Submodule.smul_mem _ _ ?_
      let j : GL R (Fin (m + 1) → R) →* GL R E := (levi θ).comp (MonoidHom.inr _ _)
      have hg : levi θ g = scalarOne θ (g.1 0) * j g.2 := by
        refine Eq.trans (congrArg (levi θ) ?_) (map_mul (levi θ) _ _)
        exact Prod.ext (funext fun i => (congrArg g.1 (Subsingleton.elim i 0)).trans (mul_one _).symm) (one_mul _).symm
      rw [hg, classOne_mul]
      refine add_mem ⟨classOne k (g.1 0) 1, homologyMap_classOne k _ _ _⟩ ?_
      rw [← homologyMap_classOne]
      obtain ⟨w, hw⟩ := ih θ' (classOne k g.2 1)
      rw [← hw, ← homologyMap_comp]
      let σ : ((Fin 1 → R) × (Fin (m + 1) → R)) ≃ₗ[R] ((Fin 1 → R) × (Fin (m + 1) → R)) :=
        LinearEquiv.ofInvolutive
          { toFun := fun x => ((θ'.symm x.2).1, θ' (x.1, (θ'.symm x.2).2))
            map_add' := fun x y => by rw [Prod.snd_add, map_add]; exact Prod.ext rfl (map_add θ' (_, _) (_, _))
            map_smul' := fun c x => by rw [Prod.smul_snd, map_smul]; exact Prod.ext rfl (map_smul θ' c (_, _)) }
          fun x => by
            change ((θ'.symm (θ' _)).1, θ' (_, (θ'.symm (θ' _)).2)) = x
            rw [LinearEquiv.symm_apply_apply]
            exact Prod.ext rfl (θ'.apply_symm_apply x.2)
      let s : GL R E := LinearMap.GeneralLinearGroup.congrLinearEquiv θ (LinearMap.GeneralLinearGroup.ofLinearEquiv σ)
      have hs (x : (Fin 1 → R) × (Fin (m + 1) → R)) : s • θ x = θ (σ x) := congr_smul θ _ x
      have hσ (u : Fin 1 → R) (x : Fin 1 → R) (w : Fin m → R) : σ (x, θ' (u, w)) = (u, θ' (x, w)) := by
        change ((θ'.symm (θ' _)).1, θ' (_, (θ'.symm (θ' _)).2)) = _
        rw [LinearEquiv.symm_apply_apply]
      have hc : (MulAut.conj s).toMonoidHom.comp (j.comp (scalarOne θ')) = scalarOne θ := MonoidHom.ext fun a => by
        change s * j (scalarOne θ' a) * s⁻¹ = scalarOne θ a
        refine mul_inv_eq_iff_eq_mul.2 (Units.ext (LinearMap.ext fun x => ?_))
        obtain ⟨⟨x, y⟩, rfl⟩ := θ.surjective x
        obtain ⟨⟨u, w⟩, rfl⟩ := θ'.surjective y
        change s • levi θ (1, scalarOne θ' a) • θ (x, θ' (u, w)) = scalarOne θ a • s • θ (x, θ' (u, w))
        have h₁ (g : GL R (Fin (m + 1) → R)) (y : Fin (m + 1) → R) : levi θ (1, g) • θ (x, y) = θ (x, g • y) :=
          (levi_smul θ _ _).trans (congrArg (fun z => θ (z, g • y)) (funext fun i => one_mul _))
        rw [h₁, scalarOne_smul, hs, hs, hσ, hσ, scalarOne_smul]
      refine ⟨w, ?_⟩
      rw [← hc, homologyMap_comp, KTheory.homologyMap_conj]

end

end LineGenerators
