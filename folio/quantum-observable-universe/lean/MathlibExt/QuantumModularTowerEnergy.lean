import MathlibExt.QuantumModularTower
import MathlibExt.TowerMittagLeffler
import Mathlib.GroupTheory.FiniteAbelian.Basic

/-!
# No `lim¹` room on a tower with finite-dimensional rational invariants

`MathlibExt.QuantumModularTower` shows that a cocycle on the limit of a slash tower, which is
a coboundary at every level, is a coboundary on the limit iff its mismatch class in `lim¹`
of the invariants vanishes. `MathlibExt.TowerMittagLeffler` shows that `lim¹` vanishes on
any tower of finite-dimensional vector spaces (the dimension is a non-increasing "energy",
as for a Galerkin truncation in Navier–Stokes).

Put together (`isLimCoboundary_of_finiteDimensional_invariants`): if every level `M n` is a
`ℚ`-vector space and the invariants at every level are finite-dimensional over `ℚ`, then
level-wise coboundaries always glue. Combined with `quantumModular_finite` (no cohomology at
a finite level), a tower of this kind carries **no** nontrivial functional equation at all.

The `Integral` section does the same over `ℤ` for a single finite group with onto transition
maps and finitely generated levels (`isLimCoboundary_of_finite_group`, by a norm sandwich),
which covers the integral Habiro levels `ℤ[q]/((q;q)_n)` under the bar involution. So a
non-torsion functional equation on the QOU tower needs a group acting through finite quotients
that grow with the level (the cyclotomic tower with `N` growing), or `SL₂(ℤ)` acting on
`ℙ¹(ℚ)` directly. `two_adic_not_shift` shows integral `lim¹` does occur in general.

Additive maps between `ℚ`-vector spaces are `ℚ`-linear, so the slash operators and the
transition maps need no extra hypothesis. Sorry-free, generic, no analysis.
-/

namespace QuantumModular.Tower

open QuantumModular

variable {G : Type*} [Group G] {M : ℕ → Type*} [∀ n, AddCommGroup (M n)]
  [∀ n, Module ℚ (M n)] (T : SlashTower G M)

/-- The invariants at level `n`, as a `ℚ`-subspace. -/
def invSub (n : ℕ) : Submodule ℚ (M n) where
  carrier := {x | IsInvariant (T.S n) x}
  add_mem' {x y} hx hy γ := by
    simp only [Set.mem_setOf_eq] at hx hy
    rw [map_add, hx γ, hy γ]
  zero_mem' γ := map_zero _
  smul_mem' c x hx γ := by
    simp only [Set.mem_setOf_eq] at hx
    rw [map_rat_smul, hx γ]

/-- The transition map restricted to invariants, as a `ℚ`-linear map. -/
def invTrans (n : ℕ) : invSub T (n + 1) →ₗ[ℚ] invSub T n where
  toFun x := ⟨T.p n x.1, fun γ => by rw [← T.p_slash, x.2 γ]⟩
  map_add' x y := Subtype.ext (map_add _ _ _)
  map_smul' c x := Subtype.ext (map_rat_smul (T.p n) c x.1)

/-- **Finite-dimensional rational invariants ⇒ level-wise coboundaries glue.** -/
theorem isLimCoboundary_of_finiteDimensional_invariants
    [∀ n, FiniteDimensional ℚ (invSub T n)]
    (h : G → ∀ n, M n) (hh : IsLimCocycle T h) (v : ∀ n, M n)
    (hv : ∀ γ n, h γ n = defect (T.S n) (v n) γ) : IsLimCoboundary T h := by
  rw [isLimCoboundary_iff T h v hv]
  have hc := mismatch_invariant T h hh v hv
  let c' : ∀ n, invSub T n := fun n => ⟨mismatch T v n, hc n⟩
  obtain ⟨a, ha⟩ :=
    TowerML.shift_surjective_of_finiteDimensional (invTrans T) c'
  refine ⟨fun n => (a n).1, fun n => (a n).2, ?_⟩
  funext n
  have := congrArg Subtype.val (congrFun ha n)
  simpa [TowerML.shift, shift, invTrans, c'] using this

section Integral

/-! ### Integral levels, finite group: the norm sandwich

Over `ℤ` the averaging `|G|⁻¹ Σ γ` is not available, but the norm `Σ γ` is. If the transition
maps are onto, the norm of any lift of an invariant `x` is an invariant two, three, … levels up
that maps to `|G| • x`. So every image of the invariant tower contains the norms, the quotient
of the invariants by the norms is a finitely generated group killed by `|G|`, hence finite,
and the tower is Mittag-Leffler (`mittagLeffler_of_sandwich`). So `lim¹ = 0` again: with a
single finite group and finitely generated levels (the Habiro levels `ℤ[q]/((q;q)_n)` under
the bar involution, or `(ℤ/N)ˣ` at a fixed `N`), there is no `lim¹` room even integrally.
What can survive is `lim H¹` of the levels, which is killed by `|G|`. -/

variable {G : Type*} [Group G] {M : ℕ → Type*} [∀ n, AddCommGroup (M n)] (T : SlashTower G M)

/-- The invariants at level `n`, as a `ℤ`-submodule. -/
def invSubZ (n : ℕ) : Submodule ℤ (M n) where
  carrier := {x | IsInvariant (T.S n) x}
  add_mem' {x y} hx hy γ := by
    simp only [Set.mem_setOf_eq] at hx hy
    rw [map_add, hx γ, hy γ]
  zero_mem' γ := map_zero _
  smul_mem' c x hx γ := by
    simp only [Set.mem_setOf_eq] at hx
    rw [map_zsmul, hx γ]

/-- The transition map on integral invariants. -/
def invTransZ (n : ℕ) : invSubZ T (n + 1) →ₗ[ℤ] invSubZ T n where
  toFun x := ⟨T.p n x.1, fun γ => by rw [← T.p_slash, x.2 γ]⟩
  map_add' x y := Subtype.ext (map_add _ _ _)
  map_smul' c x := Subtype.ext (map_zsmul (T.p n) c x.1)

variable [Fintype G]

theorem slash_sum_invariant (n : ℕ) (x : M n) :
    IsInvariant (T.S n) (∑ γ : G, (T.S n).slash γ x) := by
  intro δ
  rw [map_sum]
  simp_rw [← (T.S n).slash_mul]
  exact Fintype.sum_equiv (Equiv.mulRight δ) _ _ (fun _ => rfl)

/-- The norm map `x ↦ Σ_γ x|γ`, into the invariants. -/
def normZ (n : ℕ) : M n →ₗ[ℤ] invSubZ T n where
  toFun x := ⟨∑ γ : G, (T.S n).slash γ x, slash_sum_invariant T n x⟩
  map_add' x y := Subtype.ext (by simp [Finset.sum_add_distrib])
  map_smul' c x := Subtype.ext (by simp [Finset.smul_sum])

theorem normZ_comm (n : ℕ) (x : M (n + 1)) :
    invTransZ T n (normZ T (n + 1) x) = normZ T n (T.p n x) := by
  apply Subtype.ext
  simp [invTransZ, normZ, map_sum, T.p_slash]

theorem normZ_of_invariant (n : ℕ) (x : invSubZ T n) :
    normZ T n x.1 = (Fintype.card G : ℤ) • x := by
  apply Subtype.ext
  simp only [normZ, LinearMap.coe_mk, AddHom.coe_mk, SetLike.val_smul]
  have : ∀ γ : G, (T.S n).slash γ x.1 = x.1 := fun γ => x.2 γ
  simp [this, Finset.card_univ]

/-- **Finite group, surjective transitions, finitely generated levels ⇒ level-wise
coboundaries glue, over `ℤ`.** -/
theorem isLimCoboundary_of_finite_group (hs : ∀ n, Function.Surjective (T.p n))
    [∀ n, Module.Finite ℤ (M n)]
    (h : G → ∀ n, M n) (hh : IsLimCocycle T h) (v : ∀ n, M n)
    (hv : ∀ γ n, h γ n = defect (T.S n) (v n) γ) : IsLimCoboundary T h := by
  let pZ : ∀ n, M (n + 1) →ₗ[ℤ] M n := fun n => (T.p n).toIntLinearMap
  let J : ∀ n, Submodule ℤ (invSubZ T n) := fun n => LinearMap.range (normZ T n)
  have hJ : ∀ k n, J n ≤ TowerML.img (R := ℤ) (N := fun n => ↥(invSubZ T n)) (invTransZ T) k n := by
    intro k n
    have htop := TowerML.img_eq_top_of_surjective pZ hs k n
    have hle := TowerML.map_img_le (R := ℤ) (N := fun n => ↥(invSubZ T n))
      (invTransZ T) pZ (normZ T) (fun n x => (normZ_comm T n x).symm) k n
    rw [htop, Submodule.map_top] at hle
    exact hle
  haveI : ∀ n, IsNoetherian ℤ (M n) := fun n => isNoetherian_of_isNoetherianRing_of_finite ℤ (M n)
  have hArt : ∀ n, IsArtinian ℤ (invSubZ T n ⧸ J n) := by
    intro n
    haveI : Module.Finite ℤ (invSubZ T n) := Module.IsNoetherian.finite ℤ _
    haveI : Module.Finite ℤ (invSubZ T n ⧸ J n) := Module.Finite.quotient ℤ (J n)
    haveI : _root_.Finite (invSubZ T n ⧸ J n) := by
      apply Module.finite_of_fg_torsion
      intro y
      induction y using Submodule.Quotient.induction_on with
      | H x =>
        refine ⟨⟨(Fintype.card G : ℤ), mem_nonZeroDivisors_of_ne_zero
          (by exact_mod_cast Fintype.card_ne_zero)⟩, ?_⟩
        show (Fintype.card G : ℤ) • (Submodule.Quotient.mk (p := J n) x) = 0
        erw [← Submodule.Quotient.mk_smul (p := J n)]
        rw [Submodule.Quotient.mk_eq_zero, ← normZ_of_invariant]
        exact ⟨x.1, rfl⟩
    exact isArtinian_of_finite
  rw [isLimCoboundary_iff T h v hv]
  have hc := mismatch_invariant T h hh v hv
  let c' : ∀ n, invSubZ T n := fun n => ⟨mismatch T v n, hc n⟩
  obtain ⟨a, ha⟩ := TowerML.shift_surjective_of_mittagLeffler (invTransZ T)
    (@TowerML.mittagLeffler_of_sandwich ℤ _ _ _ _ (invTransZ T) J hJ hArt) c'
  refine ⟨fun n => (a n).1, fun n => (a n).2, ?_⟩
  funext n
  have := congrArg Subtype.val (congrFun ha n)
  simpa [TowerML.shift, shift, invTransZ, c'] using this

end Integral

end QuantumModular.Tower
