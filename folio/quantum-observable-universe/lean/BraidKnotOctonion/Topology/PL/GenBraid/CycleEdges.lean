-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.GenBraid.LevelClosure

set_option autoImplicit false

/-!
# The edges of one component of a braid closure

The component of `GenBraid.genClosure` through the start position `r` is made of the passes of
the strands in the cycle of `r` under the end permutation: the strip pieces of those strands,
then their closing arcs. Name the strands of the cycle by an index set `Fin m`, through a map
`e : Fin m → Fin n` onto the cycle. Then the directed edges of the component are the edges of the
braid on `m` strands with positions `B.pos (e p)`, closed by arcs at the levels `lvl (e p)`: a
`LevelClosure` in which the strands keep the levels they have in the big braid.

This is what extracting one component of a closed braid needs: the component is the closure of
the sub-braid on its own strands, with its closing arcs at their old levels, and a straight-line
family of `LevelClosure`s (`LevelClosure.mix`) can then move those levels and positions.

## What is a THEOREM here

* `GenBraid.comp_dedges_level` : **the directed edges of the component through `r` are the edges
  of the sub-braid on the cycle of `r`, closed at the old levels.**
* `LevelClosure.distinct_mix` : a straight-line family of strand positions never meets when on
  each piece the two ends differ by one translation, or keep the strands in one order in `y`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (closureRect lvl)
open LevelClosure (lS lT)

namespace GenBraid

variable {n K m : ℕ} (B : GenBraid n K)

/-- The directed edges of the component through `r` are the pieces of the passes of the strands
in the cycle of `r`. -/
lemma comp_dedges_pt (r : Fin n) : (B.comp B.perm r).dedges =
    {d | ∃ q, B.perm.SameCycle r q ∧ ∃ k < K + 5, d = (B.pt q k 0, B.pt q k 1)} := by
  have hseg : ∀ i : Fin ((B.comp B.perm r).n + 1),
      ((B.comp B.perm r).v i, (B.comp B.perm r).v ((B.comp B.perm r).next i)) =
        (B.pt ((B.perm ^ (i.val / (K + 5))) r) (i.val % (K + 5)) 0,
          B.pt ((B.perm ^ (i.val / (K + 5))) r) (i.val % (K + 5)) 1) := fun i => by
    have h0 := B.comp_seg r i 0
    have h1 := B.comp_seg r i 1
    rw [Polygon.seg_zero] at h0
    rw [Polygon.seg_one] at h1
    rw [h0, h1]
  ext d
  constructor
  · rintro ⟨i, rfl⟩
    exact ⟨_, ⟨(i.val / (K + 5) : ℕ), rfl⟩, _, Nat.mod_lt _ (by omega), hseg i⟩
  · rintro ⟨q, hq, k, hk, rfl⟩
    obtain ⟨a, ha⟩ := hq.exists_nat_pow_eq
    set c := a % period B.perm r
    have hc : c < period B.perm r := Nat.mod_lt _ (period_pos _ _)
    have hcq : (B.perm ^ c) r = q := by
      have := Function.iterate_mod_minimalPeriod_eq (f := B.perm) (x := r) (n := a)
      simp only [Equiv.Perm.iterate_eq_pow] at this
      exact this.trans ha
    have hN := B.comp_N B.perm r
    have hi : c * (K + 5) + k < (B.comp B.perm r).n + 1 := by rw [hN]; nlinarith
    refine ⟨⟨c * (K + 5) + k, hi⟩, ?_⟩
    refine Eq.trans ?_ (hseg ⟨c * (K + 5) + k, hi⟩).symm
    have e1 : (c * (K + 5) + k) / (K + 5) = c := by
      rw [Nat.mul_comm, Nat.mul_add_div (by omega), Nat.div_eq_of_lt hk, Nat.add_zero]
    have e2 : (c * (K + 5) + k) % (K + 5) = k := by
      rw [Nat.mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt hk]
    simp only [e1, e2, hcq]

/-- **The directed edges of the component through `r` are the edges of the sub-braid on the cycle
of `r`, closed at the old levels.** The strands of the cycle are named by `e : Fin m → Fin n`. -/
theorem comp_dedges_level (r : Fin n) (e : Fin m → Fin n)
    (he : ∀ q, B.perm.SameCycle r q ↔ ∃ p, e p = q) :
    (B.comp B.perm r).dedges =
      edgeSet (lS B.x (fun p j => B.pos (e p) j) (fun p => lvl (e p)) fun _ => 0)
        (lT B.x (fun p j => B.pos (e p) j) (fun p => lvl (e p)) fun _ => 0) := by
  rw [comp_dedges_pt]
  ext d
  constructor
  · rintro ⟨q, hq, k, hk, rfl⟩
    by_cases hkK : k < K
    · obtain ⟨p, rfl⟩ := (he q).1 hq
      refine ⟨Sum.inl (p, ⟨k, hkK⟩), ?_⟩
      rw [B.pt_strip _ hkK, B.pt_strip _ hkK]
      simp [lS, lT, xlerp, lerpYZ]
    · obtain ⟨p, hp⟩ := (he (B.perm q)).1 (hq.trans (Equiv.Perm.SameCycle.refl _ _ |>.apply_right))
      refine ⟨Sum.inr (p, ⟨k - K, by omega⟩), ?_⟩
      rw [B.pt_arc _ hkK, B.pt_arc _ hkK]
      simp [lS, lT, hp]
  · rintro ⟨⟨p, k⟩ | ⟨p, j⟩, rfl⟩
    · refine ⟨e p, (he _).2 ⟨p, rfl⟩, k, by omega, ?_⟩
      rw [B.pt_strip _ k.isLt, B.pt_strip _ k.isLt]
      simp [lS, lT, xlerp, lerpYZ]
    · refine ⟨B.perm.symm (e p), ?_, K + j, by omega, ?_⟩
      · exact ((he _).2 ⟨p, rfl⟩).trans
          (Equiv.Perm.sameCycle_apply_right.1 (by simpa using Equiv.Perm.SameCycle.refl _ _))
      · rw [B.pt_arc _ (by omega), B.pt_arc _ (by omega), Equiv.apply_symm_apply,
          Nat.add_sub_cancel_left]
        simp [lS, lT]

end GenBraid

namespace LevelClosure

variable {n K : ℕ}

/-- A weighted average of two strict inequalities is strict. -/
lemma wavg_lt {a a' b b' s : ℝ} (ha : a < a') (hb : b < b') (hs0 : 0 ≤ s) (hs1 : s ≤ 1) :
    (1 - s) * a + s * b < (1 - s) * a' + s * b' := by
  have e : (1 - s) * a' + s * b' - ((1 - s) * a + s * b) = (a' - a) + s * ((b' - b) - (a' - a)) := by
    ring
  rcases le_total (a' - a) (b' - b) with h | h
  · nlinarith [mul_nonneg hs0 (sub_nonneg.2 h)]
  · nlinarith [mul_nonneg (sub_nonneg.2 hs1) (sub_nonneg.2 h)]

/-- The two ends of every piece of `P₀` are those of `P₁` moved by one vector `v`. -/
def ShiftOn (P₀ P₁ : Fin n → Fin (K + 1) → ℝ × ℝ) (j : Fin K) : Prop :=
  ∃ v : ℝ × ℝ, ∀ p, P₀ p j.castSucc = P₁ p j.castSucc + v ∧ P₀ p j.succ = P₁ p j.succ + v

/-- On piece `j`, strand `p` is below strand `p'` (smaller `y`) at both ends, in `P₀` and in
`P₁`. -/
def BelowOn (P₀ P₁ : Fin n → Fin (K + 1) → ℝ × ℝ) (j : Fin K) (p p' : Fin n) : Prop :=
  (P₀ p j.castSucc).1 < (P₀ p' j.castSucc).1 ∧ (P₀ p j.succ).1 < (P₀ p' j.succ).1 ∧
    (P₁ p j.castSucc).1 < (P₁ p' j.castSucc).1 ∧ (P₁ p j.succ).1 < (P₁ p' j.succ).1

/-- **A straight-line family whose strands never meet.** If, on every piece, either `P₀` is `P₁`
moved by one vector, or any two strands keep their order in `y` at both ends of the piece in both
`P₀` and `P₁`, then the strands of `mixP t P₀ P₁` never meet, as long as those of `P₁` do not. -/
theorem distinct_mix {P₀ P₁ : Fin n → Fin (K + 1) → ℝ × ℝ} (h₁ : Distinct P₁)
    (h : ∀ j, ShiftOn P₀ P₁ j ∨ ∀ p p', p ≠ p' → BelowOn P₀ P₁ j p p' ∨ BelowOn P₀ P₁ j p' p)
    {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : Distinct (mixP t P₀ P₁) := by
  obtain ⟨ht0, ht1⟩ := ht
  intro j u hu p p' he
  rcases h j with ⟨v, hv⟩ | hsep
  · refine h₁ j u hu p p' ?_
    have e : ∀ q, lerpYZ (mixP t P₀ P₁) q j u =
        ((lerpYZ P₁ q j u).1 + (1 - t) * v.1, (lerpYZ P₁ q j u).2 + (1 - t) * v.2) := by
      intro q
      obtain ⟨h0, h1⟩ := hv q
      simp only [lerpYZ, mixP, h0, h1, Prod.fst_add, Prod.snd_add, Prod.mk.injEq]
      constructor <;> ring
    rw [e p, e p'] at he
    simp only [Prod.mk.injEq, add_left_inj] at he
    exact Prod.ext he.1 he.2
  · by_contra hne
    obtain ⟨hu0, hu1⟩ := hu
    have hfst := congrArg Prod.fst he
    simp only [lerpYZ, mixP] at hfst
    have lt : ∀ {a b c d a' b' c' d' : ℝ}, a < a' → b < b' → c < c' → d < d' →
        (1 - u) * ((1 - t) * a + t * c) + u * ((1 - t) * b + t * d) <
          (1 - u) * ((1 - t) * a' + t * c') + u * ((1 - t) * b' + t * d') := by
      intro a b c d a' b' c' d' h1 h2 h3 h4
      exact wavg_lt (wavg_lt h1 h3 ht0 ht1) (wavg_lt h2 h4 ht0 ht1) hu0 hu1
    rcases hsep p p' hne with ⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4⟩
    · exact absurd hfst (lt h1 h2 h3 h4).ne
    · exact absurd hfst (lt h1 h2 h3 h4).ne'

end LevelClosure

end QOU.MathlibExt.PL
