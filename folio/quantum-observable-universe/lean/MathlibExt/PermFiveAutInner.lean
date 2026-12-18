import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Tactic.IntervalCases
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Data.Fin.VecNotation

/-!
# Every automorphism of `S₅` is inner

Bean `qou-bqt0`, item (a). The Descartes rigidity argument for Bring's curve uses that every
automorphism of `S₅` is inner (Hölder 1895: `Aut(Sₙ) = Inn(Sₙ)` for `n ≠ 6`). Mathlib has the
inner automorphisms (`MulAut.conj`) but not this theorem. This file proves it for `n = 5`.

**Theorem** (`PermFiveAut.mulAut_eq_conj`). For every `φ : MulAut (Perm (Fin 5))` there is
`π : Perm (Fin 5)` with `φ = MulAut.conj π`; equivalently `MulAut.conj` is surjective
(`PermFiveAut.conj_surjective`).

**Proof.**
1. `φ` preserves the sign, since `sign ∘ φ` is a surjective homomorphism to `ℤˣ` and `sign` is
   the only one (`Equiv.Perm.eq_sign_of_surjective_hom`).
2. In `S₅` an odd involution is a transposition: its cycle type is `k` copies of `2` with
   `2k ≤ 5`, and the sign `(-1)^k = -1` forces `k = 1`. So `φ` sends transpositions to
   transpositions.
3. The four transpositions `(0 j)`, `j = 1, …, 4`, pairwise fail to commute, so their images do.
   Two non-commuting transpositions meet in exactly one point; four pairwise such transpositions
   share one common point `c` (three that met pairwise without a common point would form a
   triangle `{p,q}, {p,r}, {q,r}`, and no fourth transposition meets all three in one point).
   So `φ (0 j) = (c dⱼ)` with `c, d₁, …, d₄` distinct.
4. `π := (0 ↦ c, j ↦ dⱼ)` is a permutation, and `φ` agrees with conjugation by `π` on the
   transpositions through `0`, hence on all transpositions (`(x y) = (0 x)(0 y)(0 x)`), which
   generate `S₅` (`Equiv.Perm.closure_isSwap`).

The general lemmas on transpositions (`meet_of_not_commute`, `reorient`, `second_eq`,
`second_ne`, `no_mixed`) hold over any type with decidable equality.

No `sorry`, no axiom, no `native_decide`; `#print axioms` lists `propext`, `Classical.choice`,
`Quot.sound` only.
-/

set_option autoImplicit false

open Equiv Equiv.Perm

namespace PermFiveAut

variable {α : Type*} [DecidableEq α]

/-- Two transpositions that do not commute share a point (disjoint transpositions commute).
    TODO upstream: `Mathlib.GroupTheory.Perm.Support`. -/
theorem meet_of_not_commute {x y u v : α}
    (h : ¬Commute (swap x y) (swap u v)) : x = u ∨ x = v ∨ y = u ∨ y = v := by
  by_contra hc
  push_neg at hc
  obtain ⟨hxu, hxv, hyu, hyv⟩ := hc
  refine h (Perm.Disjoint.commute fun z => ?_)
  by_cases hz : z = x ∨ z = y
  · right
    rcases hz with rfl | rfl
    · exact swap_apply_of_ne_of_ne hxu hxv
    · exact swap_apply_of_ne_of_ne hyu hyv
  · left
    push_neg at hz
    exact swap_apply_of_ne_of_ne hz.1 hz.2

/-- A transposition that does not commute with `swap p q` meets `{p, q}` in exactly one point:
it is `swap e f` with `e ∈ {p, q}` and `f ∉ {p, q}`. -/
theorem reorient {p q u v : α} (huv : u ≠ v)
    (h : ¬Commute (swap p q) (swap u v)) :
    ∃ e f, swap u v = swap e f ∧ (e = p ∨ e = q) ∧ f ≠ p ∧ f ≠ q ∧ e ≠ f := by
  have hne : swap u v ≠ swap p q := fun he => h (he ▸ Commute.refl _)
  rcases meet_of_not_commute h with rfl | rfl | rfl | rfl
  · refine ⟨p, v, rfl, Or.inl rfl, huv.symm, fun hv => hne (by rw [hv]), huv⟩
  · refine ⟨p, u, swap_comm _ _, Or.inl rfl, huv, fun hu => hne (by rw [hu, swap_comm]),
      huv.symm⟩
  · refine ⟨q, v, rfl, Or.inr rfl, fun hv => hne (by rw [hv, swap_comm]), huv.symm, huv⟩
  · refine ⟨q, u, swap_comm _ _, Or.inr rfl, fun hu => hne (by rw [hu]), huv, huv.symm⟩

/-- Two non-commuting transpositions `swap e f`, `swap e' f'` with `e ≠ e'`, `f ≠ e'` and
`f' ≠ e` share their second point. -/
theorem second_eq {e f e' f' : α} (hee : e ≠ e') (hf : f ≠ e') (hf' : f' ≠ e)
    (h : ¬Commute (swap e f) (swap e' f')) : f = f' := by
  rcases meet_of_not_commute h with h1 | h1 | h1 | h1
  · exact absurd h1 hee
  · exact absurd h1.symm hf'
  · exact absurd h1 hf
  · exact h1

/-- Two transpositions through the same point `e` that do not commute have different second
points. -/
theorem second_ne {e f f' : α} (h : ¬Commute (swap e f) (swap e f')) : f ≠ f' := by
  rintro rfl; exact h (Commute.refl _)

/-- Three pairwise non-commuting transpositions `swap e f₁`, `swap e f₂`, `swap e' f₃` with
`e ≠ e'` and second points off the other centre cannot exist. -/
theorem no_mixed {e e' f₁ f₂ f₃ : α} (hee : e ≠ e') (hf₁ : f₁ ≠ e') (hf₂ : f₂ ≠ e')
    (hf₃ : f₃ ≠ e) (n₁₂ : ¬Commute (swap e f₁) (swap e f₂))
    (n₁₃ : ¬Commute (swap e f₁) (swap e' f₃)) (n₂₃ : ¬Commute (swap e f₂) (swap e' f₃)) :
    False :=
  second_ne n₁₂ ((second_eq hee hf₁ hf₃ n₁₃).trans (second_eq hee hf₂ hf₃ n₂₃).symm)

/-- Non-commutation is symmetric. -/
theorem not_commute_symm {G : Type*} [Monoid G] {a b : G} (h : ¬Commute a b) :
    ¬Commute b a := fun hc => h hc.symm


/-- In `S₅` an odd involution is a transposition. -/
theorem isSwap_of_sign_of_mul_self {σ : Perm (Fin 5)} (hs : sign σ = -1) (h2 : σ * σ = 1) :
    σ.IsSwap := by
  have hord : orderOf σ ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [pow_two]; exact h2)
  have hct : ∀ n ∈ σ.cycleType, n = 2 := by
    intro n hn
    have h1 := (Nat.dvd_prime Nat.prime_two).1 ((dvd_of_mem_cycleType hn).trans hord)
    have h2 := two_le_of_mem_cycleType hn
    omega
  have hrep : σ.cycleType = Multiset.replicate (Multiset.card σ.cycleType) 2 :=
    Multiset.eq_replicate.2 ⟨rfl, hct⟩
  set k := Multiset.card σ.cycleType with hk
  have hsum : σ.cycleType.sum = 2 * k := by
    rw [hrep, Multiset.sum_replicate, smul_eq_mul, mul_comm]
  have hle : σ.cycleType.sum ≤ 5 := by
    rw [sum_cycleType]; exact (Finset.card_le_univ _).trans (by simp)
  have hsign : sign σ = (-1) ^ (σ.cycleType.sum + k) := sign_of_cycleType σ
  rw [hsum] at hsign hle
  have hk1 : k = 1 := by
    have : k ≤ 2 := by omega
    interval_cases k
    · rw [hs] at hsign; exact absurd hsign (by decide)
    · rfl
    · rw [hs] at hsign; exact absurd hsign (by decide)
  rw [← card_support_eq_two, ← sum_cycleType, hsum, hk1]

/-- An automorphism of `Perm β` preserves the sign: `sign ∘ φ` is a surjective homomorphism to
`ℤˣ`, and `sign` is the only one.
    TODO upstream: `Mathlib.GroupTheory.Perm.Sign`. -/
theorem sign_apply_mulAut {β : Type*} [DecidableEq β] [Fintype β] [Nontrivial β]
    (φ : MulAut (Perm β)) (σ : Perm β) : sign (φ σ) = sign σ := by
  have hs : Function.Surjective (sign.comp φ.toMonoidHom) :=
    (sign_surjective (α := β)).comp φ.surjective
  have := eq_sign_of_surjective_hom hs
  exact DFunLike.congr_fun this σ

/-- An automorphism of `S₅` sends transpositions to transpositions. -/
theorem isSwap_mulAut (φ : MulAut (Perm (Fin 5))) {σ : Perm (Fin 5)} (h : σ.IsSwap) :
    (φ σ).IsSwap := by
  obtain ⟨x, y, hxy, rfl⟩ := h
  refine isSwap_of_sign_of_mul_self ?_ ?_
  · rw [sign_apply_mulAut, sign_swap hxy]
  · rw [← map_mul, swap_mul_self, map_one]

/-- A group automorphism maps non-commuting elements to non-commuting elements. -/
theorem not_commute_mulAut {G : Type*} [Group G] (φ : MulAut G) {a b : G}
    (h : ¬Commute a b) : ¬Commute (φ a) (φ b) := fun hc =>
  h (φ.injective (by rw [map_mul, map_mul]; exact hc))

/-- The four transpositions through `0` pairwise fail to commute. -/
theorem not_commute_swap_zero : ∀ j k : Fin 5, j ≠ 0 → k ≠ 0 → j ≠ k →
    ¬Commute (swap (0 : Fin 5) j) (swap 0 k) := by
  unfold Commute SemiconjBy; decide

/-- **Every automorphism of `S₅` is inner** (Hölder 1895 for `n ≠ 6`).
    TODO upstream: `Mathlib.GroupTheory.Perm` (as `Aut(Sₙ) = Inn(Sₙ)`, `n ≠ 6`). -/
theorem mulAut_eq_conj (φ : MulAut (Perm (Fin 5))) : ∃ π : Perm (Fin 5), φ = MulAut.conj π := by
  have hsw : ∀ j : Fin 5, j ≠ 0 → (φ (swap 0 j)).IsSwap := fun j hj =>
    isSwap_mulAut φ ⟨0, j, hj.symm, rfl⟩
  have hnc : ∀ j k : Fin 5, j ≠ 0 → k ≠ 0 → j ≠ k → ¬Commute (φ (swap 0 j)) (φ (swap 0 k)) :=
    fun j k hj hk hjk => not_commute_mulAut φ (not_commute_swap_zero j k hj hk hjk)
  obtain ⟨p, q, hpq, h1⟩ := hsw 1 (by decide)
  obtain ⟨u2, v2, huv2, h2⟩ := hsw 2 (by decide)
  obtain ⟨u3, v3, huv3, h3⟩ := hsw 3 (by decide)
  obtain ⟨u4, v4, huv4, h4⟩ := hsw 4 (by decide)
  have n12 := hnc 1 2 (by decide) (by decide) (by decide)
  have n13 := hnc 1 3 (by decide) (by decide) (by decide)
  have n14 := hnc 1 4 (by decide) (by decide) (by decide)
  have n23 := hnc 2 3 (by decide) (by decide) (by decide)
  have n24 := hnc 2 4 (by decide) (by decide) (by decide)
  have n34 := hnc 3 4 (by decide) (by decide) (by decide)
  rw [h1, h2] at n12; rw [h1, h3] at n13; rw [h1, h4] at n14
  obtain ⟨e2, f2, g2, he2, hf2p, hf2q, hef2⟩ := reorient huv2 n12
  obtain ⟨e3, f3, g3, he3, hf3p, hf3q, hef3⟩ := reorient huv3 n13
  obtain ⟨e4, f4, g4, he4, hf4p, hf4q, hef4⟩ := reorient huv4 n14
  rw [h2, h3, g2, g3] at n23; rw [h2, h4, g2, g4] at n24; rw [h3, h4, g3, g4] at n34
  rw [g2] at h2; rw [g3] at h3; rw [g4] at h4
  -- the three second transpositions all pass through the same point `c` of `{p, q}`
  have key : ∃ c d, (c = p ∧ d = q ∨ c = q ∧ d = p) ∧ e2 = c ∧ e3 = c ∧ e4 = c := by
    have hqp := hpq.symm
    have n32 := not_commute_symm n23
    have n42 := not_commute_symm n24
    have n43 := not_commute_symm n34
    rcases he2 with rfl | rfl <;> rcases he3 with rfl | rfl <;> rcases he4 with rfl | rfl <;>
    first
      | exact ⟨_, _, Or.inl ⟨rfl, rfl⟩, rfl, rfl, rfl⟩
      | exact ⟨_, _, Or.inr ⟨rfl, rfl⟩, rfl, rfl, rfl⟩
      | exact (no_mixed (by assumption) (by assumption) (by assumption) (by assumption)
          n23 n24 n34).elim
      | exact (no_mixed (by assumption) (by assumption) (by assumption) (by assumption)
          n24 n23 n43).elim
      | exact (no_mixed (by assumption) (by assumption) (by assumption) (by assumption)
          n34 n32 n42).elim
  have key' : ∃ c d, φ (swap 0 1) = swap c d ∧ φ (swap 0 2) = swap c f2 ∧
      φ (swap 0 3) = swap c f3 ∧ φ (swap 0 4) = swap c f4 ∧ c ≠ d ∧
      f2 ≠ c ∧ f2 ≠ d ∧ f3 ≠ c ∧ f3 ≠ d ∧ f4 ≠ c ∧ f4 ≠ d ∧
      ¬Commute (swap c f2) (swap c f3) ∧ ¬Commute (swap c f2) (swap c f4) ∧
      ¬Commute (swap c f3) (swap c f4) := by
    obtain ⟨c, d, hcd, h2e, h3e, h4e⟩ := key
    rw [h2e] at h2 n23 n24; rw [h3e] at h3 n23 n34; rw [h4e] at h4 n24 n34
    rcases hcd with ⟨hc, hd⟩ | ⟨hc, hd⟩
    · subst hc hd
      exact ⟨_, _, h1, h2, h3, h4, hpq, hf2p, hf2q, hf3p, hf3q, hf4p, hf4q, n23, n24, n34⟩
    · subst hc hd
      exact ⟨_, _, by rw [h1, swap_comm], h2, h3, h4, hpq.symm, hf2q, hf2p, hf3q, hf3p, hf4q,
        hf4p, n23, n24, n34⟩
  clear key
  obtain ⟨c, d, h1', h2', h3', h4', hcd', hc2, hd2, hc3, hd3, hc4, hd4, n23', n24', n34'⟩ := key'
  have h23 := second_ne n23'
  have h24 := second_ne n24'
  have h34 := second_ne n34'
  let f : Fin 5 → Fin 5 := ![c, d, f2, f3, f4]
  have hinj : Function.Injective f := by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp [f] at h ⊢ <;>
      first | exact absurd h ‹_› | exact absurd h.symm ‹_›
  let π : Perm (Fin 5) := Equiv.ofBijective f (Finite.injective_iff_bijective.1 hinj)
  have hπ : ∀ i, π i = f i := fun _ => rfl
  refine ⟨π, ?_⟩
  -- `φ` and conjugation by `π` agree on the transpositions through `0`
  have hzero : ∀ j : Fin 5, j ≠ 0 → φ (swap 0 j) = MulAut.conj π (swap 0 j) := by
    intro j hj
    rw [MulAut.conj_apply, ← swap_apply_apply, hπ, hπ]
    fin_cases j
    · exact absurd rfl hj
    · exact h1'
    · exact h2'
    · exact h3'
    · exact h4'
  -- hence on every transposition
  have hall : Set.EqOn φ.toMonoidHom (MulAut.conj π).toMonoidHom {σ | σ.IsSwap} := by
    rintro σ ⟨x, y, hxy, rfl⟩
    show φ (swap x y) = MulAut.conj π (swap x y)
    by_cases hx : x = 0
    · subst hx; exact hzero y hxy.symm
    by_cases hy : y = 0
    · subst hy; rw [swap_comm]; exact hzero x hx
    have he : swap 0 x * swap y 0 * swap 0 x = swap x y := swap_mul_swap_mul_swap hy hxy.symm
    rw [← he, swap_comm y 0, map_mul, map_mul, map_mul, map_mul, hzero x hx, hzero y hy]
  have hhom := MonoidHom.eq_of_eqOn_dense closure_isSwap hall
  exact MulEquiv.ext fun σ => DFunLike.congr_fun hhom σ

/-- `MulAut.conj : S₅ → Aut(S₅)` is surjective. -/
theorem conj_surjective :
    Function.Surjective (MulAut.conj : Perm (Fin 5) →* MulAut (Perm (Fin 5))) := fun φ =>
  let ⟨π, h⟩ := mulAut_eq_conj φ
  ⟨π, h.symm⟩

end PermFiveAut
