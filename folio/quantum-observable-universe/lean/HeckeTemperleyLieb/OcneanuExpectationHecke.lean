import HeckeTemperleyLieb.HeckeRegularRep
import HeckeTemperleyLieb.HeckeColimitFamilyTrace
import HeckeTemperleyLieb.OcneanuExpectationLadder

/-!
# The Ocneanu conditional expectation on the Iwahori–Hecke tower, constructed

Bean `qou-cds1`, route C, gap A (continued).  `OcneanuExpectationLadder` proved the shifted-block
ladder `E_{6→3}(x·y) = tr(y)·x`, `E_{12→6}(X·Y) = tr(Y)·X` for **any** tower carrying an
`OcneanuExpectation`, and left its existence on the Hecke tower as a structure parameter.  This
file **constructs** it, over any commutative ring, at any Markov parameter `z`.

## The construction

Indexing: `Hecke K q qi m = H_{m+1}(q)` (generators `σ_0, …, σ_{m-1}`), `ι = heckeIncl`, and
`r_j = descProd m j = σ_m σ_{m-1} ⋯ σ_{m-j+1} ∈ Hecke (m+1)`.

1. **Freeness of the coset decomposition.**  `HeckeRegularRep.stdBasisAny` (the `T_w` basis over
   any commutative ring, via the regular representation) reindexed by `permOfEquiv` is a basis
   `cosetBasis` whose vectors are the coset family `cosetFam (m+1) (b, j) = ι(cosetFam m b) · r_j`.
   So `Hecke (m+1) = ⨁_j ι(Hecke m) · r_j`, free as a left `Hecke m`-module.
2. **The level map** `condExp m : Hecke (m+1) →ₗ Hecke m` is defined on that basis by
   `ι(T_b) · r_0 ↦ T_b` and `ι(T_b) · r_j ↦ z • (T_b · t_j)` for `j ≥ 1`, where
   `r_j = σ_m · ι(t_j)` and `t_j = σ_{m-1} ⋯ σ_{m-j+1}` (`tail`).
3. **It is a bimodule map.**  Left `Hecke m`-linearity is immediate from the basis
   (`condExp_incl_mul`).  Right linearity (`condExp_mul_incl`) is checked on the generators,
   by the four cases of the coset bubble `HeckeCoset.descProd_mul_σ_of_*` at level `m` (for
   `r_j σ_i`) and again at level `m-1` (for `t_j σ_i`): far commutation, lengthening, the
   quadratic relation and the braid relation.  Then `adjoin_range_σ_eq_top` extends it.
4. Hence `condExp m (ι a) = a` and `condExp m (ι v · σ_m · ι w) = z • (v · w)`
   (`condExp_incl`, `condExp_sandwich`): the two Ocneanu rules.
5. **On the colimit.**  For each `k`, the maps `Hecke m → HeckeLim` given by the identity below
   level `k` and by descent `condExp` down to level `k` above it are compatible with the
   inclusions, so they lift to `E k : HeckeLim →ₗ HeckeLim` (`expLim`).

`ocneanuExpectationHecke U hqi` packages `E` as an `OcneanuExpectation` for the colimit Markov
trace `ocneanuMarkovTraceAt U hqi` of **any** Markov trace family `U` at parameter `z` (the
expectation itself does not depend on `U`, only on `z`).  With it every theorem of
`OcneanuExpectationLadder` holds on the actual Hecke tower with no remaining hypothesis on the
expectation: `hecke_sixToThree`, `hecke_twelveToSix`, `hecke_twelveToThree` below.

## Scope

* No hypothesis on `q`, `qi` or `z` in the construction; `q * qi = 1` only where the colimit
  Markov trace needs it.  So it holds at the convention-D value `z_D` and at roots of unity.
* The Markov trace family `U` at a given `z` is an input; families are proved to exist at every
  `z` over a field with `q`, `q²` not roots of unity (`SeminormalRep.ocneanuMarkovTraceEveryZ`).
* Nothing here is compared with experiment.

Base ring: generic `[CommRing K]`.

-- Ref: [jones1987] https://doi.org/10.2307/1971403 (§5: the conditional expectation `H_{n+1} → H_n`)
-- Ref: [geckpfeiffer2000] https://doi.org/10.1093/oso/9780198502500.001.0001 (§4.4: the `T_w` basis)
-- Ref: [leitner2026] docs/audits/2026-11-27-cds1-gap-is-not-in-the-word.md, item 4
-/

namespace QOU.SchurWeyl.OcneanuExpectationHecke

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeCoset
open QOU.SchurWeyl.HeckeDirectedSystem QOU.SchurWeyl.HeckeColimit

variable {K : Type*} [CommRing K] (q qi z : K)

/-! ## 1. The coset basis -/

/-- The coset family is a basis, over any commutative ring (the `T_w` basis reindexed). -/
noncomputable def cosetBasis (m : ℕ) : Module.Basis (cosetIndex m) K (Hecke K q qi m) :=
  (stdBasisAny q qi m).reindex (permOfEquiv m).symm

@[simp] theorem cosetBasis_apply (m : ℕ) (p : cosetIndex m) :
    cosetBasis q qi m p = cosetFam m p := by
  simp [cosetBasis, stdBasisAny_apply, stdElt]

/-! ## 2. The level map -/

/-- `t_j`: the coset representative `r_j` with its top letter `σ_m` removed, read one level
down.  `tail 0 j = 1`; `tail (m'+1) j = descProd m' (j-1)`. -/
noncomputable def tail : (m : ℕ) → ℕ → Hecke K q qi m
  | 0, _ => 1
  | m' + 1, j => descProd m' (j - 1)

/-- The value of the expectation on `r_j`: `1` for `j = 0`, `z • t_j` otherwise. -/
noncomputable def eVal (m j : ℕ) : Hecke K q qi m := if j = 0 then 1 else z • tail q qi m j

/-- **The conditional expectation** `Hecke (m+1) → Hecke m`, defined on the coset basis. -/
noncomputable def condExp (m : ℕ) : Hecke K q qi (m + 1) →ₗ[K] Hecke K q qi m :=
  (cosetBasis q qi (m + 1)).constr K (fun p => cosetFam m p.1 * eVal q qi z m p.2.val)

theorem condExp_cosetFam (m : ℕ) (p : cosetIndex (m + 1)) :
    condExp q qi z m (cosetFam (m + 1) p) = cosetFam m p.1 * eVal q qi z m p.2.val := by
  rw [← cosetBasis_apply q qi, condExp, Module.Basis.constr_basis]

set_option backward.isDefEq.respectTransparency false in
/-- `E(ι(y) · r_j) = y · e_j` for every `y`, by linearity in `y`. -/
theorem condExp_incl_mul_descProd (m : ℕ) (j : Fin (m + 2)) (y : Hecke K q qi m) :
    condExp q qi z m (heckeIncl K q qi m y * descProd m j.val) = y * eVal q qi z m j.val := by
  let L1 : Hecke K q qi m →ₗ[K] Hecke K q qi m :=
    condExp q qi z m ∘ₗ LinearMap.mulRight K (descProd (K := K) (q := q) (qi := qi) m j.val)
      ∘ₗ (heckeIncl K q qi m).toLinearMap
  let L2 : Hecke K q qi m →ₗ[K] Hecke K q qi m := LinearMap.mulRight K (eVal q qi z m j.val)
  have h : L1 = L2 := by
    refine (cosetBasis q qi m).ext fun b => ?_
    simp only [L1, L2, LinearMap.coe_comp, Function.comp_apply, AlgHom.toLinearMap_apply,
      LinearMap.mulRight_apply, cosetBasis_apply]
    have := condExp_cosetFam q qi z m (b, j)
    rw [cosetFam_succ] at this
    exact this
  exact LinearMap.congr_fun h y

set_option backward.isDefEq.respectTransparency false in
/-- **Left `Hecke m`-linearity.** -/
theorem condExp_incl_mul (m : ℕ) (a : Hecke K q qi m) (x : Hecke K q qi (m + 1)) :
    condExp q qi z m (heckeIncl K q qi m a * x) = a * condExp q qi z m x := by
  let L1 : Hecke K q qi (m + 1) →ₗ[K] Hecke K q qi m :=
    condExp q qi z m ∘ₗ LinearMap.mulLeft K (heckeIncl K q qi m a)
  let L2 : Hecke K q qi (m + 1) →ₗ[K] Hecke K q qi m :=
    LinearMap.mulLeft K a ∘ₗ condExp q qi z m
  have h : L1 = L2 := by
    refine (cosetBasis q qi (m + 1)).ext fun p => ?_
    obtain ⟨b, j⟩ := p
    simp only [L1, L2, LinearMap.coe_comp, Function.comp_apply, LinearMap.mulLeft_apply,
      cosetBasis_apply, cosetFam_succ]
    rw [← mul_assoc, ← map_mul, condExp_incl_mul_descProd, condExp_incl_mul_descProd, mul_assoc]
  exact LinearMap.congr_fun h x

/-! ## 3. Right linearity -/

/-! The four cases of the bubble for `t_j` (level `m'`), stated on `eVal`. -/

theorem eVal_far (m' : ℕ) (i : Fin (m' + 1)) (j : ℕ) (h : (i : ℕ) + j + 1 ≤ m' + 1) :
    σ K q qi (m' + 1) i * eVal q qi z (m' + 1) j = eVal q qi z (m' + 1) j * σ K q qi (m' + 1) i := by
  unfold eVal
  split_ifs with hj0
  · rw [one_mul, mul_one]
  · simp only [tail, mul_smul_comm, smul_mul_assoc]
    rw [descProd_mul_σ_of_add_lt m' i (j - 1) (by omega)]

theorem eVal_len (m' : ℕ) (i : Fin (m' + 1)) (j : ℕ) (h : (i : ℕ) + j = m' + 1) :
    eVal q qi z (m' + 1) (j + 1) = eVal q qi z (m' + 1) j * σ K q qi (m' + 1) i := by
  have hI := i.isLt
  unfold eVal
  rw [if_neg (by omega), if_neg (by omega)]
  simp only [tail, smul_mul_assoc]
  rw [descProd_mul_σ_of_add_eq m' (j - 1) i (by omega)]
  congr 2
  omega

theorem eVal_quad (m' : ℕ) (i : Fin (m' + 1)) (j : ℕ) (h : (i : ℕ) + j = m' + 2) :
    (q - qi) • eVal q qi z (m' + 1) j + (q * qi) • eVal q qi z (m' + 1) (j - 1)
      = eVal q qi z (m' + 1) j * σ K q qi (m' + 1) i := by
  have hI := i.isLt
  unfold eVal
  rw [if_neg (by omega), if_neg (by omega)]
  simp only [tail, smul_mul_assoc]
  rw [descProd_mul_σ_of_add_eq_succ m' (j - 1) i (by omega) (by omega), smul_add,
    smul_comm (q - qi) z, smul_comm (q * qi) z]

theorem eVal_braid (m' : ℕ) (i : Fin (m' + 1)) (j : ℕ) (hj : j ≤ m' + 2)
    (h : m' + 3 ≤ (i : ℕ) + j) :
    σ K q qi (m' + 1) ⟨(i : ℕ) - 1, by omega⟩ * eVal q qi z (m' + 1) j
      = eVal q qi z (m' + 1) j * σ K q qi (m' + 1) i := by
  have hI := i.isLt
  unfold eVal
  rw [if_neg (by omega)]
  simp only [tail, mul_smul_comm, smul_mul_assoc]
  rw [descProd_mul_σ_of_le_add m' (j - 1) i (by omega) (by omega)]

/-- The basis case of right linearity at a generator. -/
theorem condExp_basis_mul_σ (m' : ℕ) (T : Hecke K q qi (m' + 1)) (j : Fin (m' + 3))
    (i : Fin (m' + 1)) :
    condExp q qi z (m' + 1) (heckeIncl K q qi (m' + 1) T * descProd (m' + 1) j.val
        * σ K q qi (m' + 2) i.castSucc)
      = T * eVal q qi z (m' + 1) j.val * σ K q qi (m' + 1) i := by
  have hI : (i : ℕ) < m' + 1 := i.isLt
  have hJ : (j : ℕ) < m' + 3 := j.isLt
  have hισ : σ K q qi (m' + 2) i.castSucc = heckeIncl K q qi (m' + 1) (σ K q qi (m' + 1) i) :=
    (heckeIncl_σ K q qi (m' + 1) i).symm
  rw [mul_assoc]
  rcases Nat.lt_or_ge ((i : ℕ) + j + 1) (m' + 2) with hA | hA
  · rw [descProd_mul_σ_of_add_lt (m' + 1) i.castSucc j (by simp; omega), hισ, ← mul_assoc,
      ← map_mul, condExp_incl_mul_descProd, mul_assoc, mul_assoc,
      eVal_far q qi z m' i j (by omega)]
  rcases Nat.lt_or_ge ((i : ℕ) + j) (m' + 2) with hB | hB
  · rw [descProd_mul_σ_of_add_eq (m' + 1) j i.castSucc (by simp; omega)]
    have := condExp_incl_mul_descProd q qi z (m' + 1) ⟨(j : ℕ) + 1, by omega⟩ T
    simp only at this
    rw [this, mul_assoc, eVal_len q qi z m' i j (by omega)]
  rcases Nat.lt_or_ge ((i : ℕ) + j) (m' + 3) with hC | hC
  · rw [descProd_mul_σ_of_add_eq_succ (m' + 1) j i.castSucc (by omega) (by simp; omega),
      mul_add, mul_smul_comm, mul_smul_comm, map_add, map_smul, map_smul,
      condExp_incl_mul_descProd]
    have := condExp_incl_mul_descProd q qi z (m' + 1) ⟨(j : ℕ) - 1, by omega⟩ T
    simp only at this
    rw [this, mul_assoc, ← eVal_quad q qi z m' i j (by omega), mul_add, mul_smul_comm,
      mul_smul_comm]
  · have hσ : σ K q qi (m' + 2) ⟨((i.castSucc : Fin (m' + 2)) : ℕ) - 1, by simp; omega⟩
        = heckeIncl K q qi (m' + 1) (σ K q qi (m' + 1) ⟨(i : ℕ) - 1, by omega⟩) := by
      rw [heckeIncl_σ]; congr 1
    rw [descProd_mul_σ_of_le_add (m' + 1) j i.castSucc (by omega) (by simp; omega), hσ,
      ← mul_assoc, ← map_mul, condExp_incl_mul_descProd, mul_assoc, mul_assoc,
      eVal_braid q qi z m' i j (by omega) (by omega)]

set_option backward.isDefEq.respectTransparency false in
/-- The generator case of right linearity. -/
theorem condExp_mul_σ (m : ℕ) (i : Fin m) (x : Hecke K q qi (m + 1)) :
    condExp q qi z m (x * heckeIncl K q qi m (σ K q qi m i)) =
      condExp q qi z m x * σ K q qi m i := by
  cases m with
  | zero => exact i.elim0
  | succ m' =>
  let L1 : Hecke K q qi (m' + 2) →ₗ[K] Hecke K q qi (m' + 1) :=
    condExp q qi z (m' + 1) ∘ₗ
      LinearMap.mulRight K (heckeIncl K q qi (m' + 1) (σ K q qi (m' + 1) i))
  let L2 : Hecke K q qi (m' + 2) →ₗ[K] Hecke K q qi (m' + 1) :=
    LinearMap.mulRight K (σ K q qi (m' + 1) i) ∘ₗ condExp q qi z (m' + 1)
  suffices h : L1 = L2 from LinearMap.congr_fun h x
  refine (cosetBasis q qi (m' + 2)).ext fun p => ?_
  obtain ⟨b, j⟩ := p
  simp only [L1, L2, LinearMap.coe_comp, Function.comp_apply, LinearMap.mulRight_apply,
    cosetBasis_apply]
  rw [cosetFam_succ (m' + 1) (b, j), heckeIncl_σ, condExp_basis_mul_σ,
    condExp_incl_mul_descProd]

/-- **Right `Hecke m`-linearity**, extended from the generators. -/
theorem condExp_mul_incl (m : ℕ) (a : Hecke K q qi m) (x : Hecke K q qi (m + 1)) :
    condExp q qi z m (x * heckeIncl K q qi m a) = condExp q qi z m x * a := by
  have ha : a ∈ Algebra.adjoin K (Set.range (σ K q qi m)) := by
    rw [adjoin_range_σ_eq_top]; trivial
  induction ha using Algebra.adjoin_induction generalizing x with
  | mem y hy =>
      obtain ⟨i, rfl⟩ := hy
      exact condExp_mul_σ q qi z m i x
  | algebraMap r =>
      simp only [Algebra.algebraMap_eq_smul_one, map_smul, map_one, mul_smul_comm, mul_one]
  | add a b _ _ iha ihb => rw [map_add, mul_add, map_add, iha, ihb, mul_add]
  | mul a b _ _ iha ihb =>
      rw [show heckeIncl K q qi m (a * b) = heckeIncl K q qi m a * heckeIncl K q qi m b from
        map_mul _ _ _, ← mul_assoc, ihb, iha, mul_assoc]

/-! ## 4. The two Ocneanu rules at each level -/

theorem condExp_incl (m : ℕ) (a : Hecke K q qi m) :
    condExp q qi z m (heckeIncl K q qi m a) = a := by
  have := condExp_incl_mul_descProd q qi z m ⟨0, by omega⟩ a
  simpa [eVal] using this

theorem condExp_sandwich (m : ℕ) (v w : Hecke K q qi m) :
    condExp q qi z m
        (heckeIncl K q qi m v * σ K q qi (m + 1) (Fin.last m) * heckeIncl K q qi m w) =
      z • (v * w) := by
  have h1 : σ K q qi (m + 1) (Fin.last m) = descProd (K := K) (q := q) (qi := qi) m 1 := by
    rw [descProd_succ, descProd_zero, one_mul]; congr 1
  have := condExp_incl_mul_descProd q qi z m ⟨1, by omega⟩ v
  simp only at this
  rw [condExp_mul_incl, h1, this]
  have ht : tail q qi m 1 = 1 := by cases m <;> simp [tail]
  simp [eVal, ht]

/-! ## 5. On the colimit -/

theorem ofLimₗ_incl (m : ℕ) (x : Hecke K q qi m) :
    ofLimₗ K q qi (m + 1) (heckeIncl K q qi m x) = ofLimₗ K q qi m x := by
  have := ofLimₐ_comp K q qi (Nat.le_succ m) x
  rw [heckeInclLE_succ K q qi m m le_rfl, AlgHom.comp_apply, heckeInclLE_self] at this
  exact this

/-- Level `m` sent to the colimit and descended to level `k` (identity at or below `k`). -/
noncomputable def descTo (k : ℕ) : (m : ℕ) → Hecke K q qi m →ₗ[K] HeckeLim K q qi
  | 0 => ofLimₗ K q qi 0
  | m + 1 => if m + 1 ≤ k then ofLimₗ K q qi (m + 1) else descTo k m ∘ₗ condExp q qi z m

theorem descTo_of_le (k : ℕ) : ∀ m, m ≤ k → descTo q qi z k m = ofLimₗ K q qi m
  | 0, _ => rfl
  | m + 1, h => by simp [descTo, h]

theorem descTo_succ_of_lt (k m : ℕ) (h : k < m + 1) :
    descTo q qi z k (m + 1) = descTo q qi z k m ∘ₗ condExp q qi z m := by
  simp [descTo, show ¬ m + 1 ≤ k by omega]

theorem descTo_incl (k m : ℕ) (x : Hecke K q qi m) :
    descTo q qi z k (m + 1) (heckeIncl K q qi m x) = descTo q qi z k m x := by
  by_cases h : m + 1 ≤ k
  · rw [descTo_of_le q qi z k _ h, descTo_of_le q qi z k m (by omega), ofLimₗ_incl]
  · rw [descTo_succ_of_lt q qi z k m (by omega), LinearMap.comp_apply, condExp_incl]

theorem descTo_inclLE (k i j : ℕ) (hij : i ≤ j) (x : Hecke K q qi i) :
    descTo q qi z k j (heckeInclLE K q qi i j hij x) = descTo q qi z k i x := by
  induction j, hij using Nat.le_induction with
  | base => rw [heckeInclLE_self]; rfl
  | succ n hn ih =>
      rw [heckeInclLE_succ K q qi i n hn, AlgHom.comp_apply, descTo_incl, ih]

/-- **The expectation onto level `k`, on the whole colimit.** -/
noncomputable def expLim (k : ℕ) : HeckeLim K q qi →ₗ[K] HeckeLim K q qi :=
  DirectLimit.Module.lift K ℕ (Hecke K q qi) (heckeF K q qi) (descTo q qi z k)
    (fun i j hij x => descTo_inclLE q qi z k i j hij x)

@[simp] theorem expLim_ofLim (k n : ℕ) (x : Hecke K q qi n) :
    expLim q qi z k (ofLimₐ K q qi n x) = descTo q qi z k n x :=
  DirectLimit.Module.lift_of (f := heckeF K q qi) _ _ x

variable {q qi z}

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.OcneanuExpectationLadder
open QOU.SchurWeyl.HeckeColimitFamilyTrace

/-- **The Ocneanu conditional expectation on the Iwahori–Hecke tower.**  For any Markov trace
family `U` at parameter `z` (and `q * qi = 1`), `expLim` is an `OcneanuExpectation` for the
colimit Markov trace `ocneanuMarkovTraceAt U hqi`. -/
noncomputable def ocneanuExpectationHecke (U : HeckeCoset.MarkovTraceFamily K q qi z)
    (hqi : q * qi = 1) : OcneanuExpectation (ocneanuMarkovTraceAt U hqi) where
  E := expLim q qi z
  E_base k a ha := by
    obtain ⟨y, rfl⟩ := ha
    show expLim q qi z k (ofLimₐ K q qi k y) = ofLimₐ K q qi k y
    rw [expLim_ofLim, descTo_of_le q qi z k k le_rfl]
    rfl
  E_sandwich k v hv w hw := by
    obtain ⟨v', rfl⟩ := hv
    obtain ⟨w', rfl⟩ := hw
    show expLim q qi z k (ofLimₐ K q qi k v' * gLim K q qi k * ofLimₐ K q qi k w') =
      z • (ofLimₐ K q qi k v' * ofLimₐ K q qi k w')
    have hv' : ofLimₐ K q qi k v' = ofLimₐ K q qi (k + 1) (heckeIncl K q qi k v') :=
      (ofLimₗ_incl q qi k v').symm
    have hw' : ofLimₐ K q qi k w' = ofLimₐ K q qi (k + 1) (heckeIncl K q qi k w') :=
      (ofLimₗ_incl q qi k w').symm
    have hg : gLim K q qi k = ofLimₐ K q qi (k + 1) (σ K q qi (k + 1) (Fin.last k)) := rfl
    rw [hv', hw', hg, ← map_mul, ← map_mul, expLim_ofLim,
      descTo_succ_of_lt q qi z k k (by omega), LinearMap.comp_apply, condExp_sandwich,
      map_smul, descTo_of_le q qi z k k le_rfl, ← hv', ← hw', ← map_mul]
    rfl

/-! ## 6. The ladder on the Hecke tower, with no hypothesis left on the expectation -/

section Ladder

variable (U : HeckeCoset.MarkovTraceFamily K q qi z) (hqi : q * qi = 1)

open QOU.MathlibExt.DisjointBlockTrace

/-- **`H₆ → H₃` on the Hecke tower:** `E_{6→3}(x · y) = tr(y) • x` for `x ∈ ⟨σ₀,σ₁⟩` and
`y ∈ ⟨σ₂,σ₃,σ₄⟩`. -/
theorem hecke_sixToThree (x : HeckeLim K q qi) (hx : x ∈ H K q qi 2) (y : HeckeLim K q qi)
    (hy : y ∈ shiftedUpTo (ocneanuMarkovTraceAt U hqi) 2 4) :
    (ocneanuExpectationHecke U hqi).Edown 2 2 (x * y) = trFam U y • x :=
  (ocneanuExpectationHecke U hqi).sixToThree x hx y hy

/-- **`H₁₂ → H₆` on the Hecke tower.** -/
theorem hecke_twelveToSix (X : HeckeLim K q qi) (hX : X ∈ H K q qi 5) (Y : HeckeLim K q qi)
    (hY : Y ∈ shiftedUpTo (ocneanuMarkovTraceAt U hqi) 5 10) :
    (ocneanuExpectationHecke U hqi).Edown 5 5 (X * Y) = trFam U Y • X :=
  (ocneanuExpectationHecke U hqi).twelveToSix X hX Y hY

/-- **`H₁₂ → H₆ → H₃` on the Hecke tower.** -/
theorem hecke_twelveToThree (x : HeckeLim K q qi) (hx : x ∈ H K q qi 2) (y : HeckeLim K q qi)
    (hy : y ∈ shiftedUpTo (ocneanuMarkovTraceAt U hqi) 2 4) (Y : HeckeLim K q qi)
    (hY : Y ∈ shiftedUpTo (ocneanuMarkovTraceAt U hqi) 5 10) :
    (ocneanuExpectationHecke U hqi).Edown 2 8 (x * y * Y) = (trFam U Y * trFam U y) • x :=
  (ocneanuExpectationHecke U hqi).twelveToThree x hx y hy Y hY

/-- **The audit's identity on the Hecke tower:** `E_{6→3}(V₀³ · V₃³) = tr(V₃³) • V₀³`. -/
theorem hecke_sixToThree_V0cube_V3cube :
    (ocneanuExpectationHecke U hqi).Edown 2 2
        (OcneanuExpectation.V (ocneanuMarkovTraceAt U hqi) 0 ^ 3 *
          OcneanuExpectation.V (ocneanuMarkovTraceAt U hqi) 3 ^ 3) =
      trFam U (OcneanuExpectation.V (ocneanuMarkovTraceAt U hqi) 3 ^ 3) •
        OcneanuExpectation.V (ocneanuMarkovTraceAt U hqi) 0 ^ 3 :=
  (ocneanuExpectationHecke U hqi).sixToThree_V0cube_V3cube

end Ladder

end QOU.SchurWeyl.OcneanuExpectationHecke
