import Mathlib.LinearAlgebra.InvariantBasisNumber
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.RingTheory.OrzechProperty
import Mathlib.RingTheory.FiniteType
import Mathlib.LinearAlgebra.FreeModule.Basic
import Mathlib.Algebra.Module.Projective

/-!
# Flags that a nilpotent endomorphism lowers, over any commutative ring

`N` is an endomorphism of a module `V` over a commutative ring `R`, and `W ≤ V` satisfies
`N W ≤ W`. Dimensions are replaced by free quotients: `FreeQuot A B m` says that `A ≤ B` and
`B / A ≅ R^m`. A *free strict flag* with codimensions `m₁, m₂, …` is `W = U₀ ≥ U₁ ≥ …` with last
term `0`, `U_{i−1}/U_i ≅ R^{m_i}` and `N U_{i−1} ≤ U_i` (`IsFreeFlag`). Assume
`N^j W / N^{j+1} W ≅ R^{c_j}` for all `j` (`FreeType`); over a field this is the Jordan type.

* `freeFlag_cols`: with `m = (c_0, c_1, …)` there is exactly one free strict flag, `U_j = N^j W`;
* `dom_of_freeFlag`: any free strict flag satisfies `m₁ + … + m_j ≤ c_0 + … + c_{j−1}`.
* `rankOneQuot_prod_units`, `card_rankOneQuot`: the submodules `U ≥ A` with `W / U ≅ R`, together
  with a unit of `R`, are the linear maps of `W / A` onto `R`.

Over a field the conditions are those on dimensions (`freeQuot_iff_finrank`).
-/

open scoped BigOperators

namespace QOU.Springer

open Submodule

variable {R V : Type} [CommRing R] [AddCommGroup V] [Module R V]

/-- `A ≤ B` and `B / A ≅ R^m`: there is a linear map of `B` onto `R^m` with kernel `A`. -/
def FreeQuot (A B : Submodule R V) (m : ℕ) : Prop :=
  A ≤ B ∧ ∃ φ : B →ₗ[R] (Fin m → R), Function.Surjective φ ∧ ∀ x : B, φ x = 0 ↔ (x : V) ∈ A

lemma freeQuot_iff {A B : Submodule R V} (h : A ≤ B) (m : ℕ) :
    FreeQuot A B m ↔ Nonempty ((B ⧸ A.submoduleOf B) ≃ₗ[R] (Fin m → R)) := by
  constructor
  · rintro ⟨_, φ, hφ, hk⟩
    have : A.submoduleOf B = LinearMap.ker φ := Submodule.ext fun x => (hk x).symm
    exact ⟨Submodule.quotEquivOfEq _ _ this ≪≫ₗ φ.quotKerEquivOfSurjective hφ⟩
  · rintro ⟨e⟩
    refine ⟨h, e.toLinearMap ∘ₗ (A.submoduleOf B).mkQ,
      e.surjective.comp (Submodule.mkQ_surjective _), fun x => ?_⟩
    exact e.map_eq_zero_iff.trans (Submodule.Quotient.mk_eq_zero _)

lemma FreeQuot.refl (A : Submodule R V) : FreeQuot A A 0 :=
  ⟨le_rfl, 0, fun _ => ⟨0, Subsingleton.elim _ _⟩, fun x => ⟨fun _ => x.2, fun _ => rfl⟩⟩

lemma exists_section {M : Type} [AddCommGroup M] [Module R M] {m : ℕ} (φ : M →ₗ[R] (Fin m → R))
    (h : Function.Surjective φ) : ∃ σ : (Fin m → R) →ₗ[R] M, ∀ y, φ (σ y) = y := by
  obtain ⟨σ, hσ⟩ := Module.projective_lifting_property φ LinearMap.id h
  exact ⟨σ, LinearMap.congr_fun hσ⟩

/-- Free quotients compose. -/
lemma FreeQuot.trans {A B D : Submodule R V} {a b : ℕ} (h : FreeQuot A B a) (h' : FreeQuot B D b) :
    FreeQuot A D (a + b) := by
  obtain ⟨hAB, φ, hφ, hkφ⟩ := h
  obtain ⟨hBD, ψ, hψ, hkψ⟩ := h'
  obtain ⟨σ, hσ⟩ := exists_section ψ hψ
  -- `x − σ ψ x` lies in `B`
  let p : D →ₗ[R] B := (D.subtype ∘ₗ (LinearMap.id - σ ∘ₗ ψ)).codRestrict B fun x =>
    (hkψ _).1 (by
      show ψ (x - σ (ψ x)) = 0
      rw [map_sub, hσ, sub_self])
  have hp : ∀ x, ((p x : B) : V) = x - (σ (ψ x) : D) := fun x => rfl
  let e : ((Fin a → R) × (Fin b → R)) ≃ₗ[R] (Fin (a + b) → R) :=
    (LinearEquiv.sumArrowLequivProdArrow (Fin a) (Fin b) R R).symm ≪≫ₗ
      LinearEquiv.funCongrLeft R R finSumFinEquiv.symm
  refine ⟨hAB.trans hBD, e.toLinearMap ∘ₗ (φ ∘ₗ p).prod ψ, e.surjective.comp ?_, fun x => ?_⟩
  · rintro ⟨y, z⟩
    obtain ⟨u, rfl⟩ := hφ y
    have hu : ψ ⟨u, hBD u.2⟩ = 0 := (hkψ _).2 u.2
    refine ⟨⟨u, hBD u.2⟩ + σ z, Prod.ext ?_ ?_⟩
    · refine congrArg φ (Subtype.ext ?_)
      rw [hp, map_add, hu, hσ, zero_add]
      exact add_sub_cancel_right _ _
    · show ψ (_ + _) = z
      rw [map_add, hu, hσ, zero_add]
  · refine e.map_eq_zero_iff.trans (Prod.ext_iff.trans ?_)
    show φ (p x) = 0 ∧ ψ x = 0 ↔ _
    constructor
    · rintro ⟨h1, h2⟩
      have := (hkφ _).1 h1
      rwa [hp, h2, map_zero, Submodule.coe_zero, sub_zero] at this
    · intro hx
      have h2 : ψ x = 0 := (hkψ x).2 (hAB hx)
      exact ⟨(hkφ _).2 (by rwa [hp, h2, map_zero, Submodule.coe_zero, sub_zero]), h2⟩

/-- For `A ≤ U ≤ W` the map `W/A → W/U` of free quotients, read in bases, is onto. -/
lemma FreeQuot.exists_surjective {A U W : Submodule R V} {a b : ℕ} (h : FreeQuot A W a)
    (h' : FreeQuot U W b) (hAU : A ≤ U) : ∃ (φ : W →ₗ[R] (Fin a → R))
      (θ : (Fin a → R) →ₗ[R] (Fin b → R)), Function.Surjective θ ∧
      (∀ x : W, φ x = 0 ↔ (x : V) ∈ A) ∧ ∀ x : W, θ (φ x) = 0 ↔ (x : V) ∈ U := by
  obtain ⟨_, φ, hφ, hkφ⟩ := h
  obtain ⟨_, ψ, hψ, hkψ⟩ := h'
  obtain ⟨σ, hσ⟩ := exists_section φ hφ
  have hx : ∀ x, ψ (σ (φ x)) = ψ x := by
    intro x
    have h1 : φ (σ (φ x) - x) = 0 := by rw [map_sub, hσ, sub_self]
    have h2 : ψ (σ (φ x) - x) = 0 := (hkψ _).2 (hAU ((hkφ _).1 h1))
    exact sub_eq_zero.1 ((map_sub ψ _ _).symm.trans h2)
  refine ⟨φ, ψ ∘ₗ σ, fun z => ?_, hkφ, fun x => ?_⟩
  · obtain ⟨x, rfl⟩ := hψ z
    exact ⟨φ x, hx x⟩
  · rw [LinearMap.comp_apply, hx, hkψ]

/-- `A ≤ U` with free quotients of `W` of the same rank are equal. -/
lemma FreeQuot.eq_of_le {A U W : Submodule R V} {m : ℕ} (h : FreeQuot A W m)
    (h' : FreeQuot U W m) (hAU : A ≤ U) : A = U := by
  obtain ⟨φ, θ, hθ, hkφ, hk⟩ := h.exists_surjective h' hAU
  have hi := OrzechProperty.injective_of_surjective_endomorphism θ hθ
  refine le_antisymm hAU fun x hx => (hkφ ⟨x, h'.1 hx⟩).1 (hi ?_)
  rw [map_zero]
  exact (hk ⟨x, h'.1 hx⟩).2 hx

/-- The rank of a free quotient decreases with the quotient. -/
lemma FreeQuot.le_of_le [Nontrivial R] {A U W : Submodule R V} {a b : ℕ} (h : FreeQuot A W a)
    (h' : FreeQuot U W b) (hAU : A ≤ U) : b ≤ a := by
  obtain ⟨_, θ, hθ, _⟩ := h.exists_surjective h' hAU
  exact le_of_fin_surjective R θ hθ

/-- `l` is a free strict flag in `W` for `N` with successive codimensions `m`. -/
def IsFreeFlag (N : Module.End R V) : Submodule R V → List ℕ → List (Submodule R V) → Prop
  | W, [], l => l = [] ∧ W = ⊥
  | _, _ :: _, [] => False
  | W, m :: μ, U :: l => (W.map N ≤ U ∧ FreeQuot U W m) ∧ IsFreeFlag N U μ l

/-- `N` is nilpotent on `W` and `N^j W / N^{j+1} W ≅ R^{c_j}`. -/
def FreeType (N : Module.End R V) (W : Submodule R V) (c : ℕ → ℕ) : Prop :=
  (∃ s, W.map (N ^ s) = ⊥) ∧ ∀ j, FreeQuot (W.map (N ^ (j + 1))) (W.map (N ^ j)) (c j)

lemma map_pow_succ (N : Module.End R V) (W : Submodule R V) (j : ℕ) :
    W.map (N ^ (j + 1)) = (W.map (N ^ j)).map N := by
  rw [pow_succ', ← Submodule.map_comp]; rfl

lemma map_pow_succ' (N : Module.End R V) (W : Submodule R V) (j : ℕ) :
    W.map (N ^ (j + 1)) = (W.map N).map (N ^ j) := by
  rw [pow_succ, ← Submodule.map_comp]; rfl

lemma map_pow_zero (N : Module.End R V) (W : Submodule R V) : W.map (N ^ 0) = W := by
  rw [pow_zero]; exact Submodule.map_id W

lemma map_pow_anti (N : Module.End R V) {W : Submodule R V} (hW : W.map N ≤ W) {i j : ℕ}
    (h : i ≤ j) : W.map (N ^ j) ≤ W.map (N ^ i) := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => exact ((map_pow_succ' N W _).le.trans (Submodule.map_mono hW)).trans ih

/-- **The flag of a type is unique**, over any commutative ring: with codimensions `c_0, c_1, …`
the only free strict flag is `N W ≥ N² W ≥ …`. -/
theorem freeFlag_cols (N : Module.End R V) {W : Submodule R V} (hW : W.map N ≤ W) {c : ℕ → ℕ}
    (h : FreeType N W c) :
    ∀ (r j : ℕ) (_ : ∀ i, j + r ≤ i → c i = 0) (l : List (Submodule R V)),
      IsFreeFlag N (W.map (N ^ j)) ((List.range' j r).map c) l ↔
        l = (List.range' j r).map fun i => W.map (N ^ (i + 1)) := by
  intro r
  induction r with
  | zero =>
    intro j hc l
    have hbot : W.map (N ^ j) = ⊥ := by
      obtain ⟨s, hs⟩ := h.1
      have hconst : ∀ i, W.map (N ^ (j + i)) = W.map (N ^ j) := by
        intro i
        induction i with
        | zero => rfl
        | succ i ih =>
          have := h.2 (j + i)
          rw [hc (j + i) (by omega)] at this
          rw [← ih]
          exact this.eq_of_le (FreeQuot.refl _) this.1
      rw [← hconst s]
      exact le_bot_iff.1 (hs ▸ map_pow_anti N hW (Nat.le_add_left s j))
    simp [IsFreeFlag, hbot]
  | succ r ih =>
    intro j hc l
    rw [List.range'_succ, List.map_cons, List.map_cons]
    cases l with
    | nil => simp [IsFreeFlag]
    | cons U l =>
      rw [List.cons.injEq, IsFreeFlag]
      constructor
      · rintro ⟨⟨h1, h2⟩, h4⟩
        rw [← map_pow_succ] at h1
        have hU : W.map (N ^ (j + 1)) = U := (h.2 j).eq_of_le h2 h1
        rw [← hU] at h4
        exact ⟨hU.symm, (ih (j + 1) (fun i hi => hc i (by omega)) l).1 h4⟩
      · rintro ⟨rfl, h4⟩
        exact ⟨⟨(map_pow_succ N W j).ge, h.2 j⟩,
          (ih (j + 1) (fun i hi => hc i (by omega)) l).2 h4⟩

/-- The type gives the rank of `W / N^j W`. -/
lemma FreeType.quot {N : Module.End R V} {W : Submodule R V} {c : ℕ → ℕ} (h : FreeType N W c)
    (j : ℕ) : FreeQuot (W.map (N ^ j)) W (∑ i ∈ Finset.range j, c i) := by
  induction j with
  | zero => rw [map_pow_zero, Finset.sum_range_zero]; exact FreeQuot.refl W
  | succ j ih =>
    rw [Finset.sum_range_succ, Nat.add_comm (∑ i ∈ Finset.range j, c i)]
    exact (h.2 j).trans ih

/-- The `j`-th term of a flag contains `N^j W` and has the expected quotient. -/
lemma exists_term_of_freeFlag {N : Module.End R V} (c : ℕ → ℕ) : ∀ (r j₀ : ℕ) (W : Submodule R V)
    (l : List (Submodule R V)), IsFreeFlag N W ((List.range' j₀ r).map c) l →
    ∀ j ≤ r, ∃ U, W.map (N ^ j) ≤ U ∧ FreeQuot U W (∑ i ∈ Finset.range j, c (j₀ + i)) := by
  intro r
  induction r with
  | zero =>
    intro j₀ W l _ j hj
    obtain rfl : j = 0 := by omega
    exact ⟨W, (map_pow_zero N W).le, by rw [Finset.sum_range_zero]; exact FreeQuot.refl W⟩
  | succ r ih =>
    intro j₀ W l hl j hj
    rw [List.range'_succ, List.map_cons] at hl
    cases l with
    | nil => exact hl.elim
    | cons U l =>
      obtain ⟨⟨h1, h2⟩, h4⟩ := hl
      cases j with
      | zero => exact ⟨W, (map_pow_zero N W).le, by rw [Finset.sum_range_zero]; exact FreeQuot.refl W⟩
      | succ j =>
        obtain ⟨U', h5, h6⟩ := ih (j₀ + 1) U l h4 j (by omega)
        refine ⟨U', ((map_pow_succ' N W j).le.trans (Submodule.map_mono h1)).trans h5, ?_⟩
        rw [Finset.sum_range_succ', Finset.sum_congr rfl fun i _ =>
          congrArg c (show j₀ + (i + 1) = j₀ + 1 + i by ring), add_zero]
        exact h6.trans h2

/-- **Dominance**, over any non-zero commutative ring: the codimensions of a free strict flag for
an `N` of type `c` satisfy `m₁ + … + m_j ≤ c_0 + … + c_{j−1}`. -/
theorem dom_of_freeFlag [Nontrivial R] {N : Module.End R V} {W : Submodule R V} {c : ℕ → ℕ}
    (h : FreeType N W c) (m : ℕ → ℕ) (r j₀ : ℕ) (l : List (Submodule R V))
    (hl : IsFreeFlag N W ((List.range' j₀ r).map m) l) (j : ℕ) (hj : j ≤ r) :
    ∑ i ∈ Finset.range j, m (j₀ + i) ≤ ∑ i ∈ Finset.range j, c i := by
  obtain ⟨U, h1, h2⟩ := exists_term_of_freeFlag m r j₀ W l hl j hj
  exact (h.quot j).le_of_le h2 h1

/-! ### Corank-one submodules -/

/-- The submodules `U` with `A ≤ U ≤ W` and `W / U ≅ R`. -/
def RankOneQuot (A W : Submodule R V) : Set (Submodule R V) := {U | A ≤ U ∧ FreeQuot U W 1}

/-- The linear maps of `W` onto `R` that vanish on `A`. -/
abbrev OntoForms (A W : Submodule R V) : Type :=
  {φ : W →ₗ[R] R // Function.Surjective φ ∧ ∀ x : W, (x : V) ∈ A → φ x = 0}

lemma freeQuot_one_iff {U W : Submodule R V} : FreeQuot U W 1 ↔
    U ≤ W ∧ ∃ φ : W →ₗ[R] R, Function.Surjective φ ∧ ∀ x : W, φ x = 0 ↔ (x : V) ∈ U := by
  let e : (Fin 1 → R) ≃ₗ[R] R := LinearEquiv.funUnique (Fin 1) R R
  refine and_congr_right fun _ => ⟨?_, ?_⟩
  · rintro ⟨φ, h1, h2⟩
    exact ⟨e.toLinearMap ∘ₗ φ, e.surjective.comp h1, fun x => e.map_eq_zero_iff.trans (h2 x)⟩
  · rintro ⟨φ, h1, h2⟩
    exact ⟨e.symm.toLinearMap ∘ₗ φ, e.symm.surjective.comp h1, fun x =>
      e.symm.map_eq_zero_iff.trans (h2 x)⟩

/-- Two linear maps onto `R` with the same kernel differ by a unit. -/
lemma exists_unit_of_ker_eq {W : Submodule R V} {φ ψ : W →ₗ[R] R} (hφ : Function.Surjective φ)
    (hψ : Function.Surjective ψ) (h : ∀ x, φ x = 0 ↔ ψ x = 0) : ∃ u : Rˣ, (u : R) • φ = ψ := by
  obtain ⟨a, ha⟩ := hφ 1
  obtain ⟨b, hb⟩ := hψ 1
  have key : ∀ {α β : W →ₗ[R] R} {c : W}, α c = 1 → (∀ x, α x = 0 → β x = 0) → ∀ x,
      β x = β c * α x := by
    intro α β c hc hk x
    have := hk (x - α x • c) (by rw [map_sub, map_smul, hc, smul_eq_mul, mul_one, sub_self])
    rw [map_sub, map_smul, sub_eq_zero, smul_eq_mul] at this
    rw [this, mul_comm]
  have h1 := key ha (fun x => (h x).1)
  have h2 := key hb (fun x => (h x).2)
  have h3 : ψ a * φ b = 1 := by rw [← h1 b, hb]
  exact ⟨⟨ψ a, φ b, h3, by rw [mul_comm, h3]⟩, LinearMap.ext fun x => (h1 x).symm⟩

/-- **Corank-one submodules through `A` and units**: a linear map of `W` onto `R` that vanishes on
`A` is a submodule `U ≥ A` with `W / U ≅ R` and a unit of `R`, over any commutative ring. -/
theorem rankOneQuot_prod_units (A W : Submodule R V) (hA : A ≤ W) :
    Nonempty (RankOneQuot A W × Rˣ ≃ OntoForms A W) := by
  choose hle φ hs hk using fun U : RankOneQuot A W => freeQuot_one_iff.1 U.2.2
  let F : RankOneQuot A W × Rˣ → OntoForms A W := fun p =>
    ⟨(p.2 : R) • φ p.1, fun y => by
      obtain ⟨x, hx⟩ := hs p.1 (((p.2⁻¹ : Rˣ) : R) * y)
      exact ⟨x, by rw [LinearMap.smul_apply, hx, smul_eq_mul, Units.mul_inv_cancel_left]⟩,
      fun x hx => by rw [LinearMap.smul_apply, (hk p.1 x).2 (p.1.2.1 hx), smul_zero]⟩
  have hF : ∀ (p) (x : W), (F p).1 x = 0 ↔ (x : V) ∈ (p.1 : Submodule R V) := fun p x =>
    p.2.isUnit.smul_eq_zero.trans (hk p.1 x)
  refine ⟨Equiv.ofBijective F ⟨?_, ?_⟩⟩
  · rintro ⟨U, u⟩ ⟨U', u'⟩ h
    have hU : U = U' := by
      refine Subtype.ext (le_antisymm (fun x hx => ?_) fun x hx => ?_)
      · exact (hF (U', u') ⟨x, hle U hx⟩).1 (h ▸ (hF (U, u) ⟨x, hle U hx⟩).2 hx)
      · exact (hF (U, u) ⟨x, hle U' hx⟩).1 (h ▸ (hF (U', u') ⟨x, hle U' hx⟩).2 hx)
    subst hU
    obtain ⟨x, hx⟩ := hs U 1
    have := LinearMap.congr_fun (congrArg Subtype.val h) x
    change (u : R) • φ U x = (u' : R) • φ U x at this
    rw [hx, smul_eq_mul, smul_eq_mul, mul_one, mul_one] at this
    rw [Units.ext this]
  · rintro ⟨ψ, h1, h2⟩
    let U : Submodule R V := (LinearMap.ker ψ).map W.subtype
    have hU : ∀ x : W, ψ x = 0 ↔ (x : V) ∈ U := fun x =>
      ⟨fun h => ⟨x, h, rfl⟩, by rintro ⟨y, hy, hyx⟩; rw [← Subtype.ext hyx]; exact hy⟩
    have hmem : U ∈ RankOneQuot A W := ⟨fun a ha => (hU ⟨a, hA ha⟩).1 (h2 _ ha),
      freeQuot_one_iff.2 ⟨Submodule.map_subtype_le _ _, ψ, h1, hU⟩⟩
    obtain ⟨u, hu⟩ := exists_unit_of_ker_eq (hs ⟨U, hmem⟩) h1 fun x =>
      (hk ⟨U, hmem⟩ x).trans (hU x).symm
    exact ⟨(⟨U, hmem⟩, u), Subtype.ext hu⟩

/-- **Counting corank-one submodules**: if `W / A ≅ R^m`, the number of `U` with `A ≤ U ≤ W` and
`W / U ≅ R`, times the number of units of `R`, is the number of linear maps of `R^m` onto `R`. Over
a field with `q` elements this reads `θ (q − 1) = q^m − 1`. -/
theorem card_rankOneQuot {A W : Submodule R V} {m : ℕ} (h : FreeQuot A W m) :
    Nat.card (RankOneQuot A W) * Nat.card Rˣ =
      Nat.card {φ : (Fin m → R) →ₗ[R] R // Function.Surjective φ} := by
  rw [← Nat.card_prod, Nat.card_congr (rankOneQuot_prod_units A W h.1).some]
  obtain ⟨_, π, hπ, hk⟩ := h
  refine (Nat.card_congr (Equiv.ofBijective (fun φ : {φ : (Fin m → R) →ₗ[R] R //
    Function.Surjective φ} => (⟨φ.1 ∘ₗ π, φ.2.comp hπ, fun x hx => by
      rw [LinearMap.comp_apply, (hk x).2 hx, map_zero]⟩ : OntoForms A W)) ⟨?_, ?_⟩)).symm
  · intro φ ψ hφψ
    refine Subtype.ext (LinearMap.ext fun y => ?_)
    obtain ⟨x, rfl⟩ := hπ y
    exact LinearMap.congr_fun (congrArg Subtype.val hφψ) x
  · rintro ⟨ψ, h1, h2⟩
    obtain ⟨σ, hσ⟩ := exists_section π hπ
    have hx : ∀ x, ψ (σ (π x)) = ψ x := by
      intro x
      have h3 : π (σ (π x) - x) = 0 := by rw [map_sub, hσ, sub_self]
      exact sub_eq_zero.1 ((map_sub ψ _ _).symm.trans (h2 _ ((hk _).1 h3)))
    refine ⟨⟨ψ ∘ₗ σ, fun z => ?_⟩, Subtype.ext (LinearMap.ext hx)⟩
    obtain ⟨x, rfl⟩ := h1 z
    exact ⟨π x, hx x⟩

end QOU.Springer
