/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.ConnectedSum.SideClosure
import QOU.Transcendental.BraidKnotOctonion.GenBraid.LevelMixCont
import QOU.BraidsAndKnots.GenBraid.ZeroPieces
import QOU.BraidsAndKnots.GenBraid.WordSlab

set_option autoImplicit false

/-!
# Conjugation: a crossing moves from the front of a braid word to its back

The closure of `c :: w` is Δ-equivalent to the closure of `w ++ [c]`
(`GenBraid.deltaEquiv_closureLink_conj`).

Write `a < b` for the two positions of `c`, with `a` passing over when `c` is positive. Three
straight-line families of closed braids (`LevelClosure`) do it, each a Δ-equivalence by
`EdgeSystem.deltaEquiv_of_family`:

1. lift the closing arcs of `a` and `b` to the heights `± 1` of the middle of the crossing, and
   pull the crossing flat: the strand of `a` now runs in the plane `z = ± 1` to the place of `b`,
   and the strand of `b` in the other plane to the place of `a`;
2. move the two arcs to each other's levels. They pass through each other, at different heights.
   Each strand still runs in its own plane, now from the end of the braid around its arc to the
   start, and its change of place moves from the start of the braid to its end;
3. put the crossing at the end back in its usual shape, and lower the arcs.

Between the lifted ends and the crossing, the braid is `w` in both pictures; at its two ends it
is padded by repeated breakpoints (`GenBraid.deltaEquiv_stutter_all'`).

## What is a THEOREM here

* `LevelClosure.mix` — a straight-line family of closed braids has Δ-equivalent ends, and the
  closing arcs correspond.
* `GenBraid.genClosure_dedges_level` — the closure of a generic braid as a `LevelClosure`.
* `GenBraid.deltaEquiv_closureLink_conj` — **conjugation.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace LevelClosure

open GenBraid (straight_vec)

variable {n K : ℕ}

/-- The corners of the closing arc at a level depend affinely on the level. -/
lemma straight_rect (m : ℝ) (lam₀ lam₁ ζ₀ ζ₁ : Fin n → ℝ) (r : Fin n) (j : Fin 5) (u : ℝ) :
    Straight fun t : unitInterval =>
      (![(GeomBraid.closureRect m (mixF t.1 lam₀ lam₁ r) j u).1,
        (GeomBraid.closureRect m (mixF t.1 lam₀ lam₁ r) j u).2, mixF t.1 ζ₀ ζ₁ r] :
          Fin 3 → ℝ) := by
  refine straight_vec (a := (GeomBraid.closureRect m (lam₀ r) j u).1)
    (a' := (GeomBraid.closureRect m (lam₁ r) j u).1)
    (b := (GeomBraid.closureRect m (lam₀ r) j u).2)
    (b' := (GeomBraid.closureRect m (lam₁ r) j u).2) (fun θ => ?_) (fun θ => ?_) (fun θ => rfl)
  all_goals fin_cases j <;> simp only [GeomBraid.closureRect, mixF] <;> ring

/-- **A straight-line family of closed braids has Δ-equivalent ends, and the closing arcs
correspond.** -/
theorem mix (hK : 0 < K) {x : Fin (K + 1) → ℝ} (hx : StrictMono x) (hx0 : x 0 = 0)
    (σ : Equiv.Perm (Fin n)) {P₀ P₁ : Fin n → Fin (K + 1) → ℝ × ℝ} {lam₀ lam₁ ζ₀ ζ₁ : Fin n → ℝ}
    (h0₀ : ∀ p, P₀ p 0 = (-lam₀ p, ζ₀ p)) (h0₁ : ∀ p, P₁ p 0 = (-lam₁ p, ζ₁ p))
    (hl₀ : ∀ p, P₀ p (Fin.last K) = (-lam₀ (σ p), ζ₀ (σ p)))
    (hl₁ : ∀ p, P₁ p (Fin.last K) = (-lam₁ (σ p), ζ₁ (σ p)))
    (hy₀ : ∀ p j, (P₀ p j).1 ≤ -1) (hy₁ : ∀ p j, (P₁ p j).1 ≤ -1)
    (hlam₀ : ∀ r, 0 < lam₀ r) (hlam₁ : ∀ r, 0 < lam₁ r)
    (hsep : ∀ t ∈ Icc (0 : ℝ) 1, ArcSep (mixF t lam₀ lam₁) (mixF t ζ₀ ζ₁))
    (hD : ∀ t ∈ Icc (0 : ℝ) 1, Distinct (mixP t P₀ P₁)) {L L' : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : L.dedges = edgeSet (lS x P₀ lam₀ ζ₀) (lT x P₀ lam₀ ζ₀))
    (hL' : L'.dedges = edgeSet (lS x P₁ lam₁ ζ₁) (lT x P₁ lam₁ ζ₁)) :
    DeltaEquiv L L' ∧ ∀ r, HostEquiv L (lS x P₀ lam₀ ζ₀ (.inr (r, 1))) (lT x P₀ lam₀ ζ₀ (.inr (r, 1)))
      L' (lS x P₁ lam₁ ζ₁ (.inr (r, 1))) (lT x P₁ lam₁ ζ₁ (.inr (r, 1))) := by
  have hE := fun t : unitInterval => edgeSystem_mix hK hx hx0 σ h0₀ h0₁ hl₀ hl₁ hy₀ hy₁ hlam₀
    hlam₁ t.2 (hsep t.1 t.2) (hD t.1 t.2)
  constructor
  · refine EdgeSystem.deltaEquiv_of_family
      (fun t : unitInterval => lS x (mixP t.1 P₀ P₁) (mixF t.1 lam₀ lam₁) (mixF t.1 ζ₀ ζ₁))
      (fun t : unitInterval => lT x (mixP t.1 P₀ P₁) (mixF t.1 lam₀ lam₁) (mixF t.1 ζ₀ ζ₁))
      (fun i => (mix_continuous x P₀ P₁ lam₀ lam₁ ζ₀ ζ₁ i).1)
      (fun i => (mix_continuous x P₀ P₁ lam₀ lam₁ ζ₀ ζ₁ i).2)
      hE ?_ ?_
    · simpa using hL
    · simpa using hL'
  · intro r
    have := EdgeSystem.hostEquiv_of_straight
      (fun t : unitInterval => lS x (mixP t.1 P₀ P₁) (mixF t.1 lam₀ lam₁) (mixF t.1 ζ₀ ζ₁))
      (fun t : unitInterval => lT x (mixP t.1 P₀ P₁) (mixF t.1 lam₀ lam₁) (mixF t.1 ζ₀ ζ₁))
      (by
        rintro (i | ⟨r, j⟩)
        · exact straight_vec (a := x i.2.castSucc) (a' := x i.2.castSucc) (fun θ => by ring)
            (fun θ => rfl) (fun θ => rfl)
        · exact straight_rect _ lam₀ lam₁ ζ₀ ζ₁ r j 0)
      (by
        rintro (i | ⟨r, j⟩)
        · exact straight_vec (a := x i.2.succ) (a' := x i.2.succ) (fun θ => by ring)
            (fun θ => rfl) (fun θ => rfl)
        · exact straight_rect _ lam₀ lam₁ ζ₀ ζ₁ r j 1)
      hE (L := L) (L' := L') (by simpa using hL) (by simpa using hL') (.inr (r, 1))
    simpa using this

end LevelClosure

namespace GenBraid

open QOU.BraidKnot QOU.Knot.BraidClosure GeomBraid LevelClosure

variable {n K : ℕ}

/-- **The closure of a generic braid is the closure by the arcs at levels `lvl` and height `0`.** -/
theorem genClosure_dedges_level (B : GenBraid n K) (hB : B.Distinct) :
    (B.genClosure hB).dedges =
      edgeSet (lS B.x B.pos lvl fun _ => 0) (lT B.x B.pos lvl fun _ => 0) := by
  rw [genClosure_dedges hB 1]
  congr 1
  · funext i
    rcases i with ⟨p, k⟩ | ⟨r, j⟩
    · rfl
    · fin_cases j <;> funext c <;> fin_cases c <;> simp [lS, rotV, closureRect]
  · funext i
    rcases i with ⟨p, k⟩ | ⟨r, j⟩
    · rfl
    · fin_cases j <;> funext c <;> fin_cases c <;> simp [lT, rotV, closureRect] <;> ring

/-- The marked edge of a closing arc, in the closure by levels. -/
lemma closeS_level (B : GenBraid n K) (r : Fin n) :
    B.closeS r = lS B.x B.pos lvl (fun _ => 0) (.inr (r, 1)) := by
  funext c; fin_cases c <;> simp [lS, closeS, rotV, closureRect]

lemma closeT_level (B : GenBraid n K) (r : Fin n) :
    B.closeT r = lT B.x B.pos lvl (fun _ => 0) (.inr (r, 1)) := by
  funext c; fin_cases c <;> simp [lT, closeT, rotV, closureRect] <;> ring

/-! ## The two strands of a crossing -/

section crossing

variable (c : BraidCrossing n)

lemma lvl_hi : lvl (hiIdx c.gen) = lvl (loIdx c.gen) + 1 := by
  simp [lvl, loIdx, hiIdx]

lemma swap_lo : crossingSwap c (loIdx c.gen) = hiIdx c.gen := by simp [crossingSwap]

lemma swap_hi : crossingSwap c (hiIdx c.gen) = loIdx c.gen := by simp [crossingSwap]

lemma swap_other {q : Fin n} (ha : q ≠ loIdx c.gen) (hb : q ≠ hiIdx c.gen) :
    crossingSwap c q = q := Equiv.swap_apply_of_ne_of_ne ha hb

lemma mid_lo : mid c (loIdx c.gen) =
    ((-lvl (loIdx c.gen) - lvl (hiIdx c.gen)) / 2, sg c) := by
  simp [mid, swap_lo]

lemma mid_hi : mid c (hiIdx c.gen) =
    ((-lvl (loIdx c.gen) - lvl (hiIdx c.gen)) / 2, -sg c) := by
  simp [mid, swap_hi, (loIdx_ne_hiIdx c.gen).symm]; ring

lemma mid_other {q : Fin n} (ha : q ≠ loIdx c.gen) (hb : q ≠ hiIdx c.gen) :
    mid c q = (-lvl q, 0) := by
  simp [mid, swap_other c ha hb, ha, hb]; ring

lemma sg_ne : sg c ≠ 0 := by unfold sg; split_ifs <;> norm_num

/-- A level between the levels of the two strands of `c` is one of them. -/
lemma eq_of_lvl_mem {q : Fin n} (h1 : lvl (loIdx c.gen) ≤ lvl q)
    (h2 : lvl q ≤ lvl (hiIdx c.gen)) : q = loIdx c.gen ∨ q = hiIdx c.gen := by
  simp only [lvl, loIdx, hiIdx] at h1 h2
  have h1' : c.gen.val ≤ q.val := by exact_mod_cast (by linarith : (c.gen.val : ℝ) ≤ q.val)
  have h2' : q.val ≤ c.gen.val + 1 := by
    exact_mod_cast (by push_cast at h2 ⊢; linarith : (q.val : ℝ) ≤ c.gen.val + 1)
  rcases Nat.lt_or_ge q.val (c.gen.val + 1) with h | h
  · left; exact Fin.ext (by simp [loIdx]; omega)
  · right; exact Fin.ext (by simp [hiIdx]; omega)

/-- **Positions on a piece near the ends.** The `y` of each position `q` is a mixture, with the
same weights for all `q`, of its own level, the level of its partner and the middle of the
crossing; the `z` is the height of `q` at the middle of the crossing times a common factor.
These never meet, as long as the weights of `q` and of its partner differ when the factor is
`0`. -/
theorem mixed_injective {α β γ φ : ℝ} (hα : 0 ≤ α) (hβ : 0 ≤ β) (hγ : 0 ≤ γ)
    (hs : α + β + γ = 1) (h0 : φ = 0 → α ≠ β) :
    Function.Injective fun q : Fin n =>
      (α * -lvl q + β * -lvl (crossingSwap c q) + γ * (mid c q).1, (mid c q).2 * φ) := by
  set a := loIdx c.gen
  set b := hiIdx c.gen
  have hab := loIdx_ne_hiIdx c.gen
  have hlb := lvl_hi c
  have hsg := sg_ne c
  -- the `y` of a position other than `a, b`, and of `a` and `b`
  have yo : ∀ q, q ≠ a → q ≠ b →
      α * -lvl q + β * -lvl (crossingSwap c q) + γ * (mid c q).1 = -lvl q := fun q ha hb => by
    rw [swap_other c ha hb, mid_other c ha hb]; linear_combination (-lvl q) * hs
  have zo : ∀ q, q ≠ a → q ≠ b → (mid c q).2 = 0 := fun q ha hb => by rw [mid_other c ha hb]
  have ya : α * -lvl a + β * -lvl (crossingSwap c a) + γ * (mid c a).1 =
      -lvl a - β - γ / 2 := by
    rw [swap_lo, mid_lo, hlb]; linear_combination (-lvl a) * hs
  have yb : α * -lvl b + β * -lvl (crossingSwap c b) + γ * (mid c b).1 =
      -lvl a - α - γ / 2 := by
    rw [swap_hi, mid_hi, hlb]; linear_combination (-lvl a) * hs
  intro q q' h
  simp only [Prod.mk.injEq] at h
  obtain ⟨hy, hz⟩ := h
  have key : ∀ r r', r ≠ a → r ≠ b → (r' = a ∨ r' = b) →
      α * -lvl r + β * -lvl (crossingSwap c r) + γ * (mid c r).1 ≠
        α * -lvl r' + β * -lvl (crossingSwap c r') + γ * (mid c r').1 := by
    intro r r' ha hb hr' e
    rw [yo r ha hb] at e
    have h1 : lvl a ≤ lvl r ∧ lvl r ≤ lvl b := by
      rcases hr' with rfl | rfl
      · rw [ya] at e; constructor <;> nlinarith
      · rw [yb] at e; constructor <;> nlinarith
    rcases eq_of_lvl_mem c h1.1 h1.2 with h | h
    · exact ha h
    · exact hb h
  by_cases hq : q = a ∨ q = b
  · by_cases hq' : q' = a ∨ q' = b
    · rcases hq with rfl | rfl <;> rcases hq' with rfl | rfl
      · rfl
      · exfalso
        rw [mid_lo, mid_hi] at hz
        have hφ : φ = 0 := by
          have : sg c * φ = 0 := by simp only at hz; linarith
          exact (mul_eq_zero.1 this).resolve_left hsg
        rw [ya, yb] at hy
        exact h0 hφ (by linarith)
      · exfalso
        rw [mid_lo, mid_hi] at hz
        have hφ : φ = 0 := by
          have : sg c * φ = 0 := by simp only at hz; linarith
          exact (mul_eq_zero.1 this).resolve_left hsg
        rw [ya, yb] at hy
        exact h0 hφ (by linarith)
      · rfl
    · push_neg at hq'
      exact absurd hy.symm (key q' q hq'.1 hq'.2 hq)
  · push_neg at hq
    by_cases hq' : q' = a ∨ q' = b
    · exact absurd hy (key q q' hq.1 hq.2 hq')
    · push_neg at hq'
      rw [yo q hq.1 hq.2, yo q' hq'.1 hq'.2] at hy
      exact lvl_injective (by linarith)

end crossing

/-! ## Where the strands of `c :: w` and of `w ++ [c]` are -/

section words

variable (c : BraidCrossing n) (w : BraidWord n)

lemma wordPos_single_zero (r : Fin n) : wordPos [c] r 0 = (-lvl r, 0) := by
  simp [wordPos, stripYZ, prefixPerm]

lemma wordPos_single_one (r : Fin n) : wordPos [c] r 1 = mid c r := by
  have := stripYZ_mid [c] (s := 0) (by simp) r
  simpa [wordPos, prefixPerm] using this

lemma wordPos_single_two (r : Fin n) : wordPos [c] r 2 = (-lvl (crossingSwap c r), 0) := by
  simp [wordPos, stripYZ, prefixPerm]

lemma endPerm_single : endPerm [c] = crossingSwap c := by simp [endPerm, prefixPerm]

lemma endPerm_cons (p : Fin n) : endPerm (c :: w) p = endPerm w (crossingSwap c p) := by
  have := endPerm_append [c] w
  simp only [List.singleton_append] at this
  rw [this, endPerm_single]; rfl

lemma wordPos_cons_small (p : Fin n) {j : ℕ} (hj : j ≤ 2) : wordPos (c :: w) p j = wordPos [c] p j := by
  have := wordPos_append_le [c] w [] p (j := j) (by simpa using hj)
  simpa using this

lemma wordPos_cons_add (p : Fin n) {i : ℕ} (hi : i ≤ 2 * w.length) :
    wordPos (c :: w) p (2 + i) = wordPos w (crossingSwap c p) i := by
  have := wordPos_slab [c] w [] p hi
  simp only [List.append_nil, List.singleton_append, List.length_singleton] at this
  rw [this, endPerm_single]

lemma wordPos_cons_last (p : Fin n) :
    wordPos (c :: w) p (2 * w.length + 2) = (-lvl (endPerm (c :: w) p), 0) := by
  have := wordPos_two_mul (c :: w) p (w.length + 1)
  rw [show 2 * (w.length + 1) = 2 * w.length + 2 by ring] at this
  rw [this]; rfl

lemma wordPos_snoc_le (q : Fin n) {i : ℕ} (hi : i ≤ 2 * w.length) :
    wordPos (w ++ [c]) q i = wordPos w q i := by
  have := wordPos_append_le w [c] [] q hi
  simpa using this

lemma wordPos_snoc_add (q : Fin n) {i : ℕ} (hi : i ≤ 2) :
    wordPos (w ++ [c]) q (2 * w.length + i) = wordPos [c] (endPerm w q) i := by
  have := wordPos_slab w [c] [] q (i := i) (by simpa using hi)
  simpa using this

lemma wordPos_fst_le (v : BraidWord n) (p : Fin n) (j : ℕ) : (wordPos v p j).1 ≤ -1 :=
  stripYZ_fst_le v _ _ _ ⟨le_rfl, zero_lt_one⟩

end words

/-! ## The four pictures -/

section pictures

variable (c : BraidCrossing n) (w : BraidWord n)

/-- The breakpoints `j / 2`. -/
noncomputable def xs (j : Fin (2 * w.length + 4 + 1)) : ℝ := (j.val : ℝ) / 2

lemma xs_strictMono : StrictMono (xs w) := fun a b h => by
  have : (a.val : ℝ) < b.val := by exact_mod_cast h
  simp only [xs]; linarith

lemma xs_zero : xs w 0 = 0 := by simp [xs]

/-- The height of position `q` at the middle of `c`. -/
noncomputable def zc (q : Fin n) : ℝ := (mid c q).2

/-- The braid of `c :: w` with its last breakpoint repeated twice. -/
noncomputable def braidA : GenBraid n (2 * w.length + 4) where
  x := xs w
  x_strictMono := xs_strictMono w
  x_zero := xs_zero w
  pos p i := wordPos (c :: w) p (min i.val (2 * w.length + 2))
  perm := endPerm (c :: w)
  pos_zero p := by simpa using wordPos_single_zero c p ▸ (wordPos_cons_small c w p (by norm_num))
  pos_last p := by
    simp only [Fin.val_last, show min (2 * w.length + 4) (2 * w.length + 2) = 2 * w.length + 2
      by omega]
    exact wordPos_cons_last c w p
  pos_fst_le p j := wordPos_fst_le _ _ _

/-- The braid of `w ++ [c]` with its first breakpoint repeated twice. -/
noncomputable def braidB : GenBraid n (2 * w.length + 4) where
  x := xs w
  x_strictMono := xs_strictMono w
  x_zero := xs_zero w
  pos p i := wordPos (w ++ [c]) p (i.val - 2)
  perm := endPerm (w ++ [c])
  pos_zero p := by
    show wordPos (w ++ [c]) p 0 = _
    rw [wordPos_snoc_le c w p (Nat.zero_le _)]
    have := wordPos_two_mul w p 0
    simpa [prefixPerm] using this
  pos_last p := by
    show wordPos (w ++ [c]) p (2 * w.length + 4 - 2) = _
    have := wordPos_two_mul (w ++ [c]) p (w.length + 1)
    rw [show 2 * (w.length + 1) = 2 * w.length + 4 - 2 by omega] at this
    rw [this]; simp [endPerm]
  pos_fst_le p j := wordPos_fst_le _ _ _

/-- Picture 1: the crossing pulled flat, its strands at the heights `zc`. -/
noncomputable def posC (p : Fin n) (j : Fin (2 * w.length + 4 + 1)) : ℝ × ℝ :=
  if j.val = 0 then (-lvl p, zc c p)
  else if j.val = 1 then (-lvl (crossingSwap c p), zc c p)
  else if j.val ≤ 2 * w.length + 2 then wordPos (c :: w) p j.val
  else (-lvl (endPerm (c :: w) p), zc c (endPerm (c :: w) p))

/-- Picture 2: the arcs at each other's levels; the change of place is at the end. -/
noncomputable def posD (p : Fin n) (j : Fin (2 * w.length + 4 + 1)) : ℝ × ℝ :=
  if j.val = 0 then (-lvl (crossingSwap c p), zc c p)
  else if j.val ≤ 2 * w.length + 3 then posC c w p j
  else (-lvl (crossingSwap c (endPerm (c :: w) p)), zc c (endPerm (c :: w) p))

end pictures

end GenBraid

end QOU.MathlibExt.PL
