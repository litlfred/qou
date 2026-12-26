import QOU.BraidsAndKnots.HAdicDrinfeld.SecondHexagon
import QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA.WeightedEnvelope
import QOU.BraidsAndKnots.RationalAssociator.AllLevels

/-!
# Drinfeld's Theorem A modulo every power of the parameter

Bean `qou-0klr`. Let `k` be a commutative `ℚ`-algebra, `c ∈ k` with `c^N = 0`, `L` any Lie algebra over `k`
and `t ∈ L ⊗ L` symmetric and invariant. Let `R = exp(c t / 2) ∈ U(L) ⊗ U(L)` (a finite sum).

* `exists_isAssociator`: there is `Φ ≡ 1` modulo `c` in `U(L)^{⊗3}` that commutes with the iterated coproduct and
  satisfies the pentagon, the counit condition and the two hexagons for `R`;
* `isAssociator_unique`: any two such `Φ` differ by a twist by a symmetric invariant `F ≡ 1` modulo `c`;
* `isAssociator_twist_ofLie`: conversely every such twist of a solution is a solution.

No basis of `L`, no freeness and no field is used.

Base ring (§7c): an arbitrary commutative `ℚ`-algebra. Sorry-free.

-- Ref: [drinfeld1991] Leningrad Math. J. 2 (1991) 829–860, Theorem A
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA

open scoped TensorProduct
open QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon
open QOU.BraidsAndKnots.RationalAssociator

/-! ## Evaluation at multiples of the parameter -/

section Eval

variable {k B : Type*} [CommRing k] [Algebra ℚ k] [Ring B] [Algebra k B] [Algebra ℚ B]
  [IsScalarTower ℚ k B]

omit [Algebra ℚ k] [IsScalarTower ℚ k B] in
/-- A noncommutative polynomial at multiples of `c` is its constant term modulo `c`. -/
theorem eval_smul_mem_Lev (c : k) (a b : B) (p : FreeAlgebra ℚ (Fin 2)) :
    eval (c • a) (c • b) p - algebraMap ℚ B (FreeAlgebra.algebraMapInv p) ∈ Lev c 1 B := by
  induction p using FreeAlgebra.induction with
  | grade0 r =>
    rw [AlgHom.commutes, AlgHom.commutes, Algebra.algebraMap_self_apply, sub_self]
    exact Submodule.zero_mem _
  | grade1 i =>
    have h : FreeAlgebra.algebraMapInv (FreeAlgebra.ι ℚ i) = (0 : ℚ) := by
      simp [FreeAlgebra.algebraMapInv]
    rw [h, map_zero, sub_zero]
    fin_cases i
    · exact mem_Lev.2 ⟨a, by simp [eval]⟩
    · exact mem_Lev.2 ⟨b, by simp [eval]⟩
  | mul p q hp hq =>
    have : eval (c • a) (c • b) (p * q) - algebraMap ℚ B (FreeAlgebra.algebraMapInv (p * q)) =
        (eval (c • a) (c • b) p - algebraMap ℚ B (FreeAlgebra.algebraMapInv p)) *
            eval (c • a) (c • b) q +
          algebraMap ℚ B (FreeAlgebra.algebraMapInv p) *
            (eval (c • a) (c • b) q - algebraMap ℚ B (FreeAlgebra.algebraMapInv q)) := by
      simp only [map_mul, sub_mul, mul_sub]; abel
    rw [this]
    exact Submodule.add_mem _ (Lev.mul_right _ hp) (Lev.mul_left _ hq)
  | add p q hp hq =>
    have := Submodule.add_mem _ hp hq
    simp only [map_add]
    convert this using 1
    abel

omit [Algebra ℚ k] [IsScalarTower ℚ k B] in
theorem eval_smul_sub_one {c : k} (a b : B) {p : FreeAlgebra ℚ (Fin 2)}
    (hp : FreeAlgebra.algebraMapInv p = 1) : eval (c • a) (c • b) p - 1 ∈ Lev c 1 B := by
  have := eval_smul_mem_Lev c a b p
  rwa [hp, map_one] at this

omit [Algebra ℚ k] [Algebra ℚ B] [IsScalarTower ℚ k B] in
theorem isUnit_of_sub_one_mem {N : ℕ} {c : k} (hc : c ^ N = 0) {x : B} (h : x - 1 ∈ Lev c 1 B) :
    IsUnit x := by
  have := (Lev.isNilpotent hc le_rfl h).isUnit_one_add
  rwa [add_sub_cancel] at this

end Eval

/-! ## Existence for Casimir data -/

section Existence

variable {k A : Type*} [CommRing k] [Algebra ℚ k] [Ring A] [Algebra k A] [Algebra ℚ A]
  [IsScalarTower ℚ k A] (D : CasimirData k A) (V : CounitData D) {N : ℕ} {c : k} (hc : c ^ N = 0)

omit [IsScalarTower ℚ k A] in
theorem map_eval_smul (f : A ⊗[k] A →ₐ[k] T3 k A) (E : FreeAlgebra ℚ (Fin 2)) (x : A ⊗[k] A) :
    f (eval (c • x) 0 E) = eval (c • f x) 0 E := by
  have h := map_eval (A := A ⊗[k] A) (B := T3 k A) (f.restrictScalars ℚ) (c • x) 0 E
  rw [map_zero, AlgHom.restrictScalars_apply, AlgHom.restrictScalars_apply, map_smul] at h
  exact h

omit [IsScalarTower ℚ k A] in
theorem map_eval_smul3 (f : T3 k A →ₐ[k] T3 k A) (p : FreeAlgebra ℚ (Fin 2)) (x y : T3 k A) :
    f (eval (c • x) (c • y) p) = eval (c • f x) (c • f y) p := by
  have h := map_eval (A := T3 k A) (B := T3 k A) (f.restrictScalars ℚ) (c • x) (c • y) p
  rw [AlgHom.restrictScalars_apply, AlgHom.restrictScalars_apply, AlgHom.restrictScalars_apply,
    map_smul, map_smul] at h
  exact h

theorem assoc3Inv_eq (Φ : FreeAlgebra ℚ (Fin 2)) :
    D.assoc3Inv c hc Φ = eval (c • leg23 D.t) (c • cof3 D.t) Φ := by
  rw [CasimirData.assoc3Inv, map_eval, D.realize3_t, D.realize3_t]; rfl

theorem assoc3_eq' (Φ : FreeAlgebra ℚ (Fin 2)) :
    D.assoc3 c hc Φ = eval (c • cof3 D.t) (c • leg23 D.t) Φ := D.assoc3_eq c hc Φ

/-- **A rational associator gives a solution** of the conditions of Theorem A for `R = E(c t)`. -/
theorem isAssociator_assoc3 {E Φ : FreeAlgebra ℚ (Fin 2)} (hΦ : AssocU4 N E Φ) {R : (A ⊗[k] A)ˣ}
    (hR : (R : A ⊗[k] A) = D.rMatrix E c) :
    IsAssociator D V.ε R (D.assoc3Unit c hc hΦ.inv) where
  invariant := D.assoc3_commute_coproduct3 c hc V Φ
  pentagon := Units.ext (D.pentagon c hc hΦ.pent)
  counit := D.middleCounit_assoc3 c hc V hΦ.const
  hexagon1 := by
    refine Units.ext ?_
    have h := D.hexagon E c hc hΦ
    simp only [map_eval, D.realize3_t] at h
    have e1 : rot312 (D.assoc3 c hc Φ) = eval (c • leg13 D.t) (c • cof3 D.t) Φ := by
      rw [assoc3_eq', map_eval_smul3]
      simp [rot312, tau12_cof3, tau12_leg23, tau23_cof3, tau23_leg13, D.symm]
    have e2 : tau23 (D.assoc3Inv c hc Φ) = eval (c • leg23 D.t) (c • leg13 D.t) Φ := by
      rw [assoc3Inv_eq, map_eval_smul3, tau23_leg23, tau23_cof3, D.symm]
    rw [← map_inv]
    change cof1 D.Δ (R : A ⊗[k] A) = rot312 (D.assoc3 c hc Φ) * leg13 (R : A ⊗[k] A) *
      tau23 (D.assoc3Inv c hc Φ) * leg23 (R : A ⊗[k] A) * D.assoc3 c hc Φ
    rw [e1, e2, assoc3_eq', hR]
    exact h
  hexagon2 := by
    refine Units.ext ?_
    have h := D.hexagon2 E c hc hΦ.hex
    have e1 : rot231 (D.assoc3Inv c hc Φ) = eval (c • leg13 D.t) (c • leg23 D.t) Φ := by
      rw [assoc3Inv_eq, map_eval_smul3]
      simp [rot231, tau23_leg23, tau23_cof3, tau12_leg23, tau12_leg13, D.symm]
    have e2 : tau12 (D.assoc3 c hc Φ) = eval (c • cof3 D.t) (c • leg13 D.t) Φ := by
      rw [assoc3_eq', map_eval_smul3, tau12_cof3, tau12_leg23, D.symm]
    rw [← map_inv]
    change cof2 D.Δ (R : A ⊗[k] A) = rot231 (D.assoc3Inv c hc Φ) * leg13 (R : A ⊗[k] A) *
      tau12 (D.assoc3 c hc Φ) * cof3 (R : A ⊗[k] A) * D.assoc3Inv c hc Φ
    rw [e1, e2, assoc3Inv_eq, hR]
    exact h

end Existence

/-! ## Theorem A -/

section TheoremA

variable {k L : Type*} [CommRing k] [LieRing L] [LieAlgebra k L] [Algebra ℚ k]

local notation "U" => UniversalEnvelopingAlgebra k L

local notation "ιt" => envelopeTensor (k := k) (L := L)

variable (t : L ⊗[k] L) (hs : TensorProduct.comm k L L t = t) (ht : ∀ x : L, ⁅x, t⁆ = 0) {N : ℕ} {c : k}

/-- `exp(c t / 2) = Σ_{j<N} (c/2)^j t^j / j!` in `U(L) ⊗ U(L)`, for `c^N = 0`. -/
noncomputable def rHalf (N : ℕ) (c : k) : U ⊗[k] U :=
  ∑ j ∈ Finset.range N, (algebraMap ℚ k ((2 ^ j * j.factorial : ℕ) : ℚ)⁻¹ * c ^ j) • ιt t ^ j

theorem eval_expHalfTrunc [Algebra ℚ U] [IsScalarTower ℚ k U] (N : ℕ) (c : k) :
    eval (c • ιt t) 0 (expHalfTrunc N) = rHalf t N c := by
  rw [expHalfTrunc, map_sum, rHalf]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [map_smul, map_pow, eval_X, smul_pow, ← algebraMap_smul k, smul_smul]

/-- `R ≡ 1` modulo `c`. -/
theorem rHalf_sub_one (hN : 1 ≤ N) (c : k) : rHalf t N c - 1 ∈ Lev c 1 (U ⊗[k] U) := by
  letI : Algebra ℚ U := Algebra.compHom U (algebraMap ℚ k)
  haveI : IsScalarTower ℚ k U := IsScalarTower.of_algebraMap_eq fun _ => rfl
  have := eval_smul_sub_one (c := c) (ιt t) 0 (algebraMapInv_expHalfTrunc hN)
  rwa [smul_zero, eval_expHalfTrunc] at this

include hs ht in
theorem rHalf_commute {X : U ⊗[k] U} (hX : ∀ a, Commute X (comul k L a)) (N : ℕ) (c : k) :
    Commute (rHalf t N c) X :=
  Commute.sum_left _ _ _ fun j _ => ((commute_envelopeTensor t hs ht hX).pow_left j).smul_left _

include hs ht in
theorem rHalf_commute_comul (N : ℕ) (c : k) (a : U) : Commute (rHalf t N c) (comul k L a) :=
  Commute.sum_left _ _ _ fun j _ => (((ofLie t hs ht).invariant a).pow_left j).smul_left _

/-- **Existence in Theorem A, modulo `c^N`.** For `R = exp(c t / 2)` there is `Φ ≡ 1` modulo `c` that commutes with the
iterated coproduct and satisfies the pentagon, the counit condition and both hexagons. -/
theorem exists_isAssociator (hN : 2 ≤ N) (hc : c ^ N = 0) {R : (U ⊗[k] U)ˣ}
    (hR : (R : U ⊗[k] U) = rHalf t N c) :
    ∃ Φ : (T3 k U)ˣ, IsAssociator (ofLie t hs ht) (counit k L) R Φ ∧
      (Φ : T3 k U) - 1 ∈ Lev c 1 (T3 k U) := by
  letI : Algebra ℚ U := Algebra.compHom U (algebraMap ℚ k)
  haveI : IsScalarTower ℚ k U := IsScalarTower.of_algebraMap_eq fun _ => rfl
  obtain ⟨φ, hφ, -⟩ := exists_rational_associator hN
  refine ⟨(ofLie t hs ht).assoc3Unit c hc hφ.inv, isAssociator_assoc3 (ofLie t hs ht)
    (ofLieCounit t hs ht) hc hφ ?_, ?_⟩
  · rw [hR, ← eval_expHalfTrunc]; rfl
  · have := eval_smul_sub_one (c := c) (cof3 (ofLie t hs ht).t : T3 k U) (leg23 (ofLie t hs ht).t)
      hφ.const
    rwa [← assoc3_eq' (ofLie t hs ht) hc] at this

/-- **Uniqueness in Theorem A, modulo `c^N`.** Two solutions for the same `R = exp(c t / 2)` differ by a twist by a
symmetric invariant normalised `F ≡ 1` modulo `c`. Both are assumed `≡ 1` modulo `c`; Drinfeld derives this from the
counit condition over a field. -/
theorem isAssociator_unique (hN : 1 ≤ N) (hc : c ^ N = 0) {R : (U ⊗[k] U)ˣ}
    (hR : (R : U ⊗[k] U) = rHalf t N c) {Φ Φ' : (T3 k U)ˣ}
    (h : IsAssociator (ofLie t hs ht) (counit k L) R Φ)
    (h' : IsAssociator (ofLie t hs ht) (counit k L) R Φ')
    (h1 : (Φ : T3 k U) - 1 ∈ Lev c 1 (T3 k U)) (h1' : (Φ' : T3 k U) - 1 ∈ Lev c 1 (T3 k U)) :
    ∃ F : (U ⊗[k] U)ˣ, IsTwist (ofLie t hs ht) (counit k L) F ∧
      (F : U ⊗[k] U) - 1 ∈ Lev c 1 (U ⊗[k] U) ∧ twist (comul k L) F Φ = Φ' :=
  ⟨_, twistSeq_spec (envelopeData t hs ht) hc comul_coassoc (ofLieCounit t hs ht).counit_left
    (hR ▸ rHalf_sub_one t hN c)
    (fun a => hR ▸ rHalf_commute_comul t hs ht N c a)
    (fun _ hX => hR ▸ rHalf_commute t hs ht hX N c) h h' h1 h1'⟩

/-- **The converse**: a twist of a solution by a symmetric invariant normalised `F` is a solution. -/
theorem isAssociator_twist_ofLie {R : (U ⊗[k] U)ˣ} (hR : (R : U ⊗[k] U) = rHalf t N c)
    {Φ : (T3 k U)ˣ} (h : IsAssociator (ofLie t hs ht) (counit k L) R Φ) {F : (U ⊗[k] U)ˣ}
    (hF : IsTwist (ofLie t hs ht) (counit k L) F) :
    IsAssociator (ofLie t hs ht) (counit k L) R (twist (comul k L) F Φ) :=
  isAssociator_twist h hF comul_coassoc (ofLieCounit t hs ht).counit_left
    (fun a => hR ▸ rHalf_commute_comul t hs ht N c a) (hR ▸ rHalf_commute t hs ht hF.invariant N c)

end TheoremA

end QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA
