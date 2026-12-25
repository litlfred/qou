import Mathlib.RingTheory.PowerSeries.Order
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.Localization.Integer
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Data.Int.Interval

/-!
# Elimination for proper q-hypergeometric terms, by counting

Let `s` be a unit of a field `K` and let `f` be a function of `x ∈ ℤ^σ`, `σ` finite, that is a
proper q-hypergeometric term. Fix a variable `x₀`. Then there is a nonzero family `c_{a,b}` with

  `Σ_{a,b} c_{a,b} · s^{κ a x₀} · f(x + b) = 0` for every `x`,

a recurrence whose coefficients do not contain the other variables (`IsProper.elimination`).

The proof counts dimensions. For `0 ≤ a, b_i ≤ H` there are `(H+1)^{|σ|+1}` functions
`s^{κ a x₀} f(x + b)`. For a hypergeometric term they all are `g(x)` times a combination of the
monomials `s^{c·x}` with `|c_i| ≤ C(H+1)`, for one function `g`, and there are only
`O(H^{|σ|})` of those monomials. So for large `H` there is a linear relation.

**Terms with zeros.** A term such as `1/(q;q)_m`, read as `0` for `m < 0`, or a step function, has no
such common factor `g`. It is the value at `ε = 0` of a term over `K⟦ε⟧` that has one. The relation is
found over `K⟦ε⟧`, divided by the highest possible power of `ε`, and then taken at `ε = 0`. So the
definition `IsProper f` asks for a deformation of `f` over `K⟦ε⟧`.

## Base ring (§7c)

A field `K` (the count needs dimensions); the deformation parameter is the variable of `K⟦X⟧`.

-- Ref: [garoufalidis-le-2005] Garoufalidis, Lê, "The colored Jones function is q-holonomic", §2
-- Ref: [wilf-zeilberger-1992] Wilf, Zeilberger, "An algorithmic proof theory for hypergeometric
--   (ordinary and "q") multisum/integral identities", Invent. Math. 108 (1992)
-/

set_option autoImplicit false

open PowerSeries

namespace QHolonomic

variable {K : Type*} [Field K] {σ : Type*} [Fintype σ]

/-- The field of fractions of `K⟦ε⟧`. -/
abbrev Fr (K : Type*) [Field K] := FractionRing K⟦X⟧

/-- The monomial `x ↦ s^{c·x}`. -/
noncomputable def mon (s : K) (c : σ → ℤ) (x : σ → ℤ) : Fr K :=
  algebraMap K⟦X⟧ (Fr K) (C (s ^ (∑ i, c i * x i)))

/-- The span of the monomials with exponents at most `D` in absolute value. -/
noncomputable def box (σ : Type*) [Fintype σ] (s : K) (D : ℕ) : Submodule (Fr K) ((σ → ℤ) → Fr K) :=
  Submodule.span (Fr K) (mon s '' {c | ∀ i, |c i| ≤ D})

lemma mon_add {s : K} (hs : s ≠ 0) (c c' : σ → ℤ) : mon s (c + c') = mon s c * mon s c' := by
  funext x
  simp only [mon, Pi.mul_apply, ← map_mul, ← zpow_add₀ hs, ← Finset.sum_add_distrib, Pi.add_apply,
    add_mul]

lemma mon_zero (s : K) : mon s (0 : σ → ℤ) = 1 := by
  funext x; simp [mon]

lemma mon_mem_box (s : K) {c : σ → ℤ} {D : ℕ} (h : ∀ i, |c i| ≤ D) : mon s c ∈ box σ s D :=
  Submodule.subset_span ⟨c, h, rfl⟩

lemma box_mono (s : K) {D D' : ℕ} (h : D ≤ D') : box σ s D ≤ box σ s D' :=
  Submodule.span_mono (Set.image_mono fun _ hc i => (hc i).trans (by exact_mod_cast h))

lemma one_mem_box (s : K) (D : ℕ) : (1 : (σ → ℤ) → Fr K) ∈ box σ s D := by
  rw [← mon_zero s]; exact mon_mem_box s fun i => by simp

lemma mul_mem_box {s : K} (hs : s ≠ 0) {D D' : ℕ} {p p' : (σ → ℤ) → Fr K} (h : p ∈ box σ s D)
    (h' : p' ∈ box σ s D') : p * p' ∈ box σ s (D + D') := by
  have := Submodule.mul_mem_mul h h'
  rw [box, box, Submodule.span_mul_span] at this
  refine Submodule.span_mono ?_ this
  rintro _ ⟨_, ⟨c, hc, rfl⟩, _, ⟨c', hc', rfl⟩, rfl⟩
  refine ⟨c + c', fun i => ?_, mon_add hs c c'⟩
  push_cast
  exact (abs_add_le _ _).trans (add_le_add (hc i) (hc' i))

lemma prod_mem_box {s : K} (hs : s ≠ 0) {D : ℕ} (n : ℕ) (p : ℕ → (σ → ℤ) → Fr K)
    (h : ∀ j < n, p j ∈ box σ s D) : ∏ j ∈ Finset.range n, p j ∈ box σ s (n * D) := by
  induction n with
  | zero => exact one_mem_box s _
  | succ n ih =>
    rw [Finset.prod_range_succ, Nat.succ_mul]
    exact mul_mem_box hs (ih fun j hj => h j (hj.trans (Nat.lt_succ_self n)))
      (h n (Nat.lt_succ_self n))

/-- The span has dimension at most `(2D+1)^{|σ|}`. -/
lemma finrank_box_le [DecidableEq σ] (s : K) (D : ℕ) :
    Module.Finite (Fr K) (box σ s D) ∧
      Module.finrank (Fr K) (box σ s D) ≤ (2 * D + 1) ^ Fintype.card σ := by
  let B : Finset (σ → ℤ) := Fintype.piFinset fun _ => Finset.Icc (-(D : ℤ)) D
  have e : mon s '' {c : σ → ℤ | ∀ i, |c i| ≤ D} = Set.range fun c : B => mon s c.1 := by
    rw [Set.image_eq_range]
    ext p
    simp [B, abs_le]
  rw [box, e]
  refine ⟨Module.Finite.span_of_finite _ (Set.finite_range _),
    (finrank_range_le_card (R := Fr K) fun c : B => mon s c.1).trans (le_of_eq ?_)⟩
  simp only [B, Fintype.card_coe, Fintype.card_piFinset, Int.card_Icc, Finset.prod_const,
    Finset.card_univ]
  congr 1
  omega

/-- A deformation `T` of a term: for every `H`, the shifts of `T` by `b ∈ [0, H]^σ` are one function
`g` times combinations of monomials with exponents at most `C(H + 1)`. -/
def Uniform (s : K) (T : (σ → ℤ) → K⟦X⟧) : Prop :=
  ∃ D : ℕ, ∀ H : ℕ, ∃ g : (σ → ℤ) → Fr K, ∀ b : σ → ℤ, (∀ i, 0 ≤ b i ∧ b i ≤ H) →
    ∃ p ∈ box σ s (D * (H + 1)), ∀ x, algebraMap K⟦X⟧ (Fr K) (T (x + b)) = g x * p x

/-- **Proper q-hypergeometric terms**, with their zeros: the values at `ε = 0` of uniform terms. -/
def IsProper (s : K) (f : (σ → ℤ) → K) : Prop :=
  ∃ T : (σ → ℤ) → K⟦X⟧, Uniform s T ∧ ∀ x, constantCoeff (T x) = f x

lemma Uniform.mul {s : K} (hs : s ≠ 0) {T T' : (σ → ℤ) → K⟦X⟧} (h : Uniform s T)
    (h' : Uniform s T') : Uniform s (T * T') := by
  obtain ⟨D, h⟩ := h
  obtain ⟨D', h'⟩ := h'
  refine ⟨D + D', fun H => ?_⟩
  obtain ⟨g, hg⟩ := h H
  obtain ⟨g', hg'⟩ := h' H
  refine ⟨g * g', fun b hb => ?_⟩
  obtain ⟨p, hp, e⟩ := hg b hb
  obtain ⟨p', hp', e'⟩ := hg' b hb
  refine ⟨p * p', by rw [add_mul]; exact mul_mem_box hs hp hp', fun x => ?_⟩
  rw [Pi.mul_apply, map_mul, e, e', Pi.mul_apply, Pi.mul_apply]
  ring

lemma IsProper.mul {s : K} (hs : s ≠ 0) {f f' : (σ → ℤ) → K} (h : IsProper s f)
    (h' : IsProper s f') : IsProper s (fun x => f x * f' x) := by
  obtain ⟨T, hT, e⟩ := h
  obtain ⟨T', hT', e'⟩ := h'
  exact ⟨T * T', hT.mul hs hT', fun x => by rw [Pi.mul_apply, map_mul, e, e']⟩

lemma isProper_const (s c : K) : IsProper s (fun _ : σ → ℤ => c) :=
  ⟨fun _ => C c, ⟨0, fun _ => ⟨fun _ => algebraMap _ _ (C c), fun _ _ =>
    ⟨1, one_mem_box s _, fun _ => (mul_one _).symm⟩⟩⟩, fun _ => constantCoeff_C c⟩

lemma isProper_multiset_prod {s : K} (hs : s ≠ 0) {J : Type*} (m : Multiset J)
    (f : J → (σ → ℤ) → K) (h : ∀ j ∈ m, IsProper s (f j)) :
    IsProper s fun x => (m.map fun j => f j x).prod := by
  induction m using Multiset.induction_on with
  | empty => simpa using isProper_const s 1
  | cons a m ih =>
    simp only [Multiset.map_cons, Multiset.prod_cons]
    exact (h a (Multiset.mem_cons_self a m)).mul hs
      (ih fun j hj => h j (Multiset.mem_cons_of_mem hj))

/-! ### First-order sequences of linear forms are proper -/

/-- `φ` satisfies `P(s^m) φ(m+1) = Q(s^m) φ(m)` over `K⟦ε⟧`, and `P(s^m)` is never `0`. -/
structure FirstOrder (s : K) (φ : ℤ → K⟦X⟧) : Type _ where
  P : Polynomial K⟦X⟧
  Q : Polynomial K⟦X⟧
  rec' : ∀ m : ℤ, P.eval (C (s ^ m)) * φ (m + 1) = Q.eval (C (s ^ m)) * φ m
  ne : ∀ m : ℤ, P.eval (C (s ^ m)) ≠ 0

/-- Evaluation of a polynomial at `s^{λ·x + a}` is a combination of monomials. -/
lemma eval_mem_box {s : K} (hs : s ≠ 0) (R : Polynomial K⟦X⟧) (l : σ → ℤ) (a : ℤ) {D Λ : ℕ}
    (hD : R.natDegree ≤ D) (hΛ : ∀ i, |l i| ≤ Λ) :
    (fun x : σ → ℤ => algebraMap K⟦X⟧ (Fr K) (R.eval (C (s ^ (∑ i, l i * x i + a)))))
      ∈ box σ s (D * Λ) := by
  have e : (fun x : σ → ℤ => algebraMap K⟦X⟧ (Fr K) (R.eval (C (s ^ (∑ i, l i * x i + a)))))
      = ∑ k ∈ Finset.range (R.natDegree + 1),
        (algebraMap K⟦X⟧ (Fr K) (R.coeff k * C (s ^ (a * k)))) • mon s (fun i => k * l i) := by
    funext x
    rw [Polynomial.eval_eq_sum_range, map_sum, Finset.sum_apply]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Pi.smul_apply, smul_eq_mul, mon, ← map_mul, mul_assoc, ← map_mul, ← map_pow,
      ← zpow_natCast, ← zpow_mul, ← zpow_add₀ hs]
    congr 4
    simp only [mul_assoc, ← Finset.mul_sum]
    ring
  rw [e]
  refine Submodule.sum_mem _ fun k hk => Submodule.smul_mem _ _ (mon_mem_box s fun i => ?_)
  rw [abs_mul, Nat.abs_cast]
  push_cast
  exact mul_le_mul (by exact_mod_cast (Nat.lt_succ_iff.1 (Finset.mem_range.1 hk)).trans hD) (hΛ i)
    (abs_nonneg _) (by positivity)

lemma FirstOrder.iterate {s : K} {φ : ℤ → K⟦X⟧} (h : FirstOrder s φ) (m : ℤ) (j : ℕ) :
    (∏ i ∈ Finset.range j, h.P.eval (C (s ^ (m + i)))) * φ (m + j)
      = (∏ i ∈ Finset.range j, h.Q.eval (C (s ^ (m + i)))) * φ m := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Finset.prod_range_succ, Finset.prod_range_succ, mul_assoc, Nat.cast_succ, ← add_assoc,
      h.rec', mul_left_comm, ih]
    ring

/-- **A first-order sequence evaluated at an affine integer form is uniform.** -/
theorem FirstOrder.uniform {s : K} (hs : s ≠ 0) {φ : ℤ → K⟦X⟧} (h : FirstOrder s φ) (l : σ → ℤ)
    (a : ℤ) : Uniform s fun x => φ (∑ i, l i * x i + a) := by
  obtain ⟨Λ, hΛ⟩ : ∃ Λ : ℕ, (Λ : ℤ) = ∑ i, |l i| :=
    ⟨(∑ i, |l i|).toNat, Int.toNat_of_nonneg (Finset.sum_nonneg fun i _ => abs_nonneg _)⟩
  have hl : ∀ i, |l i| ≤ Λ := fun i => by
    rw [hΛ]
    exact Finset.single_le_sum (f := fun i => |l i|) (fun i _ => abs_nonneg _) (Finset.mem_univ i)
  set D := max h.P.natDegree h.Q.natDegree
  refine ⟨2 * Λ * (D * Λ), fun H => ?_⟩
  set n := 2 * (Λ * H)
  let m : (σ → ℤ) → ℤ := fun x => ∑ i, l i * x i + (a - (Λ * H : ℕ))
  have hne : ∀ x, algebraMap K⟦X⟧ (Fr K) (∏ i ∈ Finset.range n, h.P.eval (C (s ^ (m x + i)))) ≠ 0 :=
    fun x h0 => Finset.prod_ne_zero_iff.2 (fun i _ => h.ne _)
      ((map_eq_zero_iff _ (IsFractionRing.injective K⟦X⟧ (Fr K))).1 h0)
  refine ⟨fun x => algebraMap _ _ (φ (m x)) *
    (algebraMap _ _ (∏ i ∈ Finset.range n, h.P.eval (C (s ^ (m x + i)))))⁻¹, fun b hb => ?_⟩
  have hδ : |∑ i, l i * b i| ≤ (Λ * H : ℕ) := by
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    push_cast
    rw [hΛ, Finset.sum_mul]
    refine Finset.sum_le_sum fun i _ => ?_
    rw [abs_mul, abs_of_nonneg (hb i).1]
    exact mul_le_mul_of_nonneg_left (hb i).2 (abs_nonneg _)
  obtain ⟨j, hj⟩ : ∃ j : ℕ, (j : ℤ) = ∑ i, l i * b i + (Λ * H : ℕ) :=
    ⟨(∑ i, l i * b i + (Λ * H : ℕ)).toNat, Int.toNat_of_nonneg (by linarith [(abs_le.1 hδ).1])⟩
  have hjn : j ≤ n := by have := (abs_le.1 hδ).2; omega
  refine ⟨fun x => algebraMap _ _ (∏ i ∈ Finset.range n,
      if i < j then h.Q.eval (C (s ^ (m x + i))) else h.P.eval (C (s ^ (m x + i)))), ?_, fun x => ?_⟩
  · have hp := prod_mem_box hs (D := D * Λ) n (fun i x => algebraMap _ _
      (if i < j then h.Q.eval (C (s ^ (m x + i))) else h.P.eval (C (s ^ (m x + i))))) fun i _ => by
        by_cases hij : i < j
        · simp only [if_pos hij, m, add_assoc]
          exact eval_mem_box hs _ l _ (le_max_right _ _) hl
        · simp only [if_neg hij, m, add_assoc]
          exact eval_mem_box hs _ l _ (le_max_left _ _) hl
    have e : (∏ i ∈ Finset.range n, fun x => algebraMap K⟦X⟧ (Fr K)
        (if i < j then h.Q.eval (C (s ^ (m x + i))) else h.P.eval (C (s ^ (m x + i)))))
        = fun x => algebraMap _ _ (∏ i ∈ Finset.range n,
          if i < j then h.Q.eval (C (s ^ (m x + i))) else h.P.eval (C (s ^ (m x + i)))) := by
      funext x; rw [Finset.prod_apply, map_prod]
    rw [← e]
    refine box_mono s ?_ hp
    calc n * (D * Λ) = 2 * Λ * (D * Λ) * H := by simp only [n]; ring
      _ ≤ _ := Nat.mul_le_mul_left _ (Nat.le_succ H)
  · have hx : ∑ i, l i * (x + b) i + a = m x + j := by
      simp only [m, Pi.add_apply, mul_add, Finset.sum_add_distrib, hj]; ring
    have key : (∏ i ∈ Finset.range n, h.P.eval (C (s ^ (m x + i)))) * φ (m x + j)
        = φ (m x) * ∏ i ∈ Finset.range n,
          if i < j then h.Q.eval (C (s ^ (m x + i))) else h.P.eval (C (s ^ (m x + i))) := by
      have h1 : ∏ i ∈ Finset.range j,
          (if i < j then h.Q.eval (C (s ^ (m x + i))) else h.P.eval (C (s ^ (m x + i))))
            = ∏ i ∈ Finset.range j, h.Q.eval (C (s ^ (m x + i))) :=
        Finset.prod_congr rfl fun i hi => if_pos (Finset.mem_range.1 hi)
      have h2 : ∏ i ∈ Finset.Ico j n,
          (if i < j then h.Q.eval (C (s ^ (m x + i))) else h.P.eval (C (s ^ (m x + i))))
            = ∏ i ∈ Finset.Ico j n, h.P.eval (C (s ^ (m x + i))) :=
        Finset.prod_congr rfl fun i hi => if_neg (not_lt.2 (Finset.mem_Ico.1 hi).1)
      rw [← Finset.prod_range_mul_prod_Ico _ hjn, ← Finset.prod_range_mul_prod_Ico _ hjn, h1, h2,
        mul_right_comm, h.iterate]
      ring
    change algebraMap _ _ (φ _) = _
    rw [hx, mul_assoc, mul_left_comm, ← map_mul, ← key, map_mul, ← mul_assoc, inv_mul_cancel₀ (hne x),
      one_mul]

theorem FirstOrder.isProper {s : K} (hs : s ≠ 0) {φ : ℤ → K⟦X⟧} (h : FirstOrder s φ) (l : σ → ℤ)
    (a : ℤ) : IsProper s fun x => constantCoeff (φ (∑ i, l i * x i + a)) :=
  ⟨_, h.uniform hs l a, fun _ => rfl⟩

/-! ### The count -/

/-- Division by the highest common power of `ε`. -/
lemma exists_primitive {J : Type*} (v : J → K⟦X⟧) (hv : v ≠ 0) :
    ∃ (m : ℕ) (w : J → K⟦X⟧), (∀ j, v j = X ^ m * w j) ∧ ∃ j, constantCoeff (w j) ≠ 0 := by
  have hex : ∃ m, ∃ j, coeff m (v j) ≠ 0 := by
    by_contra hn
    push_neg at hn
    exact hv (funext fun j => PowerSeries.ext fun m => by rw [hn m j]; simp)
  obtain ⟨m, ⟨j, hj⟩, hmin⟩ :=
    (wellFounded_lt (α := ℕ)).has_min {m | ∃ j, coeff m (v j) ≠ 0} hex
  have hdvd : ∀ j, X ^ m ∣ v j := fun j => X_pow_dvd_iff.2 fun k hk => by
    by_contra h0
    exact hmin k ⟨j, h0⟩ hk
  choose w hw using hdvd
  refine ⟨_, w, hw, j, fun h0 => hj ?_⟩
  rw [hw j]
  have := coeff_X_pow_mul (w j) m 0
  rw [zero_add] at this
  rw [this, coeff_zero_eq_constantCoeff_apply, h0]

/-- **Elimination.** A proper term satisfies a nonzero recurrence whose coefficients contain only
the variable `x i₀`, through powers of `s^{κ x_{i₀}}`. -/
theorem IsProper.elimination [DecidableEq σ] {s : K} (hs : s ≠ 0) {f : (σ → ℤ) → K}
    (hf : IsProper s f) (i₀ : σ) (κ : ℤ) :
    ∃ (H : ℕ) (c : Fin (H + 1) × (σ → Fin (H + 1)) → K), c ≠ 0 ∧
      ∀ x : σ → ℤ, ∑ j, c j * (s ^ (κ * x i₀)) ^ (j.1 : ℕ) * f (fun i => x i + (j.2 i : ℕ)) = 0 := by
  obtain ⟨T, ⟨D, hT⟩, hTf⟩ := hf
  set D' := D + κ.natAbs
  set H := (2 * D' + 1) ^ Fintype.card σ
  obtain ⟨g, hg⟩ := hT H
  let J := Fin (H + 1) × (σ → Fin (H + 1))
  have hb : ∀ j : J, ∀ i, (0 : ℤ) ≤ ((j.2 i : ℕ) : ℤ) ∧ ((j.2 i : ℕ) : ℤ) ≤ H := fun j i =>
    ⟨by positivity, by exact_mod_cast Nat.lt_succ_iff.1 (j.2 i).2⟩
  choose p hp e using fun j : J => hg (fun i => ((j.2 i : ℕ) : ℤ)) (hb j)
  let P : J → box σ s (D' * (H + 1)) := fun j =>
    ⟨mon s (Pi.single i₀ (κ * (j.1 : ℕ))) * p j, by
      have h1 : mon s (Pi.single i₀ (κ * ((j.1 : ℕ) : ℤ))) ∈ box σ s (κ.natAbs * (H + 1)) := by
        refine mon_mem_box s fun i => ?_
        by_cases hi : i = i₀
        · subst hi
          rw [Pi.single_eq_same, abs_mul, Nat.abs_cast, Int.abs_eq_natAbs]
          push_cast
          exact mul_le_mul_of_nonneg_left (by exact_mod_cast j.1.2.le) (by positivity)
        · rw [Pi.single_eq_of_ne hi, abs_zero]; positivity
      have := mul_mem_box hs h1 (hp j)
      rwa [← add_mul, add_comm κ.natAbs D] at this⟩
  obtain ⟨hfin, hdim⟩ := finrank_box_le (σ := σ) s (D' * (H + 1))
  have hlt : Module.finrank (Fr K) (box σ s (D' * (H + 1))) < Fintype.card J := by
    refine hdim.trans_lt ?_
    rw [Fintype.card_prod, Fintype.card_fun, Fintype.card_fin]
    calc (2 * (D' * (H + 1)) + 1) ^ Fintype.card σ
        ≤ ((2 * D' + 1) * (H + 1)) ^ Fintype.card σ := Nat.pow_le_pow_left (by nlinarith) _
      _ = H * (H + 1) ^ Fintype.card σ := by rw [mul_pow]
      _ < (H + 1) * (H + 1) ^ Fintype.card σ :=
        Nat.mul_lt_mul_of_pos_right (Nat.lt_succ_self H) (by positivity)
  have hdep : ¬ LinearIndependent (Fr K) P := fun h =>
    absurd h.fintype_card_le_finrank (not_le.2 hlt)
  obtain ⟨u, hu, j₀, hj₀⟩ := Fintype.not_linearIndependent_iff.1 hdep
  obtain ⟨⟨b, hb0⟩, hint⟩ :=
    IsLocalization.exist_integer_multiples (nonZeroDivisors K⟦X⟧) Finset.univ u
  choose v hv using fun j => hint j (Finset.mem_univ j)
  have hv0 : v ≠ 0 := by
    intro h0
    have := hv j₀
    rw [h0, Pi.zero_apply, map_zero] at this
    rcases eq_zero_or_eq_zero_of_smul_eq_zero this.symm with h | h
    · exact nonZeroDivisors.ne_zero hb0 h
    · exact hj₀ h
  have hrel : ∀ x : σ → ℤ, ∑ j, v j * (C (s ^ (κ * x i₀)) ^ (j.1 : ℕ) * T (fun i => x i + (j.2 i : ℕ)))
      = 0 := by
    intro x
    apply IsFractionRing.injective K⟦X⟧ (Fr K)
    have h1 := congrFun (congrArg Subtype.val hu) x
    simp only [Submodule.coe_sum, Submodule.coe_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
      Submodule.coe_zero, Pi.zero_apply] at h1
    rw [map_zero, map_sum, ← mul_zero (algebraMap K⟦X⟧ (Fr K) b * g x), ← h1, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    have hv' : algebraMap K⟦X⟧ (Fr K) (v j) = algebraMap K⟦X⟧ (Fr K) b * u j :=
      (hv j).trans (Algebra.smul_def _ _)
    have hm : mon s (Pi.single i₀ (κ * ((j.1 : ℕ) : ℤ))) x
        = algebraMap K⟦X⟧ (Fr K) (C (s ^ (κ * x i₀)) ^ (j.1 : ℕ)) := by
      rw [mon, ← map_pow, ← zpow_natCast, ← zpow_mul,
        Finset.sum_eq_single i₀ (fun i _ hi => by rw [Pi.single_eq_of_ne hi, zero_mul])
          (fun h => absurd (Finset.mem_univ _) h), Pi.single_eq_same]
      congr 3; ring
    have ht := e j x
    change algebraMap _ _ (T (fun i => x i + (j.2 i : ℕ))) = _ at ht
    change _ = algebraMap K⟦X⟧ (Fr K) b * g x
      * (u j * (mon s (Pi.single i₀ (κ * ((j.1 : ℕ) : ℤ))) x * p j x))
    rw [map_mul, map_mul, hv', ht, hm]
    ring
  obtain ⟨m, w, hw, j₁, hj₁⟩ := exists_primitive v hv0
  refine ⟨H, fun j => constantCoeff (w j), fun h0 => hj₁ (congrFun h0 j₁), fun x => ?_⟩
  have h2 : ∑ j, w j * (C (s ^ (κ * x i₀)) ^ (j.1 : ℕ) * T (fun i => x i + (j.2 i : ℕ))) = 0 := by
    refine (mul_eq_zero.1 ?_).resolve_left (pow_ne_zero m X_ne_zero)
    rw [Finset.mul_sum, ← hrel x]
    exact Finset.sum_congr rfl fun j _ => by rw [hw j, mul_assoc]
  have h3 := congrArg constantCoeff h2
  rw [map_sum, map_zero] at h3
  rw [← h3]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [map_mul, map_mul, map_pow, constantCoeff_C, hTf, mul_assoc]

end QHolonomic
