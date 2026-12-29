import BraidKnotOctonion.ExplicitCentralIdempotentCentreBasis
import BraidKnotOctonion.MarkovRadicalTL
import BraidKnotOctonion.SchurWeylMarkovWeights
import BraidKnotOctonion.SplitTraceWeights
import HeckeTemperleyLieb.ProductTrace

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The block weights of the Markov trace, over a commutative ring

`R` is a commutative ring, `q` and `q + q⁻¹` are units, and `[k] = 1 + q² + ⋯ + q^{2(k-1)}` is a unit for
`k ≤ n + 1`.  Then the Hecke algebra on `n` generators splits into the blocks `V_λ`, `λ ⊢ n + 1`
(`HeckeSplittingUniform`), and the Markov trace with parameter `z = q³/(q²+1)` is

  `tr x = Σ_λ s_λ(q, q⁻¹)/(q + q⁻¹)^{n+1} · tr(x | V_λ)`   (`markov_trace_blocks`),

`s_λ` the Schur polynomial.  No condition is put on `[k]` for `k > n + 1`, so `q` may be a root of
unity of order larger than `n + 1`, or `±1`.

**Proof.**  Over a field with `q` not a root of unity the weights of the trace are its values on the
Murphy–Lagrange projectors, and the known formula for the seminormal characters gives them.  The
operators of the seminormal form are compatible with ring maps (`rep_map`).  So the formula, multiplied by
`(q + q⁻¹)^{n+1}`, holds over `ℤ[t^{±1}]` with `[2], …, [n+1]` inverted, which embeds in such a field,
and this ring maps to `R`.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MarkovBlockWeights

open QOU.SchurWeyl QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.HeckeSpecialization
open QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.UniformSplitting QOU.SchurWeyl.MarkovRadical
open QOU.SchurWeyl.MarkovTraceJucysMurphy QOU.SchurWeyl.MarkovWeights
open QOU.BraidKnot.ExplicitCentralIdempotentCentreBasis QOU.SchurWeyl.GenericParameter
open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral QOU.Mathlib
open QOU.BraidKnot.ExplicitCentralIdempotentGeneral
open scoped nonZeroDivisors

/-! ## Compatibility of the seminormal form with ring maps -/

section BaseChange

variable {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) (q : Rˣ)

/-- The image of the unit `q`. -/
abbrev mapU : Sˣ := Units.map φ.toMonoidHom q

/-- `σ_i ↦ σ_i` along `φ`, with the image of `q` written as a unit. -/
noncomputable abbrev hMap (n : ℕ) : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n →+*
    Hecke S (mapU φ q : S) (((mapU φ q)⁻¹ : Sˣ) : S) n :=
  heckeMap φ (q : R) ((q⁻¹ : Rˣ) : R) n

theorem map_qpow2 (x : ℤ) : φ (qpow2 q x) = qpow2 (mapU φ q) x := by
  unfold qpow2 mapU
  rw [← map_zpow]; rfl

theorem map_sum_sq (k : ℕ) : φ (∑ i ∈ Finset.range k, ((q : R) ^ 2) ^ i)
    = ∑ i ∈ Finset.range k, ((mapU φ q : S) ^ 2) ^ i := by
  rw [map_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [map_pow, map_pow]; rfl

theorem map_qz (x : ℤ) : φ (qz q x) = qz (mapU φ q) x := by
  unfold qz
  split_ifs
  · exact map_sum_sq φ q _
  · rw [map_neg, map_mul, map_qpow2, map_sum_sq]

variable {q}

theorem QIntUnits.map {N : ℕ} (h : QIntUnits q N) : QIntUnits (mapU φ q) N := fun k h1 hk => by
  rw [← map_sum_sq]; exact (h k h1 hk).map φ

theorem map_ringInverse {a : R} (ha : IsUnit a) : φ (Ring.inverse a) = Ring.inverse (φ a) := by
  refine (ha.map φ).mul_left_cancel ?_
  rw [← map_mul, Ring.mul_inverse_cancel _ ha, map_one, Ring.mul_inverse_cancel _ (ha.map φ)]

variable {m : ℕ}

theorem map_a (h : QIntUnits q (m + 1)) {x : ℤ} (hx : x ≠ 0) (hb : x.natAbs ≤ m + 1) :
    φ ((scal q).a x) = (scal (mapU φ q)).a x := by
  show φ (((q⁻¹ : Rˣ) : R) * qpow2 q x * Ring.inverse (qz q x))
    = (((mapU φ q)⁻¹ : Sˣ) : S) * qpow2 (mapU φ q) x * Ring.inverse (qz (mapU φ q) x)
  rw [map_mul, map_mul, map_qpow2, map_ringInverse φ (h.isUnit hx hb), map_qz]
  rfl

theorem map_c (h : QIntUnits q (m + 1)) {x : ℤ} (hx : x ≠ 0) (hb : x.natAbs ≤ m + 1) :
    φ ((scal q).c x) = (scal (mapU φ q)).c x := by
  show φ (if x = 1 then 0 else ((q⁻¹ : Rˣ) : R) + (scal q).a x)
    = if x = 1 then 0 else (((mapU φ q)⁻¹ : Sˣ) : S) + (scal (mapU φ q)).a x
  split_ifs
  · exact map_zero φ
  · rw [map_add, map_a φ h hx hb]; rfl

/-- **The seminormal representations are compatible with ring maps.** -/
theorem rep_map (h : QIntUnits q (m + 1)) (h' : QIntUnits (mapU φ q) (m + 1)) (μ : YoungDiagram)
    (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) (f : SeminormalGeneral.SYT μ (m + 1) → R) :
    rep h' μ (heckeMap φ (q : R) ((q⁻¹ : Rˣ) : R) m x) (φ ∘ f) = φ ∘ rep h μ x f := by
  have hx : x ∈ Algebra.adjoin R (Set.range (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m)) := by
    rw [HeckeInclusion.adjoin_range_σ_eq_top]; trivial
  induction hx using Algebra.adjoin_induction generalizing f with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx
    have e : heckeMap φ (q : R) ((q⁻¹ : Rˣ) : R) m (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m i)
        = Hecke.σ S (mapU φ q : S) (((mapU φ q)⁻¹ : Sˣ) : S) m i := heckeMap_σ φ _ _ m i
    rw [e, rep_σ, rep_σ]
    funext T
    have h0 := T.2.rho_ne_zero (i := i.castSucc) (j := i.succ) (by simp)
    have hb := T.2.natAbs_rho_le (Nat.le_succ (m + 1)) i.castSucc i.succ
    show (scal (mapU φ q)).a (rho T.1 i.castSucc i.succ) * φ (f T)
        + (if hs : IsStd μ (m + 1) (T.1 ∘ Equiv.swap i.castSucc i.succ) then
            (scal (mapU φ q)).c (-rho T.1 i.castSucc i.succ) * φ (f ⟨_, hs⟩) else 0)
      = φ ((scal q).a (rho T.1 i.castSucc i.succ) * f T
        + (if hs : IsStd μ (m + 1) (T.1 ∘ Equiv.swap i.castSucc i.succ) then
            (scal q).c (-rho T.1 i.castSucc i.succ) * f ⟨_, hs⟩ else 0))
    rw [map_add, map_mul, map_a φ h h0 hb]
    split_ifs
    · rw [map_mul, map_c φ h (neg_ne_zero.2 h0) (by rwa [Int.natAbs_neg])]
    · rw [map_zero]
  | algebraMap r =>
    have e : heckeMap φ (q : R) ((q⁻¹ : Rˣ) : R) m (algebraMap R _ r)
        = φ r • (1 : Hecke S (mapU φ q : S) (((mapU φ q)⁻¹ : Sˣ) : S) m) := by
      rw [Algebra.algebraMap_eq_smul_one, heckeMap_smul, map_one]
    rw [e, AlgHom.commutes, map_smul, map_one]
    funext T
    show φ r * φ (f T) = φ (r * f T)
    rw [map_mul]
  | add x y _ _ hx hy =>
    rw [map_add, map_add]
    funext T
    have h1 := congrFun (hx f) T
    have h2 := congrFun (hy f) T
    simp only [Function.comp_apply] at h1 h2
    have h3 : (φ ∘ rep h μ (x + y) f) T = φ (rep h μ x f T) + φ (rep h μ y f T) := by
      rw [Function.comp_apply, map_add (rep h μ)]; exact map_add φ _ _
    rw [h3, ← h1, ← h2]
    rfl
  | mul x y _ _ hx hy =>
    rw [map_mul, map_mul (rep h μ), Module.End.mul_apply, ← hx, ← hy]
    exact congrArg (fun g => g (φ ∘ f)) (map_mul (rep h' μ) _ _)

/-- The character of the block of shape `μ`, as a sum of diagonal entries. -/
theorem trace_rep (h : QIntUnits q (m + 1)) (μ : YoungDiagram)
    (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) :
    LinearMap.trace R _ (rep h μ x) = ∑ S, rep h μ x (Pi.single S 1) S :=
  ProductTrace.trace_eq_sum _

/-- The characters are compatible with ring maps. -/
theorem trace_rep_map (h : QIntUnits q (m + 1)) (h' : QIntUnits (mapU φ q) (m + 1)) (μ : YoungDiagram)
    (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) :
    LinearMap.trace S _ (rep h' μ (heckeMap φ (q : R) ((q⁻¹ : Rˣ) : R) m x))
      = φ (LinearMap.trace R _ (rep h μ x)) := by
  rw [trace_rep, trace_rep, map_sum]
  refine Finset.sum_congr rfl fun T _ => ?_
  have e : (Pi.single T 1 : SeminormalGeneral.SYT μ (m + 1) → S) = φ ∘ Pi.single T 1 := by
    funext U
    by_cases hU : U = T
    · subst hU; simp
    · simp [Pi.single_eq_of_ne hU]
  rw [e, rep_map φ h h']
  rfl

end BaseChange

/-! ## The weights over the field of fractions of a domain, for `q` not a root of unity -/

section FieldCase

variable {U : Type*} [CommRing U] [IsDomain U] (q : FractionRing U) (hq0 : q ≠ 0) (hq2 : NotRootOfUnity q) (n : ℕ)

/-- Every trace function on `H` is a combination of the characters of the blocks. -/
theorem exists_weights {R : Type*} [CommRing R] {q : Rˣ} {m : ℕ} (h : QIntUnits q (m + 1))
    (τ : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m →ₗ[R] R) (hτ : ∀ x y, τ (x * y) = τ (y * x)) :
    ∃ y : Nat.Partition (m + 1) → R,
      ∀ x, τ x = ∑ lam, y lam * LinearMap.trace R _ (rep h (partitionShape lam) x) := by
  let e := fun lam : Nat.Partition (m + 1) =>
    LinearEquiv.funCongrLeft R R (Fintype.equivFin (SeminormalGeneral.SYT (partitionShape lam) (m + 1))).symm
  let E := (splitting h).trans (AlgEquiv.piCongrRight fun lam => (e lam).conjAlgEquiv R)
  refine ⟨SplitTraceWeights.blockWeight E τ, fun x => ?_⟩
  rw [SplitTraceWeights.trace_eq_sum_blockWeight E τ hτ x]
  refine Finset.sum_congr rfl fun lam _ => congrArg _ ?_
  exact LinearMap.trace_conj' _ (e lam)

theorem weights_field
    (T : MarkovTraceFamily (FractionRing U) q q⁻¹ (q ^ 3 * Ring.inverse (q ^ 2 + 1)))
    (x : Hecke (FractionRing U) q q⁻¹ n) :
    T.tr n x = ∑ lam : Nat.Partition (n + 1),
      schurTwo q q⁻¹ (partitionShape lam) * Ring.inverse ((q + q⁻¹) ^ (n + 1))
        * LinearMap.trace (FractionRing U) _ (rep (qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1))
            (partitionShape lam) x) := by
  set h := qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1) with hh
  obtain ⟨y, hy⟩ := exists_weights h (T.tr n) (T.tr_cyclic n)
  refine (hy x).trans (Finset.sum_congr rfl fun lam _ => ?_)
  obtain ⟨S⟩ : Nonempty (QOU.Mathlib.StandardYoungTableau (partitionShape lam)) := inferInstance
  congr 1
  have h1 := hy (proj q n S)
  rw [Finset.sum_eq_single lam
    (fun mu _ hmu => by
      rw [trace_rep]
      exact (congrArg _ (trace_rep_proj q hq0 hq2 n S mu)).trans (by rw [if_neg hmu, mul_zero]))
    (fun hl => absurd (Finset.mem_univ lam) hl), trace_rep] at h1
  have h2 := h1.trans ((congrArg _ (trace_rep_proj q hq0 hq2 n S lam)).trans
    (by rw [if_pos rfl, mul_one]))
  refine h2.symm.trans ((markov_trace_eq_sum_schur q q⁻¹ (mul_inv_cancel₀ hq0)
    (notRootOfUnity_iff_genericUnits.1 hq2) T n _).trans ?_)
  have hw : ∀ mu : Nat.Partition (n + 1),
      (SeminormalRep.seminormalRepOf q q⁻¹ (mul_inv_cancel₀ hq0) (notRootOfUnity_iff_genericUnits.1 hq2) n
        (partitionShape_card_succ mu) (proj q n S)).trace = if mu = lam then 1 else 0 := fun mu => by
    have e : SeminormalRep.seminormalRepOf q q⁻¹ (mul_inv_cancel₀ hq0)
        (notRootOfUnity_iff_genericUnits.1 hq2) n (partitionShape_card_succ mu) (proj q n S)
        = AnyChar.heckeWedderburnF q hq0 hq2 n (proj q n S) mu := rfl
    rw [e, proj_eq_symm q hq0 hq2 n, AlgEquiv.apply_symm_apply]
    split_ifs with hm
    · subst hm; simp
    · rw [Pi.single_eq_of_ne hm]; simp
  rw [Finset.sum_eq_single ⟨partitionShape lam, partitionShape_card_succ lam⟩]
  · rw [hw, if_pos rfl, mul_one]
  · rintro ⟨ν, hν⟩ _ hne
    obtain ⟨mu, rfl⟩ := exists_partitionShape_eq ν hν
    rw [hw, if_neg fun he => hne (by subst he; rfl), mul_zero]
  · exact fun hl => absurd (Finset.mem_univ _) hl

end FieldCase

/-! ## The weights over a commutative ring -/

section Ring

/-- `q ↦ q` for the Schur polynomial in two letters. -/
theorem map_schurTwo {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) (x y : R)
    (μ : YoungDiagram) : φ (schurTwo x y μ) = schurTwo (φ x) (φ y) μ := by
  unfold schurTwo QOU.Mathlib.RSSYTSchur.bsum
  rw [map_sum]
  refine Finset.sum_congr rfl fun T _ => ?_
  rw [map_prod]
  refine Finset.prod_congr rfl fun c _ => ?_
  generalize T c = i
  fin_cases i <;> rfl

variable {R : Type*} [CommRing R] {q : Rˣ} {n : ℕ}

/-- The formula for the weights, multiplied by `(q + q⁻¹)^{n+1}`, for the trace `x ↦ τ(x P)` with parameter
`z`. -/
def WeightFormula (h : QIntUnits q (n + 1)) (z : R) : Prop :=
  ∀ x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n,
    ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ (n + 1) * symTrace (q : R) ((q⁻¹ : Rˣ) : R) n
        (x * jmFactor (q : R) ((q⁻¹ : Rˣ) : R) z n)
      = ∑ lam : Nat.Partition (n + 1), schurTwo (q : R) ((q⁻¹ : Rˣ) : R) (partitionShape lam)
          * LinearMap.trace R _ (rep h (partitionShape lam) x)

variable {S : Type*} [CommRing S] (φ : R →+* S)

theorem map_lhs (z : R) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) :
    φ (((q : R) + ((q⁻¹ : Rˣ) : R)) ^ (n + 1) * symTrace (q : R) ((q⁻¹ : Rˣ) : R) n
        (x * jmFactor (q : R) ((q⁻¹ : Rˣ) : R) z n))
      = ((mapU φ q : S) + (((mapU φ q)⁻¹ : Sˣ) : S)) ^ (n + 1)
        * symTrace (mapU φ q : S) (((mapU φ q)⁻¹ : Sˣ) : S) n
          (hMap φ q n x
            * jmFactor (mapU φ q : S) (((mapU φ q)⁻¹ : Sˣ) : S) (φ z) n) := by
  rw [map_mul, map_pow, map_add, ← symTrace_heckeMap, map_mul, MarkovTraceGram.heckeMap_jmFactor]
  rfl

theorem map_rhs (h : QIntUnits q (n + 1)) (h' : QIntUnits (mapU φ q) (n + 1))
    (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) :
    φ (∑ lam : Nat.Partition (n + 1), schurTwo (q : R) ((q⁻¹ : Rˣ) : R) (partitionShape lam)
          * LinearMap.trace R _ (rep h (partitionShape lam) x))
      = ∑ lam : Nat.Partition (n + 1),
          schurTwo (mapU φ q : S) (((mapU φ q)⁻¹ : Sˣ) : S) (partitionShape lam)
            * LinearMap.trace S _ (rep h' (partitionShape lam)
                (heckeMap φ (q : R) ((q⁻¹ : Rˣ) : R) n x)) := by
  rw [map_sum]
  refine Finset.sum_congr rfl fun lam _ => ?_
  rw [map_mul, map_schurTwo, ← trace_rep_map φ h h']
  rfl

/-- The formula descends along an injective ring map. -/
theorem WeightFormula.of_injective (hφ : Function.Injective φ) {h : QIntUnits q (n + 1)}
    {h' : QIntUnits (mapU φ q) (n + 1)} {z : R} (H : WeightFormula h' (φ z)) : WeightFormula h z :=
  fun x => hφ (by rw [map_lhs, map_rhs φ h h']; exact H _)

/-- Every element of the Hecke algebra over `S` is a combination of images of standard elements, so the
formula passes along every ring map. -/
theorem WeightFormula.map {h : QIntUnits q (n + 1)} (h' : QIntUnits (mapU φ q) (n + 1)) {z : R}
    (H : WeightFormula h z) : WeightFormula h' (φ z) := by
  intro y
  have hb : ∀ w : Equiv.Perm (Fin (n + 1)),
      stdElt n w = heckeMap φ (q : R) ((q⁻¹ : Rˣ) : R) n (stdElt n w) := fun w =>
    (heckeMap_stdElt φ (q : R) ((q⁻¹ : Rˣ) : R) n w).symm
  let L : Hecke S (mapU φ q : S) (((mapU φ q)⁻¹ : Sˣ) : S) n →ₗ[S] S :=
    ((mapU φ q : S) + (((mapU φ q)⁻¹ : Sˣ) : S)) ^ (n + 1) •
      (symTrace (mapU φ q : S) (((mapU φ q)⁻¹ : Sˣ) : S) n
        ∘ₗ LinearMap.mulRight S (jmFactor (mapU φ q : S) (((mapU φ q)⁻¹ : Sˣ) : S) (φ z) n))
  let M : Hecke S (mapU φ q : S) (((mapU φ q)⁻¹ : Sˣ) : S) n →ₗ[S] S :=
    ∑ lam : Nat.Partition (n + 1),
      schurTwo (mapU φ q : S) (((mapU φ q)⁻¹ : Sˣ) : S) (partitionShape lam) •
        (LinearMap.trace S _ ∘ₗ (rep h' (partitionShape lam)).toLinearMap)
  have hM : ∀ x, M x = ∑ lam : Nat.Partition (n + 1),
      schurTwo (mapU φ q : S) (((mapU φ q)⁻¹ : Sˣ) : S) (partitionShape lam)
        * LinearMap.trace S _ (rep h' (partitionShape lam) x) := fun x => by
    simp [M]
  have hLM : L = M := by
    refine (stdBasisAny (mapU φ q : S) (((mapU φ q)⁻¹ : Sˣ) : S) n).ext fun w => ?_
    rw [stdBasisAny_apply, hM, hb]
    exact (map_lhs φ z _).symm.trans ((congrArg φ (H _)).trans (map_rhs φ h h' _))
  exact (LinearMap.congr_fun hLM y).trans (hM y)

/-- The unit `t` of `ℤ[t^{±1}]`. -/
noncomputable def unitT : (LaurentPolynomial ℤ)ˣ :=
  ⟨LaurentPolynomial.T 1, LaurentPolynomial.T (-1), T_mul_T_neg, by rw [mul_comm]; exact T_mul_T_neg⟩

/-- Over the field of fractions of a domain, for `q` not a root of unity, the formula holds. -/
theorem weightFormula_field {U : Type*} [CommRing U] [IsDomain U] (v : (FractionRing U)ˣ)
    (hv : NotRootOfUnity (v : FractionRing U)) {n : ℕ}
    (h : QIntUnits v (n + 1)) {z : FractionRing U}
    (hz : z * ((v : FractionRing U) + ((v⁻¹ : (FractionRing U)ˣ) : FractionRing U)) = (v : FractionRing U) ^ 2) : WeightFormula h z := by
  intro x
  obtain ⟨_, rfl⟩ := param_eq v.mul_inv hz
  have h2 := isUnit_two v.mul_inv hz
  obtain ⟨q, hq0, rfl⟩ : ∃ (q : FractionRing U) (hq0 : q ≠ 0), v = Units.mk0 q hq0 :=
    ⟨v, v.ne_zero, (Units.mk0_val v v.ne_zero).symm⟩
  have e := weights_field q hq0 hv n
    (OcneanuTraceAnyRing.ocneanuTraceFamily q q⁻¹ (q ^ 3 * Ring.inverse (q ^ 2 + 1))) x
  rw [OcneanuTraceAnyRing.eq_ocneanuTrace, tr_eq_symTrace_mul_jmFactor _ (mul_inv_cancel₀ hq0)] at e
  refine (congrArg _ e).trans ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun lam _ => ?_
  have h3 := Ring.mul_inverse_cancel _ (h2.pow (n + 1))
  have h4 : ∀ a b : FractionRing U, (q + q⁻¹) ^ (n + 1) * (a * Ring.inverse ((q + q⁻¹) ^ (n + 1)) * b) = a * b :=
    fun a b => by
      have h3 : (q + q⁻¹) ^ (n + 1) * Ring.inverse ((q + q⁻¹) ^ (n + 1)) = 1 :=
        Ring.mul_inverse_cancel _ (h2.pow (n + 1))
      linear_combination a * b * h3
  exact h4 _ _

/-- **The weights formula, multiplied out.** -/
theorem weightFormula (h : QIntUnits q (n + 1)) {z : R}
    (hz : z * ((q : R) + ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2) : WeightFormula h z := by
  let L := LaurentPolynomial ℤ
  let c : ℕ → L := fun k => ∑ i ∈ Finset.range k, ((unitT : L) ^ 2) ^ i
  let d : L := ∏ k ∈ Finset.Icc 1 (max (n + 1) 2), c k
  have hK : NotRootOfUnity (algebraMap L GenericField (unitT : L)) :=
    notRootOfUnity_iff_genericUnits.2 genericUnits_genT
  have hc : ∀ k, 1 ≤ k → c k ≠ 0 := fun k hk h0 => by
    have h1 := geom_sum_mul ((unitT : L) ^ 2) k
    rw [show ∑ i ∈ Finset.range k, ((unitT : L) ^ 2) ^ i = 0 from h0, zero_mul, ← pow_mul] at h1
    refine hK (2 * k) (by omega) ?_
    rw [← map_pow, sub_eq_zero.1 h1.symm, map_one]
  have hd : d ≠ 0 := Finset.prod_ne_zero_iff.2 fun k hk => hc k (Finset.mem_Icc.1 hk).1
  have hM : Submonoid.powers d ≤ L⁰ := Submonoid.powers_le.2 (mem_nonZeroDivisors_of_ne_zero hd)
  let U := Localization (Submonoid.powers d)
  haveI : IsDomain U := IsLocalization.isDomain_localization hM
  let ι : L →+* U := algebraMap L U
  have hι : Function.Injective ι := IsLocalization.injective U hM
  have hcu : ∀ k, 1 ≤ k → k ≤ max (n + 1) 2 → IsUnit (ι (c k)) := fun k h1 h2 =>
    isUnit_of_dvd_unit (map_dvd ι (Finset.dvd_prod_of_mem c (Finset.mem_Icc.2 ⟨h1, h2⟩)))
      (IsLocalization.map_units U (⟨d, Submonoid.mem_powers d⟩))
  let u : Uˣ := mapU ι unitT
  have hu : QIntUnits u (n + 1) := fun k h1 hk => by
    rw [← map_sum_sq ι unitT]; exact hcu k h1 (hk.trans (le_max_left _ _))
  have hu2 : IsUnit ((u : U) + ((u⁻¹ : Uˣ) : U)) := by
    have h2 := hcu 2 (by norm_num) (le_max_right _ _)
    have e : ι (c 2) = (u : U) * ((u : U) + ((u⁻¹ : Uˣ) : U)) := by
      rw [show ι (c 2) = ∑ i ∈ Finset.range 2, ((u : U) ^ 2) ^ i from map_sum_sq ι unitT 2,
        Finset.sum_range_succ, Finset.sum_range_one]
      linear_combination -(u.mul_inv)
    rw [e] at h2
    exact isUnit_of_mul_isUnit_right h2
  let w : U := (u : U) ^ 2 * Ring.inverse ((u : U) + ((u⁻¹ : Uˣ) : U))
  have hw : w * ((u : U) + ((u⁻¹ : Uˣ) : U)) = (u : U) ^ 2 := by
    rw [mul_assoc, Ring.inverse_mul_cancel _ hu2, mul_one]
  -- the formula over `U`, from its field of fractions
  have HU : WeightFormula hu w := by
    let j : U →+* FractionRing U := algebraMap U (FractionRing U)
    have hj : Function.Injective j := IsFractionRing.injective U _
    have hv : NotRootOfUnity ((mapU j u : (FractionRing U)ˣ) : FractionRing U) := fun m hm h0 => by
      have h1 : j (ι ((unitT : L) ^ m)) = j (ι 1) := by
        rw [map_pow, map_pow, map_one, map_one]; exact h0
      refine hK m hm ?_
      rw [← map_pow, hι (hj h1), map_one]
    refine WeightFormula.of_injective j hj (h' := QIntUnits.map j hu) (weightFormula_field _ hv _ ?_)
    have := congrArg j hw
    rw [map_mul, map_add, map_pow] at this
    exact this
  -- the map `U → R`
  let ε : L →+* R := evalAt q
  have hε : mapU ε unitT = q := Units.ext ((LaurentPolynomial.eval₂_T_n _ _ 1).trans (by simp))
  have hεd : IsUnit (ε d) := by
    rw [map_prod]
    refine IsUnit.prod_iff.2 fun k hk => ?_
    rw [Finset.mem_Icc] at hk
    rw [show ε (c k) = _ from map_sum_sq ε unitT k, hε]
    rcases Nat.lt_or_ge (n + 1) k with hl | hg
    · obtain rfl : k = 2 := by omega
      have hs := (param_eq q.mul_inv hz).1
      rwa [Finset.sum_range_succ, Finset.sum_range_one, pow_zero, pow_one, add_comm]
    · exact h k hk.1 hg
  let ψ : U →+* R := IsLocalization.lift (M := Submonoid.powers d) (g := ε) (by
    rintro ⟨_, k, rfl⟩
    show IsUnit (ε (d ^ k))
    rw [map_pow]; exact hεd.pow k)
  have hψ : mapU ψ u = q := by
    refine Units.ext ?_
    rw [← hε]
    exact IsLocalization.lift_eq _ _
  have hzψ : ψ w = z := by
    refine (isUnit_two q.mul_inv hz).mul_right_cancel ?_
    have := congrArg ψ hw
    rw [map_mul, map_add, map_pow] at this
    rw [hz, ← hψ]
    exact this
  have key : ∀ (v : Rˣ) (hv : QIntUnits v (n + 1)), v = mapU ψ u → WeightFormula hv z := by
    rintro v hv rfl
    exact hzψ ▸ WeightFormula.map ψ hv HU
  exact key q h hψ.symm

/-- **The Markov trace is the Schur-weighted sum of the characters of the blocks**, over a commutative
ring in which `q`, `q + q⁻¹` and `[2], …, [n+1]` are units:
`tr x = Σ_λ s_λ(q, q⁻¹)/(q + q⁻¹)^{n+1} · tr(x | V_λ)`. -/
theorem markov_trace_blocks (h : QIntUnits q (n + 1)) {z : R}
    (hz : z * ((q : R) + ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2)
    (T : MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R) z) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) :
    T.tr n x = ∑ lam : Nat.Partition (n + 1),
      schurTwo (q : R) ((q⁻¹ : Rˣ) : R) (partitionShape lam)
          * Ring.inverse (((q : R) + ((q⁻¹ : Rˣ) : R)) ^ (n + 1))
        * LinearMap.trace R _ (rep h (partitionShape lam) x) := by
  have h2 := (isUnit_two q.mul_inv hz).pow (n + 1)
  refine h2.mul_left_cancel ?_
  rw [OcneanuTraceAnyRing.eq_ocneanuTrace, tr_eq_symTrace_mul_jmFactor z q.mul_inv,
    weightFormula h hz x, Finset.mul_sum]
  refine Finset.sum_congr rfl fun lam _ => ?_
  linear_combination -(schurTwo (q : R) ((q⁻¹ : Rˣ) : R) (partitionShape lam)
    * LinearMap.trace R _ (rep h (partitionShape lam) x)) * Ring.mul_inverse_cancel _ h2

end Ring

end QOU.SchurWeyl.MarkovBlockWeights
