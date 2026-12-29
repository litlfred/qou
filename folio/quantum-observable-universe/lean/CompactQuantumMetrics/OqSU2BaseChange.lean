import CompactQuantumMetrics.OqSU2DualizingSmallCases

/-!
# Specialisation of the deformation parameter of `O_q(SU(2))`

* `baseChange`: for a commutative `R`-algebra `S`, the algebra `S ⊗ O_q(SU(2))` is `O_{q'}(SU(2))` over `S`, with `q'` the image of `q`.
* `comm_iff`: `O_q(SU(2))` is commutative exactly when `q = 1`.
-/

set_option autoImplicit false

open TensorProduct

namespace QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R]

section BaseChange

variable (S : Type*) [CommRing S] [Algebra R S] (q : Rˣ)

/-- The image of the parameter. -/
def param : Sˣ := Units.map (algebraMap R S).toMonoidHom q

/-- The relations over `R` and over `S` are the same. -/
theorem quadruple_iff {B : Type*} [Ring B] [Algebra S B] [Algebra R B] [IsScalarTower R S B] (a b g d : B) :
    IsOqSU2Quadruple (R := S) (param S q) a b g d ↔ IsOqSU2Quadruple (R := R) q a b g d := by
  have k : ∀ x : B, ((param S q : Sˣ) : S) • x = (q : R) • x := fun x => algebraMap_smul S (q : R) x
  have k' : ∀ x : B, (((param S q)⁻¹ : Sˣ) : S) • x = ((q⁻¹ : Rˣ) : R) • x := fun x => algebraMap_smul S ((q⁻¹ : Rˣ) : R) x
  constructor
  · rintro ⟨h1, h2, h3, h4, h5, h6, h7⟩
    simp only [k, k'] at h1 h2 h3 h4 h6 h7
    exact ⟨h1, h2, h3, h4, h5, h6, h7⟩
  · rintro ⟨h1, h2, h3, h4, h5, h6, h7⟩
    simp only [← k, ← k'] at h1 h2 h3 h4 h6 h7
    exact ⟨h1, h2, h3, h4, h5, h6, h7⟩

omit [CommRing S] [Algebra R S] in
/-- The generators, and their images under algebra maps, satisfy the relations. -/
theorem quadruple_map {B : Type*} [Ring B] [Algebra R B] (i : OqSU2 R q →ₐ[R] B) :
    IsOqSU2Quadruple (R := R) q (i (α q)) (i (β q)) (i (γ q)) (i (δ q)) :=
  ⟨by rw [← map_mul, ← map_mul, rel_ab, map_smul], by rw [← map_mul, ← map_mul, rel_ag, map_smul],
    by rw [← map_mul, ← map_mul, rel_bd, map_smul], by rw [← map_mul, ← map_mul, rel_gd, map_smul], by rw [← map_mul, ← map_mul, rel_bg],
    by rw [← map_mul, ← map_mul, ← map_smul, ← map_sub, rel_det_left, map_one],
    by rw [← map_mul, ← map_mul, ← map_smul, ← map_sub, rel_det_right, map_one]⟩

/-- **Base change.** A ring homomorphism `R → S` that sends `q` to `q'` identifies `S ⊗ O_q(SU(2))` with `O_{q'}(SU(2))`. -/
theorem exists_baseChange : ∃ e : S ⊗[R] OqSU2 R q ≃ₐ[S] OqSU2 S (param S q), e (1 ⊗ₜ α q) = α (param S q) ∧
    e (1 ⊗ₜ β q) = β (param S q) ∧ e (1 ⊗ₜ γ q) = γ (param S q) ∧ e (1 ⊗ₜ δ q) = δ (param S q) := by
  haveI : IsScalarTower R S (OqSU2 S (param S q)) := inferInstance
  let f : OqSU2 R q →ₐ[R] OqSU2 S (param S q) := liftQuadruple q (α _) (β _) (γ _) (δ _)
    ((quadruple_iff S q _ _ _ _).1 (quadruple_map (param S q) (AlgHom.id S _)))
  let F : S ⊗[R] OqSU2 R q →ₐ[S] OqSU2 S (param S q) := Algebra.TensorProduct.lift (Algebra.ofId S _) f fun s x =>
    Algebra.commutes s (f x)
  let i : OqSU2 R q →ₐ[R] S ⊗[R] OqSU2 R q := Algebra.TensorProduct.includeRight
  let G : OqSU2 S (param S q) →ₐ[S] S ⊗[R] OqSU2 R q := liftQuadruple _ (i (α q)) (i (β q)) (i (γ q)) (i (δ q))
    ((quadruple_iff S q _ _ _ _).2 (quadruple_map q i))
  have hF : ∀ x, F (1 ⊗ₜ x) = f x := fun x => by
    change algebraMap S _ 1 * f x = f x
    rw [map_one, one_mul]
  have f0 : F (i (α q)) = α _ := (hF _).trans (liftQuadruple_alpha ..)
  have f1 : F (i (β q)) = β _ := (hF _).trans (liftQuadruple_beta ..)
  have f2 : F (i (γ q)) = γ _ := (hF _).trans (liftQuadruple_gamma ..)
  have f3 : F (i (δ q)) = δ _ := (hF _).trans (liftQuadruple_delta ..)
  have g0 : G (α _) = i (α q) := liftQuadruple_alpha ..
  have g1 : G (β _) = i (β q) := liftQuadruple_beta ..
  have g2 : G (γ _) = i (γ q) := liftQuadruple_gamma ..
  have g3 : G (δ _) = i (δ q) := liftQuadruple_delta ..
  have FG : F.comp G = AlgHom.id S _ := algHom_ext ((congrArg F g0).trans f0) ((congrArg F g1).trans f1) ((congrArg F g2).trans f2)
    ((congrArg F g3).trans f3)
  have GF : G.comp F = AlgHom.id S _ := Algebra.TensorProduct.ext (by ext) (algHom_ext ((congrArg G f0).trans g0)
    ((congrArg G f1).trans g1) ((congrArg G f2).trans g2) ((congrArg G f3).trans g3))
  exact ⟨AlgEquiv.ofAlgHom F G FG GF, f0, f1, f2, f3⟩

end BaseChange

/-- `β` and `γ`, and more generally the ordered monomials, are free: a multiple of `β α` vanishes only for the coefficient `0`. -/
theorem smul_beta_alpha {q : Rˣ} {r : R} (h : r • (β q * α q) = 0) : r = 0 := by
  have h1 : r • (α q * β q) = 0 := by rw [rel_ab, smul_comm, h, smul_zero]
  have e : pbwBasis (R := R) q (1, 1, 0) = α q * β q := by
    rw [pbwBasis_apply]
    simp [pbwMono, monoA, monoY]
  have h2 := DFunLike.congr_fun (congrArg (pbwBasis (R := R) q).repr h1) (1, 1, 0)
  rw [map_smul, ← e, Module.Basis.repr_self, map_zero, Finsupp.smul_apply, Finsupp.single_eq_same, smul_eq_mul, mul_one] at h2
  exact h2

/-- The algebra is commutative exactly when `q = 1`. -/
theorem comm_iff (q : Rˣ) : (∀ x y : OqSU2 R q, x * y = y * x) ↔ q = 1 := by
  refine ⟨fun h => ?_, fun h => by subst h; exact comm_one⟩
  have k : (1 - (q : R)) • (β q * α q) = 0 := by
    refine (sub_smul (1 : R) (q : R) (β q * α q)).trans ?_
    rw [one_smul, ← rel_ab, h (β q), sub_self]
  exact Units.ext (sub_eq_zero.1 (smul_beta_alpha k)).symm

end QOU.AlgebraicSubstrate.OqSU2
