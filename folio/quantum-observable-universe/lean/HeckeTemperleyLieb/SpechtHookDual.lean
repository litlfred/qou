import HeckeTemperleyLieb.SpechtHookSumZero
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.RepresentationTheory.Basic

/-!
# The Specht module `S^(2,1)` and its dual

Let `R` be a commutative ring. The three hypotheses of the recognition theorem for Specht modules
are collected in `Recognised`. For `μ = (2,1)`:

* `hookDualEquiv`: the dual of `S^(2,1)` is `R^3 / R (1,1,1)`;
* `recognised_specht`, `recognised_lineQuot`: if `6` is not a zero divisor, both modules satisfy the
  three hypotheses;
* `hook_equiv_lineQuot_iff`: they are isomorphic representations exactly when `3` is invertible.

Over the integers this shows that the recognition theorem needs a condition on `n!`.

-- Ref: [james1984representation] G. James, A. Kerber, *The representation theory of the
--   symmetric group*, §7.1.
-/

open scoped BigOperators

namespace QOU.BraidKnot.SpechtHook

open Equiv (Perm)
open Specht SpechtClassification SpechtSign

section General

variable {R : Type} [CommRing R] {n : ℕ} {V W : Type} [AddCommGroup V] [Module R V]
  [AddCommGroup W] [Module R W]

/-- The three hypotheses under which `V` is recognised as the Specht module `S^μ`:
a sign vector for the columns of `t` on which some linear form takes the value `1`; no non-zero
sign vector for the columns of a tableau of another shape `ν` with `μ ⊵ ν`; and `V` is a quotient
of the module `S^μ`. -/
def Recognised (ρ : Representation R (Perm (Fin n)) V) {μ : YoungDiagram} (h : nOf μ = n)
    (t : Tableau μ) : Prop :=
  (∃ v ∈ signVec ρ (colFn h t), ∃ l : V →ₗ[R] R, l v = 1) ∧
  (∀ (ν : YoungDiagram) (hν : nOf ν = n) (s : Tableau ν), ν ≠ μ → partitionDom μ ν →
    ∀ v ∈ signVec ρ (colFn hν s), v = 0) ∧
  ∃ q : SpechtSubmodule (k := R) μ →ₗ[R] V, Function.Surjective q

/-- A Specht module has no sign vector for the columns of a smaller shape, if `n!` is not a zero
divisor. -/
lemma specht_signVec_eq_zero (hn : ∀ r : R, (n.factorial : R) * r = 0 → r = 0)
    {μ : YoungDiagram} (h : nOf μ = n) {ν : YoungDiagram} (hν : nOf ν = n) (s : Tableau ν)
    (hne : ν ≠ μ) (hd : partitionDom μ ν) {v : SpechtSubmodule (k := R) μ}
    (hv : v ∈ signVec (spechtRepAt (k := R) h) (colFn hν s)) : v = 0 := by
  by_contra h0
  refine hne (partitionDom_antisymm ν μ (dom_of_signVec hν h s hv fun hc => h0 ?_) hd)
  have hdvd : Fintype.card (colStab s) ∣ n.factorial := by
    have h1 := (colStab s).card_subgroup_dvd_card
    rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, Fintype.card_perm,
      Fintype.card_fin] at h1
    exact h1.trans (dvd_of_eq (congrArg Nat.factorial hν))
  obtain ⟨m, hm⟩ := hdvd
  have h1 : (n.factorial : ℕ) • v = 0 := by rw [hm, mul_comm, mul_smul, hc, smul_zero]
  apply Subtype.ext
  refine Finsupp.ext fun d => hn _ ?_
  have h2 := DFunLike.congr_fun (congrArg Subtype.val h1) d
  rw [← nsmul_eq_mul]
  exact h2

/-- `S^μ` satisfies the three hypotheses if `n!` is not a zero divisor. -/
theorem recognised_specht (hn : ∀ r : R, (n.factorial : R) * r = 0 → r = 0)
    {μ : YoungDiagram} (h : nOf μ = n) (t : Tableau μ) :
    Recognised (V := SpechtSubmodule (k := R) μ) (spechtRepAt (k := R) h) h t :=
  ⟨⟨poly R t, poly_mem h t, coef R t, coef_poly t⟩,
    fun _ hν s hne hd _ hv => specht_signVec_eq_zero hn h hν s hne hd hv,
    LinearMap.id, Function.surjective_id⟩

/-- The three hypotheses pass to an isomorphic representation. -/
lemma Recognised.congr {ρ : Representation R (Perm (Fin n)) V}
    {σ : Representation R (Perm (Fin n)) W} {μ : YoungDiagram} {h : nOf μ = n} {t : Tableau μ}
    (H : Recognised ρ h t) (e : V ≃ₗ[R] W) (he : ∀ g x, e (ρ g x) = σ g (e x)) :
    Recognised σ h t := by
  obtain ⟨⟨v, hv, l, hl⟩, h2, q, hq⟩ := H
  refine ⟨⟨e v, map_signVec e.toLinearMap he hv, l.comp e.symm.toLinearMap, ?_⟩, ?_,
    e.toLinearMap.comp q, e.surjective.comp hq⟩
  · show l (e.symm (e v)) = 1
    rw [e.symm_apply_apply, hl]
  · intro ν hν s hne hd w hw
    have he' : ∀ g y, e.symm (σ g y) = ρ g (e.symm y) := fun g y => by
      rw [e.symm_apply_eq, he, e.apply_symm_apply]
    have := h2 ν hν s hne hd _ (map_signVec e.symm.toLinearMap he' hw)
    exact e.symm.map_eq_zero_iff.1 this

/-- The line of the vector `(1, …, 1)`. -/
def line (R : Type) [CommRing R] (n : ℕ) : Submodule R (Fin n → R) :=
  Submodule.span R {fun _ => 1}

lemma mem_line {x : Fin n → R} : x ∈ line R n ↔ ∃ c, ∀ i, x i = c := by
  rw [line, Submodule.mem_span_singleton]
  constructor
  · rintro ⟨c, rfl⟩
    exact ⟨c, fun i => by simp⟩
  · rintro ⟨c, hc⟩
    exact ⟨c, funext fun i => by simp [hc i]⟩

/-- `S_n` on `R^n / R (1, …, 1)`. -/
def lineQuotRep (R : Type) [CommRing R] (n : ℕ) :
    Representation R (Perm (Fin n)) ((Fin n → R) ⧸ line R n) where
  toFun g := (line R n).mapQ (line R n) (permRep R n g) fun x hx => by
    obtain ⟨c, hc⟩ := mem_line.1 hx
    exact mem_line.2 ⟨c, fun i => hc _⟩
  map_one' := by
    refine LinearMap.ext fun x => ?_
    obtain ⟨x, rfl⟩ := (line R n).mkQ_surjective x
    rfl
  map_mul' g g' := by
    refine LinearMap.ext fun x => ?_
    obtain ⟨x, rfl⟩ := (line R n).mkQ_surjective x
    show (line R n).mkQ (permRep R n (g * g') x) =
      (line R n).mkQ (permRep R n g (permRep R n g' x))
    rw [map_mul]
    rfl

lemma lineQuotRep_mk (g : Perm (Fin n)) (x : Fin n → R) :
    lineQuotRep R n g ((line R n).mkQ x) = (line R n).mkQ (permRep R n g x) := rfl

lemma mkQ_eq_iff {x y : Fin n → R} :
    (line R n).mkQ x = (line R n).mkQ y ↔ ∃ c, ∀ i, x i - y i = c := by
  rw [Submodule.mkQ_apply, Submodule.mkQ_apply, Submodule.Quotient.eq, mem_line]
  rfl

/-- The map `[x] ↦ n x - (∑ x_i) (1, …, 1)` into the vectors of sum zero. -/
def spread (R : Type) [CommRing R] (n : ℕ) : ((Fin n → R) ⧸ line R n) →ₗ[R] sumZero R n :=
  (line R n).liftQ
    { toFun := fun x => ⟨fun i => (n : R) * x i - ∑ j, x j, by
        show ∑ i, ((n : R) * x i - ∑ j, x j) = 0
        rw [Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ,
          Fintype.card_fin, nsmul_eq_mul, sub_self]⟩
      map_add' := fun x y => Subtype.ext <| funext fun i => by
        show (n : R) * (x i + y i) - ∑ j, (x j + y j) =
          ((n : R) * x i - ∑ j, x j) + ((n : R) * y i - ∑ j, y j)
        rw [Finset.sum_add_distrib]
        ring
      map_smul' := fun c x => Subtype.ext <| funext fun i => by
        show (n : R) * (c * x i) - ∑ j, c * x j = c * ((n : R) * x i - ∑ j, x j)
        rw [← Finset.mul_sum]
        ring }
    (by
      intro x hx
      obtain ⟨c, hc⟩ := mem_line.1 hx
      refine Subtype.ext (funext fun i => ?_)
      show (n : R) * x i - ∑ j, x j = 0
      simp [hc])

lemma spread_mk (x : Fin n → R) (i : Fin n) :
    (spread R n ((line R n).mkQ x)).1 i = (n : R) * x i - ∑ j, x j := rfl

lemma spread_equivariant (g : Perm (Fin n)) (x : (Fin n → R) ⧸ line R n) :
    spread R n (lineQuotRep R n g x) = sumZeroRep R n g (spread R n x) := by
  obtain ⟨x, rfl⟩ := (line R n).mkQ_surjective x
  refine Subtype.ext (funext fun i => ?_)
  rw [lineQuotRep_mk, spread_mk, sum_permRep]
  rfl

lemma spread_injective (hn : ∀ r : R, (n : R) * r = 0 → r = 0) :
    Function.Injective (spread R n) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro x hx
  obtain ⟨x, rfl⟩ := (line R n).mkQ_surjective x
  have h : ∀ i, (n : R) * x i - ∑ j, x j = 0 := fun i => congrFun (congrArg Subtype.val hx) i
  rw [← map_zero (line R n).mkQ, mkQ_eq_iff]
  rcases n with _ | m
  · exact ⟨0, fun i => i.elim0⟩
  · refine ⟨x 0, fun i => ?_⟩
    have h1 : x i - x 0 = 0 := hn _ (by linear_combination h i - h 0)
    rw [Pi.zero_apply, sub_zero]
    exact sub_eq_zero.1 h1

end General

section Hook

variable (R : Type) [CommRing R]

/-- `R^3 / R (1,1,1)` satisfies the three hypotheses for `μ = (2,1)` if `6` is not a zero
divisor. -/
theorem recognised_lineQuot (h6 : ∀ r : R, 6 * r = 0 → r = 0) (h : nOf hook = 3)
    (t : Tableau hook) : Recognised (lineQuotRep R 3) h t := by
  have hn : ∀ r : R, ((3 : ℕ).factorial : R) * r = 0 → r = 0 := fun r hr =>
    h6 r (by simpa [Nat.factorial] using hr)
  have h3 : ∀ r : R, ((3 : ℕ) : R) * r = 0 → r = 0 := fun r hr =>
    h6 r (by push_cast at hr; linear_combination 2 * hr)
  refine ⟨?_, ?_, ?_⟩
  · obtain ⟨a, b, c, hab, hac, hbc, hall, hc, -⟩ := exists_labels h t
    refine ⟨(line R 3).mkQ fun i => if i = a then 1 else if i = b then -1 else 0, ?_, ?_⟩
    · intro π hπ
      rcases perm_of_colFn hab hac hbc hall hc hπ with rfl | rfl
      · rw [map_one, Perm.sign_one, Units.val_one, one_smul]
        rfl
      · rw [Perm.sign_swap hab, lineQuotRep_mk, ← map_zsmul]
        congr 1
        funext i
        rw [permRep_apply, Equiv.swap_inv, Pi.smul_apply]
        rcases hall i with rfl | rfl | rfl
        · simp [Equiv.swap_apply_left, hab.symm]
        · simp [Equiv.swap_apply_right, hab.symm]
        · simp [Equiv.swap_apply_of_ne_of_ne hac.symm hbc.symm, hac.symm, hbc.symm]
    · refine ⟨(line R 3).liftQ ((LinearMap.proj a : (Fin 3 → R) →ₗ[R] R) - LinearMap.proj c) ?_, ?_⟩
      · intro x hx
        obtain ⟨d, hd⟩ := mem_line.1 hx
        show x a - x c = 0
        rw [hd, hd, sub_self]
      · show (if a = a then (1 : R) else if a = b then -1 else 0) -
          (if c = a then 1 else if c = b then -1 else 0) = 1
        simp [hac.symm, hbc.symm]
  · intro ν hν s hne hd v hv
    have h1 := map_signVec (spread R 3) spread_equivariant hv
    have he' : ∀ g y, (hookEquiv R h).symm (sumZeroRep R 3 g y) =
        spechtRepAt h g ((hookEquiv R h).symm y) := fun g y => by
      rw [LinearEquiv.symm_apply_eq, hookEquiv_equivariant, LinearEquiv.apply_symm_apply]
    have h2 := specht_signVec_eq_zero hn h hν s hne hd
      (map_signVec (hookEquiv R h).symm.toLinearMap he' h1)
    have h4 : spread R 3 v = 0 := (hookEquiv R h).symm.map_eq_zero_iff.1 h2
    exact spread_injective h3 (h4.trans (map_zero _).symm)
  · let q : sumZero R 3 →ₗ[R] ((Fin 3 → R) ⧸ line R 3) :=
      (line R 3).mkQ.comp
        { toFun := fun x => (fun i => if i = 2 then 0 else x.1 i : Fin 3 → R)
          map_add' := fun x y => funext fun i => by
            show (if i = 2 then 0 else x.1 i + y.1 i) =
              (if i = 2 then 0 else x.1 i) + (if i = 2 then 0 else y.1 i)
            split_ifs <;> simp
          map_smul' := fun c x => funext fun i => by
            rw [RingHom.id_apply, Pi.smul_apply, smul_eq_mul]
            show (if i = 2 then 0 else c * x.1 i) = c * (if i = 2 then 0 else x.1 i)
            rw [mul_ite, mul_zero] }
    refine ⟨q.comp (hookEquiv R h).toLinearMap, ?_⟩
    refine Function.Surjective.comp (g := q) ?_ (hookEquiv R h).surjective
    intro y
    obtain ⟨y, rfl⟩ := (line R 3).mkQ_surjective y
    refine ⟨⟨fun i => if i = 0 then y 0 - y 2 else if i = 1 then y 1 - y 2
      else (y 2 - y 0) + (y 2 - y 1), ?_⟩, ?_⟩
    · show ∑ i : Fin 3, _ = 0
      rw [Fin.sum_univ_three]
      simp only [show ((1 : Fin 3) = 0) = False by simp, show ((2 : Fin 3) = 0) = False by simp,
        show ((2 : Fin 3) = 1) = False by simp, if_true, if_false]
      ring
    · show (line R 3).mkQ _ = (line R 3).mkQ y
      rw [mkQ_eq_iff]
      refine ⟨-y 2, fun i => ?_⟩
      fin_cases i <;> simp

/-- **The dual of `S^(2,1)` is `R^3 / R (1,1,1)`**: the class of `x` is the form
`y ↦ x_0 y_0 + x_1 y_1 + x_2 y_2` on the vectors of sum zero. -/
theorem exists_dual_equiv (h : nOf hook = 3) :
    ∃ e : ((Fin 3 → R) ⧸ line R 3) ≃ₗ[R] Module.Dual R (SpechtSubmodule (k := R) hook),
      (∀ x y, e ((line R 3).mkQ x) y = ∑ i, x i * (hookEquiv R h y).1 i) ∧
      ∀ g x, e (lineQuotRep R 3 g x) = (spechtRepAt (k := R) h).dual g (e x) := by
  let f : (Fin 3 → R) →ₗ[R] Module.Dual R (sumZero R 3) :=
    { toFun := fun x =>
        { toFun := fun y => ∑ i, x i * y.1 i
          map_add' := fun y z => by
            show ∑ i, x i * (y.1 i + z.1 i) = _
            simp only [mul_add, Finset.sum_add_distrib]
          map_smul' := fun c y => by
            show ∑ i, x i * (c * y.1 i) = c * ∑ i, x i * y.1 i
            rw [Finset.mul_sum]
            exact Finset.sum_congr rfl fun i _ => by ring }
      map_add' := fun x x' => LinearMap.ext fun y => by
        show ∑ i, (x i + x' i) * y.1 i = ∑ i, x i * y.1 i + ∑ i, x' i * y.1 i
        simp only [add_mul, Finset.sum_add_distrib]
      map_smul' := fun c x => LinearMap.ext fun y => by
        show ∑ i, (c * x i) * y.1 i = c * ∑ i, x i * y.1 i
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun i _ => by ring }
  have hf : ∀ x y, f x y = ∑ i, x i * y.1 i := fun _ _ => rfl
  have hker : line R 3 ≤ LinearMap.ker f := by
    intro x hx
    obtain ⟨c, hc⟩ := mem_line.1 hx
    refine LinearMap.ext fun y => ?_
    show ∑ i, x i * y.1 i = 0
    simp only [hc]
    rw [← Finset.mul_sum, show ∑ i, y.1 i = 0 from y.2, mul_zero]
  let d1 : sumZero R 3 := ⟨fun i => if i = 0 then 1 else if i = 1 then 0 else -1, by
    show ∑ i : Fin 3, _ = 0
    rw [Fin.sum_univ_three]; simp⟩
  let d2 : sumZero R 3 := ⟨fun i => if i = 0 then 0 else if i = 1 then 1 else -1, by
    show ∑ i : Fin 3, _ = 0
    rw [Fin.sum_univ_three]; simp⟩
  have hd : ∀ y : sumZero R 3, y = y.1 0 • d1 + y.1 1 • d2 := by
    intro y
    have hy : ∑ i, y.1 i = 0 := y.2
    rw [Fin.sum_univ_three] at hy
    refine Subtype.ext (funext fun i => ?_)
    show y.1 i = y.1 0 * d1.1 i + y.1 1 * d2.1 i
    fin_cases i
    · simp [d1, d2]
    · simp [d1, d2]
    · simp only [d1, d2]
      show y.1 2 = _
      simp only [show ((⟨2, by decide⟩ : Fin 3) = 0) = False by simp,
        show ((⟨2, by decide⟩ : Fin 3) = 1) = False by simp, if_false]
      linear_combination hy
  have hv1 : ∀ x, f x d1 = x 0 - x 2 := fun x => by
    rw [hf, Fin.sum_univ_three]; simp [d1, sub_eq_add_neg]
  have hv2 : ∀ x, f x d2 = x 1 - x 2 := fun x => by
    rw [hf, Fin.sum_univ_three]; simp [d2, sub_eq_add_neg]
  let F := (line R 3).liftQ f hker
  have hF : ∀ x y, F ((line R 3).mkQ x) y = ∑ i, x i * y.1 i := fun _ _ => rfl
  have hbij : Function.Bijective F := by
    constructor
    · rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      intro x hx
      obtain ⟨x, rfl⟩ := (line R 3).mkQ_surjective x
      have h1 : x 0 - x 2 = 0 := (hv1 x).symm.trans (LinearMap.congr_fun hx d1)
      have h2 : x 1 - x 2 = 0 := (hv2 x).symm.trans (LinearMap.congr_fun hx d2)
      rw [← map_zero (line R 3).mkQ, mkQ_eq_iff]
      refine ⟨x 2, fun i => ?_⟩
      rw [Pi.zero_apply, sub_zero]
      fin_cases i
      · exact sub_eq_zero.1 h1
      · exact sub_eq_zero.1 h2
      · rfl
    · intro φ
      refine ⟨(line R 3).mkQ fun i => if i = 0 then φ d1 else if i = 1 then φ d2 else 0, ?_⟩
      refine LinearMap.ext fun y => ?_
      rw [hd y, map_add, map_add, map_smul, map_smul, map_smul, map_smul]
      congr 2
      · exact (hv1 _).trans (by simp)
      · exact (hv2 _).trans (by simp)
  refine ⟨(LinearEquiv.ofBijective F hbij).trans (hookEquiv R h).dualMap, fun x y => rfl, ?_⟩
  intro g x
  obtain ⟨x, rfl⟩ := (line R 3).mkQ_surjective x
  refine LinearMap.ext fun y => ?_
  show F ((line R 3).mkQ (permRep R 3 g x)) (hookEquiv R h y) =
    F ((line R 3).mkQ x) (hookEquiv R h (spechtRepAt h g⁻¹ y))
  rw [hookEquiv_equivariant, hF, hF]
  show ∑ i, x (g⁻¹ i) * (hookEquiv R h y).1 i = ∑ i, x i * (hookEquiv R h y).1 ((g⁻¹)⁻¹ i)
  rw [inv_inv, ← Equiv.sum_comp g]
  exact Finset.sum_congr rfl fun i _ => by rw [Perm.inv_def, Equiv.symm_apply_apply]

/-- Modulo `3` the module `S^(2,1)` contains the invariant vector `(1,1,1) = (1,1,-2)`, and it is
not zero there unless `3` is invertible. -/
theorem sumZero_invariant_mod_three :
    ∃ w : sumZero R 3, (∀ i, ∃ r, w.1 i = 1 + 3 * r) ∧
      (∀ g, ∃ y, sumZeroRep R 3 g w - w = (3 : R) • y) ∧
      ((∃ y, w = (3 : R) • y) → IsUnit (3 : R)) := by
  let w : sumZero R 3 := ⟨fun i => if i = 2 then -2 else 1, by
    show ∑ i : Fin 3, _ = 0
    rw [Fin.sum_univ_three]; simp; ring⟩
  have hw : ∀ i, w.1 i = 1 + 3 * (if i = 2 then -1 else 0) := fun i => by
    show (if i = 2 then (-2 : R) else 1) = _
    split_ifs <;> ring
  refine ⟨w, fun i => ⟨_, hw i⟩, fun g => ?_, ?_⟩
  · refine ⟨⟨fun i => (if g⁻¹ i = 2 then -1 else 0) - (if i = 2 then -1 else 0), ?_⟩, ?_⟩
    · show ∑ i : Fin 3, _ = 0
      rw [Finset.sum_sub_distrib, Equiv.sum_comp g⁻¹ fun i : Fin 3 => if i = 2 then (-1 : R) else 0,
        sub_self]
    · refine Subtype.ext (funext fun i => ?_)
      show w.1 (g⁻¹ i) - w.1 i = 3 * _
      rw [hw, hw]
      ring
  · rintro ⟨y, hy⟩
    have h0 : (1 : R) = 3 * y.1 0 := by
      have := congrFun (congrArg Subtype.val hy) 0
      exact this
    exact isUnit_iff_exists_inv.2 ⟨_, h0.symm⟩

/-- Modulo `3` the quotient `R^3 / R (1,1,1)` has no non-zero invariant vector. -/
theorem lineQuot_invariant_mod_three (u : (Fin 3 → R) ⧸ line R 3)
    (hu : ∀ g, ∃ y, lineQuotRep R 3 g u - u = (3 : R) • y) : ∃ y, u = (3 : R) • y := by
  obtain ⟨x, rfl⟩ := (line R 3).mkQ_surjective u
  have key : ∀ i j k : Fin 3, i ≠ j → k ≠ i → k ≠ j → ∃ r, x j - x i = 3 * r := by
    intro i j k hij hki hkj
    obtain ⟨y, hy⟩ := hu (Equiv.swap i j)
    obtain ⟨y, rfl⟩ := (line R 3).mkQ_surjective y
    rw [lineQuotRep_mk, ← map_sub, ← map_smul, mkQ_eq_iff] at hy
    obtain ⟨c, hc⟩ := hy
    have h1 := hc i
    have h2 := hc k
    simp only [Pi.sub_apply, permRep_apply, Equiv.swap_inv, Equiv.swap_apply_left,
      Equiv.swap_apply_of_ne_of_ne hki hkj, Pi.smul_apply, smul_eq_mul] at h1 h2
    exact ⟨y i - y k, by linear_combination h1 - h2⟩
  obtain ⟨r, hr⟩ := key 0 1 2 (by decide) (by decide) (by decide)
  obtain ⟨s, hs⟩ := key 0 2 1 (by decide) (by decide) (by decide)
  refine ⟨(line R 3).mkQ fun i => if i = 0 then 0 else if i = 1 then r else s, ?_⟩
  rw [← map_smul, mkQ_eq_iff]
  refine ⟨x 0, fun i => ?_⟩
  rw [Pi.smul_apply, smul_eq_mul]
  fin_cases i
  · simp
  · show x 1 - 3 * r = x 0
    linear_combination hr
  · show x 2 - 3 * s = x 0
    linear_combination hs

/-- **`S^(2,1)` and its dual are isomorphic representations exactly when `3` is invertible.** -/
theorem hook_equiv_lineQuot_iff (h : nOf hook = 3) :
    (∃ e : ((Fin 3 → R) ⧸ line R 3) ≃ₗ[R] SpechtSubmodule (k := R) hook,
      ∀ g x, e (lineQuotRep R 3 g x) = spechtRepAt (k := R) h g (e x)) ↔ IsUnit (3 : R) := by
  constructor
  · rintro ⟨e, he⟩
    obtain ⟨w, -, hw, h3⟩ := sumZero_invariant_mod_three R
    let E := (e.trans (hookEquiv R h)).symm
    have hE : ∀ g y, E (sumZeroRep R 3 g y) = lineQuotRep R 3 g (E y) := fun g y => by
      rw [LinearEquiv.symm_apply_eq]
      show _ = hookEquiv R h (e (lineQuotRep R 3 g (E y)))
      rw [he, hookEquiv_equivariant]
      congr 1
      exact ((e.trans (hookEquiv R h)).apply_symm_apply y).symm
    obtain ⟨y, hy⟩ := lineQuot_invariant_mod_three R (E w) fun g => by
      obtain ⟨y, hy⟩ := hw g
      exact ⟨E y, by rw [← hE, ← map_sub, hy, map_smul]⟩
    refine h3 ⟨E.symm y, ?_⟩
    rw [← map_smul, ← hy, E.symm_apply_apply]
  · intro h3
    obtain ⟨a, ha⟩ := h3.exists_right_inv
    have hbij : Function.Bijective (spread R 3) := by
      constructor
      · refine spread_injective fun r hr => ?_
        push_cast at hr
        linear_combination a * hr - r * ha
      · intro y
        refine ⟨(line R 3).mkQ fun i => a * y.1 i, Subtype.ext (funext fun i => ?_)⟩
        rw [spread_mk, ← Finset.mul_sum, show ∑ i, y.1 i = 0 from y.2]
        push_cast
        linear_combination y.1 i * ha
    refine ⟨(LinearEquiv.ofBijective _ hbij).trans (hookEquiv R h).symm, fun g x => ?_⟩
    show (hookEquiv R h).symm (spread R 3 (lineQuotRep R 3 g x)) =
      spechtRepAt h g ((hookEquiv R h).symm (spread R 3 x))
    rw [LinearEquiv.symm_apply_eq, hookEquiv_equivariant, LinearEquiv.apply_symm_apply,
      spread_equivariant]

end Hook

end QOU.BraidKnot.SpechtHook
