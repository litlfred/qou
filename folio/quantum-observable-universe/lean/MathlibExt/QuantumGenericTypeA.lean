import MathlibExt.QuantumClassification
import MathlibExt.QuantumFieldExtension
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Algebra.Polynomial.FieldDivision
import Mathlib.RingTheory.Algebraic.Basic
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.Localization.Ideal
import Mathlib.RingTheory.PrincipalIdealDomain

/-!
# `U_q(𝔰𝔩_{n+1})` for transcendental `q`

Let `L` be a field of characteristic `0`, for example `ℂ`, and `q ∈ Lˣ` transcendental over `ℚ`. Let
`k` be any field of characteristic `0`.

1. (`isSimple_transcendental`) Highest-weight modules of `U_q(𝔰𝔩_{n+1})` over `L` are simple.
2. (`iso_transcendental`) Two of them with the same highest weight are isomorphic.
3. (`classification_transcendental`) The nonzero simple weight modules are the finite-dimensional
   modules `L_q(λ)`, one for each dominant weight `λ`.
4. (`isCompl_transcendental`) Finite-dimensional weight modules are completely reducible.
5. (`finrank_transcendental`) The weight multiplicities of `L_q(λ)` are those of the `𝔰𝔩_{n+1}`-module
   of highest weight `λ` over `k`.
6. (`tensor_rule_transcendental`) `L_q(ν)` occurs in `L_q(λ) ⊗ L_q(λ')` as often as `L(ν)` occurs in
   `L(λ) ⊗ L(λ')`.

*Proof.* Let `A ⊂ ℚ(X)` be the ring of fractions `f/g` with `g(1) ≠ 0`, a principal ideal domain. Its
unit `X` goes to `1` under evaluation at `1`, so the results over the field of fractions of `A` hold
(`MathlibExt/QuantumSimplicity.lean`, `MathlibExt/WeylSimplicity.lean`). As `q` is transcendental,
`X ↦ q` embeds that field in `L`, and `MathlibExt/QuantumFieldExtension.lean` applies. ∎

An algebraic number `q` that is not a root of unity is not covered.

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-/

open Polynomial

namespace QuantumWeight

namespace GenericRing

/-- The polynomials that do not vanish at `1`. -/
noncomputable def S : Submonoid ℚ[X] := (nonZeroDivisors ℚ).comap (evalRingHom (1 : ℚ)).toMonoidHom

lemma mem_S {p : ℚ[X]} : p ∈ S ↔ p.eval 1 ≠ 0 := by
  rw [S, Submonoid.mem_comap]; exact mem_nonZeroDivisors_iff_ne_zero

lemma S_le : S ≤ nonZeroDivisors ℚ[X] := fun p hp =>
  mem_nonZeroDivisors_of_ne_zero (by rintro rfl; exact mem_S.mp hp (by simp))

/-- The fractions `f/g` with `g(1) ≠ 0`. -/
abbrev A : Type := Localization S

instance : IsDomain A := IsLocalization.isDomain_localization S_le

instance : IsPrincipalIdealRing A := ⟨fun J => by
  obtain ⟨g, hg⟩ := IsPrincipalIdealRing.principal (J.comap (algebraMap ℚ[X] A))
  refine ⟨algebraMap ℚ[X] A g, ?_⟩
  rw [← IsLocalization.map_under S A J, Ideal.under, hg]
  change Ideal.map _ (Ideal.span {g}) = Ideal.span _
  rw [Ideal.map_span, Set.image_singleton]⟩

/-- `X` is a unit of `A`. -/
noncomputable def t : Aˣ :=
  (IsLocalization.map_units A (⟨X, mem_S.mpr (by simp)⟩ : S)).unit

lemma t_val : ((t : Aˣ) : A) = algebraMap ℚ[X] A X := rfl

variable {L : Type} [Field L] [CharZero L] (k : Type) [Field k] [CharZero k]

/-- Evaluation at `1`. -/
noncomputable def ev : A →+* k :=
  (algebraMap ℚ k).comp (IsLocalization.lift (M := S) (g := evalRingHom (1 : ℚ))
    fun p => isUnit_iff_ne_zero.mpr (mem_S.mp p.2))

lemma ev_t : Units.map (ev k).toMonoidHom t = 1 := by
  refine Units.ext ?_
  change algebraMap ℚ k (IsLocalization.lift _ (algebraMap ℚ[X] A X)) = 1
  rw [IsLocalization.lift_eq]
  simp

variable {q : Lˣ}

lemma aeval_ne_zero (hq : Transcendental ℚ (q : L)) {p : ℚ[X]} (hp : p ≠ 0) :
    aeval (q : L) p ≠ 0 := fun h => hq ⟨p, hp, h⟩

/-- `X ↦ q`. -/
noncomputable def toL (hq : Transcendental ℚ (q : L)) : A →+* L :=
  IsLocalization.lift (M := S) (g := (aeval (q : L)).toRingHom)
    fun p => isUnit_iff_ne_zero.mpr (aeval_ne_zero hq (nonZeroDivisors.ne_zero (S_le p.2)))

lemma toL_injective (hq : Transcendental ℚ (q : L)) : Function.Injective (toL hq) := by
  refine (IsLocalization.lift_injective_iff _).mpr fun x y => ?_
  rw [(IsLocalization.injective A S_le).eq_iff]
  refine ⟨fun h => by rw [h], fun h => sub_eq_zero.mp ?_⟩
  by_contra h1
  refine aeval_ne_zero hq h1 ?_
  rw [map_sub]
  exact sub_eq_zero.mpr h

end GenericRing

namespace QWt

open GenericRing

variable {n : ℕ} {L k : Type} [Field L] [Field k] [CharZero L] [CharZero k] {q : Lˣ}

/-- Highest-weight modules of `U_q(𝔰𝔩_{n+1})` are simple, and their weight multiplicities are the
classical ones. -/
lemma transcendental_aux (hq : Transcendental ℚ (q : L)) :
    (∀ (lam : Fin n → ℤ) (V : Type) [AddCommGroup V] [Module L V]
      (ρ : QWt q (cartanA n) (fun _ => 1) (Module.End L V)) (v : V),
      ρ.IsHighest lam v → ρ.IsSimple) ∧
    (∀ (lam : Fin n → ℤ) (V N : Type) [AddCommGroup V] [Module L V] [AddCommGroup N] [Module k N]
      (ρ : QWt q (cartanA n) (fun _ => 1) (Module.End L V))
      (σ : QWt (1 : kˣ) (cartanA n) (fun _ => 1) (Module.End k N)) (v : V) (w : N),
      ρ.IsHighest lam v → v ≠ 0 → σ.IsHighest lam w → w ≠ 0 →
      ∀ μ, Module.finrank L (LinearMap.range (ρ.P μ))
        = Module.finrank k (LinearMap.range (σ.P μ))) := by
  letI : Algebra A k := (ev k).toAlgebra
  letI : Algebra (FractionRing A) L := (IsFractionRing.lift (toL_injective hq)).toAlgebra
  have hS : ∀ (lam : Fin n → ℤ) (V : Type) [AddCommGroup V] [Module (FractionRing A) V]
      (τ : QWt (Units.map (algebraMap A (FractionRing A)).toMonoidHom t) (cartanA n) (fun _ => 1)
        (Module.End (FractionRing A) V)) (x : V), τ.IsHighest lam x → τ.IsSimple :=
    fun lam V _ _ τ x hx => isSimple_quantum_typeA k (ev_t k) hx
  have hqq : Units.map (algebraMap (FractionRing A) L).toMonoidHom
      (Units.map (algebraMap A (FractionRing A)).toMonoidHom t) = q := by
    refine Units.ext ?_
    change IsFractionRing.lift (toL_injective hq) (algebraMap A (FractionRing A) _) = _
    rw [IsFractionRing.lift_algebraMap, t_val, toL, IsLocalization.lift_eq]
    exact aeval_X _
  refine ⟨fun lam V _ _ ρ v hv => isSimple_extend htA_pos (hS lam) hqq hv, ?_⟩
  intro lam V N _ _ _ _ ρ σ v w hv hv0 hw hw0 μ
  obtain ⟨V₀, _, _, τ, x, hx0, hx, h⟩ := finrank_extend htA_pos (hS lam) hqq hv hv0
  rw [h]
  exact weight_multiplicity_typeA (ev_t k) hx hx0 hw hw0 μ

lemma qIntZ_ne_zero_of_transcendental (hq : Transcendental ℚ (q : L)) {m : ℤ}
    (hm : m ≠ 0) : qIntZ q m ≠ 0 := by
  have h1 : Units.map (toL hq).toMonoidHom t = q := by
    refine Units.ext ?_
    change toL hq (algebraMap ℚ[X] A X) = _
    rw [toL, IsLocalization.lift_eq]
    exact aeval_X _
  intro h
  rw [← h1, ← map_qIntZ, map_eq_zero_iff _ (toL_injective hq)] at h
  have h2 := congrArg (ev ℚ) h
  rw [map_qIntZ, ev_t, qIntZ_one, map_zero, Int.cast_eq_zero] at h2
  exact hm h2

/-- **Simplicity.** -/
theorem isSimple_transcendental (hq : Transcendental ℚ (q : L)) {V : Type} [AddCommGroup V]
    [Module L V] {lam : Fin n → ℤ} {ρ : QWt q (cartanA n) (fun _ => 1) (Module.End L V)} {v : V}
    (hv : ρ.IsHighest lam v) : ρ.IsSimple :=
  (transcendental_aux (k := ℚ) hq).1 _ _ _ _ hv

/-- **Uniqueness of `L_q(λ)`.** -/
theorem iso_transcendental (hq : Transcendental ℚ (q : L)) {V W : Type} [AddCommGroup V]
    [Module L V] [AddCommGroup W] [Module L W] {lam : Fin n → ℤ}
    {ρ : QWt q (cartanA n) (fun _ => 1) (Module.End L V)}
    {σ : QWt q (cartanA n) (fun _ => 1) (Module.End L W)} {v : V} {w : W}
    (hv : ρ.IsHighest lam v) (hw : σ.IsHighest lam w) (hv0 : v ≠ 0) (hw0 : w ≠ 0) :
    ∃ e : ρ.Iso σ, e.toEquiv v = w :=
  exists_iso_of_simple (fun _ _ _ _ _ h => isSimple_transcendental hq h) hv hw hv0 hw0

/-- **Classification.** For every dominant `λ` there is a finite-dimensional simple module of highest
weight `λ`, and every nonzero simple weight module is a highest-weight module for exactly one
dominant `λ`. -/
theorem classification_transcendental (hq : Transcendental ℚ (q : L)) :
    (∀ lam : Fin n → ℕ, ∃ (V : Type) (_ : AddCommGroup V) (_ : Module L V)
      (_ : FiniteDimensional L V) (ρ : QWt q (cartanA n) (fun _ => 1) (Module.End L V)) (v : V),
      v ≠ 0 ∧ ρ.IsHighest (fun i => (lam i : ℤ)) v ∧ ρ.IsSimple) ∧
    (∀ (V : Type) [AddCommGroup V] [Module L V] [Nontrivial V]
      (ρ : QWt q (cartanA n) (fun _ => 1) (Module.End L V)), ρ.IsSimple →
      ∃! lam : Fin n → ℕ, ∃ v, v ≠ 0 ∧ ρ.IsHighest (fun i => (lam i : ℤ)) v) :=
  classification (fun _ _ _ _ _ _ h => isSimple_transcendental hq h)
    fun _ hm => (qIntZ_ne_zero_of_transcendental hq hm).isUnit

/-- **Complete reducibility.** -/
theorem isCompl_transcendental (hq : Transcendental ℚ (q : L)) {M : Type} [AddCommGroup M]
    [Module L M] [FiniteDimensional L M] (ρ : QWt q (cartanA n) (fun _ => 1) (Module.End L M))
    {N : Submodule L M} (hN : ρ.Stable N) : ∃ C, ρ.Stable C ∧ IsCompl N C :=
  exists_isCompl htA_pos (fun _ _ _ _ _ _ h => isSimple_transcendental hq h) ρ hN

/-- **Weight multiplicities** are the classical ones. -/
theorem finrank_transcendental (hq : Transcendental ℚ (q : L)) {V N : Type} [AddCommGroup V]
    [Module L V] [AddCommGroup N] [Module k N] {lam : Fin n → ℤ}
    {ρ : QWt q (cartanA n) (fun _ => 1) (Module.End L V)}
    {σ : QWt (1 : kˣ) (cartanA n) (fun _ => 1) (Module.End k N)} {v : V} {w : N}
    (hv : ρ.IsHighest lam v) (hv0 : v ≠ 0) (hw : σ.IsHighest lam w) (hw0 : w ≠ 0)
    (μ : Fin n → ℤ) :
    Module.finrank L (LinearMap.range (ρ.P μ)) = Module.finrank k (LinearMap.range (σ.P μ)) :=
  (transcendental_aux hq).2 _ _ _ _ _ _ _ hv hv0 hw hw0 μ

/-- **The tensor product rule**: the vectors of weight `ν` killed by all `E_i` have the same dimension
in `V₁ ⊗ V₂` as in `N₁ ⊗ N₂`. -/
theorem tensor_rule_transcendental (hq : Transcendental ℚ (q : L)) {V₁ V₂ N₁ N₂ : Type}
    [AddCommGroup V₁] [Module L V₁] [AddCommGroup V₂] [Module L V₂]
    [AddCommGroup N₁] [Module k N₁] [AddCommGroup N₂] [Module k N₂] {lam₁ lam₂ : Fin n → ℤ}
    {ρ₁ : QWt q (cartanA n) (fun _ => 1) (Module.End L V₁)}
    {ρ₂ : QWt q (cartanA n) (fun _ => 1) (Module.End L V₂)}
    {σ₁ : QWt (1 : kˣ) (cartanA n) (fun _ => 1) (Module.End k N₁)}
    {σ₂ : QWt (1 : kˣ) (cartanA n) (fun _ => 1) (Module.End k N₂)}
    {v₁ : V₁} {v₂ : V₂} {w₁ : N₁} {w₂ : N₂} (hv₁ : ρ₁.IsHighest lam₁ v₁)
    (hv₂ : ρ₂.IsHighest lam₂ v₂) (hw₁ : σ₁.IsHighest lam₁ w₁) (hw₂ : σ₂.IsHighest lam₂ w₂)
    (hv₁0 : v₁ ≠ 0) (hv₂0 : v₂ ≠ 0) (hw₁0 : w₁ ≠ 0) (hw₂0 : w₂ ≠ 0) (ν : Fin n → ℤ) :
    Module.finrank L ((ρ₁.tensor ρ₂ cartanA_symm cartanA_diag cartanA_off).prim ν)
      = Module.finrank k ((σ₁.tensor σ₂ cartanA_symm cartanA_diag cartanA_off).prim ν) :=
  tensor_rule (fun _ _ _ _ _ _ h => isSimple_transcendental hq h)
    (fun _ _ _ _ _ _ _ _ _ _ _ h1 h2 h3 h4 => finrank_transcendental hq h1 h2 h3 h4)
    hv₁ hv₂ hw₁ hw₂ hv₁0 hv₂0 hw₁0 hw₂0 ν

end QWt

end QuantumWeight
