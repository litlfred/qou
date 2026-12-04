import MathlibExt.QuantumModularTower
import MathlibExt.TowerMittagLeffler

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

So in QOU a nontrivial functional equation on the tower needs integral coefficients (the
Habiro levels `ℤ[q]/((q;q)_n)` over `ℤ`, where `two_adic_not_shift` shows `lim¹ ≠ 0` can
happen, and the obstruction is a `p`-adic number that is not an integer), or levels whose
invariants are infinite-dimensional over `ℚ`, or `SL₂(ℤ)` acting on `ℙ¹(ℚ)` directly.

Additive maps between `ℚ`-vector spaces are `ℚ`-linear, so the slash operators and the
transition maps need no extra hypothesis. Sorry-free, generic, no analysis.
-/

namespace QOU.Infra.QuantumModular.Tower

open QOU.Infra.QuantumModular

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
    QOU.Infra.TowerML.shift_surjective_of_finiteDimensional (invTrans T) c'
  refine ⟨fun n => (a n).1, fun n => (a n).2, ?_⟩
  funext n
  have := congrArg Subtype.val (congrFun ha n)
  simpa [QOU.Infra.TowerML.shift, shift, invTrans, c'] using this

end QOU.Infra.QuantumModular.Tower
