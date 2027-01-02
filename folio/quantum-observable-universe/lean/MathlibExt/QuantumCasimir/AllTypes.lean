import MathlibExt.QuantumCasimir.RMatrixFiniteType
import MathlibExt.QuantumCasimir.ClassicalSimplicity
import MathlibExt.QuantumWeightIntertwiner
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Algebra.Polynomial.FieldDivision
import Mathlib.RingTheory.Localization.Away.Basic
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.Localization.Ideal
import Mathlib.RingTheory.PrincipalIdealDomain

/-!
# Finite-dimensional `U_q(𝔤)`-modules for every semisimple `𝔤` and every `q` that is not a root of unity

Let `a` be the Cartan matrix of a complex semisimple Lie algebra `𝔤` with symmetrising integers `d`, `L` a
field of characteristic `0`, and `q ∈ Lˣ` not a root of unity (`q` may be algebraic). Modules are of type `1`:
direct sums of finitely many weight spaces.

1. (`classification_all`) For every dominant weight `λ` there is a finite-dimensional simple module `L_q(λ)` of
   highest weight `λ`. Every nonzero simple module is a highest-weight module for exactly one dominant `λ`,
   and two simple modules with the same highest weight are isomorphic (`iso_all`).
2. (`reducible_all`) Every finite-dimensional module is completely reducible.
3. (`finrank_all`) The weight multiplicities of `L_q(λ)` are those of the simple `𝔤`-module `L(λ)`, over any field
   of characteristic `0`.
4. (`tensor_rule_all`) `L_q(ν)` occurs in `L_q(λ) ⊗ L_q(λ')` as often as `L(ν)` in `L(λ) ⊗ L(λ')`.
5. (`exists_rmatrix`) If `q` is not a root of unity, the R-matrix of `QuantumCasimir/RMatrix.lean` exists.

*Proof.* Let `R = ℚ[t, t⁻¹]`, a principal ideal domain, with field of fractions `ℚ(t)`. A highest-weight module over
`ℚ(t)` exists for every dominant `λ` (`exists_verma_quotient`). Its `R`-lattice is free. For `t ↦ q` and for `t ↦ 1` it gives
highest-weight modules of weight `λ` with the same weight multiplicities (`exists_specialisation`). They are simple, by
the quantum Casimir element (`isSimple_quantum`) and the classical one (`isSimple_classical`). So they are `L_q(λ)` and
`L(λ)`. Simplicity of all highest-weight modules gives complete reducibility (`exists_isCompl`). In a completely
reducible module the weight multiplicities determine the multiplicities of the simple modules. ∎

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-- Ref: [rosso1988] Rosso, "Finite dimensional representations of the quantum analog of the
--   enveloping algebra of a complex simple Lie algebra"
-/

universe u

open Polynomial TensorProduct

namespace QuantumWeight

namespace LaurentRing

/-- `ℚ[t, t⁻¹]`. -/
abbrev R : Type := Localization.Away (X : ℚ[X])

lemma powers_le : Submonoid.powers (X : ℚ[X]) ≤ nonZeroDivisors ℚ[X] :=
  powers_le_nonZeroDivisors_of_noZeroDivisors X_ne_zero

instance : IsDomain R := IsLocalization.isDomain_localization powers_le

instance : IsPrincipalIdealRing R := ⟨fun J => by
  obtain ⟨g, hg⟩ := IsPrincipalIdealRing.principal (J.comap (algebraMap ℚ[X] R))
  refine ⟨algebraMap ℚ[X] R g, ?_⟩
  rw [← IsLocalization.map_under (Submonoid.powers (X : ℚ[X])) R J, Ideal.under, hg]
  change Ideal.map _ (Ideal.span {g}) = Ideal.span _
  rw [Ideal.map_span, Set.image_singleton]⟩

/-- `t`. -/
noncomputable def T : Rˣ := (IsLocalization.Away.algebraMap_isUnit (S := R) (X : ℚ[X])).unit

/-- `t ↦ q`. -/
noncomputable def evq {B : Type u} [CommRing B] [Algebra ℚ B] (q : Bˣ) : R →+* B :=
  IsLocalization.Away.lift (X : ℚ[X]) (g := (aeval (q : B)).toRingHom)
    (by change IsUnit (aeval (q : B) X); rw [aeval_X]; exact q.isUnit)

lemma evq_T {B : Type u} [CommRing B] [Algebra ℚ B] (q : Bˣ) :
    Units.map (evq q).toMonoidHom T = q := by
  refine Units.ext ?_
  change evq q (algebraMap ℚ[X] R X) = _
  rw [evq, IsLocalization.Away.lift_eq]
  exact aeval_X _

/-- `t` in `ℚ(t)`. -/
noncomputable def TK : (FractionRing R)ˣ := Units.map (algebraMap R (FractionRing R)).toMonoidHom T

lemma TK_pow_ne_one (n : ℕ) (hn : 0 < n) : (TK : FractionRing R) ^ n ≠ 1 := fun h => by
  have h1 : (T : R) ^ n = 1 := by
    apply IsFractionRing.injective R (FractionRing R)
    rw [map_pow, map_one]; exact h
  have h2 := congrArg (evq (Units.mk0 (2 : ℚ) two_ne_zero)) h1
  have h3 := congrArg Units.val (evq_T (Units.mk0 (2 : ℚ) two_ne_zero))
  rw [map_pow, map_one] at h2
  change evq _ (T : R) = 2 at h3
  rw [h3] at h2
  exact absurd h2 (one_lt_pow₀ one_lt_two hn.ne').ne'

end LaurentRing

open LaurentRing

variable {I : Type} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}

/-- The dimension of the weight space `μ` of the module of highest weight `λ` over `ℚ(t)`. -/
noncomputable def genMult (a : I → I → ℤ) (d : I → ℕ) (lam μ : I → ℤ) : ℕ :=
  Module.finrank (FractionRing R) (LinearMap.range (qP TK a d lam μ))

namespace QWt

variable (h : FinType a d) (hoff : ∀ i j, i ≠ j → a i j ≤ 0)
include h

section Specialise

/-- A highest-weight module over `ℚ(t)` gives one over `B` for `t ↦ q`, with the same weight multiplicities. -/
lemma exists_of_generic {B : Type u} [CommRing B] [Nontrivial B] [Algebra ℚ B] (q : Bˣ) {lam : I → ℤ} {V : Type}
    [AddCommGroup V] [Module (FractionRing R) V] {ρ : QWt TK a d (Module.End (FractionRing R) V)}
    {v : V} (hv : ρ.IsHighest lam v) (hv0 : v ≠ 0) :
    ∃ (W : Type u) (_ : AddCommGroup W) (_ : Module B W) (σ : QWt q a d (Module.End B W)) (w : W),
      w ≠ 0 ∧ σ.IsHighest lam w ∧ Module.Free B W ∧ Module.Finite B W ∧
      ∀ μ, Module.finrank B (LinearMap.range (σ.P μ)) =
        Module.finrank (FractionRing R) (LinearMap.range (ρ.P μ)) := by
  obtain ⟨ht, hht⟩ := h.exists_ht
  letI : Module R V := Module.compHom V (algebraMap R (FractionRing R))
  haveI : IsScalarTower R (FractionRing R) V := ⟨fun c x y => by
    rw [Algebra.smul_def, mul_smul]; rfl⟩
  letI : Algebra R B := (evq q).toAlgebra
  obtain ⟨N, τ, x, hfree, hfin, -, hxv, -, hB⟩ :=
    exists_lattice (A := R) (K := FractionRing R) (q := T) (ρ := ρ) ht hht hv
  obtain ⟨h1, h2⟩ := hB B
  have hx0 : (1 : B) ⊗ₜ[R] x ≠ 0 := by
    intro h0
    have hw0 : ∀ l, (τ.baseChange B).word ((1 : B) ⊗ₜ[R] x) l = 0 := by
      intro l
      induction l with
      | nil => exact h0
      | cons i l ih => rw [word, ih, map_zero]
    have hsub : Subsingleton (B ⊗[R] N) := by
      refine (Submodule.subsingleton_iff B).mp (subsingleton_of_bot_eq_top ?_)
      rw [← h1.span, eq_comm, Submodule.span_eq_bot]
      rintro _ ⟨l, rfl⟩
      exact hw0 l
    let b := Module.Free.chooseBasis R N
    rcases isEmpty_or_nonempty (Module.Free.ChooseBasisIndex R N) with h | ⟨⟨i⟩⟩
    · refine hv0 ?_
      rw [← hxv, b.repr.injective (Subsingleton.elim (b.repr x) (b.repr 0))]
      rfl
    · exact (Algebra.TensorProduct.basis B b).ne_zero i (Subsingleton.elim _ _)
  have aux : ∀ q₁ : Bˣ, q₁ = q → ∀ τ' : QWt q₁ a d (Module.End B (B ⊗[R] N)),
      τ'.IsHighest lam ((1 : B) ⊗ₜ[R] x) →
      (∀ μ, Module.finrank B (LinearMap.range (τ'.P μ))
        = Module.finrank (FractionRing R) (LinearMap.range (ρ.P μ))) →
      ∃ (W : Type u) (_ : AddCommGroup W) (_ : Module B W) (σ : QWt q a d (Module.End B W))
        (w : W), w ≠ 0 ∧ σ.IsHighest lam w ∧ Module.Free B W ∧ Module.Finite B W ∧
        ∀ μ, Module.finrank B (LinearMap.range (σ.P μ))
          = Module.finrank (FractionRing R) (LinearMap.range (ρ.P μ)) := by
    rintro _ rfl τ' h3 h4
    exact ⟨_, _, _, τ', _, hx0, h3, inferInstance, inferInstance, h4⟩
  exact aux _ (evq_T q) _ h1 h2

include hoff

/-- **Specialisation at `q`.** For every dominant `λ` and every unit `q` of a commutative
`ℚ`-algebra, roots of unity and `1` included, there is a highest-weight module of highest weight `λ`, free of finite rank, whose weight multiplicities do
not depend on `q`. -/
theorem exists_free_specialisation {B : Type u} [CommRing B] [Nontrivial B] [Algebra ℚ B] (q : Bˣ) {lam : I → ℤ}
    (hlam : ∀ i, 0 ≤ lam i) :
    ∃ (V : Type u) (_ : AddCommGroup V) (_ : Module B V) (ρ : QWt q a d (Module.End B V)) (v : V),
      v ≠ 0 ∧ ρ.IsHighest lam v ∧ Module.Free B V ∧ Module.Finite B V ∧
      ∀ μ, Module.finrank B (LinearMap.range (ρ.P μ)) = genMult a d lam μ := by
  have hU := fun i => (qInt_ne_zero_of_not_root (d := d) TK_pow_ne_one h.pos_d i)
  obtain ⟨ρ, v, hv0, hv, hP⟩ := exists_verma_quotient (q := TK) (lam := lam) h hoff (fun i => (hU i).1.isUnit)
    (fun i m hm => ((hU i).2 m hm).isUnit) hlam
  obtain ⟨V, i1, i2, σ, w, hw0, hw, i3, i4, hm⟩ := exists_of_generic h q hv hv0
  exact ⟨V, i1, i2, σ, w, hw0, hw, i3, i4, fun μ => by rw [hm, hP, genMult]⟩

/-- `exists_free_specialisation` without the statement that the module is free. -/
theorem exists_specialisation {B : Type u} [CommRing B] [Nontrivial B] [Algebra ℚ B] (q : Bˣ) {lam : I → ℤ}
    (hlam : ∀ i, 0 ≤ lam i) :
    ∃ (V : Type u) (_ : AddCommGroup V) (_ : Module B V) (ρ : QWt q a d (Module.End B V)) (v : V),
      v ≠ 0 ∧ ρ.IsHighest lam v ∧ Module.Finite B V ∧
      ∀ μ, Module.finrank B (LinearMap.range (ρ.P μ)) = genMult a d lam μ := by
  obtain ⟨V, i1, i2, σ, w, hw0, hw, -, i4, hm⟩ := exists_free_specialisation h hoff q hlam
  exact ⟨V, i1, i2, σ, w, hw0, hw, i4, hm⟩

end Specialise

variable {L : Type u} [Field L] [CharZero L] {q : Lˣ}

/-- `q = 1`, or `q` is not a root of unity. -/
def Regular (q : Lˣ) : Prop := q = 1 ∨ ∀ n : ℕ, 0 < n → (q : L) ^ n ≠ 1

/-- **Highest-weight modules are simple.** -/
theorem isSimple_all (hq : Regular q) {V : Type u} [AddCommGroup V] [Module L V]
    {ρ : QWt q a d (Module.End L V)} {lam : I → ℤ} {v : V} (hv : ρ.IsHighest lam v) : ρ.IsSimple := by
  rcases hq with rfl | hq
  · exact isSimple_classical h hv
  · obtain ⟨ht, hht⟩ := h.exists_ht
    exact isSimple_quantum hht h.diag h.pos_d h.symm h.exists_pos hq hv

omit [DecidableEq I] in
lemma qIntZ_ne_zero_all (hq : Regular q) (i : I) {m : ℤ} (hm : m ≠ 0) :
    qIntZ (q ^ d i) m ≠ 0 := by
  rcases hq with rfl | hq
  · rw [one_pow, qIntZ_one]; exact_mod_cast hm
  · exact (qInt_ne_zero_of_not_root hq h.pos_d i).2 m hm

/-- **Uniqueness of `L_q(λ)`.** -/
theorem iso_all (hq : Regular q) {V W : Type u} [AddCommGroup V] [Module L V] [AddCommGroup W]
    [Module L W] {lam : I → ℤ} {ρ : QWt q a d (Module.End L V)} {σ : QWt q a d (Module.End L W)} {v : V}
    {w : W} (hv : ρ.IsHighest lam v) (hw : σ.IsHighest lam w) (hv0 : v ≠ 0) (hw0 : w ≠ 0) :
    ∃ e : ρ.Iso σ, e.toEquiv v = w :=
  exists_iso_of_simple (fun _ _ _ _ _ h' => isSimple_all h hq h') hv hw hv0 hw0

/-- **Complete reducibility.** -/
theorem reducible_all (hq : Regular q) {V : Type u} [AddCommGroup V] [Module L V]
    [FiniteDimensional L V] (ρ : QWt q a d (Module.End L V)) : ρ.Reducible := fun _ hN => by
  obtain ⟨ht, hht⟩ := h.exists_ht
  exact exists_isCompl hht (fun _ _ _ _ _ _ h' => isSimple_all h hq h') ρ hN

include hoff

/-- The weight multiplicities of a highest-weight module do not depend on `q` or on the field. -/
theorem finrank_eq_genMult (hq : Regular q) {V : Type u} [AddCommGroup V] [Module L V]
    {ρ : QWt q a d (Module.End L V)} {lam : I → ℤ} {v : V} (hv : ρ.IsHighest lam v) (hv0 : v ≠ 0)
    (μ : I → ℤ) : Module.finrank L (LinearMap.range (ρ.P μ)) = genMult a d lam μ := by
  obtain ⟨ht, hht⟩ := h.exists_ht
  have hdom := dominant_of_generic hht h.diag (fun i _ hm => (qIntZ_ne_zero_all h hq i hm).isUnit) hv.P_v hv.E_v hv0
  obtain ⟨W, _, _, σ, w, hw0, hw, -, hm⟩ := exists_specialisation h hoff q hdom
  obtain ⟨e, -⟩ := iso_all h hq hv hw hv0 hw0
  rw [e.finrank_eq, hm]

/-- **Classification.** For every dominant `λ` there is a finite-dimensional simple module of highest weight `λ`,
and every nonzero simple module is a highest-weight module for exactly one dominant `λ`. -/
theorem classification_all (hq : Regular q) :
    (∀ lam : I → ℕ, ∃ (V : Type u) (_ : AddCommGroup V) (_ : Module L V)
      (_ : FiniteDimensional L V) (ρ : QWt q a d (Module.End L V)) (v : V),
      v ≠ 0 ∧ ρ.IsHighest (fun i => (lam i : ℤ)) v ∧ ρ.IsSimple) ∧
    (∀ (V : Type u) [AddCommGroup V] [Module L V] [Nontrivial V]
      (ρ : QWt q a d (Module.End L V)), ρ.IsSimple →
      ∃! lam : I → ℕ, ∃ v, v ≠ 0 ∧ ρ.IsHighest (fun i => (lam i : ℤ)) v) := by
  obtain ⟨ht, hht⟩ := h.exists_ht
  refine ⟨fun lam => ?_, fun V _ _ _ ρ hs => ?_⟩
  · obtain ⟨V, i1, i2, ρ, v, hv0, hv, i3, -⟩ :=
      exists_specialisation h hoff q (lam := fun i => (lam i : ℤ)) fun i => Int.natCast_nonneg _
    exact ⟨V, i1, i2, i3, ρ, v, hv0, hv, isSimple_all h hq hv⟩
  · obtain ⟨x, hx⟩ := exists_ne (0 : V)
    obtain ⟨lam, v, hv0, hv⟩ := isHighest_of_isSimple hht h.diag
      (fun i _ hm => (qIntZ_ne_zero_all h hq i hm).isUnit) hs hx
    refine ⟨lam, ⟨v, hv0, hv⟩, ?_⟩
    rintro lam' ⟨v', hv0', hv'⟩
    have h1 := finrank_prim_highest hht hv hv0 hs (fun i => (lam' i : ℤ))
    by_contra hne
    rw [if_neg fun h => hne (funext fun i => by exact_mod_cast congrFun h i)] at h1
    haveI := hv.finiteDimensional hht
    rw [Submodule.finrank_eq_zero] at h1
    exact hv0' ((Submodule.mem_bot L).mp (h1 ▸ (mem_prim ρ).mpr ⟨hv'.P_v, hv'.E_v⟩))

variable {k : Type u} [Field k] [CharZero k]

/-- **Weight multiplicities** are the classical ones. -/
theorem finrank_all (hq : Regular q) {V N : Type u} [AddCommGroup V] [Module L V]
    [AddCommGroup N] [Module k N] {lam : I → ℤ} {ρ : QWt q a d (Module.End L V)}
    {σ : QWt (1 : kˣ) a d (Module.End k N)} {v : V} {w : N} (hv : ρ.IsHighest lam v) (hv0 : v ≠ 0)
    (hw : σ.IsHighest lam w) (hw0 : w ≠ 0) (μ : I → ℤ) :
    Module.finrank L (LinearMap.range (ρ.P μ)) = Module.finrank k (LinearMap.range (σ.P μ)) := by
  rw [finrank_eq_genMult h hoff hq hv hv0, finrank_eq_genMult h hoff (Or.inl rfl) hw hw0]

/-- The weight multiplicities of a module determine the multiplicities of its simple summands, as for `𝔤`. -/
theorem prim_eq_all (hq : Regular q) {V W : Type u} [AddCommGroup V] [Module L V]
    [FiniteDimensional L V] [AddCommGroup W] [Module k W] [FiniteDimensional k W]
    (ρ : QWt q a d (Module.End L V)) (σ : QWt (1 : kˣ) a d (Module.End k W))
    (hm : ∀ μ, Module.finrank L (LinearMap.range (ρ.P μ)) = Module.finrank k (LinearMap.range (σ.P μ)))
    (ν : I → ℤ) : Module.finrank L (ρ.prim ν) = Module.finrank k (σ.prim ν) := by
  obtain ⟨ht, hht⟩ := h.exists_ht
  exact prim_eq_of_reducible hht (f := genMult a d)
    (fun _ _ _ _ _ _ hx hx0 _ => finrank_eq_genMult h hoff hq hx hx0)
    (fun _ _ _ _ _ _ hx hx0 _ => finrank_eq_genMult h hoff (Or.inl rfl) hx hx0)
    (reducible_all h hq ρ) (reducible_all h (Or.inl rfl) σ) hm ν

omit [CharZero L] in
/-- Tensor products satisfy the Serre relations. -/
theorem tensorSerre_all (hq : Regular q) {𝓔₁ 𝓔₂ : Type*} [Ring 𝓔₁] [Algebra L 𝓔₁] [Ring 𝓔₂]
    [Algebra L 𝓔₂] (ρ : QWt q a d 𝓔₁) (σ : QWt q a d 𝓔₂) : TensorSerre ρ σ := by
  rcases hq with rfl | hq
  · exact tensorSerre_one ρ σ
  · have hU := fun i => qInt_ne_zero_of_not_root (d := d) hq h.pos_d i
    exact tensorSerre_quantum ρ σ h hoff (fun i => (hU i).1.isUnit) fun i m hm => ((hU i).2 m hm).isUnit

omit [CharZero L] in
/-- **The R-matrix exists**: if `q` is not a root of unity, the hypotheses of `yang_baxter`, `rmat_tensor_left`,
`rmat_tensor_right` and `isUnit_rmat` hold, and a root of `q` gives the pairing on weights. -/
theorem exists_rmatrix (hq : ∀ n : ℕ, 0 < n → (q : L) ^ n ≠ 1) : Good L q a d ∧
    Nonempty (WordForm.DualSystem (bichar q a d)) ∧
    ∃ b : ℕ, 0 < b ∧ ∀ s : Lˣ, s ^ b = q → Nonempty (WeightPairing q a d) := by
  have hU := fun i => qInt_ne_zero_of_not_root (d := d) hq h.pos_d i
  exact ⟨⟨h, hoff, fun i => (hU i).1.isUnit, fun i m hm => ((hU i).2 m hm).isUnit⟩,
    WordForm.exists_dualSystem _, exists_weightPairing h⟩

/-- **The tensor product rule**: the vectors of weight `ν` killed by all `E_i` have the same dimension in
`V₁ ⊗ V₂` as in `N₁ ⊗ N₂`. -/
theorem tensor_rule_all (hq : Regular q) {V₁ V₂ N₁ N₂ : Type u} [AddCommGroup V₁] [Module L V₁]
    [AddCommGroup V₂] [Module L V₂] [AddCommGroup N₁] [Module k N₁] [AddCommGroup N₂] [Module k N₂]
    {lam₁ lam₂ : I → ℤ} {ρ₁ : QWt q a d (Module.End L V₁)} {ρ₂ : QWt q a d (Module.End L V₂)}
    {σ₁ : QWt (1 : kˣ) a d (Module.End k N₁)} {σ₂ : QWt (1 : kˣ) a d (Module.End k N₂)}
    {v₁ : V₁} {v₂ : V₂} {w₁ : N₁} {w₂ : N₂} (hv₁ : ρ₁.IsHighest lam₁ v₁) (hv₂ : ρ₂.IsHighest lam₂ v₂)
    (hw₁ : σ₁.IsHighest lam₁ w₁) (hw₂ : σ₂.IsHighest lam₂ w₂) (hv₁0 : v₁ ≠ 0) (hv₂0 : v₂ ≠ 0)
    (hw₁0 : w₁ ≠ 0) (hw₂0 : w₂ ≠ 0) (ν : I → ℤ) :
    Module.finrank L ((ρ₁.tensorOf ρ₂ h.symm (tensorSerre_all h hoff hq ρ₁ ρ₂)).prim ν)
      = Module.finrank k ((σ₁.tensorOf σ₂ h.symm (tensorSerre_one σ₁ σ₂)).prim ν) := by
  obtain ⟨ht, hht⟩ := h.exists_ht
  haveI := hv₁.finiteDimensional hht
  haveI := hv₂.finiteDimensional hht
  haveI := hw₁.finiteDimensional hht
  haveI := hw₂.finiteDimensional hht
  refine prim_eq_all h hoff hq _ _ (fun μ => ?_) ν
  rw [finrank_tensorOf ρ₁ ρ₂ _ _ μ (S := ρ₁.S ∪ σ₁.S) Finset.subset_union_left,
    finrank_tensorOf σ₁ σ₂ _ _ μ (S := ρ₁.S ∪ σ₁.S) Finset.subset_union_right]
  exact Finset.sum_congr rfl fun κ _ => by
    rw [finrank_all h hoff hq hv₁ hv₁0 hw₁ hw₁0, finrank_all h hoff hq hv₂ hv₂0 hw₂ hw₂0]

end QWt

end QuantumWeight
