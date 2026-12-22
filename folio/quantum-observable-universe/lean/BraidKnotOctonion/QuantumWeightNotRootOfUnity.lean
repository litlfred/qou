import BraidKnotOctonion.QuantumTensorReducible
import MathlibExt.QuantumGenericTypeA

/-!
# Weight multiplicities of `U_q(𝔰𝔩_{r+1})` for every `q` that is not a root of unity

Let `L` be a field of characteristic `0`, for example `ℂ`, and `q ∈ Lˣ` not a root of unity. An
algebraic number such as `q = 2` is allowed.

1. (`classification_notRoot`) The nonzero simple weight modules of `U_q(𝔰𝔩_{r+1})` over `L` are the
   finite-dimensional modules `L_q(λ)`, one for each dominant weight `λ`.
2. (`finrank_notRoot`) The weight multiplicities of `L_q(λ)` are those of the `𝔰𝔩_{r+1}`-module of
   highest weight `λ`, over any field of characteristic `0`.

`MathlibExt/QuantumGenericTypeA.lean` has this for `q` transcendental over `ℚ`, by specialising to
`q = 1`. That argument fails for an algebraic `q`, because `q` is then not generic in a ring that
also contains `1` as a value.

## The argument

Compare `q` with the variable `t` of the field `L(t)`, which is transcendental.

* A highest-weight module over `L(t)` of weight `λ` has a lattice over the local ring of `L[t]` at
  `t = q`. Its reduction at `t = q` is a highest-weight module over `L` with the same multiplicities.
  So the simple module `L_q(λ)` has at most the multiplicities `f_t(λ, μ)` of `L_t(λ)`
  (`exists_simple_le_specialize`).
* Tensor space `(L^{r+1})^{⊗n}` is semisimple at `q` and at `t` (`tens_reducible`), so its weight
  spaces have dimension `∑_ν N_ν f(ν, μ)`, where `N_ν` is the number of highest-weight vectors of
  weight `ν`. The dimensions of the weight spaces and the numbers `N_ν` are the same at `q` and at
  `t` (`finrank_tens_P`, `finrank_tens_prim`).
* Since `f_q ≤ f_t` and the two sums agree, `f_q(ν, μ) = f_t(ν, μ)` whenever `N_ν ≠ 0`. Every
  dominant weight occurs in some tensor power (`prim_tens_pos`).

Not proved here: that every finite-dimensional weight module at an algebraic `q` is semisimple.

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-/

open Polynomial TensorProduct

namespace QuantumWeight

/-! ### The local ring at `t = q` -/

namespace PointRing

variable {L : Type} [Field L] (c : Lˣ)

/-- The polynomials that do not vanish at `c`. -/
def S : Submonoid L[X] := (nonZeroDivisors L).comap (evalRingHom (c : L)).toMonoidHom

variable {c}

lemma mem_S {p : L[X]} : p ∈ S c ↔ p.eval (c : L) ≠ 0 := by
  rw [S, Submonoid.mem_comap]; exact mem_nonZeroDivisors_iff_ne_zero

lemma S_le : S c ≤ nonZeroDivisors L[X] := fun p hp =>
  mem_nonZeroDivisors_of_ne_zero (by rintro rfl; exact mem_S.mp hp (by simp))

variable (c)

/-- The fractions `f/g` with `g(c) ≠ 0`. -/
abbrev A : Type := Localization (S c)

instance : IsDomain (A c) := IsLocalization.isDomain_localization S_le

instance : IsPrincipalIdealRing (A c) := ⟨fun J => by
  obtain ⟨g, hg⟩ := IsPrincipalIdealRing.principal (J.comap (algebraMap L[X] (A c)))
  refine ⟨algebraMap L[X] (A c) g, ?_⟩
  rw [← IsLocalization.map_comap (S c) (A c) J, hg]
  change Ideal.map _ (Ideal.span {g}) = Ideal.span _
  rw [Ideal.map_span, Set.image_singleton]⟩

/-- `X` is a unit of `A`. -/
noncomputable def t : (A c)ˣ :=
  (IsLocalization.map_units (A c) (⟨X, mem_S.mpr (by simp)⟩ : S c)).unit

lemma t_val : ((t c : (A c)ˣ) : A c) = algebraMap L[X] (A c) X := rfl

/-- Evaluation at `c`. -/
noncomputable def ev : A c →+* L :=
  IsLocalization.lift (M := S c) (g := evalRingHom (c : L))
    fun p => isUnit_iff_ne_zero.mpr (mem_S.mp p.2)

lemma ev_t : Units.map (ev c).toMonoidHom (t c) = c := by
  refine Units.ext ?_
  change IsLocalization.lift _ (algebraMap L[X] (A c) X) = _
  rw [IsLocalization.lift_eq]
  simp

/-- `X` in the field of fractions. -/
noncomputable def tK : (FractionRing (A c))ˣ :=
  Units.map (algebraMap (A c) (FractionRing (A c))).toMonoidHom (t c)

/-- The field of fractions contains `L[X]`. -/
noncomputable def ι : L[X] →+* FractionRing (A c) :=
  (algebraMap (A c) (FractionRing (A c))).comp (algebraMap L[X] (A c))

lemma ι_injective : Function.Injective (ι c) :=
  (IsFractionRing.injective (A c) (FractionRing (A c))).comp (IsLocalization.injective (A c) (S_le (c := c)))

lemma tK_val : ((tK c : (FractionRing (A c))ˣ) : FractionRing (A c)) = ι c X := rfl

instance [CharZero L] : CharZero (FractionRing (A c)) :=
  charZero_of_injective_ringHom (f := (ι c).comp (C : L →+* L[X]))
    ((ι_injective c).comp C_injective)

lemma transcendental_tK [CharZero L] :
    Transcendental ℚ ((tK c : (FractionRing (A c))ˣ) : FractionRing (A c)) := by
  rintro ⟨p, hp, h⟩
  have h1 : aeval ((tK c : (FractionRing (A c))ˣ) : FractionRing (A c)) p
      = ι c (p.map (algebraMap ℚ L)) := by
    rw [tK_val, aeval_def, ← eval₂_C_X (p := p.map (algebraMap ℚ L)), hom_eval₂, eval₂_map]
    congr 1
    exact Subsingleton.elim _ _
  rw [h1, map_eq_zero_iff _ (ι_injective c),
    Polynomial.map_eq_zero_iff (algebraMap ℚ L).injective] at h
  exact hp h

end PointRing

namespace QWt

open PointRing QOU.SchurWeyl

variable {r : ℕ} {L k : Type} [Field L] [Field k] [CharZero L] [CharZero k] {q : Lˣ}

omit [CharZero L] in
lemma qIntZ_ne_zero_of_notRoot (hq : GenericParameter.NotRootOfUnity (q : L)) {m : ℤ}
    (hm : m ≠ 0) : qIntZ q m ≠ 0 := by
  intro h
  have h1 := sub_mul_qIntZ q m
  rw [h, mul_zero, eq_comm, sub_eq_zero] at h1
  have h2 : q ^ (2 * m) = 1 := by
    have h3 : q ^ m = q ^ (-m) := Units.ext h1
    rw [two_mul, zpow_add]
    nth_rewrite 2 [h3]
    rw [← zpow_add, add_neg_cancel, zpow_zero]
  have h4 : q ^ (2 * m).natAbs = 1 := by
    generalize 2 * m = k at h2
    rcases Int.natAbs_eq k with h5 | h5
    · rw [h5, zpow_natCast] at h2; exact h2
    · rw [h5, zpow_neg, inv_eq_one, zpow_natCast] at h2; exact h2
  exact hq (2 * m).natAbs (Int.natAbs_pos.mpr (by omega)) (by rw [← Units.val_pow_eq_pow_val, h4, Units.val_one])

omit [CharZero L] in
/-- There is a function `f` that gives the weight multiplicities of the simple highest-weight
modules. -/
lemma exists_char {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}
    {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i)) (q : Lˣ) :
    ∃ f : (I → ℤ) → (I → ℤ) → ℕ, ∀ (ν : I → ℤ) (M : Type) [AddCommGroup M] [Module L M]
      (τ : QWt q a d (Module.End L M)) (x : M), τ.IsHighest ν x → x ≠ 0 → τ.IsSimple →
      ∀ μ, Module.finrank L (LinearMap.range (τ.P μ)) = f ν μ := by
  have h : ∀ ν : I → ℤ, ∃ g : (I → ℤ) → ℕ, ∀ (M : Type) [AddCommGroup M] [Module L M]
      (τ : QWt q a d (Module.End L M)) (x : M), τ.IsHighest ν x → x ≠ 0 → τ.IsSimple →
      ∀ μ, Module.finrank L (LinearMap.range (τ.P μ)) = g μ := by
    intro ν
    by_cases h : ∃ (M : Type) (_ : AddCommGroup M) (_ : Module L M)
        (τ : QWt q a d (Module.End L M)) (x : M), τ.IsHighest ν x ∧ x ≠ 0 ∧ τ.IsSimple
    · obtain ⟨M, _, _, τ, x, hx, hx0, hs⟩ := h
      refine ⟨fun μ => Module.finrank L (LinearMap.range (τ.P μ)), ?_⟩
      intro M' _ _ τ' x' hx' hx0' hs' μ
      obtain ⟨e, -⟩ := iso_of_simple hht hx' hx hx0' hx0 hs' hs
      exact e.finrank_eq μ
    · refine ⟨0, fun M _ _ τ x hx hx0 hs => ?_⟩
      exact absurd ⟨M, inferInstance, inferInstance, τ, x, hx, hx0, hs⟩ h
  choose f hf using h
  exact ⟨f, hf⟩

lemma ne_bot_of_finrank_pos {F M : Type*} [Field F] [AddCommGroup M] [Module F M]
    {N : Submodule F M} (h : 0 < Module.finrank F N) : N ≠ ⊥ := by
  rintro rfl
  rw [finrank_bot] at h
  exact lt_irrefl _ h

omit [CharZero L] in
/-- A highest-weight module generated by `0` is `0`. -/
lemma IsHighest.P_eq_zero_of_zero {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ}
    {d : I → ℕ} {q : Lˣ} {ν : I → ℤ} {M : Type*} [AddCommGroup M] [Module L M]
    {τ : QWt q a d (Module.End L M)} (h : τ.IsHighest ν 0) (μ : I → ℤ) : τ.P μ = 0 := by
  have h1 : ∀ l, τ.word (0 : M) l = 0 := fun l => by
    induction l with
    | nil => rfl
    | cons i l ih => rw [word, ih, map_zero]
  have h2 : (⊤ : Submodule L M) ≤ ⊥ := h.span ▸ Submodule.span_le.mpr fun _ ⟨l, hl⟩ =>
    hl ▸ (Submodule.mem_bot L).mpr (h1 l)
  exact LinearMap.ext fun x => (Submodule.mem_bot L).mp (h2 Submodule.mem_top)

omit [CharZero L] in
/-- **Reduction.** Let `R` be a principal ideal domain with field of fractions `F`, and `R → L` a map
to a field. Below every highest-weight module over `F` there is a simple module over `L` with the
same highest weight and at most the same weight multiplicities. -/
lemma exists_simple_le_specialize {R F : Type} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
    [Field F] [Algebra R F] [IsFractionRing R F] [Algebra R L] {p : Rˣ}
    (hpq : Units.map (algebraMap R L).toMonoidHom p = q) {lam : Fin r → ℤ} {V : Type}
    [AddCommGroup V] [Module F V]
    {ρ : QWt (Units.map (algebraMap R F).toMonoidHom p) (cartanA r) (fun _ => 1) (Module.End F V)}
    {v : V} (hv : ρ.IsHighest lam v) (hv0 : v ≠ 0) :
    ∃ (M : Type) (_ : AddCommGroup M) (_ : Module L M)
      (τ : QWt q (cartanA r) (fun _ => 1) (Module.End L M)) (x : M), x ≠ 0 ∧ τ.IsHighest lam x ∧
      τ.IsSimple ∧ ∀ μ, Module.finrank L (LinearMap.range (τ.P μ))
        ≤ Module.finrank F (LinearMap.range (ρ.P μ)) := by
  letI : Module R V := Module.compHom V (algebraMap R F)
  haveI : IsScalarTower R F V := IsScalarTower.of_algebraMap_smul fun _ _ => rfl
  obtain ⟨N, σ, x, -, -, -, -, -, hB⟩ :=
    exists_lattice (A := R) (K := F) (htA r) htA_pos hv
  obtain ⟨h1, h2⟩ := hB L
  haveI := hv.finiteDimensional htA_pos
  have hx0 : (1 : L) ⊗ₜ[R] x ≠ 0 := by
    intro h
    rw [h] at h1
    have h3 := h2 lam
    rw [h1.P_eq_zero_of_zero, LinearMap.range_zero, finrank_bot] at h3
    refine hv0 ((Submodule.mem_bot F).mp (Submodule.finrank_eq_zero.mp h3.symm ▸ ?_))
    exact ⟨v, hv.P_v⟩
  obtain ⟨M, i1, i2, i3, τ, y, hy0, hy, hs, hle⟩ := exists_simple_le htA_pos h1 hx0
  subst hpq
  exact ⟨M, i1, i2, τ, y, hy0, hy, hs, fun μ => (hle μ).trans (h2 μ).le⟩

omit [CharZero L] in
/-- **Comparison.** Let `q ∈ Lˣ` and `p ∈ Fˣ` not be roots of unity, and suppose that highest-weight
modules at `p` are simple and reduce to simple modules at `q` with at most the same weight
multiplicities. Then the multiplicities are equal, because the sums that give the weight spaces of
tensor space agree. -/
lemma finrank_eq_of_le {F : Type} [Field F] {p : Fˣ}
    (hq : GenericParameter.NotRootOfUnity (q : L)) (hp : GenericParameter.NotRootOfUnity (p : F))
    (hS : ∀ (ν : Fin r → ℤ) (V : Type) [AddCommGroup V] [Module F V]
      (ρ : QWt p (cartanA r) (fun _ => 1) (Module.End F V)) (v : V), ρ.IsHighest ν v → ρ.IsSimple)
    (hR : ∀ (ν : Fin r → ℤ) (V : Type) [AddCommGroup V] [Module F V]
      (ρ : QWt p (cartanA r) (fun _ => 1) (Module.End F V)) (v : V), ρ.IsHighest ν v → v ≠ 0 →
      ∃ (M : Type) (_ : AddCommGroup M) (_ : Module L M)
        (τ : QWt q (cartanA r) (fun _ => 1) (Module.End L M)) (x : M), x ≠ 0 ∧ τ.IsHighest ν x ∧
        τ.IsSimple ∧ ∀ μ, Module.finrank L (LinearMap.range (τ.P μ))
          ≤ Module.finrank F (LinearMap.range (ρ.P μ)))
    {lam : Fin r → ℕ} {V W : Type} [AddCommGroup V] [Module L V] [AddCommGroup W] [Module F W]
    {ρ : QWt q (cartanA r) (fun _ => 1) (Module.End L V)}
    {σ : QWt p (cartanA r) (fun _ => 1) (Module.End F W)} {v : V} {w : W}
    (hv : ρ.IsHighest (fun i => (lam i : ℤ)) v) (hv0 : v ≠ 0) (hρ : ρ.IsSimple)
    (hw : σ.IsHighest (fun i => (lam i : ℤ)) w) (hw0 : w ≠ 0) (μ : Fin r → ℤ) :
    Module.finrank L (LinearMap.range (ρ.P μ)) = Module.finrank F (LinearMap.range (σ.P μ)) := by
  obtain ⟨f, hf⟩ := exists_char (d := fun _ => 1) (htA_pos (n := r)) q
  obtain ⟨g, hg⟩ := exists_char (d := fun _ => 1) (htA_pos (n := r)) p
  rw [hf _ V ρ v hv hv0 hρ, hg _ W σ w hw hw0 (hS _ _ _ _ hw)]
  obtain ⟨m, hm⟩ := prim_tens_pos q hq lam
  set T := (tens (A := L) r q (m + 1)).S ∪ (tens (A := F) r p (m + 1)).S
  have e1 := finrank_P_eq_sum htA_pos hf _ (tens (A := L) r q (m + 1)) rfl
    (tens_reducible q hq m) (T := T) Finset.subset_union_left μ
  have e2 := finrank_P_eq_sum htA_pos hg _ (tens (A := F) r p (m + 1)) rfl
    (tens_reducible p hp m) (T := T) Finset.subset_union_right μ
  rw [finrank_tens_P] at e1 e2
  rw [e1] at e2
  have hle : ∀ ν ∈ T, Module.finrank L ((tens r q (m + 1)).prim ν) * f ν μ
      ≤ Module.finrank F ((tens r p (m + 1)).prim ν) * g ν μ := by
    intro ν _
    rw [finrank_tens_prim q hq p hp m ν]
    rcases Nat.eq_zero_or_pos
      (Module.finrank F ((tens r p (m + 1)).prim ν)) with h0 | h0
    · rw [h0, zero_mul, zero_mul]
    refine Nat.mul_le_mul_left _ ?_
    obtain ⟨x, hx, hx0⟩ := (Submodule.ne_bot_iff _).mp
      (ne_bot_of_finrank_pos h0)
    rw [mem_prim] at hx
    have hh := restrict_isHighest hx.1 hx.2
    have hh0 : (⟨x, Submodule.subset_span ⟨[], rfl⟩⟩ : Submodule.span F
        (Set.range ((tens r p (m + 1)).word x))) ≠ 0 := fun h => hx0 (congrArg Subtype.val h)
    obtain ⟨M, _, _, τ, y, hy0, hy, hs, h1⟩ := hR ν _ _ _ hh hh0
    rw [← hf ν M τ y hy hy0 hs, ← hg ν _ _ _ hh hh0 (hS _ _ _ _ hh)]
    exact h1 μ
  have hmem : (fun i => (lam i : ℤ)) ∈ T := by
    obtain ⟨x, hx, hx0⟩ := (Submodule.ne_bot_iff _).mp (ne_bot_of_finrank_pos hm)
    exact Finset.mem_union_left _ (mem_S ((mem_prim _).mp hx).1 hx0)
  have h1 := (Finset.sum_eq_sum_iff_of_le hle).mp e2 _ hmem
  rw [← finrank_tens_prim q hq p hp m] at h1
  exact Nat.eq_of_mul_eq_mul_left hm h1

/-- The weight multiplicities of `L_q(λ)` are those of `L_t(λ)`. -/
theorem finrank_eq_generic (hq : GenericParameter.NotRootOfUnity (q : L)) {lam : Fin r → ℕ}
    {V W : Type} [AddCommGroup V] [Module L V] [AddCommGroup W] [Module (FractionRing (A q)) W]
    {ρ : QWt q (cartanA r) (fun _ => 1) (Module.End L V)}
    {σ : QWt (tK q) (cartanA r) (fun _ => 1) (Module.End (FractionRing (A q)) W)} {v : V} {w : W}
    (hv : ρ.IsHighest (fun i => (lam i : ℤ)) v) (hv0 : v ≠ 0) (hρ : ρ.IsSimple)
    (hw : σ.IsHighest (fun i => (lam i : ℤ)) w) (hw0 : w ≠ 0) (μ : Fin r → ℤ) :
    Module.finrank L (LinearMap.range (ρ.P μ))
      = Module.finrank (FractionRing (A q)) (LinearMap.range (σ.P μ)) := by
  have ht := transcendental_tK q
  letI : Algebra (A q) L := (ev q).toAlgebra
  exact finrank_eq_of_le hq (QOU.SchurWeyl.QuantumGL.notRootOfUnity_of_transcendental ht)
    (fun _ _ _ _ _ _ h => isSimple_transcendental ht h)
    (fun _ _ _ _ _ _ h h0 => exists_simple_le_specialize (ev_t q) h h0) hv hv0 hρ hw hw0 μ

/-- **Weight multiplicities at every `q` that is not a root of unity.** Let `V` be a simple module of
`U_q(𝔰𝔩_{r+1})` over `L` of highest weight `λ`, and `N` a highest-weight module of `𝔰𝔩_{r+1}` over
`k` of the same highest weight. Then `dim V_μ = dim N_μ` for every `μ`. -/
theorem finrank_notRoot (hq : GenericParameter.NotRootOfUnity (q : L)) {V N : Type}
    [AddCommGroup V] [Module L V] [AddCommGroup N] [Module k N] {lam : Fin r → ℤ}
    {ρ : QWt q (cartanA r) (fun _ => 1) (Module.End L V)}
    {σ : QWt (1 : kˣ) (cartanA r) (fun _ => 1) (Module.End k N)} {v : V} {w : N}
    (hv : ρ.IsHighest lam v) (hv0 : v ≠ 0) (hρ : ρ.IsSimple) (hw : σ.IsHighest lam w) (hw0 : w ≠ 0)
    (μ : Fin r → ℤ) :
    Module.finrank L (LinearMap.range (ρ.P μ)) = Module.finrank k (LinearMap.range (σ.P μ)) := by
  have hdom := dominant_of_generic htA_pos cartanA_diag
    (fun i n hn => by rw [pow_one]; exact qIntZ_ne_zero_of_notRoot hq hn) hv.P_v hv.E_v hv0
  obtain ⟨lam', rfl⟩ : ∃ lam' : Fin r → ℕ, lam = fun i => (lam' i : ℤ) :=
    ⟨fun i => (lam i).toNat, funext fun i => (Int.toNat_of_nonneg (hdom i)).symm⟩
  obtain ⟨W, _, _, _, τ, x, hx0, hx⟩ := exists_highest (tK q) lam'
  rw [finrank_eq_generic hq hv hv0 hρ hx hx0]
  exact finrank_transcendental (transcendental_tK q) hx hx0 hw hw0 μ

omit [CharZero L] in
/-- **Classification at every `q` that is not a root of unity.** For every dominant `λ` there is a
finite-dimensional simple module of highest weight `λ`, two such modules are isomorphic, and every
nonzero simple weight module is a highest-weight module for exactly one dominant `λ`. -/
theorem classification_notRoot (hq : GenericParameter.NotRootOfUnity (q : L)) :
    (∀ lam : Fin r → ℕ, ∃ (V : Type) (_ : AddCommGroup V) (_ : Module L V)
      (_ : FiniteDimensional L V) (ρ : QWt q (cartanA r) (fun _ => 1) (Module.End L V)) (v : V),
      v ≠ 0 ∧ ρ.IsHighest (fun i => (lam i : ℤ)) v ∧ ρ.IsSimple) ∧
    (∀ (lam : Fin r → ℤ) (V W : Type) [AddCommGroup V] [Module L V] [AddCommGroup W] [Module L W]
      (ρ : QWt q (cartanA r) (fun _ => 1) (Module.End L V))
      (σ : QWt q (cartanA r) (fun _ => 1) (Module.End L W)) (v : V) (w : W),
      ρ.IsHighest lam v → σ.IsHighest lam w → v ≠ 0 → w ≠ 0 → ρ.IsSimple → σ.IsSimple →
      ∃ e : ρ.Iso σ, e.toEquiv v = w) ∧
    (∀ (V : Type) [AddCommGroup V] [Module L V] [Nontrivial V]
      (ρ : QWt q (cartanA r) (fun _ => 1) (Module.End L V)), ρ.IsSimple →
      ∃! lam : Fin r → ℕ, ∃ v, v ≠ 0 ∧ ρ.IsHighest (fun i => (lam i : ℤ)) v) := by
  refine ⟨fun lam => ?_, fun lam V W _ _ _ _ ρ σ v w hv hw hv0 hw0 h1 h2 =>
    iso_of_simple htA_pos hv hw hv0 hw0 h1 h2, fun V _ _ _ ρ hs =>
    existsUnique_highest (fun _ hm => qIntZ_ne_zero_of_notRoot hq hm) ρ hs⟩
  obtain ⟨V, _, _, _, ρ, v, hv0, hv⟩ := exists_highest q lam
  obtain ⟨M, i1, i2, i3, τ, x, hx0, hx, hs, -⟩ := exists_simple_le htA_pos hv hv0
  exact ⟨M, i1, i2, i3, τ, x, hx0, hx, hs⟩

end QWt

end QuantumWeight
