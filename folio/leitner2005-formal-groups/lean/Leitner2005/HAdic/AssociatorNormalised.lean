import Leitner2005.RingTheory.GroebnerShirshov.UEATensorUnits
import Mathlib.Algebra.Lie.BaseChange
import QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA.Tower

/-!
# A solution of the conditions of Drinfeld's Theorem A is `1` modulo the parameter

Bean `qou-0klr`. Let `c ∈ k` generate a prime ideal and let `L` be a Lie algebra over `k` with a basis. A unit `Φ` of
`U(L)^{⊗3}` with `(id ⊗ ε ⊗ id)(Φ) = 1` is `1` modulo `c` (`sub_one_mem_Lev`): modulo `c` it is a unit of the triple
tensor power of an enveloping algebra over a domain, so a scalar, and the counit condition makes the scalar `1`.

So the hypotheses `Φ, Φ' ≡ 1` of `compatible_isAssociator_unique` follow from the counit condition, and
`theoremA_tower` states both halves of Theorem A with no such hypothesis.

Base ring (§7c): commutative `ℚ`-algebras; the parameter must generate a prime ideal, because over a base with nilpotents
or idempotents an enveloping algebra can have other units. Sorry-free.

-- Ref: [drinfeld1991] Leningrad Math. J. 2 (1991) 829–860, Theorem A
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA

open scoped TensorProduct
open GroebnerShirshov.PBW

universe u

section Lemmas

variable {k A : Type*} [CommRing k] [Ring A] [Algebra k A]

theorem midCounit_zero (ε : A →ₐ[k] k) : midCounit ε (0 : T3 k A) = 0 := map_zero _

theorem midCounit_add (ε : A →ₐ[k] k) (x y : T3 k A) : midCounit ε (x + y) = midCounit ε x + midCounit ε y :=
  map_add _ x y

theorem basis3_apply {I : Type*} (P : Module.Basis I k A) (u v w : I) :
    ((P.tensorProduct P).tensorProduct P) ((u, v), w) = (P u ⊗ₜ[k] P v) ⊗ₜ[k] P w := by
  rw [Module.Basis.tensorProduct_apply, Module.Basis.tensorProduct_apply]

end Lemmas

/-! ## The kernel of reduction modulo `c` -/

theorem mem_Lev_of_map_eq_zero {k k' M M' I : Type*} [CommRing k] [CommRing k'] {ρ : k →+* k'} [AddCommGroup M]
    [Module k M] [AddCommGroup M'] [Module k' M'] (b : Module.Basis I k M) (b' : Module.Basis I k' M')
    (f : M →+ M') (hs : ∀ r x, f (r • x) = ρ r • f x) (hb : ∀ i, f (b i) = b' i) {c : k}
    (hρ : ∀ r, ρ r = 0 → c ∣ r) {x : M} (hx : f x = 0) : x ∈ Lev c 1 M := by
  have e : f x = ∑ i ∈ (b.repr x).support, ρ (b.repr x i) • b' i := by
    conv_lhs => rw [← b.linearCombination_repr x, Finsupp.linearCombination_apply, Finsupp.sum, map_sum]
    exact Finset.sum_congr rfl fun i _ => by rw [hs, hb]
  rw [hx] at e
  have h0 := linearIndependent_iff'.1 b'.linearIndependent _ _ e.symm
  rw [← b.linearCombination_repr x, Finsupp.linearCombination_apply, Finsupp.sum]
  refine Submodule.sum_mem _ fun i hi => ?_
  obtain ⟨s, hs⟩ := hρ _ (h0 i hi)
  exact mem_Lev.2 ⟨s • b i, by rw [pow_one, smul_smul, ← hs]⟩

section Reduce

variable {k : Type*} [CommRing k] {L : Type*} [LieRing L] [LieAlgebra k L]

local notation "U" => UniversalEnvelopingAlgebra k L
local notation "ιU" => UniversalEnvelopingAlgebra.ι k

/-- The base change `L → (k/I) ⊗ L`. -/
noncomputable def reduceLie (I : Ideal k) : SemiLieHom (Ideal.Quotient.mk I) L ((k ⧸ I) ⊗[k] L) where
  toFun x := 1 ⊗ₜ x
  map_zero' := TensorProduct.tmul_zero _ _
  map_add' := TensorProduct.tmul_add _
  map_smul' r x := by
    change (1 : k ⧸ I) ⊗ₜ[k] (r • x) = Ideal.Quotient.mk I r • ((1 : k ⧸ I) ⊗ₜ[k] x)
    rw [← TensorProduct.smul_tmul, TensorProduct.smul_tmul', Algebra.smul_def, smul_eq_mul]; rfl
  map_lie' x y := by
    change (1 : k ⧸ I) ⊗ₜ[k] ⁅x, y⁆ = ⁅(1 : k ⧸ I) ⊗ₜ[k] x, (1 : k ⧸ I) ⊗ₜ[k] y⁆
    rw [LieAlgebra.ExtendScalars.bracket_tmul, one_mul]

section Counit

variable {k' L' : Type*} [CommRing k'] [LieRing L'] [LieAlgebra k' L'] {ρ : k →+* k'} (φ : SemiLieHom ρ L L')

theorem counit_ι (x : L) : counit k L (ιU x) = 0 := UniversalEnvelopingAlgebra.lift_ι_apply k _ x

theorem envMap_uword {A : Type u} (B : Module.Basis A k L) (B' : Module.Basis A k' L')
    (h : ∀ a, φ.toFun (B a) = B' a) (w : List A) : envMap φ (uword B w) = uword B' w := by
  induction w with
  | nil => exact semi_one _
  | cons a w ih =>
    have e : uword B (a :: w) = ιU (B a) * uword B w := by simp [uword]
    have e' : uword B' (a :: w) = UniversalEnvelopingAlgebra.ι k' (B' a) * uword B' w := by simp [uword]
    rw [e, e', map_mul, envMap_ι, h, ih]

theorem counit_envMap {A : Type u} [LinearOrder A] (B : Module.Basis A k L) (a : U) :
    counit k' L' (envMap φ a) = ρ (counit k L a) := by
  refine Submodule.span_induction (p := fun a _ => counit k' L' (envMap φ a) = ρ (counit k L a)) ?_ ?_ ?_ ?_
    ((pbwBasisUEA B).mem_span a)
  · rintro _ ⟨w, rfl⟩
    rw [pbwBasisUEA_apply]
    induction w.1 with
    | nil => rw [List.map_nil, List.prod_nil, semi_one, map_one, map_one, map_one]
    | cons a w ih =>
      rw [List.map_cons, List.prod_cons, map_mul, map_mul, map_mul, map_mul, ih, envMap_ι, counit_ι, counit_ι,
        map_zero]
  · change counit k' L' (envMap φ 0) = ρ (counit k L 0)
    rw [semi_zero, map_zero, map_zero, map_zero]
  · intro x y _ _ hx hy
    rw [semi_add, map_add, hx, hy, map_add, map_add]
  · intro r x _ hx
    rw [SemiAlgHom.map_smul, map_smul, hx, map_smul, smul_eq_mul, smul_eq_mul, map_mul]

theorem midCounit_envMap3 {A : Type u} [LinearOrder A] (B : Module.Basis A k L) (T : T3 k U) :
    midCounit (counit k' L') (envMap3 φ T) = envMap2 φ (midCounit (counit k L) T) := by
  induction T using TensorProduct.induction_on with
  | zero => rw [envMap3_zero, midCounit_zero, midCounit_zero, envMap2_zero]
  | add x y hx hy => rw [envMap3_add, midCounit_add, hx, hy, midCounit_add, envMap2_add]
  | tmul p z =>
    induction p using TensorProduct.induction_on with
    | zero => rw [TensorProduct.zero_tmul, envMap3_zero, midCounit_zero, midCounit_zero, envMap2_zero]
    | add x y hx hy => rw [TensorProduct.add_tmul, envMap3_add, midCounit_add, hx, hy, midCounit_add, envMap2_add]
    | tmul x y =>
      rw [envMap3_tmul', envMap2_tmul, midCounit_tmul, midCounit_tmul, SemiAlgHom.map_smul, envMap2_tmul,
        counit_envMap φ B]

/-- A normalised unit is `1` modulo `c` when reduction modulo `c` lands over a domain and matches two bases. -/
theorem sub_one_mem_Lev_of_reduction [IsDomain k'] {A : Type u} [LinearOrder A] (B : Module.Basis A k L)
    (B' : Module.Basis A k' L') (hB : ∀ a, φ.toFun (B a) = B' a) {c : k} (hρ : ∀ r, ρ r = 0 → c ∣ r)
    (Φ : (T3 k U)ˣ) (h : midCounit (counit k L) (Φ : T3 k U) = 1) : (Φ : T3 k U) - 1 ∈ Lev c 1 (T3 k U) := by
  have hb : ∀ w, envMap φ (pbwBasisUEA B w) = pbwBasisUEA B' w := fun w => by
    rw [pbwBasisUEA_apply, pbwBasisUEA_apply]; exact envMap_uword φ B B' hB w.1
  -- the reduction is a scalar
  obtain ⟨r, hr⟩ := tensor_exists_algebraMap_eq B' (x := envMap3 φ Φ) (y := envMap3 φ (Φ⁻¹ : (T3 k U)ˣ))
    ((map_mul (envMap3 φ) _ _).symm.trans (by rw [Units.mul_inv, semi_one]))
  -- the counit condition makes it `1`
  have h1 := midCounit_envMap3 φ B (Φ : T3 k U)
  rw [h, semi_one, hr, AlgHom.commutes] at h1
  have h2 : envMap3 φ (Φ : T3 k U) = 1 := by
    rw [hr]
    have := congrArg (Algebra.TensorProduct.includeLeft (R := k') (S := k')
      (B := UniversalEnvelopingAlgebra k' L')) h1
    rwa [AlgHom.commutes, map_one] at this
  let P := pbwBasisUEA B
  let P' := pbwBasisUEA B'
  refine mem_Lev_of_map_eq_zero ((P.tensorProduct P).tensorProduct P) ((P'.tensorProduct P').tensorProduct P')
    (envMap3 φ).toRingHom.toAddMonoidHom
    (fun r x => (envMap3 φ).map_smul r x) (fun ⟨⟨u, v⟩, w⟩ => ?_) hρ ?_
  · refine (congrArg (envMap3 φ) (basis3_apply P u v w)).trans (Eq.trans ?_ (basis3_apply P' u v w).symm)
    rw [envMap3_tmul', envMap2_tmul, hb, hb, hb]
  · change envMap3 φ _ = 0
    rw [envMap3_sub, h2, semi_one, sub_self]

end Counit

/-- **A normalised unit of `U(L)^{⊗3}` is `1` modulo `c`**, when `c` generates a prime ideal and `L` has a basis. -/
theorem sub_one_mem_Lev {A : Type u} [LinearOrder A] (B : Module.Basis A k L) {c : k}
    (hc : (Ideal.span {c}).IsPrime) (Φ : (T3 k U)ˣ) (h : midCounit (counit k L) (Φ : T3 k U) = 1) :
    (Φ : T3 k U) - 1 ∈ Lev c 1 (T3 k U) := by
  haveI : IsDomain (k ⧸ Ideal.span {c}) := (Ideal.Quotient.isDomain_iff_prime _).2 hc
  exact sub_one_mem_Lev_of_reduction (reduceLie (k := k) (L := L) (Ideal.span {c})) B
    (Algebra.TensorProduct.basis (k ⧸ Ideal.span {c}) B) (fun a => (Algebra.TensorProduct.basis_apply B a).symm)
    (fun r hr => Ideal.mem_span_singleton.1 (Ideal.Quotient.eq_zero_iff_mem.1 hr)) Φ h

end Reduce

/-! ## Theorem A -/

section Tower

variable {k L : ℕ → Type*} [∀ n, CommRing (k n)] [∀ n, Algebra ℚ (k n)] [∀ n, LieRing (L n)]
  [∀ n, LieAlgebra (k n) (L n)] {ρ : ∀ n, k (n + 1) →+* k n}
  (π : ∀ n, SemiLieHom (ρ n) (L (n + 1)) (L n)) {t : ∀ n, L n ⊗[k n] L n}
  (hs : ∀ n, TensorProduct.comm (k n) (L n) (L n) (t n) = t n) (ht : ∀ n, ∀ x : L n, ⁅x, t n⁆ = 0)
  {c : ∀ n, k n}

local notation "U" n => UniversalEnvelopingAlgebra (k n) (L n)

variable (t c) in
/-- A compatible family of solutions of the conditions of Theorem A for `R`. -/
structure IsSolution (R : ∀ n, ((U n) ⊗[k n] (U n))ˣ) (Φ : ∀ n, (T3 (k n) (U n))ˣ) : Prop where
  isAssociator : ∀ n, IsAssociator (ofLie (t n) (hs n) (ht n)) (counit (k n) (L n)) (R n) (Φ n)
  compatible : ∀ n, (envMap3 (π n)).units (Φ (n + 1)) = Φ n

variable (t) in
/-- A compatible family of twists by symmetric invariant normalised elements. -/
structure IsTwistFamily (F : ∀ n, ((U n) ⊗[k n] (U n))ˣ) : Prop where
  isTwist : ∀ n, IsTwist (ofLie (t n) (hs n) (ht n)) (counit (k n) (L n)) (F n)
  compatible : ∀ n, (envMap2 (π n)).units (F (n + 1)) = F n

variable (t) in
/-- The three conclusions of Theorem A for the family `R`. -/
structure ClassifiesSolutions (R : ∀ n, ((U n) ⊗[k n] (U n))ˣ) : Prop where
  /-- There is a compatible family of solutions. -/
  exists_solution : ∃ Φ, IsSolution π t hs ht R Φ
  /-- Any two compatible families of solutions differ by a compatible family of twists. -/
  unique : ∀ Φ Φ', IsSolution π t hs ht R Φ → IsSolution π t hs ht R Φ' →
    ∃ F, IsTwistFamily π t hs ht F ∧ ∀ n, twist (comul (k n) (L n)) (F n) (Φ n) = Φ' n
  /-- Every twist of a solution is a solution. -/
  twist_solution : ∀ Φ F, IsSolution π t hs ht R Φ → IsTwistFamily π t hs ht F →
    IsSolution π t hs ht R fun n => twist (comul (k n) (L n)) (F n) (Φ n)

/-- **Drinfeld's Theorem A.** For every `n` let `L n` be a Lie algebra over a commutative `ℚ`-algebra `k n`, with a basis,
and let `c n` generate a prime ideal of `k n` with `c n ^ n = 0` (`n ≥ 1`), all compatible with the transition maps. For
`k n = K[h]/(h^n)` and `c n = h` this is a deformation of Lie algebras over the field `K`. For a compatible symmetric
invariant `t` and `R = exp(c t / 2)`:

* there is a compatible family `Φ` that satisfies the conditions: it is invariant, and satisfies the pentagon, the
  counit condition and both hexagons;
* any two such families differ by a compatible family of twists by symmetric invariant normalised elements;
* every such twist of a solution is again a solution.

The formal parameter is encoded by compatible families: such a family is an element of the `h`-adically completed algebra.

Cited result: drinfeld1991-quasitriangular#theorem:A -/
theorem theoremA_tower {A : Type u} [LinearOrder A] (B : ∀ n, Module.Basis A (k n) (L n))
    (hT : CompatibleCasimir π t) (hρ : ∀ n, ρ n (c (n + 1)) = c n) (hc : ∀ n, c n ^ n = 0)
    (hp : ∀ n, n ≠ 0 → (Ideal.span {c n}).IsPrime) {R : ∀ n, ((U n) ⊗[k n] (U n))ˣ}
    (hR : ∀ n, (R n : (U n) ⊗[k n] (U n)) = rHalf (t n) (n + 2) (c n)) :
    ClassifiesSolutions π t hs ht R := by
  have norm : ∀ Φ, IsSolution π t hs ht R Φ → ∀ n, (Φ n : T3 (k n) (U n)) - 1 ∈ Lev (c n) 1 (T3 (k n) (U n)) := by
    intro Φ h n
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · have h0 : (1 : k 0) = 0 := by simpa using hc 0
      have : (Φ 0 : T3 (k 0) (U 0)) - 1 = 0 := by rw [← one_smul (k 0) ((Φ 0 : T3 (k 0) (U 0)) - 1), h0, zero_smul]
      rw [this]; exact Submodule.zero_mem _
    · exact sub_one_mem_Lev (B n) (hp n hn.ne') (Φ n) (h.isAssociator n).counit
  refine ⟨?_, fun Φ Φ' h h' => ?_, fun Φ F h hF => ⟨fun n => ?_, fun n => ?_⟩⟩
  · obtain ⟨Φ, h, h'⟩ := exists_compatible_isAssociator π hs ht hT hρ hc hR
    exact ⟨Φ, fun n => (h n).1, h'⟩
  · obtain ⟨F, hF, hF'⟩ := compatible_isAssociator_unique π hs ht hc hR h.isAssociator h'.isAssociator (norm Φ h)
      (norm Φ' h') h.compatible h'.compatible
    exact ⟨F, ⟨fun n => (hF n).1, hF'⟩, fun n => (hF n).2.2⟩
  · exact isAssociator_twist_ofLie (t n) (hs n) (ht n) (hR n) (h.isAssociator n) (hF.isTwist n)
  · refine (envMap3_twist (π n) (F (n + 1)) (Φ (n + 1))).trans ?_
    exact congrArg₂ (twist (comul (k n) (L n))) (hF.compatible n) (h.compatible n)

end Tower

end QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA
