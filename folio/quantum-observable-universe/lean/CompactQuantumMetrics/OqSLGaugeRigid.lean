import CompactQuantumMetrics.OqSLFundamentalMaps
import MathlibExt.FreeComoduleMaps
import Mathlib.LinearAlgebra.Determinant

/-!
# `O_q(SL_n)`: any two maps that preserve the fundamental object differ by a conjugation

`R` is a commutative ring and `q` a unit of `R` with `q² − 1` a unit. A map of `O_q(SL_n)` to itself is an
algebra map that covers an automorphism `g` of the fundamental comodule `R^n` with `det g = 1`.

* `sl_gaugeRigid`: any two such maps differ by conjugation by a point, a diagonal automorphism of determinant
  one.
* `sl_isTerminal`: a pair of a base and `O_q(SL_n)` is terminal up to gauge if its base is terminal.
* `sl_not_isTerminal`: for `n ≥ 2` and `R ≠ 0` no pair is terminal without gauge classes.
-/

set_option autoImplicit false

open CategoryTheory TensorProduct MathlibExt.FundamentalComoduleMaps
  MathlibExt.FundamentalComoduleMaps.GeneratedBialgebra

universe r u₁ v₁

namespace QOU.AlgebraicSubstrate.OqMat

section SL

variable {R : Type r} [CommRing R] (q : Rˣ) (n : ℕ) {𝓑 : Type u₁} [Category.{v₁} 𝓑]

/-- `O_q(SL_n)` with its fundamental comodule `R^n`. -/
noncomputable def slPair : GeneratedBialgebra.{r, r, r} R :=
  ofCoeff (OqSL R q n) (slx R q n) sl_comul_x sl_counit_x (adjoin_slx R q n)

/-- The family with the one member `O_q(SL_n)`; the allowed isomorphisms have determinant one. -/
noncomputable def slFamily : Family.{r, r, r, 0} R where
  ι := Unit
  H _ := slPair q n
  Allowed := fun {_ _} (g : (Fin n → R) ≃ₗ[R] (Fin n → R)) => LinearMap.det g.toLinearMap = 1
  refl _ := LinearMap.det_id
  trans := fun {_ _ _} (g h : (Fin n → R) ≃ₗ[R] (Fin n → R)) hg hh => by
    change LinearMap.det (h.toLinearMap ∘ₗ g.toLinearMap) = 1
    rw [LinearMap.det_comp, hg, hh, one_mul]

variable {q n}

/-- An isomorphism that is covered by an algebra map is diagonal. -/
theorem sl_diag (hq : IsUnit ((q : R) ^ 2 - 1)) {φ : OqSL R q n →ₐ[R] OqSL R q n}
    {g : (Fin n → R) ≃ₗ[R] (Fin n → R)} (hφ : Covers (X := slPair q n) (Y := slPair q n) φ g)
    {i j : Fin n} (hij : i ≠ j) : co g.toLinearMap i j = 0 := by
  have h := (covers_ofCoeff_iff φ g).mp hφ
  refine fundamental_offDiag hq φ (co g.symm.toLinearMap) (co g.toLinearMap) (co_symm_mul g)
    (co_mul_symm g) (fun i j => ?_) hij
  calc φ (slx R q n i j)
      = ∑ k, (if i = k then (1 : R) else 0) • φ (slx R q n k j) := by simp
    _ = ∑ a, co g.symm.toLinearMap i a • ∑ k, co g.toLinearMap a k • φ (slx R q n k j) := by
        simp only [← co_symm_mul g, Finset.sum_smul, Finset.smul_sum, smul_smul]
        exact Finset.sum_comm
    _ = _ := by simp only [← h, Finset.smul_sum, smul_smul]

/-- The diagonal automorphism of `R^n` with entries `t`. -/
def diagEquiv (t s : Fin n → R) (h : ∀ i, t i * s i = 1) : (Fin n → R) ≃ₗ[R] (Fin n → R) :=
  LinearEquiv.ofLinear (LinearMap.pi fun i => (LinearMap.lsmul R R (t i)).comp (LinearMap.proj i))
    (LinearMap.pi fun i => (LinearMap.lsmul R R (s i)).comp (LinearMap.proj i))
    (LinearMap.ext fun x => funext fun i => by
      change t i * (s i * x i) = x i; linear_combination x i * h i)
    (LinearMap.ext fun x => funext fun i => by
      change s i * (t i * x i) = x i; linear_combination x i * h i)

theorem co_diagEquiv (t s : Fin n → R) (h : ∀ i, t i * s i = 1) (i j : Fin n) :
    co (diagEquiv t s h).toLinearMap i j = if i = j then t i else 0 := by
  simp [co, diagEquiv, Pi.single_apply]

theorem det_diagEquiv (t s : Fin n → R) (h : ∀ i, t i * s i = 1) :
    LinearMap.det (diagEquiv t s h).toLinearMap = ∏ i, t i := by
  refine (LinearMap.det_pi fun i => LinearMap.lsmul R R (t i)).trans ?_
  exact Finset.prod_congr rfl fun i _ => by simp

/-- A diagonal automorphism of determinant one is the action of a point. -/
theorem sl_exists_point (g : (Fin n → R) ≃ₗ[R] (Fin n → R)) (hd : LinearMap.det g.toLinearMap = 1)
    (hg : ∀ i j, i ≠ j → co g.toLinearMap i j = 0) : ∃ P : (slPair q n).Point, P.act = g := by
  have hu : ∀ i, co g.toLinearMap i i * co g.symm.toLinearMap i i = 1 := fun i => by
    have := co_mul_symm g i i
    rwa [Fintype.sum_eq_single i fun k hk => by rw [hg i k hk.symm, zero_mul], if_pos rfl] at this
  have hG : g = diagEquiv _ _ hu := LinearEquiv.toLinearMap_injective (co_injective fun i j => by
    rw [co_diagEquiv]
    split_ifs with h
    · rw [h]
    · exact hg i j h)
  have hG' : g.symm = diagEquiv (fun i => co g.symm.toLinearMap i i) (fun i => co g.toLinearMap i i)
      fun i => by rw [mul_comm, hu] := by
    conv_lhs => rw [hG]
    rfl
  have ht : ∏ i, co g.toLinearMap i i = 1 := by
    rw [← det_diagEquiv _ _ hu, ← hG, hd]
  have ht' : ∏ i, co g.symm.toLinearMap i i = 1 := by
    have : (∏ i, co g.toLinearMap i i) * ∏ i, co g.symm.toLinearMap i i = 1 := by
      rw [← Finset.prod_mul_distrib]; exact Finset.prod_eq_one fun i _ => hu i
    rwa [ht, one_mul] at this
  refine exists_point_ofCoeff g (diagChar _ ht) (diagChar _ ht') (fun i j => ?_) fun i j => ?_
  · rw [diagChar_slx]
    conv_rhs => rw [hG, co_diagEquiv]
  · rw [diagChar_slx]
    conv_rhs => rw [hG', co_diagEquiv]

/-- **Any two maps of `O_q(SL_n)` that preserve the fundamental comodule and its volume form differ by
conjugation by a point.** -/
theorem sl_gaugeRigid (hq : IsUnit ((q : R) ^ 2 - 1)) (a b : (slFamily q n).ι) :
    (slFamily q n).GaugeRigid a b := by
  refine (gaugeRigid_iff (F := slFamily q n) a).mpr ?_
  rintro (g : (Fin n → R) ≃ₗ[R] (Fin n → R)) hg ⟨φ, hφ⟩
  obtain ⟨P, hP⟩ := sl_exists_point (q := q) g hg fun _ _ => sl_diag hq hφ
  exact ⟨P, LinearEquiv.refl R _, Covers.refl _, hP ▸ rfl⟩

/-- **A pair over a terminal base is terminal up to gauge.** -/
theorem sl_isTerminal (hq : IsUnit ((q : R) ^ 2 - 1))
    (Y : Pair 𝓑 (slFamily q n)) (hY : Nonempty (Limits.IsTerminal Y.base)) :
    Nonempty (Limits.IsTerminal ((Quotient.functor gaugeRel).obj Y)) :=
  (nonempty_isTerminal_gauge_iff Y).mpr
    ⟨hY, fun _ => ⟨⟨_, .id _ _⟩, sl_gaugeRigid hq _ _⟩⟩

/-- **For `n ≥ 2` no pair is terminal without gauge classes.** -/
theorem sl_not_isTerminal [Nontrivial R] (hq : IsUnit ((q : R) ^ 2 - 1)) (hn : 2 ≤ n)
    (Y : Pair 𝓑 (slFamily q n)) : IsEmpty (Limits.IsTerminal Y) := by
  refine ⟨fun hY => ?_⟩
  let c : Fin n := ⟨0, by omega⟩
  let b : Fin n := ⟨1, by omega⟩
  have hcb : (b : ℕ) = c + 1 := rfl
  have hne : b ≠ c := fun h => absurd (congrArg Fin.val h) (by simp [b, c])
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  let t : Fin n → R := fun j => if j = c then (q : R) else if j = b then ((q⁻¹ : Rˣ) : R) else 1
  let s : Fin n → R := fun j => if j = c then ((q⁻¹ : Rˣ) : R) else if j = b then (q : R) else 1
  have hts : ∀ j, t j * s j = 1 := fun j => by
    by_cases h1 : j = c
    · simp [t, s, h1]
    · by_cases h2 : j = b
      · simp [t, s, h2, hne]
      · simp [t, s, h1, h2]
  have hdet : LinearMap.det (diagEquiv t s hts).toLinearMap = 1 := by
    rw [det_diagEquiv, Fintype.prod_eq_mul c b hne.symm fun j hj => by simp [t, hj.1, hj.2]]
    simp [t, hne]
  obtain ⟨P, hP⟩ := sl_exists_point (q := q) (diagEquiv t s hts) hdet fun i j hij => by
    rw [co_diagEquiv, if_neg hij]
  have hc : Covers (X := slPair q n) (Y := slPair q n) P.conj (diagEquiv t s hts) := hP ▸ P.covers_conj
  obtain ⟨-, hu⟩ := (nonempty_isTerminal_iff Y).mp ⟨hY⟩
  have heq : P.conj = AlgHom.id R (OqSL R q n) :=
    (hu Y.idx).unique ⟨_, hdet, hc⟩ (.id (slFamily q n) Y.idx)
  have he := (covers_ofCoeff_iff P.conj (diagEquiv t s hts)).mp hc b c
  rw [heq] at he
  simp only [co_diagEquiv, ite_smul, zero_smul, Finset.sum_ite_eq, Finset.sum_ite_eq', Finset.mem_univ,
    if_true] at he
  have he' : t c • slx R q n b c = t b • slx R q n b c := by
    rw [Finset.sum_eq_single c (fun x _ hx => by rw [if_neg hx]; exact zero_smul _ _) (by simp),
      if_pos rfl] at he
    exact he
  have hr := congrArg (fun a => (rep q 1 hcb a (0, 1)).1) he'
  simp only [map_smul, rep_slx, LinearMap.smul_apply, Prod.smul_fst] at hr
  have hv : (repArray (R := R) q 1 c b b c (0, 1)).1 = 1 := by simp [repArray, hne, shift]
  rw [hv] at hr
  simp only [t, hne, if_true, if_false, smul_eq_mul, mul_one] at hr
  refine not_isUnit_zero (M₀ := R) ?_
  convert hq using 1
  linear_combination (-(q : R)) * hr - hqi

end SL

end QOU.AlgebraicSubstrate.OqMat
