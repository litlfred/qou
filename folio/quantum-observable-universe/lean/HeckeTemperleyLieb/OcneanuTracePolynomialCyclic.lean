import HeckeTemperleyLieb.OcneanuTracePolynomial

/-!
# The trace polynomial is cyclic

Bean `qou-r2uk` (HOMFLYPT existence on braid closures).  `ptr q qi m x ∈ K[X]` is the Ocneanu
trace of `x` as a polynomial in the Markov parameter (`OcneanuTracePolynomial`).  Its cyclicity
`ptr (x y) = ptr (y x)` cannot be read off from evaluations (over a finite ring a polynomial is not
determined by its values), so it is proved by base change: `bc : H(K) → H(K[X])`, `σ_i ↦ σ_i`,
intertwines the conditional expectations (`bc_condExp`), hence

  `tr_{K[X]}(X)(bc x) = ptr x`   (`tr_bc`),

and cyclicity of the Ocneanu trace over the ring `K[X]` (`OcneanuTraceAnyRing.cyc_sym`) gives
`ptr_cyclic`.

## Base ring (§7c)

Generic `[CommRing K]`.
-/

namespace QOU.SchurWeyl.OcneanuTraceAnyRing

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeCoset
open QOU.SchurWeyl.OcneanuExpectationHecke Polynomial

variable {K : Type*} [CommRing K] (q qi : K)

noncomputable local instance algKX (n : ℕ) : Algebra K (Hecke K[X] (C q) (C qi) n) :=
  inferInstanceAs (Algebra K (RingQuot (HeckeRel K[X] (C q) (C qi) n)))

local instance towerKX (n : ℕ) : IsScalarTower K K[X] (Hecke K[X] (C q) (C qi) n) :=
  inferInstanceAs (IsScalarTower K K[X] (RingQuot (HeckeRel K[X] (C q) (C qi) n)))

theorem smul_eq_C_smul (n : ℕ) (c : K) (x : Hecke K[X] (C q) (C qi) n) : c • x = C c • x := by
  rw [← algebraMap_smul K[X] c x]; rfl

/-- **Base change** `H_n(K) → H_n(K[X])`, `σ_i ↦ σ_i`. -/
noncomputable def bc (n : ℕ) : Hecke K q qi n →ₐ[K] Hecke K[X] (C q) (C qi) n :=
  Hecke.lift K q qi n (σ K[X] (C q) (C qi) n)
    (fun i => by
      rw [σ_quadratic, smul_eq_C_smul, smul_eq_C_smul, map_sub, map_mul])
    (fun i hi => σ_braid K[X] (C q) (C qi) n i hi)
    (fun i j h => σ_commute K[X] (C q) (C qi) n i j h)

@[simp] theorem bc_σ (n : ℕ) (i : Fin n) : bc q qi n (σ K q qi n i) = σ K[X] (C q) (C qi) n i :=
  Hecke.lift_σ _ _ _ _ _ _ _ _ i

theorem bc_smul (n : ℕ) (c : K) (x : Hecke K q qi n) : bc q qi n (c • x) = C c • bc q qi n x := by
  rw [map_smul, smul_eq_C_smul]

theorem bc_incl (n : ℕ) (x : Hecke K q qi n) :
    bc q qi (n + 1) (heckeIncl K q qi n x) = heckeIncl K[X] (C q) (C qi) n (bc q qi n x) := by
  have : (bc q qi (n + 1)).comp (heckeIncl K q qi n)
      = ((heckeIncl K[X] (C q) (C qi) n).restrictScalars K).comp (bc q qi n) := by
    exact Hecke.hom_ext K q qi n fun i => by simp [heckeIncl_σ]
  exact AlgHom.congr_fun this x

theorem bc_descProd (m j : ℕ) :
    bc q qi (m + 1) (descProd (K := K) (q := q) (qi := qi) m j)
      = descProd (K := K[X]) (q := C q) (qi := C qi) m j := by
  induction j with
  | zero => simp
  | succ j ih => rw [descProd_succ, descProd_succ, map_mul, ih, bc_σ]

theorem bc_cosetFam : ∀ (m : ℕ) (p : cosetIndex m),
    bc q qi m (cosetFam (K := K) (q := q) (qi := qi) m p)
      = cosetFam (K := K[X]) (q := C q) (qi := C qi) m p
  | 0, _ => by simp [cosetFam]
  | m + 1, p => by
      rw [cosetFam_succ, cosetFam_succ, map_mul, bc_incl, bc_cosetFam m p.1, bc_descProd]

theorem bc_tail : ∀ (m j : ℕ), bc q qi m (tail q qi m j) = tail (C q) (C qi) m j
  | 0, _ => by simp [tail]
  | m + 1, j => by simp only [tail]; exact bc_descProd q qi m (j - 1)

/-- **Base change intertwines the conditional expectations.** -/
theorem bc_condExp (z : K) (m : ℕ) (x : Hecke K q qi (m + 1)) :
    bc q qi m (condExp q qi z m x) = condExp (C q) (C qi) (C z) m (bc q qi (m + 1) x) := by
  let L1 : Hecke K q qi (m + 1) →ₗ[K] Hecke K[X] (C q) (C qi) m :=
    (bc q qi m).toLinearMap ∘ₗ condExp q qi z m
  let L2 : Hecke K q qi (m + 1) →ₗ[K] Hecke K[X] (C q) (C qi) m :=
    (condExp (C q) (C qi) (C z) m).restrictScalars K ∘ₗ (bc q qi (m + 1)).toLinearMap
  suffices h : L1 = L2 from LinearMap.congr_fun h x
  refine (cosetBasis q qi (m + 1)).ext fun p => ?_
  simp only [L1, L2, LinearMap.coe_comp, Function.comp_apply, AlgHom.toLinearMap_apply,
    LinearMap.coe_restrictScalars, cosetBasis_apply]
  rw [condExp_cosetFam, bc_cosetFam, condExp_cosetFam, map_mul, bc_cosetFam]
  congr 1
  by_cases h : (p.2 : ℕ) = 0
  · simp [eVal, h]
  · simp only [eVal, h, if_false]
    rw [bc_smul, bc_tail]

/-- **The trace over `K[X]` at `X`, on base-changed elements, is the trace polynomial.** -/
theorem tr_bc : ∀ (m : ℕ) (x : Hecke K q qi m), tr (C q) (C qi) X m (bc q qi m x) = ptr q qi m x
  | 0, x => by
      obtain ⟨c, rfl⟩ := eq_smul_one_zero q qi x
      rw [bc_smul, map_one, map_smul, smul_eq_mul]
      show C c * symTrace (C q) (C qi) 0 1 = (monomial 0) (symTrace q qi 0 (c • 1))
      rw [symTrace_one, map_smul, symTrace_one, smul_eq_mul, mul_one, mul_one,
        Polynomial.monomial_zero_left]
  | m + 1, x => by
      rw [tr_succ, condExp_affine (C q) (C qi) X m]
      simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.sub_apply]
      have h0 := bc_condExp q qi 0 m x
      have h1 := bc_condExp q qi 1 m x
      rw [map_zero] at h0; rw [map_one] at h1
      rw [← h0, ← h1, ← map_sub, map_add, map_smul, tr_bc m, tr_bc m, smul_eq_mul]
      simp only [ptr, LinearMap.add_apply, LinearMap.coe_comp, Function.comp_apply,
        LinearMap.mulLeft_apply, LinearMap.sub_apply]

/-- **The trace polynomial is cyclic.** -/
theorem ptr_cyclic (m : ℕ) (x y : Hecke K q qi m) : ptr q qi m (x * y) = ptr q qi m (y * x) := by
  rw [← tr_bc, ← tr_bc, show bc q qi m (x * y) = bc q qi m x * bc q qi m y from map_mul _ x y,
    show bc q qi m (y * x) = bc q qi m y * bc q qi m x from map_mul _ y x, (cyc_sym (C q) (C qi) X m).1]

end QOU.SchurWeyl.OcneanuTraceAnyRing
