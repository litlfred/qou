import HeckeTemperleyLieb.HeckeLanglandsDual

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The diagram fold of `H_{n+1}(q)` is conjugation by the half twist

For a family `g : ℕ → A` in a monoid that satisfies the braid relations
`g b g (b+1) g b = g (b+1) g b g (b+1)` and far commutation among its first `n`
letters, the Garside element `Δ_n` (the positive half twist) satisfies

  `Δ_n · g a = g (n - 1 - a) · Δ_n`  for `a < n`     (`garside_mul_gen`).

Only the braid and far-commutation relations are used; the quadratic relation is not.
On the corpus Iwahori–Hecke algebra `H = IwahoriHecke K q n` (generators `σ_0, …, σ_{n-1}`)
this gives, for every algebra map `θ` with `θ σ_i = σ_{n-1-i}` (the diagram fold;
that it is not parity is `prop:type-b-fold-not-parity`):

  `Δ · x = θ x · Δ`  for every `x ∈ H`               (`halfTwist_mul_eq_fold_mul`),

over any commutative ring `K` and any `q`, with no inverse taken. When `q` is a unit
`Δ` is a unit (`halfTwist_isUnit`), hence `θ` is the inner automorphism `x ↦ Δ x Δ⁻¹`, and an
element is `θ`-fixed exactly when it commutes with `Δ` (`fold_fixed_iff_commute`).
Also `Δ²` is central (`halfTwist_sq_commute`).

The same relation is proved on the Hecke tower as `garsideWord_mul_twGen` in
`mass-endomorphism/markov-trace-hecke-functional.lean`; the proof here is that argument,
stated for any braid family with the index bounds carried along.

-- Ref: [garside1969] Garside, "The braid group and other groups", Quart. J. Math. 20 (1969)
-/

namespace QOU.BraidsAndKnots.HalfTwist

/-! ## A braid family and its Garside element -/

section Monoid

variable {A : Type*} [Monoid A]

/-- The braid relations among the first `n` letters of `g`. -/
structure IsBraidFamily (n : ℕ) (g : ℕ → A) : Prop where
  braid : ∀ b, b + 1 < n → g b * g (b + 1) * g b = g (b + 1) * g b * g (b + 1)
  far : ∀ a b, a < n → b + 1 < a → g a * g b = g b * g a

/-- The word `g l₀ g l₁ ⋯`. -/
def word (g : ℕ → A) (l : List ℕ) : A := (l.map g).prod

/-- `Q_k = g 0 g 1 ⋯ g (k-1)`. -/
def rangeW (g : ℕ → A) (k : ℕ) : A := word g (List.range k)

/-- The Garside letter list: `[] `, then `[0, …, k] ++ list k`. -/
def garsideList : ℕ → List ℕ
  | 0 => []
  | k + 1 => List.range (k + 1) ++ garsideList k

/-- **The positive half twist** `Δ_k = Q_k Q_{k-1} ⋯ Q_1`. -/
def garside (g : ℕ → A) (k : ℕ) : A := word g (garsideList k)

variable {n : ℕ} {g : ℕ → A}

theorem word_cons (a : ℕ) (l : List ℕ) : word g (a :: l) = g a * word g l := by
  simp [word]

theorem rangeW_succ (k : ℕ) : rangeW g (k + 1) = rangeW g k * g k := by
  simp [rangeW, word, List.range_succ]

theorem garsideList_lt (k : ℕ) : ∀ b ∈ garsideList k, b < k := by
  induction k with
  | zero => simp [garsideList]
  | succ k ih =>
    intro b hb
    simp only [garsideList, List.mem_append, List.mem_range] at hb
    rcases hb with hb | hb
    · exact hb
    · exact Nat.lt_succ_of_lt (ih b hb)

theorem garside_succ (k : ℕ) : garside g (k + 1) = rangeW g (k + 1) * garside g k := by
  simp [garside, garsideList, rangeW, word, List.prod_append]

/-- A letter commutes with a word whose letters are all at least two below it. -/
theorem gen_comm_word_low (hg : IsBraidFamily n g) (a : ℕ) (ha : a < n) (l : List ℕ)
    (hl : ∀ b ∈ l, b + 1 < a) : g a * word g l = word g l * g a := by
  induction l with
  | nil => simp [word]
  | cons b l ih =>
    rw [word_cons, ← mul_assoc, hg.far a b ha (hl b (by simp)), mul_assoc,
      ih (fun c hc => hl c (List.mem_cons_of_mem _ hc)), ← mul_assoc]

/-- `Q_k g b = g (b+1) Q_k` for `b + 2 ≤ k ≤ n`. -/
theorem rangeW_mul_gen (hg : IsBraidFamily n g) (k b : ℕ) (hk : k ≤ n) (hb : b + 2 ≤ k) :
    rangeW g k * g b = g (b + 1) * rangeW g k := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [rangeW_succ]
    rcases Nat.lt_or_ge (b + 2) (k + 1) with hlt | hge
    · rw [mul_assoc, hg.far k b (by omega) (by omega), ← mul_assoc, ih (by omega) (by omega),
        mul_assoc]
    · obtain rfl : k = b + 1 := by omega
      have hc : g (b + 1) * rangeW g b = rangeW g b * g (b + 1) :=
        gen_comm_word_low hg (b + 1) (by omega) (List.range b) (fun c hc => by
          simp only [List.mem_range] at hc; omega)
      rw [rangeW_succ]
      calc rangeW g b * g b * g (b + 1) * g b
          = rangeW g b * (g b * g (b + 1) * g b) := by simp only [mul_assoc]
        _ = rangeW g b * (g (b + 1) * g b * g (b + 1)) := by rw [hg.braid b (by omega)]
        _ = (g (b + 1) * rangeW g b) * g b * g (b + 1) := by rw [hc]; simp only [mul_assoc]
        _ = g (b + 1) * (rangeW g b * g b * g (b + 1)) := by simp only [mul_assoc]

/-- The word form: `Q_k w = (w↑¹) Q_k` when every letter `b` of `w` has `b + 2 ≤ k ≤ n`. -/
theorem rangeW_mul_word (hg : IsBraidFamily n g) (k : ℕ) (hk : k ≤ n) (l : List ℕ)
    (hl : ∀ b ∈ l, b + 2 ≤ k) : rangeW g k * word g l = word g (l.map (· + 1)) * rangeW g k := by
  induction l with
  | nil => simp [word]
  | cons b l ih =>
    rw [word_cons, List.map_cons, word_cons, ← mul_assoc, rangeW_mul_gen hg k b hk (hl b (by simp)),
      mul_assoc, ih (fun c hc => hl c (List.mem_cons_of_mem _ hc)), mul_assoc]

/-- `Q_{m+1} Q_m g m = g 0 Q_{m+1} Q_m` for `m + 1 ≤ n`. -/
theorem rangeW_pair_mul_gen (hg : IsBraidFamily n g) (m : ℕ) (hm : m + 1 ≤ n) :
    rangeW g (m + 1) * rangeW g m * g m = g 0 * (rangeW g (m + 1) * rangeW g m) := by
  have hS : rangeW g (m + 1) * rangeW g m
      = word g ((List.range m).map (· + 1)) * rangeW g (m + 1) :=
    rangeW_mul_word hg (m + 1) hm (List.range m) (fun b hb => by
      simp only [List.mem_range] at hb; omega)
  have hQ : rangeW g (m + 1) = g 0 * word g ((List.range m).map (· + 1)) := by
    simp [rangeW, word, List.range_succ_eq_map]
  rw [mul_assoc, ← rangeW_succ, hS]
  conv_lhs => arg 1; rw [hQ]
  rw [mul_assoc]

/-- **Garside's relation**: `Δ_k g a = g (k - 1 - a) Δ_k` for `a < k ≤ n`. -/
theorem garside_mul_gen (hg : IsBraidFamily n g) (k a : ℕ) (hk : k ≤ n) (ha : a < k) :
    garside g k * g a = g (k - 1 - a) * garside g k := by
  induction k generalizing a with
  | zero => omega
  | succ k ih =>
    rw [garside_succ]
    rcases Nat.lt_or_ge a k with hlt | hge
    · rw [mul_assoc, ih a (by omega) hlt, ← mul_assoc,
        rangeW_mul_gen hg (k + 1) (k - 1 - a) hk (by omega), mul_assoc]
      congr 2
      omega
    · obtain rfl : a = k := by omega
      rw [show a + 1 - 1 - a = 0 by omega]
      cases a with
      | zero => simp [garside, garsideList, rangeW, word]
      | succ m =>
        have hc : g (m + 1) * garside g m = garside g m * g (m + 1) :=
          gen_comm_word_low hg (m + 1) (by omega) (garsideList m) (fun c hc => by
            have := garsideList_lt m c hc; omega)
        rw [garside_succ]
        calc rangeW g (m + 1 + 1) * (rangeW g (m + 1) * garside g m) * g (m + 1)
            = rangeW g (m + 1 + 1) * rangeW g (m + 1) * g (m + 1) * garside g m := by
              rw [mul_assoc, mul_assoc, ← hc]; simp only [mul_assoc]
          _ = g 0 * (rangeW g (m + 1 + 1) * (rangeW g (m + 1) * garside g m)) := by
              rw [rangeW_pair_mul_gen hg (m + 1) hk]; simp only [mul_assoc]

end Monoid

/-! ## On the corpus Hecke algebra -/

section Hecke

open QOU.Hecke QOU.Hecke.IwahoriHecke

variable (K : Type*) [CommRing K] (q : K) (n : ℕ)

/-- The generators of `IwahoriHecke K q n` indexed by `ℕ` (`1` past the last one). -/
def gen (a : ℕ) : IwahoriHecke K q n := if h : a < n then σ K q n ⟨a, h⟩ else 1

theorem gen_of_lt (i : Fin n) : gen K q n i = σ K q n i := by
  simp [gen, i.isLt]

theorem isBraidFamily_gen : IsBraidFamily n (gen K q n) where
  braid b hb := by
    have h := σ_braid K q n ⟨b, by omega⟩ hb
    simpa [gen, show b < n by omega, hb] using h
  far a b ha hab := by
    have h := σ_commute K q n ⟨a, ha⟩ ⟨b, by omega⟩ (by simp; omega)
    simpa [gen, ha, show b < n by omega] using h

/-- **The half twist** `Δ ∈ H`, the Garside element on `σ_0, …, σ_{n-1}`. -/
def halfTwist : IwahoriHecke K q n := garside (gen K q n) n

theorem halfTwist_mul_σ (i : Fin n) :
    halfTwist K q n * σ K q n i = σ K q n i.rev * halfTwist K q n := by
  have h := garside_mul_gen (isBraidFamily_gen K q n) n i le_rfl i.isLt
  rw [gen_of_lt] at h
  have e : n - 1 - (i : ℕ) = (i.rev : ℕ) := by simp [Fin.val_rev]; omega
  rw [e, gen_of_lt] at h
  exact h

/-- **The fold is intertwined by the half twist.** For every algebra map `θ` of `H` with
`θ σ_i = σ_{n-1-i}`, `Δ · x = θ x · Δ` for all `x`. Any commutative ring, any `q`. -/
theorem halfTwist_mul_eq_fold_mul (θ : IwahoriHecke K q n →ₐ[K] IwahoriHecke K q n)
    (hθ : ∀ i, θ (σ K q n i) = σ K q n i.rev) (x : IwahoriHecke K q n) :
    halfTwist K q n * x = θ x * halfTwist K q n := by
  obtain ⟨a, rfl⟩ := RingQuot.mkAlgHom_surjective K (HeckeRel K q n) x
  induction a using FreeAlgebra.induction with
  | grade0 r =>
    have h1 : θ (algebraMap K (IwahoriHecke K q n) r) = algebraMap K _ r := θ.commutes r
    rw [AlgHom.commutes]
    exact (Algebra.commutes r (halfTwist K q n)).symm.trans
      (congrArg (· * halfTwist K q n) h1.symm)
  | grade1 i =>
    have e : RingQuot.mkAlgHom K (HeckeRel K q n) (FreeAlgebra.ι K i) = σ K q n i := rfl
    rw [e, hθ, halfTwist_mul_σ]
  | mul a b ha hb =>
    rw [map_mul, map_mul, ← mul_assoc, ha, mul_assoc, hb, ← mul_assoc]
  | add a b ha hb =>
    rw [map_add, map_add, mul_add, ha, hb, add_mul]

/-- `Δ²` is central. -/
theorem halfTwist_sq_commute (θ : IwahoriHecke K q n →ₐ[K] IwahoriHecke K q n)
    (hθ : ∀ i, θ (σ K q n i) = σ K q n i.rev) (x : IwahoriHecke K q n) :
    halfTwist K q n * halfTwist K q n * x = x * (halfTwist K q n * halfTwist K q n) := by
  have hinv : ∀ y, θ (θ y) = y := by
    have hc : θ.comp θ = AlgHom.id K _ := algHom_ext fun i => by simp [hθ, Fin.rev_rev]
    exact fun y => congrArg (fun f : IwahoriHecke K q n →ₐ[K] IwahoriHecke K q n => f y) hc
  calc halfTwist K q n * halfTwist K q n * x
      = halfTwist K q n * (θ x * halfTwist K q n) := by
        rw [mul_assoc, halfTwist_mul_eq_fold_mul K q n θ hθ x]
    _ = θ (θ x) * halfTwist K q n * halfTwist K q n := by
        rw [← mul_assoc, halfTwist_mul_eq_fold_mul K q n θ hθ (θ x)]
    _ = x * (halfTwist K q n * halfTwist K q n) := by rw [hinv, mul_assoc]

/-- When `q` is a unit, every generator is a unit, hence so is `Δ`. -/
theorem halfTwist_isUnit [Invertible q] : IsUnit (halfTwist K q n) := by
  unfold halfTwist garside word
  apply List.prod_isUnit
  intro y hy
  obtain ⟨a, -, rfl⟩ := List.mem_map.mp hy
  by_cases h : a < n
  · rw [show gen K q n a = σ K q n ⟨a, h⟩ from gen_of_lt K q n ⟨a, h⟩]
    exact isUnit_σ K q n _
  · simp [gen, h]

/-- **Fixed by the fold ⟺ commutes with the half twist** (for `q` a unit). The
`θ`-fixed part of `H` is the centraliser of `Δ`. -/
theorem fold_fixed_iff_commute [Invertible q]
    (θ : IwahoriHecke K q n →ₐ[K] IwahoriHecke K q n)
    (hθ : ∀ i, θ (σ K q n i) = σ K q n i.rev) (x : IwahoriHecke K q n) :
    θ x = x ↔ halfTwist K q n * x = x * halfTwist K q n := by
  rw [halfTwist_mul_eq_fold_mul K q n θ hθ]
  obtain ⟨u, hu⟩ := halfTwist_isUnit K q n
  rw [← hu]
  exact ⟨fun h => by rw [h], fun h => u.mul_left_inj.mp h⟩

/-- **Complete package for `prop:type-b-folding-half-twist`** (`qou-96s3`):
1. `Δ σ_a = σ_{n-1-a} Δ` for every `a < n` (`halfTwist_mul_σ`);
2. For every diagram-fold algebra map `θ` with `θ(σ_i) = σ_{n-1-i}`, `Δ x = θ(x) Δ` for all `x ∈ H`
   (`halfTwist_mul_eq_fold_mul`) and `Δ²` is central (`halfTwist_sq_commute`);
3. If `q` is invertible, `Δ` is a unit (`halfTwist_isUnit`), `θ(x) = Δ x Δ⁻¹`, and
   `θ(x) = x ↔ x Δ = Δ x` (`fold_fixed_iff_commute`). -/
theorem halfTwist_folding_complete :
    ((∀ i : Fin n, halfTwist K q n * σ K q n i = σ K q n i.rev * halfTwist K q n) ∧
      (∀ (a : ℕ) (ha : a < n),
        halfTwist K q n * σ K q n ⟨a, ha⟩ = σ K q n ⟨n - 1 - a, by omega⟩ * halfTwist K q n)) ∧
    (∀ (θ : IwahoriHecke K q n →ₐ[K] IwahoriHecke K q n),
      (∀ i : Fin n, θ (σ K q n i) = σ K q n i.rev) →
      (∀ x : IwahoriHecke K q n, halfTwist K q n * x = θ x * halfTwist K q n) ∧
      (∀ x : IwahoriHecke K q n,
        halfTwist K q n * halfTwist K q n * x = x * (halfTwist K q n * halfTwist K q n))) ∧
    (∀ [Invertible q],
      IsUnit (halfTwist K q n) ∧
      ∃ u : (IwahoriHecke K q n)ˣ,
        (u : IwahoriHecke K q n) = halfTwist K q n ∧
        ∀ (θ : IwahoriHecke K q n →ₐ[K] IwahoriHecke K q n),
          (∀ i : Fin n, θ (σ K q n i) = σ K q n i.rev) →
          (∀ x : IwahoriHecke K q n,
            θ x = (u : IwahoriHecke K q n) * x * ((u⁻¹ : (IwahoriHecke K q n)ˣ) : IwahoriHecke K q n)) ∧
          (∀ x : IwahoriHecke K q n,
            θ x = x ↔ x * halfTwist K q n = halfTwist K q n * x)) := by
  refine ⟨⟨halfTwist_mul_σ K q n, fun a ha => ?_⟩,
    fun θ hθ => ⟨halfTwist_mul_eq_fold_mul K q n θ hθ, halfTwist_sq_commute K q n θ hθ⟩,
    fun [_] => ⟨halfTwist_isUnit K q n, ?_⟩⟩
  · have h := halfTwist_mul_σ K q n ⟨a, ha⟩
    have hrev : (⟨a, ha⟩ : Fin n).rev = ⟨n - 1 - a, by omega⟩ := by
      ext; simp [Fin.val_rev]; omega
    rwa [hrev] at h
  · obtain ⟨u, hu⟩ := halfTwist_isUnit K q n
    refine ⟨u, hu, fun θ hθ => ⟨fun x => ?_, fun x => ?_⟩⟩
    · have hm := halfTwist_mul_eq_fold_mul K q n θ hθ x
      rw [← hu] at hm
      calc θ x = θ x * (u : IwahoriHecke K q n) * ((u⁻¹ : (IwahoriHecke K q n)ˣ) : IwahoriHecke K q n) := by
            rw [mul_assoc, Units.mul_inv, mul_one]
        _ = (u : IwahoriHecke K q n) * x * ((u⁻¹ : (IwahoriHecke K q n)ˣ) : IwahoriHecke K q n) := by
            rw [hm]
    · exact (fold_fixed_iff_commute K q n θ hθ x).trans eq_comm

end Hecke

end QOU.BraidsAndKnots.HalfTwist
