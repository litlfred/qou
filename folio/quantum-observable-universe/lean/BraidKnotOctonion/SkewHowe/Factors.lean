import BraidKnotOctonion.SkewHowe.MutualCommutants
import BraidKnotOctonion.HeckeTensorFrobenius
import BraidKnotOctonion.GhostWeightModule

/-!
# The factors of the decomposition

For a standard tableau `T` of shape `λ ⊢ m + 1`, the part `tabPart ρ T` of `(R^d)^{⊗(m+1)}` is the
range of the idempotent of `T`.

* `trace_cartan_tabIdem`: the diagonal operator of `x_1, …, x_d` has the trace `s_λ(x_1, …, x_d)` on
  it, over every commutative ring in which `q` and every `1 - q^k`, `k ≠ 0`, are units;
* `exists_move`: over the same rings, the operators that commute with the Hecke algebra carry a
  vector `x` of the part to every vector of the part, as soon as a functional takes the value `1` at
  `x`. Over a field this is every `x ≠ 0`, so the part is simple or `0`;
* `tabPart_eq_bot_iff`: over a field, for `q` not a root of unity, it is `0` exactly when `λ` has
  more than `d` rows.

**Base ring (§7c).** A commutative ring, except in `tabPart_eq_bot_iff`, which takes the count of
highest weight vectors from the field case.

-- Ref: [cautis-kamnitzer-morrison2014] Theorem 4.2.2 (3).
-/

namespace QOU.SkewHowe

open QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing MathlibExt.QuantumExterior
open GenericParameter QOU.SchurWeyl.HeckeFrobenius QOU.Braiding.JimboCoproduct
open QOU.SchurWeyl.SeminormalRep QOU.Mathlib.RSSYTSchur Module.SplitIsotypic
open scoped TensorProduct

section Character

variable {R : Type*} [CommRing R] {q qi : R} {d m : ℕ}

theorem rhoGL_eq_jimboEnd (hqi : q * qi = 1) (h : Hecke R q qi m) :
    rhoGL (d := d) q qi hqi m h = jimboEnd hqi h := by
  suffices H : rhoGL (d := d) q qi hqi m = jimboEnd hqi from AlgHom.congr_fun H h
  apply Hecke.hom_ext
  intro i
  rw [rhoGL_σ, jimboEnd_σ]
  refine LinearMap.ext fun w => funext fun c => ?_
  rw [QOU.SchurWeyl.SiteRMatrix.braidEnd_apply]
  change _ = HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower.jimboDiag q qi (c i.castSucc) (c i.succ) * w c + _
  simp only [HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower.jimboDiag, swapAt]

theorem cartanEnd_eq_diagOp (x : Fin d → R) :
    cartanEnd (n := m + 1) x = (diagOpₗ x : Module.End R (Vec R m d)) :=
  LinearMap.ext fun w => funext fun c => cartanEnd_apply x w c

/-- The character of a shape at the idempotent of a tableau. -/
theorem character_tabIdem (hqi : q * qi = 1) (hq : GenericUnits q) {lam : Nat.Partition (m + 1)}
    (T : Tab lam) (mu : Nat.Partition (m + 1)) :
    character qi hqi hq m (partitionShape_card_succ mu) (tabIdem q qi m T)
      = if mu = lam then 1 else 0 := by
  nontriviality R
  have h := congrFun (heckeBlocks_tabIdem q qi hqi hq m T) mu
  change LinearMap.trace R _ (heckeBlocks q qi hqi hq m (tabIdem q qi m T) mu) = _
  rw [h]
  split_ifs with e
  · subst e
    rw [Pi.single_eq_same, coordUnit, LinearMap.trace_comp_comm']
    have : LinearMap.proj T ∘ₗ LinearMap.single R (fun _ : Tab mu => R) T = LinearMap.id :=
      LinearMap.proj_comp_single_same R (fun _ : Tab mu => R) T
    rw [this, LinearMap.trace_id, Module.finrank_self, Nat.cast_one]
  · rw [Pi.single_eq_of_ne e, map_zero]

/-- **The character of the part of a tableau is the Schur polynomial of its shape.** -/
theorem trace_cartan_tabIdem (hqi : q * qi = 1) (hq : GenericUnits q)
    {lam : Nat.Partition (m + 1)} (T : Tab lam) (x : Fin d → R) :
    LinearMap.trace R (Tensor R d (m + 1))
        (cartanEnd x * rhoGL q qi hqi m (tabIdem q qi m T)) = bsum (partitionShape lam) d x := by
  rw [rhoGL_eq_jimboEnd, cartanEnd_eq_diagOp]
  refine (HeckeTensorFrobenius.trace_diag_eq hqi hq x _).trans ?_
  simp only [character_tabIdem hqi hq T, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq',
    Finset.mem_univ, if_true]

end Character

section Units

variable {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1) (hq : GenericUnits q) {m : ℕ}
variable {C : Type*} [AddCommGroup C] [Module R C] (ρ : Hecke R q qi m →ₐ[R] Module.End R C)

include hqi hq

/-- The parts of two tableaux of one shape vanish together. -/
theorem tabPart_eq_bot_of {lam : Nat.Partition (m + 1)} (S T : Tab lam)
    (h : tabPart ρ S = ⊥) : tabPart ρ T = ⊥ := by
  set E := fun A B : Tab lam =>
    (heckeBlocks q qi hqi hq m).symm (Pi.single lam (coordUnit R A B)) with hE
  have h1 : ∀ A : Tab lam, tabIdem q qi m A = E A A := fun A =>
    ((AlgEquiv.symm_apply_eq _).2 (heckeBlocks_tabIdem q qi hqi hq m A).symm).symm
  have h2 : ∀ A B D : Tab lam, E A B * E B D = E A D := fun A B D => by
    simp only [hE]
    rw [← map_mul, ← Pi.single_mul, coordUnit_mul]
  have h0 : ∀ z, ρ (E S S) z = 0 := fun z => by
    have : ρ (tabIdem q qi m S) z ∈ tabPart ρ S := ⟨z, rfl⟩
    rwa [h, Submodule.mem_bot, h1] at this
  rw [Submodule.eq_bot_iff]
  rintro _ ⟨z, rfl⟩
  rw [h1, ← h2 T S T, ← h2 S S T, map_mul, map_mul, Module.End.mul_apply, Module.End.mul_apply, h0,
    map_zero]

/-- **The commutant moves a unimodular vector of a part to every vector of the part.** -/
theorem exists_move {lam : Nat.Partition (m + 1)} {T : Tab lam} {x y : C} (hx : x ∈ tabPart ρ T)
    (hy : y ∈ tabPart ρ T) (ψ : C →ₗ[R] R) (hψ : ψ x = 1) :
    ∃ u ∈ Subalgebra.centralizer R (Set.range ρ), u x = y := by
  set Q := heckeSplit hqi hq (Function.update (QuantumGL.baseTab m) lam T)
  have hQ : leftPart ρ Q lam = tabPart ρ T := by
    rw [leftPart, heckeSplit_e, Function.update_self]
  refine ⟨rankOne ρ Q lam ⟨y, hQ ▸ hy⟩ (ψ ∘ₗ Submodule.subtype _),
    (Subalgebra.mem_centralizer_iff R).2 ?_, ?_⟩
  · rintro _ ⟨h, rfl⟩
    exact (rankOne_commute ρ Q lam _ _ h).symm
  · refine (rankOne_part ρ Q lam ⟨y, hQ ▸ hy⟩ ⟨x, hQ ▸ hx⟩ _).trans ?_
    change ψ x • y = y
    rw [hψ, one_smul]

end Units

/-- **Over a field, the part of a tableau is `0` exactly when the shape has more than `d` rows.** -/
theorem tabPart_eq_bot_iff {K : Type*} [CommRing K] (hK : IsField K) {p pi : K} (hpi : p * pi = 1)
    (hroot : ∀ k : ℕ, 0 < k → p ^ k ≠ 1) {d m : ℕ} [NeZero d] {lam : Nat.Partition (m + 1)} (T : Tab lam) :
    tabPart (rhoGL (d := d) p pi hpi m) T = ⊥ ↔ d < (partitionShape lam).colLen 0 := by
  letI := hK.toField
  have hp2 : NotRootOfUnity p := fun k hk => hroot k hk
  have hp : p ≠ 0 := left_ne_zero_of_mul_eq_one hpi
  obtain rfl : pi = p⁻¹ := (inv_eq_of_mul_eq_one_right hpi).symm
  have hg : GenericUnits p := notRootOfUnity_iff_genericUnits.1 hp2
  set W := AnyChar.heckeWedderburnF p hp hp2 m
  set b := QuantumGL.baseTab m lam
  have hb : tabIdem p p⁻¹ m b = unitA W lam b b := by
    refine W.injective ?_
    rw [W_unitA]
    funext mu
    have h' : W (tabIdem p p⁻¹ m b) mu
        = LinearMap.toMatrixAlgEquiv' (heckeBlocks p p⁻¹ hpi hg m (tabIdem p p⁻¹ m b) mu) :=
      (LinearMap.toMatrixAlgEquiv'.apply_symm_apply _).symm
    rw [h', heckeBlocks_tabIdem]
    by_cases e : mu = lam
    · subst e
      rw [Pi.single_eq_same, Pi.single_eq_same]
      ext i j
      rw [LinearMap.toMatrixAlgEquiv'_apply]
      change (Pi.single b ((Pi.single j (1 : K) : Tab mu → K) b) : Tab mu → K) i
        = if b = i ∧ b = j then (1 : K) else 0
      rw [Pi.single_apply j (1 : K) b]
      by_cases h1 : i = b
      · subst h1
        rw [Pi.single_eq_same]
        simp only [true_and]
      · rw [Pi.single_eq_of_ne h1, if_neg fun h => h1 h.1.symm]
    · rw [Pi.single_eq_of_ne e, Pi.single_eq_of_ne e, map_zero]
  have hm : QuantumGL.mult d p hp hp2 m lam = tabPart (rhoGL (d := d) p p⁻¹ hpi m) b := by
    rw [tabPart, hb]; rfl
  rw [← QuantumGL.mult_eq_bot_iff_notRoot p hp hp2 m lam, hm]
  exact ⟨tabPart_eq_bot_of hpi hg _ _ _, tabPart_eq_bot_of hpi hg _ _ _⟩

end QOU.SkewHowe
