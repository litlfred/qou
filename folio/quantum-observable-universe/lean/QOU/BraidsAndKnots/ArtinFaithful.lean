import QOU.BraidsAndKnots.ArtinRepresentation
import HeckeTemperleyLieb.MarkovMoveInvariance
import Mathlib.GroupTheory.FreeGroup.Reduce

set_option autoImplicit false

/-!
# Artin's theorem: the braid group acts faithfully on the free group

`artinRep n : B_{n+1} → Aut(F_{n+1})` is injective for every `n` (`artinRep_injective`), so two
braids are equal exactly when they send every generator to the same element
(`eq_iff_artinRep_x`).

The proof is Artin's combing, by induction on the number of strands.

* `Comb` : in any group with elements `s 0, …, s n` satisfying the braid relations, every element
  of the subgroup they generate is `u · v · R d`, where `v` is a word in `s 0, …, s (n-1)`, `R d`
  is one of the coset representatives `s n⁻¹ s (n-1)⁻¹ ⋯`, and `u` is a word in the loops
  `A d = R d · s (n-d)² · (R d)⁻¹` of the last strand around the others.
* A braid that acts trivially has `d = 0`, because it fixes the last generator up to conjugation.
* Forgetting the last generator, `v` acts trivially, so `v = 1` by induction.
* `u` conjugates the last generator by an element whose image, after forgetting the last
  generator, spells the word `u`; so that word is trivial.

-- Ref: [artin1925] E. Artin, *Theorie der Zöpfe*, Abh. Math. Sem. Hamburg 4 (1925) 47–72.
-- Ref: [birman1974] J. S. Birman, *Braids, Links, and Mapping Class Groups* (1974), Cor. 1.8.3.
-/

namespace QOU.BraidsAndKnots.ArtinRepresentation

/-! ### Combing -/

namespace Comb

variable {G : Type*} [Group G]

/-- The braid relations among `s 0, …, s n`. -/
structure Rel (n : ℕ) (s : ℕ → G) : Prop where
  far : ∀ i j, i + 2 ≤ j → j ≤ n → s i * s j = s j * s i
  braid : ∀ i, i + 1 ≤ n → s i * s (i + 1) * s i = s (i + 1) * s i * s (i + 1)

variable {n : ℕ} {s : ℕ → G}

/-- The coset representative `s n⁻¹ s (n-1)⁻¹ ⋯` with `d` factors. -/
def R (n : ℕ) (s : ℕ → G) : ℕ → G
  | 0 => 1
  | d + 1 => R n s d * (s (n - d))⁻¹

/-- The loop of the last strand around strand `n - d`. -/
def A (n : ℕ) (s : ℕ → G) (d : ℕ) : G := R n s d * s (n - d) ^ 2 * (R n s d)⁻¹

theorem R_low (h : Rel n s) {i : ℕ} : ∀ d, i + d + 1 ≤ n → Commute (s i) (R n s d)
  | 0, _ => Commute.one_right _
  | d + 1, hd => (R_low h d (by omega)).mul_right
      (Commute.inv_right (h.far i (n - d) (by omega) (by omega)))

/-- Moving a generator through a representative lowers its index. -/
theorem R_high (h : Rel n s) {k : ℕ} (hk : k + 1 ≤ n) : ∀ d, d ≤ n + 1 → n + 1 ≤ k + d →
    R n s d * s (k + 1) = s k * R n s d
  | 0, _, h' => by omega
  | 1, _, h' => by omega
  | d + 2, hd, h' => by
    by_cases e : n + 1 ≤ k + (d + 1)
    · have ih := R_high h hk (d + 1) (by omega) e
      have c := h.far (n - (d + 1)) (k + 1) (by omega) hk
      rw [R, mul_assoc, ← (Commute.inv_left (show Commute (s (n - (d + 1))) (s (k + 1)) from c)).eq.symm,
        ← mul_assoc, ih, mul_assoc]
    · have e1 : n - (d + 1) = k := by omega
      have e2 : n - d = k + 1 := by omega
      have c := R_low h (i := k) d (by omega)
      have b := h.braid k hk
      rw [R, R, e1, e2]
      have b' : (s (k + 1))⁻¹ * (s k)⁻¹ * s (k + 1) = s k * (s (k + 1))⁻¹ * (s k)⁻¹ := by
        rw [mul_assoc, inv_mul_eq_iff_eq_mul, inv_mul_eq_iff_eq_mul]
        rw [← mul_assoc, ← mul_assoc, ← mul_assoc, eq_mul_inv_iff_mul_eq, eq_mul_inv_iff_mul_eq, ← b]
      calc R n s d * (s (k + 1))⁻¹ * (s k)⁻¹ * s (k + 1)
          = R n s d * ((s (k + 1))⁻¹ * (s k)⁻¹ * s (k + 1)) := by simp only [mul_assoc]
        _ = R n s d * s k * ((s (k + 1))⁻¹ * (s k)⁻¹) := by rw [b']; simp only [mul_assoc]
        _ = s k * (R n s d * (s (k + 1))⁻¹ * (s k)⁻¹) := by rw [← c.eq]; simp only [mul_assoc]

/-- The subgroup of the loops of the last strand. -/
def U (n : ℕ) (s : ℕ → G) : Subgroup G := Subgroup.closure {a | ∃ d ≤ n, a = A n s d}

theorem A_mem {d : ℕ} (hd : d ≤ n) : A n s d ∈ U n s := Subgroup.subset_closure ⟨d, hd, rfl⟩

/-- The two loops that a generator exchanges. -/
theorem conj_pair (h : Rel n s) {d : ℕ} (hd : d + 1 ≤ n) :
    s (n - (d + 1)) * A n s d * (s (n - (d + 1)))⁻¹ = A n s (d + 1) ∧
    s (n - (d + 1)) * A n s (d + 1) * (s (n - (d + 1)))⁻¹ =
      (A n s (d + 1))⁻¹ * A n s d * A n s (d + 1) := by
  obtain ⟨k, hk⟩ : ∃ k, n - (d + 1) = k := ⟨_, rfl⟩
  have e2 : n - d = k + 1 := by omega
  have c := (R_low h (i := k) d (by omega)).eq
  have b := h.braid k (by omega)
  have hb : s k * s (k + 1) ^ 2 * (s k)⁻¹ = (s (k + 1))⁻¹ * s k ^ 2 * s (k + 1) := by
    rw [mul_inv_eq_iff_eq_mul, mul_assoc, mul_assoc, eq_inv_mul_iff_mul_eq, pow_two, pow_two]
    calc s (k + 1) * (s k * (s (k + 1) * s (k + 1)))
        = (s (k + 1) * s k * s (k + 1)) * s (k + 1) := by simp only [mul_assoc]
      _ = (s k * s (k + 1) * s k) * s (k + 1) := by rw [b]
      _ = s k * (s (k + 1) * s k * s (k + 1)) := by simp only [mul_assoc]
      _ = s k * (s k * s (k + 1) * s k) := by rw [b]
      _ = s k * s k * (s (k + 1) * s k) := by simp only [mul_assoc]
  have c' : (R n s d)⁻¹ * (s k)⁻¹ = (s k)⁻¹ * (R n s d)⁻¹ := by
    rw [← mul_inv_rev, ← mul_inv_rev, c]
  have h1 : s k * A n s d * (s k)⁻¹ = A n s (d + 1) := by
    rw [A, A, R, hk, e2]
    calc s k * (R n s d * s (k + 1) ^ 2 * (R n s d)⁻¹) * (s k)⁻¹
        = (s k * R n s d) * s (k + 1) ^ 2 * ((R n s d)⁻¹ * (s k)⁻¹) := by simp only [mul_assoc]
      _ = R n s d * (s k * s (k + 1) ^ 2 * (s k)⁻¹) * (R n s d)⁻¹ := by
          rw [c, c']; simp only [mul_assoc]
      _ = _ := by rw [hb, mul_inv_rev, inv_inv]; simp only [mul_assoc]
  refine ⟨by rw [hk]; exact h1, ?_⟩
  rw [hk]
  -- `A (d+1) = R (d+1) s_k² R (d+1)⁻¹` and conjugation by `s (k+1)²` inside `R d`
  have hb2 : s k * ((s (k + 1))⁻¹ * s k ^ 2 * s (k + 1)) * (s k)⁻¹ =
      ((s (k + 1))⁻¹ * s k ^ 2 * s (k + 1))⁻¹ * s (k + 1) ^ 2 * ((s (k + 1))⁻¹ * s k ^ 2 * s (k + 1)) := by
    rw [← hb]
    have x1 : s (k + 1) ^ 2 * (s k * s (k + 1) ^ 2 * s k) = s k * s (k + 1) ^ 2 * s k * s (k + 1) ^ 2 := by
      have y1 : s (k + 1) * (s k * s (k + 1) ^ 2 * s k) = (s k * s (k + 1) ^ 2 * s k) * s (k + 1) := by
        rw [pow_two]
        calc s (k + 1) * (s k * (s (k + 1) * s (k + 1)) * s k)
            = (s (k + 1) * s k * s (k + 1)) * (s (k + 1) * s k) := by simp only [mul_assoc]
          _ = s k * s (k + 1) * (s k * s (k + 1) * s k) := by rw [← b]; simp only [mul_assoc]
          _ = _ := by rw [b]; simp only [mul_assoc]
      rw [pow_two (s (k + 1)), mul_assoc, ← pow_two, y1, ← mul_assoc, y1, mul_assoc, ← pow_two]
    -- both sides equal `s k² s (k+1)² s k⁻²`
    have x2 : (s k * s (k + 1) ^ 2 * (s k)⁻¹) * (s k * (s k * s (k + 1) ^ 2 * (s k)⁻¹) * (s k)⁻¹) =
        s (k + 1) ^ 2 * (s k * s (k + 1) ^ 2 * (s k)⁻¹) := by
      have z : s k * s (k + 1) ^ 2 * (s k * s (k + 1) ^ 2) = s (k + 1) ^ 2 * (s k * s (k + 1) ^ 2 * s k) := by
        rw [x1]; simp only [mul_assoc]
      calc _ = s k * s (k + 1) ^ 2 * (s k * s (k + 1) ^ 2) * ((s k)⁻¹ * (s k)⁻¹) := by group
        _ = _ := by rw [z]; group
    rw [mul_assoc (s k * s (k + 1) ^ 2 * (s k)⁻¹)⁻¹, ← x2, inv_mul_cancel_left]
  rw [← h1, A, e2]
  calc s k * (s k * (R n s d * s (k + 1) ^ 2 * (R n s d)⁻¹) * (s k)⁻¹) * (s k)⁻¹
      = (s k * (s k * R n s d)) * s (k + 1) ^ 2 * (((R n s d)⁻¹ * (s k)⁻¹) * (s k)⁻¹) := by
        simp only [mul_assoc]
    _ = R n s d * (s k * (s k * s (k + 1) ^ 2 * (s k)⁻¹) * (s k)⁻¹) * (R n s d)⁻¹ := by
        rw [c, ← mul_assoc (s k), c, c', mul_assoc (s k)⁻¹, c']; simp only [mul_assoc]
    _ = R n s d * ((s k * s (k + 1) ^ 2 * (s k)⁻¹)⁻¹ * s (k + 1) ^ 2 *
          (s k * s (k + 1) ^ 2 * (s k)⁻¹)) * (R n s d)⁻¹ := by rw [hb, hb2, ← hb]
    _ = (R n s d * (s k * s (k + 1) ^ 2 * (s k)⁻¹) * (R n s d)⁻¹)⁻¹ *
          (R n s d * s (k + 1) ^ 2 * (R n s d)⁻¹) *
          (R n s d * (s k * s (k + 1) ^ 2 * (s k)⁻¹) * (R n s d)⁻¹) := by group
    _ = _ := by
        have : s k * (R n s d * s (k + 1) ^ 2 * (R n s d)⁻¹) * (s k)⁻¹ =
            R n s d * (s k * s (k + 1) ^ 2 * (s k)⁻¹) * (R n s d)⁻¹ := by
          calc _ = (s k * R n s d) * s (k + 1) ^ 2 * ((R n s d)⁻¹ * (s k)⁻¹) := by simp only [mul_assoc]
            _ = _ := by rw [c, c']; simp only [mul_assoc]
        rw [this]

/-- The other loops commute with the generator. -/
theorem conj_far (h : Rel n s) {i d : ℕ} (hi : i < n) (hd : d ≤ n) (h1 : i ≠ n - d) (h2 : i + 1 ≠ n - d) :
    Commute (s i) (A n s d) := by
  rcases Nat.lt_or_ge i (n - d) with h3 | h3
  · have c := R_low h (i := i) d (by omega)
    have c2 : Commute (s i) (s (n - d)) := h.far i (n - d) (by omega) (by omega)
    exact (c.mul_right (c2.pow_right 2)).mul_right c.inv_right
  · have c := R_high h (k := i) (by omega) d (by omega) (by omega)
    have c2 : s (n - d) * s (i + 1) = s (i + 1) * s (n - d) := h.far (n - d) (i + 1) (by omega) (by omega)
    have c3 : Commute (s (i + 1)) (s (n - d) ^ 2) := (show Commute _ _ from c2.symm).pow_right 2
    show s i * (R n s d * s (n - d) ^ 2 * (R n s d)⁻¹) = R n s d * s (n - d) ^ 2 * (R n s d)⁻¹ * s i
    have c4 : (R n s d)⁻¹ * s i = s (i + 1) * (R n s d)⁻¹ := by
      rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, c, mul_assoc, mul_inv_cancel, mul_one]
    rw [mul_assoc _ _ (s i), c4, ← mul_assoc, ← mul_assoc, ← c, mul_assoc (R n s d), c3.eq]
    simp only [mul_assoc]

/-- The generators `s 0, …, s (n-1)` normalise the subgroup of loops. -/
theorem mem_normalizer (h : Rel n s) {i : ℕ} (hi : i < n) : s i ∈ Subgroup.normalizer (U n s : Set G) := by
  have key : ∀ g : G, (∀ d ≤ n, g * A n s d * g⁻¹ ∈ U n s) → ∀ x ∈ U n s, g * x * g⁻¹ ∈ U n s := by
    intro g hg x hx
    have : U n s ≤ (U n s).comap (MulAut.conj g).toMonoidHom := by
      refine (Subgroup.closure_le _).2 ?_
      rintro _ ⟨d, hd, rfl⟩
      exact hg d hd
    exact this hx
  obtain ⟨e, he⟩ : ∃ e, n - (e + 1) = i ∧ e + 1 ≤ n := ⟨n - i - 1, by omega, by omega⟩
  obtain ⟨p1, p2⟩ := conj_pair h he.2
  rw [he.1] at p1 p2
  have m1 : A n s e ∈ U n s := A_mem (by omega)
  have m2 : A n s (e + 1) ∈ U n s := A_mem he.2
  rw [Subgroup.mem_normalizer_iff]
  intro x
  constructor
  · refine key (s i) (fun d hd => ?_) x
    by_cases h1 : d = e
    · subst h1; rw [p1]; exact m2
    by_cases h2 : d = e + 1
    · subst h2; rw [p2]; exact mul_mem (mul_mem (inv_mem m2) m1) m2
    rw [(conj_far h hi hd (by omega) (by omega)).eq, mul_inv_cancel_right]
    exact A_mem hd
  · intro hx
    have q := key (s i)⁻¹ (fun d hd => ?_) _ hx
    · simpa [mul_assoc] using q
    · by_cases h1 : d = e
      · subst h1
        have : (s i)⁻¹ * A n s d * (s i)⁻¹⁻¹ = A n s d * A n s (d + 1) * (A n s d)⁻¹ := by
          rw [inv_inv, mul_assoc, inv_mul_eq_iff_eq_mul]
          have p2' : A n s (d + 1) * (s i * A n s (d + 1) * (s i)⁻¹) = A n s d * A n s (d + 1) := by
            rw [p2]; group
          rw [← p1] at p2' ⊢
          have q1 : s i * A n s d * (s i)⁻¹ * (s i * (s i * A n s d * (s i)⁻¹) * (s i)⁻¹) =
            s i * (A n s d * (s i * A n s d * (s i)⁻¹)) * (s i)⁻¹ := by group
          rw [q1] at p2'
          rw [← mul_assoc, ← mul_assoc, eq_mul_inv_iff_mul_eq]
          rw [mul_inv_eq_iff_eq_mul] at p2'
          rw [mul_assoc (s i), p2']
          group
        rw [this]; exact mul_mem (mul_mem m1 m2) (inv_mem m1)
      by_cases h2 : d = e + 1
      · subst h2
        rw [← p1]
        simpa [mul_assoc] using m1
      rw [(conj_far h hi hd (by omega) (by omega)).inv_left.eq, inv_inv, inv_mul_cancel_right]
      exact A_mem hd

/-- **Combing.** Every element of the group generated by `s 0, …, s n` is `u · v · R d`. -/
theorem comb (h : Rel n s) (V : Subgroup G) (hV : ∀ i < n, s i ∈ V) (hVU : V ≤ Subgroup.normalizer (U n s : Set G))
    (g' : G) (hg : g' ∈ Subgroup.closure {a | ∃ i ≤ n, a = s i}) :
    ∃ u ∈ U n s, ∃ v ∈ V, ∃ d ≤ n + 1, g' = u * v * R n s d := by
  have hUV : ∀ u ∈ U n s, ∀ v ∈ V, ∀ a ∈ U n s, ∃ u' ∈ U n s, u * v * a = u' * v := by
    intro u hu v hv a ha
    refine ⟨u * (v * a * v⁻¹), mul_mem hu ((Subgroup.mem_normalizer_iff.1 (hVU hv) a).1 ha), by group⟩
  have step : ∀ i ≤ n, ∀ d ≤ n + 1, ∀ u ∈ U n s, ∀ v ∈ V,
      (∃ u' ∈ U n s, ∃ v' ∈ V, ∃ d' ≤ n + 1, u * v * R n s d * s i = u' * v' * R n s d') ∧
      (∃ u' ∈ U n s, ∃ v' ∈ V, ∃ d' ≤ n + 1, u * v * R n s d * (s i)⁻¹ = u' * v' * R n s d') := by
    intro i hi d hd u hu v hv
    rcases Nat.lt_trichotomy (i + d) n with h1 | h1 | h1
    · -- a low generator passes through
      have c := R_low h (i := i) d (by omega)
      have hm := hV i (by omega)
      refine ⟨⟨u, hu, v * s i, mul_mem hv hm, d, hd, ?_⟩,
        ⟨u, hu, v * (s i)⁻¹, mul_mem hv (inv_mem hm), d, hd, ?_⟩⟩
      · rw [mul_assoc (u * v), ← c.eq]; simp only [mul_assoc]
      · rw [mul_assoc (u * v), ← c.inv_left.eq]; simp only [mul_assoc]
    · -- the next generator
      have e : n - d = i := by omega
      have hR : R n s (d + 1) = R n s d * (s i)⁻¹ := by rw [R, e]
      have hA : R n s d * s i = A n s d * R n s (d + 1) := by
        rw [hR, A, e]; group
      obtain ⟨u', hu', e'⟩ := hUV u hu v hv (A n s d) (A_mem (by omega))
      refine ⟨⟨u', hu', v, hv, d + 1, by omega, ?_⟩, ⟨u, hu, v, hv, d + 1, by omega, ?_⟩⟩
      · rw [mul_assoc (u * v), hA, ← mul_assoc, e']
      · rw [hR]; simp only [mul_assoc]
    · obtain ⟨c, rfl⟩ : ∃ c, d = c + 1 := ⟨d - 1, by omega⟩
      by_cases h2 : i + c = n
      · -- the last generator of the representative
        have e : n - c = i := by omega
        have hR : R n s (c + 1) = R n s c * (s i)⁻¹ := by rw [R, e]
        have hA : R n s (c + 1) * (s i)⁻¹ = (A n s c)⁻¹ * R n s c := by
          rw [hR, A, e]; group
        obtain ⟨u', hu', e'⟩ := hUV u hu v hv _ (inv_mem (A_mem (s := s) (show c ≤ n by omega)))
        refine ⟨⟨u, hu, v, hv, c, by omega, ?_⟩, ⟨u', hu', v, hv, c, by omega, ?_⟩⟩
        · rw [hR]; group
        · rw [mul_assoc (u * v), hA, ← mul_assoc, e']
      · -- a high generator is lowered
        obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
        have c' := R_high h hi (c + 1) hd (by omega)
        have hm := hV k (by omega)
        refine ⟨⟨u, hu, v * s k, mul_mem hv hm, c + 1, hd, ?_⟩,
          ⟨u, hu, v * (s k)⁻¹, mul_mem hv (inv_mem hm), c + 1, hd, ?_⟩⟩
        · rw [mul_assoc (u * v), c']; simp only [mul_assoc]
        · have c'' : R n s (c + 1) * (s (k + 1))⁻¹ = (s k)⁻¹ * R n s (c + 1) := by
            rw [mul_inv_eq_iff_eq_mul, mul_assoc, c', inv_mul_cancel_left]
          rw [mul_assoc (u * v), c'']; simp only [mul_assoc]
  -- `P g`: the element `g` has the combed form
  let P : G → Prop := fun g => ∃ u ∈ U n s, ∃ v ∈ V, ∃ d ≤ n + 1, g = u * v * R n s d
  have key : (∀ g, P g → P (g * g')) ∧ (∀ g, P g → P (g * g'⁻¹)) := by
    induction hg using Subgroup.closure_induction with
    | mem a ha =>
      obtain ⟨i, hi, rfl⟩ := ha
      constructor
      · rintro g ⟨u, hu, v, hv, d, hd, rfl⟩; exact (step i hi d hd u hu v hv).1
      · rintro g ⟨u, hu, v, hv, d, hd, rfl⟩; exact (step i hi d hd u hu v hv).2
    | one => exact ⟨fun g hg => by rwa [mul_one], fun g hg => by rwa [inv_one, mul_one]⟩
    | mul a b _ _ ha hb =>
      exact ⟨fun g hg => by rw [← mul_assoc]; exact hb.1 _ (ha.1 _ hg),
        fun g hg => by rw [mul_inv_rev, ← mul_assoc]; exact ha.2 _ (hb.2 _ hg)⟩
    | inv a _ ha => exact ⟨ha.2, fun g hg => by rw [inv_inv]; exact ha.1 _ hg⟩
  have := key.1 1 ⟨1, one_mem _, 1, one_mem _, 0, by omega, by simp [R]⟩
  rwa [one_mul] at this

end Comb

/-! ### The generators and letters indexed by natural numbers -/

open QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance FreeGroup

variable {n : ℕ}

/-- `σ i`, and `1` beyond the last generator. -/
def gen (n i : ℕ) : BraidGroup n := if h : i < n then σ ⟨i, h⟩ else 1

/-- `x j`, and `1` beyond the last letter. -/
def y (n j : ℕ) : F n := if h : j < n + 1 then x ⟨j, h⟩ else 1

theorem x_eq_y (j : Fin (n + 1)) : (FreeGroup.of j : F n) = y n j := by
  simp [y, Nat.le_of_lt_succ j.2]

theorem hom_ext_y {H : Type*} [Monoid H] {f g : F n →* H} (h : ∀ j ≤ n, f (y n j) = g (y n j)) :
    f = g := by
  apply FreeGroup.ext_hom; intro j
  rw [x_eq_y]; exact h j (by omega)

theorem gen_rel (n : ℕ) : Comb.Rel n (gen (n + 1)) where
  far i j hij hj := by
    rw [gen, gen, dif_pos (by omega), dif_pos (by omega)]
    have := PresentedGroup.one_of_mem (rels := braidRelators (n + 1))
      (Or.inl ⟨⟨i, by omega⟩, ⟨j, by omega⟩, hij, rfl⟩)
    simp only [_root_.map_mul, _root_.map_inv] at this
    rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at this
    exact this
  braid i hi := by
    rw [gen, gen, dif_pos (by omega), dif_pos (by omega)]
    have := PresentedGroup.one_of_mem (rels := braidRelators (n + 1))
      (Or.inr ⟨⟨i, by omega⟩, by simp; omega, rfl⟩)
    simp only [_root_.map_mul, _root_.map_inv] at this
    rw [mul_inv_eq_one] at this
    exact this

theorem closure_gen (n : ℕ) : Subgroup.closure {a | ∃ i ≤ n, a = gen (n + 1) i} = ⊤ := by
  rw [eq_top_iff]
  erw [← PresentedGroup.closure_range_of (braidRelators (n + 1))]
  apply Subgroup.closure_mono
  rintro _ ⟨i, rfl⟩
  exact ⟨i, by omega, by rw [gen, dif_pos i.2]; rfl⟩

theorem act_a {i : ℕ} (hi : i < n) :
    artinRep n (gen n i) (y n i) = y n i * y n (i + 1) * (y n i)⁻¹ := by
  rw [gen, dif_pos hi, artinRep_σ, aut_apply, y, y, dif_pos (by omega), dif_pos (by omega)]
  exact fwd_castSucc ⟨i, hi⟩

theorem act_b {i : ℕ} (hi : i < n) : artinRep n (gen n i) (y n (i + 1)) = y n i := by
  rw [gen, dif_pos hi, artinRep_σ, aut_apply, y, y, dif_pos (by omega), dif_pos (by omega)]
  exact fwd_succ ⟨i, hi⟩

theorem act_c {i j : ℕ} (h1 : j ≠ i) (h2 : j ≠ i + 1) : artinRep n (gen n i) (y n j) = y n j := by
  by_cases hi : i < n
  · by_cases hj : j < n + 1
    · rw [gen, dif_pos hi, artinRep_σ, aut_apply, y, dif_pos hj]
      exact fwd_other _ (by intro e; exact h1 (congrArg Fin.val e))
        (by intro e; exact h2 (congrArg Fin.val e))
    · rw [y, dif_neg hj, _root_.map_one]
  · rw [gen, dif_neg hi, _root_.map_one]; rfl

/-- `ρ(g h) w = ρ(g) (ρ(h) w)`. -/
theorem act_mul (g h : BraidGroup n) (w : F n) :
    artinRep n (g * h) w = artinRep n g (artinRep n h w) := by rw [_root_.map_mul]; rfl

theorem act_inv {g : BraidGroup n} {w w' : F n} (h : artinRep n g w = w') :
    artinRep n g⁻¹ w' = w := by
  rw [← h, ← act_mul, inv_mul_cancel, _root_.map_one]; rfl

/-! ### The coset representatives and the loops on the last letter -/

theorem R_fix (d : ℕ) : d ≤ n + 1 → ∀ j, j + d ≤ n →
    artinRep (n + 1) (Comb.R n (gen (n + 1)) d) (y (n + 1) j) = y (n + 1) j := by
  induction d with
  | zero => intro _ j _; rw [Comb.R, _root_.map_one]; rfl
  | succ d ih =>
    intro hd j hj
    rw [Comb.R, act_mul, act_inv (act_c (by omega) (by omega)), ih (by omega) j (by omega)]

theorem R_last (d : ℕ) : d ≤ n + 1 →
    artinRep (n + 1) (Comb.R n (gen (n + 1)) d) (y (n + 1) (n + 1 - d)) = y (n + 1) (n + 1) := by
  induction d with
  | zero => intro _; rw [Comb.R, _root_.map_one]; rfl
  | succ d ih =>
    intro hd
    have e : n + 1 - (d + 1) = n - d := by omega
    have e' : n + 1 - d = n - d + 1 := by omega
    rw [Comb.R, act_mul, e, act_inv (act_b (by omega)), ← e', ih (by omega)]

/-- The loop `A d` conjugates the last letter by `x_{n-d}`. -/
theorem A_last {d : ℕ} (hd : d ≤ n) :
    artinRep (n + 1) (Comb.A n (gen (n + 1)) d) (y (n + 1) (n + 1)) =
      y (n + 1) (n - d) * y (n + 1) (n + 1) * (y (n + 1) (n - d))⁻¹ := by
  have e' : n + 1 - d = n - d + 1 := by omega
  rw [Comb.A, act_mul, act_mul, act_inv (R_last d (by omega)), pow_two, act_mul, e',
    act_b (by omega), act_a (by omega), _root_.map_mul, _root_.map_mul, _root_.map_inv,
    R_fix d (by omega) _ (by omega), ← e', R_last d (by omega)]

/-! ### Forgetting the last letter -/

/-- The map that kills the last letter. -/
def kill (n : ℕ) : F (n + 1) →* F n :=
  FreeGroup.lift fun j => if h : (j : ℕ) < n + 1 then x ⟨j, h⟩ else 1

theorem kill_y {j : ℕ} (hj : j ≤ n) : kill n (y (n + 1) j) = y n j := by
  rw [y, dif_pos (by omega), y, dif_pos (by omega), kill, FreeGroup.lift_apply_of,
    dif_pos (show j < n + 1 by omega)]

@[simp] theorem kill_last : kill n (y (n + 1) (n + 1)) = 1 := by
  rw [y, dif_pos (by omega), kill, FreeGroup.lift_apply_of, dif_neg (by simp)]

/-- The braids that act trivially after the last letter is killed. -/
def killFix (n : ℕ) : Subgroup (BraidGroup (n + 1)) where
  carrier := {g | ∀ w, kill n (artinRep (n + 1) g w) = kill n w}
  one_mem' w := by rw [_root_.map_one]; rfl
  mul_mem' {a b} ha hb w := by rw [act_mul, ha, hb]
  inv_mem' {a} ha w := by
    rw [← ha (artinRep (n + 1) a⁻¹ w), ← act_mul, mul_inv_cancel, _root_.map_one]; rfl

theorem A_killFix {d : ℕ} (hd : d ≤ n) : Comb.A n (gen (n + 1)) d ∈ killFix n := by
  have e' : n + 1 - d = n - d + 1 := by omega
  -- `ψ = κ ∘ ρ(R d)` kills `x_{n-d+1}`, and `σ_{n-d}²` is trivial modulo that letter
  let ψ : F (n + 1) →* F n :=
    (kill n).comp (artinRep (n + 1) (Comb.R n (gen (n + 1)) d)).toMonoidHom
  have h0 : ψ (y (n + 1) (n - d + 1)) = 1 := by
    show kill n (artinRep _ _ _) = 1
    rw [← e', R_last d (by omega), kill_last]
  have h : ψ.comp (artinRep (n + 1) (gen (n + 1) (n - d) ^ 2)).toMonoidHom = ψ := by
    apply hom_ext_y; intro j hj
    show ψ (artinRep _ _ _) = _
    rw [pow_two, act_mul]
    by_cases h1 : j = n - d
    · subst h1
      have ha := act_a (n := n + 1) (i := n - d) (by omega)
      have hb := act_b (n := n + 1) (i := n - d) (by omega)
      simp only [ha, hb, _root_.map_mul, _root_.map_inv, h0]; group
    by_cases h2 : j = n - d + 1
    · subst h2
      rw [act_b (by omega), act_a (by omega)]
      simp only [_root_.map_mul, _root_.map_inv, h0]; group
    rw [act_c h1 h2, act_c h1 h2]
  intro w
  rw [Comb.A, act_mul, act_mul]
  have := DFunLike.congr_fun h (artinRep (n + 1) (Comb.R n (gen (n + 1)) d)⁻¹ w)
  refine this.trans ?_
  show kill n (artinRep _ _ _) = _
  rw [← act_mul, mul_inv_cancel, _root_.map_one]; rfl

theorem incl_gen {i : ℕ} (hi : i < n) : incl n (gen n i) = gen (n + 1) i := by
  rw [gen, dif_pos hi, gen, dif_pos (by omega), incl_σ]; rfl

/-- Forgetting the last letter turns the action of an included braid into its own action. -/
theorem kill_incl (b : BraidGroup n) (w : F (n + 1)) :
    kill n (artinRep (n + 1) (incl n b) w) = artinRep n b (kill n w) := by
  let S : Subgroup (BraidGroup n) :=
    { carrier := {b | ∀ w, kill n (artinRep (n + 1) (incl n b) w) = artinRep n b (kill n w)}
      one_mem' := fun w => by simp only [_root_.map_one]; rfl
      mul_mem' := fun {a b} ha hb w => by rw [_root_.map_mul, act_mul, ha, hb, act_mul]
      inv_mem' := fun {a} ha w => by
        rw [eq_comm]
        apply act_inv
        rw [← ha, ← act_mul, ← _root_.map_mul, mul_inv_cancel, _root_.map_one, _root_.map_one]; rfl }
  suffices S = ⊤ by exact (this ▸ Subgroup.mem_top b : b ∈ S) w
  rw [eq_top_iff]
  erw [← PresentedGroup.closure_range_of (braidRelators n), Subgroup.closure_le]
  rintro _ ⟨i, rfl⟩
  have e : (PresentedGroup.of i : BraidGroup n) = gen n i := by rw [gen, dif_pos i.2]; rfl
  show ∀ w, _
  rw [e, incl_gen i.2]
  have : (kill n).comp (artinRep (n + 1) (gen (n + 1) i)).toMonoidHom =
      (artinRep n (gen n i)).toMonoidHom.comp (kill n) := by
    apply hom_ext_y; intro j hj
    have hi := i.2
    show kill n (artinRep _ _ _) = artinRep _ _ (kill n _)
    by_cases h1 : j = i
    · subst h1
      rw [act_a (by omega), kill_y (by omega), act_a hi]
      simp only [_root_.map_mul, _root_.map_inv]
      rw [kill_y (by omega), kill_y (by omega)]
    by_cases h2 : j = i + 1
    · subst h2
      rw [act_b (by omega), kill_y (by omega), kill_y (by omega), act_b hi]
    rw [act_c h1 h2]
    by_cases h3 : j ≤ n
    · rw [kill_y h3, act_c h1 h2]
    · obtain rfl : j = n + 1 := by omega
      rw [kill_last, _root_.map_one]
  exact fun w => DFunLike.congr_fun this w

theorem incl_last (b : BraidGroup n) :
    artinRep (n + 1) (incl n b) (y (n + 1) (n + 1)) = y (n + 1) (n + 1) := by
  let S : Subgroup (BraidGroup n) :=
    { carrier := {b | artinRep (n + 1) (incl n b) (y (n + 1) (n + 1)) = y (n + 1) (n + 1)}
      one_mem' := by show artinRep _ _ _ = _; simp only [_root_.map_one]; rfl
      mul_mem' := fun {a b} (ha : _ = _) (hb : _ = _) => by
        show artinRep _ _ _ = _
        rw [_root_.map_mul, act_mul, hb, ha]
      inv_mem' := fun {a} (ha : _ = _) => by
        show artinRep _ _ _ = _
        rw [_root_.map_inv]; exact act_inv ha }
  suffices S = ⊤ from (this ▸ Subgroup.mem_top b : b ∈ S)
  rw [eq_top_iff]
  erw [← PresentedGroup.closure_range_of (braidRelators n), Subgroup.closure_le]
  rintro _ ⟨i, rfl⟩
  have e : (PresentedGroup.of i : BraidGroup n) = gen n i := by rw [gen, dif_pos i.2]; rfl
  show artinRep _ _ _ = _
  rw [e, incl_gen i.2]
  have := i.2
  exact act_c (by omega) (by omega)

/-! ### The words in the loops -/

/-- The word in the loops spelled by a word in the first letters. -/
def loops (n : ℕ) : F n →* BraidGroup (n + 1) :=
  FreeGroup.lift fun j => (Comb.A n (gen (n + 1)) (n - j))⁻¹

theorem loops_y {j : ℕ} (hj : j ≤ n) :
    loops n (y n j) = (Comb.A n (gen (n + 1)) (n - j))⁻¹ := by
  rw [y, dif_pos (by omega), loops, FreeGroup.lift_apply_of]

theorem U_le_loops : Comb.U n (gen (n + 1)) ≤ (loops n).range := by
  refine (Subgroup.closure_le _).2 ?_
  rintro _ ⟨d, hd, rfl⟩
  refine ⟨(y n (n - d))⁻¹, ?_⟩
  rw [_root_.map_inv, loops_y (by omega), inv_inv, show n - (n - d) = d by omega]

theorem loops_killFix (w : F n) : loops n w ∈ killFix n := by
  have : (loops n).range ≤ killFix n := by
    rw [loops, FreeGroup.range_lift_eq_closure, Subgroup.closure_le]
    rintro _ ⟨j, rfl⟩
    exact inv_mem (A_killFix (by omega))
  exact this ⟨w, rfl⟩

/-- A word in the loops conjugates the last letter by an element that spells the inverse word. -/
theorem loops_last (w : F n) : ∃ l : F (n + 1),
    artinRep (n + 1) (loops n w) (y (n + 1) (n + 1)) = l * y (n + 1) (n + 1) * l⁻¹ ∧
    kill n l = w⁻¹ := by
  induction w using FreeGroup.induction_on with
  | one => exact ⟨1, by rw [_root_.map_one, _root_.map_one]; simp, by simp⟩
  | of j =>
    have hj : (j : ℕ) ≤ n := by omega
    have hA := A_last (n := n) (d := n - j) (by omega)
    rw [show n - (n - (j : ℕ)) = j by omega] at hA
    show ∃ l, artinRep _ (loops n (FreeGroup.of j)) _ = _ ∧ _ = (FreeGroup.of j)⁻¹
    rw [x_eq_y, loops_y hj]
    set a := Comb.A n (gen (n + 1)) (n - j) with ha
    refine ⟨(artinRep (n + 1) a⁻¹ (y (n + 1) j))⁻¹, ?_, ?_⟩
    · have h2 := act_inv hA
      rw [_root_.map_mul, _root_.map_mul, _root_.map_inv (artinRep (n + 1) a⁻¹)] at h2
      have h3 : ∀ p q z : F (n + 1), p * q * p⁻¹ = z → q = p⁻¹ * z * p⁻¹⁻¹ := by
        rintro p q _ rfl; group
      exact h3 _ _ _ h2
    · rw [_root_.map_inv, inv_mem (A_killFix (n := n) (d := n - j) (by omega)), kill_y hj]
  | inv_of j _ =>
    have hj : (j : ℕ) ≤ n := by omega
    have hA := A_last (n := n) (d := n - j) (by omega)
    rw [show n - (n - (j : ℕ)) = j by omega] at hA
    show ∃ l, artinRep _ (loops n (FreeGroup.of j)⁻¹) _ = _ ∧ _ = ((FreeGroup.of j)⁻¹)⁻¹
    rw [x_eq_y, _root_.map_inv, loops_y hj, inv_inv, inv_inv]
    exact ⟨y (n + 1) j, hA, kill_y hj⟩
  | mul a b ha hb =>
    obtain ⟨l, h1, h2⟩ := ha
    obtain ⟨m, h3, h4⟩ := hb
    refine ⟨artinRep (n + 1) (loops n a) m * l, ?_, ?_⟩
    · rw [_root_.map_mul, act_mul, h3, _root_.map_mul, _root_.map_mul, _root_.map_inv, h1]
      group
    · rw [_root_.map_mul, loops_killFix a m, h4, h2, mul_inv_rev]

/-! ### The centraliser of the last letter -/

/-- The free group acting on `F_{n+1} × Bool`: the first letters multiply on the left, and the
last letter exchanges the two points over `1`. -/
def pr (n : ℕ) : F (n + 1) →* Equiv.Perm (F n × Bool) :=
  FreeGroup.lift fun j => if h : (j : ℕ) < n + 1
    then (Equiv.mulLeft (x ⟨j, h⟩)).prodCongr (Equiv.refl Bool)
    else Equiv.swap (1, false) (1, true)

theorem pr_last : pr n (y (n + 1) (n + 1)) = Equiv.swap (1, false) (1, true) := by
  rw [y, dif_pos (by omega), pr, FreeGroup.lift_apply_of, dif_neg (by simp)]

theorem pr_fst (l : F (n + 1)) : ∀ p, (pr n l p).1 = kill n l * p.1 := by
  let S : Subgroup (F (n + 1)) :=
    { carrier := {l | ∀ p, (pr n l p).1 = kill n l * p.1}
      one_mem' := fun p => by simp
      mul_mem' := fun {a b} ha hb p => by
        rw [_root_.map_mul, _root_.map_mul, Equiv.Perm.mul_apply, ha, hb, mul_assoc]
      inv_mem' := fun {a} ha p => by
        rw [_root_.map_inv, _root_.map_inv, eq_inv_mul_iff_mul_eq, ← ha, Equiv.Perm.inv_def, Equiv.apply_symm_apply] }
  suffices S = ⊤ from (this ▸ Subgroup.mem_top l : l ∈ S)
  rw [eq_top_iff, ← FreeGroup.closure_range_of, Subgroup.closure_le]
  rintro _ ⟨j, rfl⟩ p
  by_cases h : (j : ℕ) < n + 1
  · simp [pr, kill, h, Nat.le_of_lt_succ h]
  · simp only [pr, kill, FreeGroup.lift_apply_of, dif_neg h, one_mul]
    by_cases h1 : p = (1, false)
    · rw [h1, Equiv.swap_apply_left]
    by_cases h2 : p = (1, true)
    · rw [h2, Equiv.swap_apply_right]
    rw [Equiv.swap_apply_of_ne_of_ne h1 h2]

/-- An element that commutes with the last letter dies when that letter is killed. -/
theorem kill_eq_one_of_conj_last {l : F (n + 1)}
    (h : l * y (n + 1) (n + 1) * l⁻¹ = y (n + 1) (n + 1)) : kill n l = 1 := by
  have h1 := DFunLike.congr_fun (congrArg (pr n) h) (1, false)
  rw [_root_.map_mul, _root_.map_mul, _root_.map_inv, pr_last, Equiv.Perm.mul_apply,
    Equiv.Perm.mul_apply, Equiv.swap_apply_left] at h1
  by_contra hne
  have h2 : ((pr n l)⁻¹ (1, false)).1 ≠ 1 := by
    rw [← _root_.map_inv, pr_fst, _root_.map_inv, mul_one]; simpa using hne
  rw [Equiv.swap_apply_of_ne_of_ne (by intro e; exact h2 (by rw [e])) (by intro e; exact h2 (by rw [e])),
    Equiv.Perm.inv_def, Equiv.apply_symm_apply] at h1
  simp at h1

/-- The exponent sum of the last letter. -/
def lastExp (n : ℕ) : F (n + 1) →* Multiplicative ℤ :=
  FreeGroup.lift fun j => if (j : ℕ) = n + 1 then Multiplicative.ofAdd 1 else 1

/-! ### Artin's theorem -/

/-- **Artin's theorem.** The braid group acts faithfully on the free group, for every number of
strands. -/
theorem artinRep_injective : ∀ n : ℕ, Function.Injective (artinRep n)
  | 0 => by
    have : ∀ b : BraidGroup 0, b = 1 := by
      intro b
      obtain ⟨w, rfl⟩ := PresentedGroup.mk_surjective (braidRelators 0) b
      rw [Subsingleton.elim w 1]; exact _root_.map_one _
    intro a b _; rw [this a, this b]
  | n + 1 => by
    rw [injective_iff_map_eq_one]
    intro g hg
    have triv : ∀ w, artinRep (n + 1) g w = w := fun w => by rw [hg]; rfl
    have hV : ∀ i < n, gen (n + 1) i ∈ (incl n).range := fun i hi => ⟨gen n i, incl_gen hi⟩
    have hN : (incl n).range ≤ Subgroup.normalizer (Comb.U n (gen (n + 1)) : Set _) := by
      rw [MonoidHom.range_eq_map]
      erw [← PresentedGroup.closure_range_of (braidRelators n), MonoidHom.map_closure,
        Subgroup.closure_le]
      rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
      have e : (PresentedGroup.of i : BraidGroup n) = gen n i := by rw [gen, dif_pos i.2]; rfl
      rw [e, incl_gen i.2]
      exact Comb.mem_normalizer (gen_rel n) i.2
    obtain ⟨u, hu, _, ⟨b, rfl⟩, d, hd, e⟩ :=
      Comb.comb (gen_rel n) _ hV hN g (by rw [closure_gen]; trivial)
    obtain ⟨w, rfl⟩ := U_le_loops hu
    obtain ⟨l, hl, hw⟩ := loops_last w
    -- the last letter is reached from `x_{n+1-d}`
    have h1 : y (n + 1) (n + 1 - d) = l * y (n + 1) (n + 1) * l⁻¹ := by
      rw [← hl, ← triv (y (n + 1) (n + 1 - d)), e, act_mul, act_mul, R_last d hd, incl_last]
    have hd0 : d = 0 := by
      by_contra hne
      have h2 := congrArg (lastExp n) h1
      rw [y, y, dif_pos (by omega), dif_pos (by omega)] at h2
      simp only [_root_.map_mul, _root_.map_inv, lastExp, FreeGroup.lift_apply_of] at h2
      rw [if_neg (by omega), if_pos trivial, mul_comm, inv_mul_cancel_left] at h2
      exact absurd (congrArg Multiplicative.toAdd h2) (by simp)
    subst hd0
    have hw1 : w = 1 := by
      have := kill_eq_one_of_conj_last (h1.symm.trans (by simp))
      rw [hw] at this; simpa using this
    have hg' : g = incl n b := by rw [e, hw1, Comb.R]; simp
    have hb : b = 1 := by
      apply artinRep_injective n
      apply MulEquiv.toMonoidHom_injective
      apply hom_ext_y; intro j hj
      show artinRep n b _ = artinRep n 1 _
      rw [← kill_y hj, ← kill_incl, ← hg', triv, _root_.map_one]; rfl
    rw [hg', hb, _root_.map_one]

/-- Two braids are equal exactly when they send every generator to the same element. -/
theorem eq_iff_artinRep_x {a b : BraidGroup n} :
    a = b ↔ ∀ j, artinRep n a (x j) = artinRep n b (x j) := by
  constructor
  · rintro rfl _; rfl
  · intro h
    apply artinRep_injective n
    apply MulEquiv.toMonoidHom_injective
    apply FreeGroup.ext_hom; exact h

/-- Equality of braids is decidable: compare the images of the generators. -/
instance (n : ℕ) : DecidableEq (BraidGroup n) := fun _ _ =>
  decidable_of_iff _ eq_iff_artinRep_x.symm

end QOU.BraidsAndKnots.ArtinRepresentation
