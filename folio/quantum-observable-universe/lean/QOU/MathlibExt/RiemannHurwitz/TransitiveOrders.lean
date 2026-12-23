import QOU.MathlibExt.RiemannHurwitz.FixedPointCounts

/-!
# A transitive group on the Weierstrass points: stabilisers

`E` is the function field of a curve of genus `g ≥ 3` over an algebraically closed field of
characteristic zero, with exactly `g³ - g` Weierstrass points, and `G` is a finite group of
automorphisms that permutes them transitively.

* `IsTransitiveType G e m`: the stabilisers of the Weierstrass points have order `e`, and `m` lists
  the orders of the nontrivial stabilisers, one for each orbit; `(g, e, m)` is one of 14 cases.
* `exists_type`: there are such `e` and `m`.
* `IsTransitiveType.exists_fixing`: if `n ∈ m`, `n ≠ e` and `d ∣ n`, some `σ ∈ G` of order `d` fixes
  a point that is not a Weierstrass point.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-- The type of a group that permutes `g³ - g` Weierstrass points transitively. -/
structure IsTransitiveType (G : Subgroup (E ≃ₐ[k] E)) (g e : ℕ) (m : List ℕ) : Prop where
  card : Nat.card G = e * (g ^ 3 - g)
  stab : ∀ ν : curvePoints k E, ν.1 ∈ weierstrassSet k E g → Nat.card (stabilizer G ν) = e
  count : ∀ n, 2 ≤ n → {ν : curvePoints k E | Nat.card (stabilizer G ν) = n}.ncard * n =
    m.count n * Nat.card G
  mem : ∀ ν : curvePoints k E, Nat.card (stabilizer G ν) = 1 ∨ Nat.card (stabilizer G ν) ∈ m
  cases : (g = 3 ∧ e = 1 ∧ m = [2, 2, 2, 3]) ∨
    ∃ a b c, m = [a, b, c] ∧ (g, e, a, b, c) ∈ WeierstrassSignature.triangleCases

variable [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- **The 14 types.** -/
theorem exists_type (hg : 3 ≤ genus k E)
    (hcard : (weierstrassSet k E (genus k E)).ncard = genus k E ^ 3 - genus k E)
    (G : Subgroup (E ≃ₐ[k] E)) [Finite G]
    (htrans : ∀ ν ∈ weierstrassSet k E (genus k E), ∀ ν' ∈ weierstrassSet k E (genus k E),
      ∃ σ ∈ G, ν' = fun f => ν (σ f)) :
    ∃ e m, IsTransitiveType G (genus k E) e m := by
  classical
  set g := genus k E with hgdef
  have hpos : 0 < g ^ 3 - g := by
    have : g * 9 ≤ g ^ 3 := by nlinarith [Nat.pow_le_pow_left hg 2, pow_succ g 2]
    omega
  have horb : ∀ ν : curvePoints k E, ν.1 ∈ weierstrassSet k E g →
      (orbit G ν).ncard = g ^ 3 - g := fun ν hν => by
    rw [← hcard, ← Set.ncard_image_of_injective _ Subtype.val_injective]
    congr 1
    ext μ
    constructor
    · rintro ⟨_, ⟨σ, rfl⟩, rfl⟩
      exact comp_mem_weierstrassSet hν σ.1.symm
    · intro hμ
      obtain ⟨σ, hσ, h⟩ := htrans _ hν _ hμ
      exact ⟨⟨μ, hμ.1⟩, ⟨⟨σ⁻¹, G.inv_mem hσ⟩, Subtype.ext h.symm⟩, rfl⟩
  have hstab : ∀ ν : curvePoints k E, ν.1 ∈ weierstrassSet k E g →
      Nat.card (stabilizer G ν) * (g ^ 3 - g) = Nat.card G := fun ν hν => by
    rw [← horb ν hν, ← index_stabilizer]
    exact Subgroup.card_mul_index _
  obtain ⟨ν₀, hν₀⟩ : (weierstrassSet k E g).Nonempty := by
    rw [Set.nonempty_iff_ne_empty]
    intro h
    rw [h, Set.ncard_empty] at hcard
    omega
  obtain ⟨g', hq⟩ := exists_quotient (k := k) (E := E) G
  obtain ⟨T, hT, -⟩ := hq.hurwitz
  obtain ⟨l, hl1, hl2, hl3⟩ := hq.signature
  have hmem : ∀ ν : curvePoints k E, Nat.card (stabilizer G ν) = 1 ∨
      (2 ≤ Nat.card (stabilizer G ν) ∧ Nat.card (stabilizer G ν) ∈ l) := fun ν => by
    have h1 : 0 < Nat.card (stabilizer G ν) := Nat.card_pos
    by_cases h2 : Nat.card (stabilizer G ν) = 1
    · exact .inl h2
    refine .inr ⟨by omega, ?_⟩
    have h3 := hl2 _ (show 2 ≤ Nat.card (stabilizer G ν) by omega)
    have hfin : {μ : curvePoints k E | Nat.card (stabilizer G μ) =
        Nat.card (stabilizer G ν)}.Finite := T.finite_toSet.subset fun μ hμ => by
      by_contra hμT
      rw [Set.mem_setOf_eq, hT μ hμT, Subgroup.card_bot] at hμ
      exact h2 hμ.symm
    have h4 := (Set.ncard_pos hfin).2 ⟨ν, rfl⟩
    by_contra h5
    rw [List.count_eq_zero_of_not_mem h5, zero_mul] at h3
    have := Nat.mul_pos h4 h1
    omega
  set e := Nat.card (stabilizer G (⟨ν₀, hν₀.1⟩ : curvePoints k E)) with he
  have hGe : Nat.card G = e * (g ^ 3 - g) := (hstab ⟨ν₀, hν₀.1⟩ hν₀).symm
  obtain ⟨-, m, hperm, hcases⟩ := signature_of_list (h := g') hg hGe Nat.card_pos hl1
    ((hmem ⟨ν₀, hν₀.1⟩).imp id And.right) hl3
  refine ⟨e, m, hGe, fun ν hν => ?_, fun n hn => ?_, fun ν => ?_, hcases⟩
  · exact Nat.eq_of_mul_eq_mul_right hpos ((hstab ν hν).trans hGe)
  · rw [hl2 n hn, hperm.count_eq, List.count_filter (by simpa using hn)]
  · refine (hmem ν).imp id fun h => hperm.mem_iff.2 (List.mem_filter.2 ⟨h.2, by simpa using h.1⟩)

variable {G : Subgroup (E ≃ₐ[k] E)} [Finite G] {e : ℕ} {m : List ℕ}
  (h : IsTransitiveType G (genus k E) e m)
include h

/-- Points with a stabiliser of order `n ≠ e` are not Weierstrass points. -/
theorem IsTransitiveType.notMem {ν : curvePoints k E} (hν : Nat.card (stabilizer G ν) ≠ e) :
    ν.1 ∉ weierstrassSet k E (genus k E) := fun hw => hν (h.stab ν hw)

theorem IsTransitiveType.exists_fixing {n d : ℕ} (hn : n ∈ m) (h2 : 2 ≤ n) (hne : n ≠ e)
    (hd : d ∣ n) : ∃ σ ∈ G, ∃ ν : curvePoints k E, ν.1 ∉ weierstrassSet k E (genus k E) ∧
      σ • ν = ν ∧ orderOf σ = d := by
  have h1 := h.count n h2
  have h3 : 0 < m.count n * Nat.card G := Nat.mul_pos (List.count_pos_iff.2 hn) Nat.card_pos
  obtain ⟨ν, hν⟩ : {ν : curvePoints k E | Nat.card (stabilizer G ν) = n}.Nonempty := by
    rw [Set.nonempty_iff_ne_empty]
    intro h0
    rw [h0, Set.ncard_empty, zero_mul] at h1
    omega
  haveI := isCyclic_stabilizer G ν
  obtain ⟨τ, hτ⟩ := IsCyclic.exists_generator (α := stabilizer G ν)
  have hoτ : orderOf τ = n := (orderOf_eq_card_of_forall_mem_zpowers hτ).trans hν
  obtain ⟨c, rfl⟩ := hd
  have hc : 0 < c := Nat.pos_of_ne_zero fun h0 => by rw [h0] at h2; omega
  have hfix : (τ ^ c).1 • ν = ν := (τ ^ c).2
  refine ⟨(τ ^ c).1.1, (τ ^ c).1.2, ν, h.notMem (hν ▸ hne), hfix, ?_⟩
  rw [Subgroup.orderOf_coe, Subgroup.orderOf_coe, orderOf_pow_of_dvd hc.ne'
    (by rw [hoτ]; exact dvd_mul_left _ _), hoτ, Nat.mul_div_cancel _ hc]

/-- **Seven of the 14 types are impossible** by the count of fixed points. -/
theorem IsTransitiveType.cases₁ :
    (genus k E = 3 ∧ e = 1 ∧ (m = [2, 2, 2, 3] ∨ m = [3, 4, 4])) ∨
      (genus k E = 3 ∧ e = 7 ∧ m = [2, 3, 7]) ∨ (genus k E = 4 ∧ e = 1 ∧ m = [2, 5, 5]) ∨
      (genus k E = 4 ∧ e = 2 ∧ m = [2, 4, 5]) ∨ (genus k E = 6 ∧ e = 2 ∧ m = [2, 3, 7]) := by
  rcases h.cases with ⟨h1, h2, h3⟩ | ⟨a, b, c, h1, h2⟩
  · exact .inl ⟨h1, h2, .inl h3⟩
  have key : ∀ n d, n ∈ m → 2 ≤ n → n ≠ e → d ∣ n → (genus k E = 3 ∧ (d = 6 ∨ d = 9)) ∨
      (genus k E = 4 ∧ d = 15) ∨ (genus k E = 5 ∧ d = 10) → False := by
    intro n d hn h2 hne hd hc
    obtain ⟨σ, -, ν, h3, h4, h5⟩ := h.exists_fixing hn h2 hne hd
    rcases hc with ⟨hg, rfl | rfl⟩ | ⟨hg, rfl⟩ | ⟨hg, rfl⟩
    · exact no_order_six h3 h4 hg h5
    · exact no_order_nine h3 h4 hg h5
    · exact no_order_fifteen h3 h4 hg h5
    · exact no_order_ten h3 h4 hg h5
  subst h1
  simp only [WeierstrassSignature.triangleCases, List.mem_cons, Prod.mk.injEq, List.not_mem_nil,
    or_false] at h2
  rcases h2 with ⟨hg, rfl, rfl, rfl, rfl⟩ | ⟨hg, rfl, rfl, rfl, rfl⟩ | ⟨hg, rfl, rfl, rfl, rfl⟩ |
    ⟨hg, rfl, rfl, rfl, rfl⟩ | ⟨hg, rfl, rfl, rfl, rfl⟩ | ⟨hg, rfl, rfl, rfl, rfl⟩ |
    ⟨hg, rfl, rfl, rfl, rfl⟩ | ⟨hg, rfl, rfl, rfl, rfl⟩ | ⟨hg, rfl, rfl, rfl, rfl⟩ |
    ⟨hg, rfl, rfl, rfl, rfl⟩ | ⟨hg, rfl, rfl, rfl, rfl⟩ | ⟨hg, rfl, rfl, rfl, rfl⟩ |
    ⟨hg, rfl, rfl, rfl, rfl⟩
  · exact (key 12 6 (by simp) (by norm_num) (by norm_num) (by norm_num) (by simp [hg])).elim
  · exact (key 6 6 (by simp) (by norm_num) (by norm_num) (by norm_num) (by simp [hg])).elim
  · exact (key 6 6 (by simp) (by norm_num) (by norm_num) (by norm_num) (by simp [hg])).elim
  · exact .inl ⟨hg, rfl, .inr rfl⟩
  · exact (key 12 6 (by simp) (by norm_num) (by norm_num) (by norm_num) (by simp [hg])).elim
  · exact (key 6 6 (by simp) (by norm_num) (by norm_num) (by norm_num) (by simp [hg])).elim
  · exact (key 9 9 (by simp) (by norm_num) (by norm_num) (by norm_num) (by simp [hg])).elim
  · exact .inr (.inl ⟨hg, rfl, rfl⟩)
  · exact (key 15 15 (by simp) (by norm_num) (by norm_num) (by norm_num) (by simp [hg])).elim
  · exact .inr (.inr (.inl ⟨hg, rfl, rfl⟩))
  · exact .inr (.inr (.inr (.inl ⟨hg, rfl, rfl⟩)))
  · exact (key 10 10 (by simp) (by norm_num) (by norm_num) (by norm_num) (by simp [hg])).elim
  · exact .inr (.inr (.inr (.inr ⟨hg, rfl, rfl⟩)))

end RiemannRoch
