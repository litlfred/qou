/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.TripStates

set_option autoImplicit false

/-!
# The braid relation gives Δ-equivalent closures

For crossings `c, e` on the generator `σᵢ` and `d` on `σᵢ₊₁`, with signs `ε₁, ε₂, ε₃`, the
words

  `u ++ [c, d, e] ++ v`   and   `u ++ [σᵢ₊₁^ε₃, σᵢ^ε₂, σᵢ₊₁^ε₁] ++ v`

have Δ-equivalent closures (`closureLink_braid`), unless the pattern is cyclic, `ε₁ = ε₃ ≠ ε₂`.
For equal signs this is the braid relation `σᵢ σᵢ₊₁ σᵢ = σᵢ₊₁ σᵢ σᵢ₊₁` and its inverse
(`closureLink_braid_uniform`); the other four acyclic patterns are the mixed relations such as
`σᵢ σᵢ₊₁ σᵢ⁻¹ = σᵢ₊₁⁻¹ σᵢ σᵢ₊₁`.

## The proof

As for far commutation (`closureLink_far`), both braids are slab replacements of the braid of
the first word, on the slab of its three crossings (breakpoints `2 |u|, …, 2 |u| + 6`):

1. on the slab the first word's picture is the triple state `tA1, tB1, tC1` (`wordPos_braid₁`),
   the second word's picture is `tA2, tB2, tC2` (`wordPos_braid₂`);
2. three straight-line steps join them, layer, slide, unlayer (`tripOK_layer`, `tripOK_slide`,
   `tripOK_unlayer`), and the strands never meet along them (`tripSt_sep4`,
   `slabDistinct_lerp`), so the closures are Δ-equivalent (`deltaEquiv_slab`);
3. both words induce the same permutation (`swap_braid`), so outside the slab the second braid
   has the positions of the first (`wordPos_append_le`, `wordPos_suffix`).

## What is a THEOREM here

* `GeomBraid.wordPos_three_*`, `GeomBraid.wordPos_three` — the positions on a slab of three
  crossings.
* `GeomBraid.swap_val`, `GeomBraid.mid_val` — a crossing's transposition and midpoint, read on
  the values of positions.
* `GeomBraid.wordPos_braid₁`, `GeomBraid.wordPos_braid₂` — the two word pictures as triple
  states.
* `GeomBraid.swap_braid` — `s₁ s₂ s₁ = s₂ s₁ s₂` for the adjacent transpositions.
* `GeomBraid.closureLink_braid` — **the braid relation, for every acyclic sign pattern.**
* `GeomBraid.closureLink_braid_uniform` — **`u ++ [c, d, c] ++ v` and `u ++ [d, c, d] ++ v`
  have Δ-equivalent closures** for `c` on `σᵢ`, `d` on `σᵢ₊₁` of the same sign.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure GenBraid

variable {n : ℕ}

/-! ## Slabs of three crossings -/

section three

variable (c d e : BraidCrossing n) (q : Fin n)

lemma wordPos_three_zero : wordPos [c, d, e] q 0 = (-lvl q, 0) := by
  simp [wordPos, stripYZ, prefixPerm]

lemma wordPos_three_one : wordPos [c, d, e] q 1 = mid c q := by
  have := stripYZ_mid [c, d, e] (s := 0) (by simp) q
  simpa [wordPos, prefixPerm] using this

lemma wordPos_three_two : wordPos [c, d, e] q 2 = (-lvl (crossingSwap c q), 0) := by
  simp [wordPos, stripYZ, prefixPerm]

lemma wordPos_three_three : wordPos [c, d, e] q 3 = mid d (crossingSwap c q) := by
  have := stripYZ_mid [c, d, e] (s := 1) (by simp) (crossingSwap c q)
  simpa [wordPos, prefixPerm] using this

lemma wordPos_three_four :
    wordPos [c, d, e] q 4 = (-lvl (crossingSwap d (crossingSwap c q)), 0) := by
  simp [wordPos, stripYZ, prefixPerm]

lemma wordPos_three_five :
    wordPos [c, d, e] q 5 = mid e (crossingSwap d (crossingSwap c q)) := by
  have := stripYZ_mid [c, d, e] (s := 2) (by simp) (crossingSwap d (crossingSwap c q))
  simpa [wordPos, prefixPerm] using this

lemma wordPos_three_six :
    wordPos [c, d, e] q 6 =
      (-lvl (crossingSwap e (crossingSwap d (crossingSwap c q))), 0) := by
  simp [wordPos, stripYZ, prefixPerm]

end three

/-- The transposition of a crossing on positions, read on values. -/
lemma swap_val (c : BraidCrossing n) (q : Fin n) :
    (crossingSwap c q).val = if q.val = c.gen.val then c.gen.val + 1
      else if q.val = c.gen.val + 1 then c.gen.val else q.val := by
  rcases cls c.gen q with rfl | rfl | ⟨h1, h2⟩
  · rw [swap_lo]; simp [loIdx, hiIdx]
  · rw [swap_hi]; simp [loIdx, hiIdx]
  · rw [swap_other c h1 h2]
    have e1 : q.val ≠ c.gen.val := fun h => h1 (Fin.ext (by simp [loIdx, h]))
    have e2 : q.val ≠ c.gen.val + 1 := fun h => h2 (Fin.ext (by simp [hiIdx, h]))
    simp [e1, e2]

/-- The midpoint of a crossing, read on values. -/
lemma mid_val (c : BraidCrossing n) (q : Fin n) :
    mid c q = ((-((q.val : ℝ) + 1) - (((crossingSwap c q).val : ℝ) + 1)) / 2,
      if q.val = c.gen.val then sg c else if q.val = c.gen.val + 1 then -sg c else 0) := by
  have a : q = loIdx c.gen ↔ q.val = c.gen.val := by simp [Fin.ext_iff, loIdx]
  have b : q = hiIdx c.gen ↔ q.val = c.gen.val + 1 := by simp [Fin.ext_iff, hiIdx]
  simp only [mid, lvl]
  congr 1
  by_cases h1 : q.val = c.gen.val
  · rw [if_pos (a.2 h1), if_pos h1]
  · rw [if_neg (fun h => h1 (a.1 h)), if_neg h1]
    by_cases h2 : q.val = c.gen.val + 1
    · rw [if_pos (b.2 h2), if_pos h2]
    · rw [if_neg (fun h => h2 (b.1 h)), if_neg h2]

lemma cls3 (g : ℕ) (q : Fin n) : q.val = g ∨ q.val = g + 1 ∨ q.val = g + 2 ∨
    (q.val ≠ g ∧ q.val ≠ g + 1 ∧ q.val ≠ g + 2) := by
  omega

/-- The positions on a slab of three crossings, all in one list. -/
lemma wordPos_three (c d e : BraidCrossing n) (q : Fin n) :
    wordPos [c, d, e] q 0 = (-lvl q, 0) ∧ wordPos [c, d, e] q 1 = mid c q ∧
    wordPos [c, d, e] q 2 = (-lvl (crossingSwap c q), 0) ∧
    wordPos [c, d, e] q 3 = mid d (crossingSwap c q) ∧
    wordPos [c, d, e] q 4 = (-lvl (crossingSwap d (crossingSwap c q)), 0) ∧
    wordPos [c, d, e] q 5 = mid e (crossingSwap d (crossingSwap c q)) ∧
    wordPos [c, d, e] q 6 = (-lvl (crossingSwap e (crossingSwap d (crossingSwap c q))), 0) :=
  ⟨wordPos_three_zero c d e q, wordPos_three_one c d e q, wordPos_three_two c d e q,
    wordPos_three_three c d e q, wordPos_three_four c d e q, wordPos_three_five c d e q,
    wordPos_three_six c d e q⟩

lemma ne_g (g : ℕ) : (g + 1 ≠ g ∧ g + 2 ≠ g ∧ g + 2 ≠ g + 1 ∧ g + 1 + 1 ≠ g ∧
    g + 1 + 1 ≠ g + 1 ∧ 2 + g ≠ g) ∧ (g ≠ g + 1 ∧ g ≠ g + 2 ∧ g + 1 ≠ g + 2 ∧ g ≠ g + 1 + 1 ∧
    g + 1 ≠ g + 1 + 1 ∧ g ≠ 2 + g) := by omega

set_option linter.unusedSimpArgs false in
/-- **The picture of the first word** `[c, d, e]`, `c, e` on `σ_g`, `d` on `σ_{g+1}`. -/
lemma wordPos_braid₁ (c d e : BraidCrossing n) {g : ℕ} (hc : c.gen.val = g)
    (hd : d.gen.val = g + 1) (he : e.gen.val = g) (q : Fin n) {k : ℕ} (hk : k ≤ 6) :
    wordPos [c, d, e] q k =
      tripSt g (tA1 (sg c) (sg d)) (tB1 (sg c) (sg e)) (tC1 (sg d) (sg e)) q k := by
  have W := wordPos_three c d e q
  have N := ne_g g
  rcases cls3 g q with hq | hq | hq | ⟨h1, h2, h3⟩
  · rw [tripSt_a _ _ _ _ _ hq]
    interval_cases k <;>
      simp [W, mid_val, lvl, swap_val, hc, hd, he, hq, tA1, st7, N] <;> ring
  · rw [tripSt_b _ _ _ _ _ hq]
    interval_cases k <;>
      simp [W, mid_val, lvl, swap_val, hc, hd, he, hq, tB1, st7, N] <;> ring
  · rw [tripSt_c _ _ _ _ _ hq]
    interval_cases k <;>
      simp [W, mid_val, lvl, swap_val, hc, hd, he, hq, tC1, st7, N] <;> ring
  · rw [tripSt_o _ _ _ _ _ h1 h2 h3]
    interval_cases k <;>
      simp [W, mid_val, lvl, swap_val, hc, hd, he, h1, h2, h3] <;> ring

set_option linter.unusedSimpArgs false in
/-- **The picture of the second word** `[x, y, z]`, `x, z` on `σ_{g+1}`, `y` on `σ_g`. -/
lemma wordPos_braid₂ (x y z : BraidCrossing n) {g : ℕ} (hx : x.gen.val = g + 1)
    (hy : y.gen.val = g) (hz : z.gen.val = g + 1) (q : Fin n) {k : ℕ} (hk : k ≤ 6) :
    wordPos [x, y, z] q k =
      tripSt g (tA2 (sg z) (sg y)) (tB2 (sg z) (sg x)) (tC2 (sg y) (sg x)) q k := by
  have W := wordPos_three x y z q
  have N := ne_g g
  rcases cls3 g q with hq | hq | hq | ⟨h1, h2, h3⟩
  · rw [tripSt_a _ _ _ _ _ hq]
    interval_cases k <;>
      simp [W, mid_val, lvl, swap_val, hx, hy, hz, hq, tA2, st7, N] <;> ring
  · rw [tripSt_b _ _ _ _ _ hq]
    interval_cases k <;>
      simp [W, mid_val, lvl, swap_val, hx, hy, hz, hq, tB2, st7, N] <;> ring
  · rw [tripSt_c _ _ _ _ _ hq]
    interval_cases k <;>
      simp [W, mid_val, lvl, swap_val, hx, hy, hz, hq, tC2, st7, N] <;> ring
  · rw [tripSt_o _ _ _ _ _ h1 h2 h3]
    interval_cases k <;>
      simp [W, mid_val, lvl, swap_val, hx, hy, hz, h1, h2, h3] <;> ring

/-! ## The permutation -/

lemma swap_of_gen {c c' : BraidCrossing n} (h : c.gen = c'.gen) :
    crossingSwap c = crossingSwap c' := by
  simp [crossingSwap, h]

set_option linter.unusedSimpArgs false in
/-- **`s₁ s₂ s₁ = s₂ s₁ s₂`** for the transpositions of adjacent generators. -/
lemma swap_braid (c d : BraidCrossing n) (hd : d.gen.val = c.gen.val + 1) :
    crossingSwap c * crossingSwap d * crossingSwap c =
      crossingSwap d * crossingSwap c * crossingSwap d := by
  refine Equiv.ext fun q => Fin.ext ?_
  have N := ne_g c.gen.val
  rcases cls3 c.gen.val q with hq | hq | hq | ⟨h1, h2, h3⟩
  · simp [swap_val, hd, hq, N]
  · simp [swap_val, hd, hq, N]
  · simp [swap_val, hd, hq, N]
  · simp [swap_val, hd, h1, h2, h3]

lemma endPerm_three (c d e : BraidCrossing n) :
    endPerm [c, d, e] = crossingSwap e * crossingSwap d * crossingSwap c := by
  simp [endPerm, prefixPerm, mul_assoc]

/-! ## The braid relation -/

/-- **The braid relation.** For `c, e` on `σᵢ` and `d` on `σᵢ₊₁` with signs `ε₁, ε₂, ε₃` not in
the cyclic pattern `ε₁ = ε₃ ≠ ε₂`, the closures of `u ++ [c, d, e] ++ v` and
`u ++ [σᵢ₊₁^ε₃, σᵢ^ε₂, σᵢ₊₁^ε₁] ++ v` are Δ-equivalent. -/
theorem closureLink_braid (u v : BraidWord n) (c d e : BraidCrossing n)
    (hd : d.gen.val = c.gen.val + 1) (he : e.gen = c.gen)
    (hcyc : ¬ (e.positive = c.positive ∧ d.positive ≠ c.positive)) :
    DeltaEquiv (closureLink (u ++ [c, d, e] ++ v)) (closureLink
      (u ++ [⟨d.gen, e.positive⟩, ⟨c.gen, d.positive⟩, ⟨d.gen, c.positive⟩] ++ v)) := by
  set x : BraidCrossing n := ⟨d.gen, e.positive⟩
  set y : BraidCrossing n := ⟨c.gen, d.positive⟩
  set z : BraidCrossing n := ⟨d.gen, c.positive⟩
  rw [List.append_assoc, List.append_assoc]
  have hW1 : (u ++ ([c, d, e] ++ v)).length = u.length + v.length + 3 := by simp; omega
  have hL : 2 * u.length + 6 ≤ 2 * (u ++ ([c, d, e] ++ v)).length := by omega
  set W1 := u ++ ([c, d, e] ++ v) with hW1def
  set W2 := u ++ ([x, y, z] ++ v) with hW2def
  set B := geomBraid W1
  have hB := geomBraid_distinct W1
  set g := c.gen.val
  set e₁ := sg c
  set e₂ := sg d
  set e₃ := sg e
  have h₁ : e₁ = 1 ∨ e₁ = -1 := sg_cases c
  have h₂ : e₂ = 1 ∨ e₂ = -1 := sg_cases d
  have h₃ : e₃ = 1 ∨ e₃ = -1 := sg_cases e
  have hcyc' : ¬ (e₃ = e₁ ∧ e₂ = -e₁) := by
    rintro ⟨a, b⟩
    apply hcyc
    simp only [e₁, e₂, e₃, sg] at a b
    revert a b
    cases c.positive <;> cases d.positive <;> cases e.positive <;> norm_num
  -- the states
  set T0 := tripSt (n := n) g (tA1 e₁ e₂) (tB1 e₁ e₃) (tC1 e₂ e₃)
  set T1 := tripSt (n := n) g (lA1 (zA e₁ e₂)) (lB1 (zB e₁ e₃)) (lC1 (zC e₂ e₃))
  set T2 := tripSt (n := n) g (lA2 (zA e₁ e₂)) (lB2 (zB e₁ e₃)) (lC2 (zC e₂ e₃))
  set T3 := tripSt (n := n) g (tA2 e₁ e₂) (tB2 e₁ e₃) (tC2 e₂ e₃)
  have hT0 : ∀ q k, k ≤ 6 → wordPos [c, d, e] q k = T0 q k := fun q k hk =>
    wordPos_braid₁ c d e rfl hd (by rw [he]) q hk
  have hT3 : ∀ q k, k ≤ 6 → wordPos [x, y, z] q k = T3 q k := fun q k hk =>
    wordPos_braid₂ x y z hd rfl hd q hk
  -- the steps
  have ok0 := tripOK_layer e₁ e₂ e₃ h₁ h₂ h₃ hcyc'
  have ok1 := tripOK_slide e₁ e₂ e₃ h₁ h₂ h₃ hcyc'
  have ok2 := tripOK_unlayer e₁ e₂ e₃ h₁ h₂ h₃ hcyc'
  have S01 := slabDistinct_lerp (tripSt_sep4 (n := n) g 6 _ _ _ _ _ _ ok0)
  have S12 := slabDistinct_lerp (tripSt_sep4 (n := n) g 6 _ _ _ _ _ _ ok1)
  have S23 := slabDistinct_lerp (tripSt_sep4 (n := n) g 6 _ _ _ _ _ _ ok2)
  -- the ends of the slab
  have e0 : ∀ q, T1 q 0 = T0 q 0 ∧ T2 q 0 = T0 q 0 ∧ T3 q 0 = T0 q 0 := fun q => by
    simp only [T0, T1, T2, T3, tripSt, tA1, tB1, tC1, lA1, lB1, lC1, lA2, lB2, lC2, tA2, tB2, tC2,
      st7]
    simp
  have e6 : ∀ q, T1 q 6 = T0 q 6 ∧ T2 q 6 = T0 q 6 ∧ T3 q 6 = T0 q 6 := fun q => by
    simp only [T0, T1, T2, T3, tripSt, tA1, tB1, tC1, lA1, lB1, lC1, lA2, lB2, lC2, tA2, tB2, tC2,
      st7]
    simp
  have hBa : ∀ p, T0 (endPerm u p) 0 = B.pos p ⟨2 * u.length, by omega⟩ := fun p => by
    have := wordPos_slab u [c, d, e] v p (i := 0) (by simp)
    simp only [Nat.add_zero] at this
    rw [geomBraid_pos, this, hT0 _ _ (by norm_num)]
  have hBa6 : ∀ p, T0 (endPerm u p) 6 = B.pos p ⟨2 * u.length + 6, by omega⟩ := fun p => by
    have := wordPos_slab u [c, d, e] v p (i := 6) (by simp)
    rw [geomBraid_pos, this, hT0 _ _ le_rfl]
  have h10 : ∀ p, T1 (endPerm u p) 0 = B.pos p ⟨2 * u.length, by omega⟩ :=
    fun p => by rw [(e0 _).1, hBa]
  have h20 : ∀ p, T2 (endPerm u p) 0 = B.pos p ⟨2 * u.length, by omega⟩ :=
    fun p => by rw [(e0 _).2.1, hBa]
  have h30 : ∀ p, T3 (endPerm u p) 0 = B.pos p ⟨2 * u.length, by omega⟩ :=
    fun p => by rw [(e0 _).2.2, hBa]
  have h16 : ∀ p, T1 (endPerm u p) 6 = B.pos p ⟨2 * u.length + 6, by omega⟩ :=
    fun p => by rw [(e6 _).1, hBa6]
  have h26 : ∀ p, T2 (endPerm u p) 6 = B.pos p ⟨2 * u.length + 6, by omega⟩ :=
    fun p => by rw [(e6 _).2.1, hBa6]
  have h36 : ∀ p, T3 (endPerm u p) 6 = B.pos p ⟨2 * u.length + 6, by omega⟩ :=
    fun p => by rw [(e6 _).2.2, hBa6]
  set F0 := B.slabBraid _ 6 hL (fun p k => T0 (endPerm u p) k) hBa hBa6
    (fun p k hk => tripSt_fst_le g 6 _ _ _ ok0.left _ k hk)
  set F1 := B.slabBraid _ 6 hL (fun p k => T1 (endPerm u p) k) h10 h16
    (fun p k hk => tripSt_fst_le g 6 _ _ _ ok1.left _ k hk)
  set F2 := B.slabBraid _ 6 hL (fun p k => T2 (endPerm u p) k) h20 h26
    (fun p k hk => tripSt_fst_le g 6 _ _ _ ok2.left _ k hk)
  set F3 := B.slabBraid _ 6 hL (fun p k => T3 (endPerm u p) k) h30 h36
    (fun p k hk => tripSt_fst_le g 6 _ _ _ ok2.right _ k hk)
  have hF0 : F0.Distinct := slabBraid_distinct _ _ _ _ _ _ _ _ hB
    ((slabDistinct_left S01).comp (endPerm u))
  have hF1 : F1.Distinct := slabBraid_distinct _ _ _ _ _ _ _ _ hB
    ((slabDistinct_left S12).comp (endPerm u))
  have hF2 : F2.Distinct := slabBraid_distinct _ _ _ _ _ _ _ _ hB
    ((slabDistinct_left S23).comp (endPerm u))
  have hF3 : F3.Distinct := slabBraid_distinct _ _ _ _ _ _ _ _ hB
    ((slabDistinct_right S23).comp (endPerm u))
  have e01 := deltaEquiv_slab B hB _ 6 hL _ _ _ _ _ _ _ _
    (fun s hs => (S01 s hs).comp (endPerm u)) hF0 hF1
  have e12 := deltaEquiv_slab B hB _ 6 hL _ _ _ _ _ _ _ _
    (fun s hs => (S12 s hs).comp (endPerm u)) hF1 hF2
  have e23 := deltaEquiv_slab B hB _ 6 hL _ _ _ _ _ _ _ _
    (fun s hs => (S23 s hs).comp (endPerm u)) hF2 hF3
  -- the permutations
  have hperm : endPerm [x, y, z] = endPerm [c, d, e] := by
    rw [endPerm_three, endPerm_three, swap_of_gen (show z.gen = d.gen from rfl),
      swap_of_gen (show y.gen = c.gen from rfl), swap_of_gen (show x.gen = d.gen from rfl),
      swap_of_gen he, swap_braid c d hd]
  -- the first slab is the word picture of `[c, d, e]`
  have eB0 : DeltaEquiv (B.genClosure hB) (F0.genClosure hF0) := by
    refine deltaEquiv_of_pos_eq B F0 (funext fun p => funext fun i => ?_) rfl hB hF0
    change B.pos p i = slabPos B (2 * u.length) 6 (fun p k => T0 (endPerm u p) k) p i
    by_cases hi : 2 * u.length ≤ i.val ∧ i.val ≤ 2 * u.length + 6
    · rw [slabPos_in B _ 6 _ p hi.1 hi.2, ← hT0 _ _ (by omega), geomBraid_pos]
      have := wordPos_slab u [c, d, e] v p (i := i.val - 2 * u.length) (by simp; omega)
      rw [show 2 * u.length + (i.val - 2 * u.length) = i.val by omega] at this
      exact this
    · exact (slabPos_out B _ 6 hL _ hBa hBa6 p (by omega)).symm
  -- the last slab is the word picture of `[x, y, z]`
  have e3B : DeltaEquiv (F3.genClosure hF3)
      ((geomBraid W2).genClosure (geomBraid_distinct W2)) := by
    refine deltaEquiv_of_pos_eq' F3 (geomBraid W2) (by simp [W1, W2]) (fun p i => ?_) ?_ hF3 _
    · change wordPos W2 p i.val = slabPos B (2 * u.length) 6 (fun p k => T3 (endPerm u p) k) p _
      by_cases h1 : i.val ≤ 2 * u.length
      · rw [slabPos_out B _ 6 hL _ h30 h36 p (Or.inl (by simp; omega)), geomBraid_pos, Fin.coe_cast]
        exact wordPos_append_le u _ _ p h1
      · by_cases h2 : i.val ≤ 2 * u.length + 6
        · rw [slabPos_in B _ 6 _ p (by simp; omega) (by simp; omega), Fin.coe_cast,
            ← hT3 _ _ (by omega)]
          have := wordPos_slab u [x, y, z] v p (i := i.val - 2 * u.length) (by simp; omega)
          rw [show 2 * u.length + (i.val - 2 * u.length) = i.val by omega] at this
          exact this
        · have hlen : i.val < 2 * W2.length + 1 := by
            have := i.isLt; simp [W2] at this ⊢; omega
          rw [slabPos_out B _ 6 hL _ h30 h36 p (by simp; omega), geomBraid_pos, Fin.coe_cast]
          have h3 := wordPos_suffix u [x, y, z] v p (i.val - 2 * u.length - 6)
          have h4 := wordPos_suffix u [c, d, e] v p (i.val - 2 * u.length - 6)
          rw [show (2 * u.length + 2 * ([x, y, z] : BraidWord n).length +
            (i.val - 2 * u.length - 6)) = i.val by simp; omega] at h3
          rw [show (2 * u.length + 2 * ([c, d, e] : BraidWord n).length +
            (i.val - 2 * u.length - 6)) = i.val by simp; omega] at h4
          rw [h3, h4, hperm]
    · show endPerm W2 = endPerm W1
      rw [hW1def, hW2def, endPerm_append, endPerm_append, endPerm_append, endPerm_append, hperm]
  have chain := Relation.EqvGen.trans _ _ _ eB0 (Relation.EqvGen.trans _ _ _ e01
    (Relation.EqvGen.trans _ _ _ e12 (Relation.EqvGen.trans _ _ _ e23 e3B)))
  rw [closureLink_eq_genClosure, closureLink_eq_genClosure]
  exact chain

/-- **The braid relation for equal signs**: for `c` on `σᵢ` and `d` on `σᵢ₊₁` of the same sign,
the closures of `u ++ [c, d, c] ++ v` and `u ++ [d, c, d] ++ v` are Δ-equivalent. This is
`σᵢ σᵢ₊₁ σᵢ = σᵢ₊₁ σᵢ σᵢ₊₁` and `σᵢ⁻¹ σᵢ₊₁⁻¹ σᵢ⁻¹ = σᵢ₊₁⁻¹ σᵢ⁻¹ σᵢ₊₁⁻¹`. -/
theorem closureLink_braid_uniform (u v : BraidWord n) (c d : BraidCrossing n)
    (hd : d.gen.val = c.gen.val + 1) (hs : d.positive = c.positive) :
    DeltaEquiv (closureLink (u ++ [c, d, c] ++ v)) (closureLink (u ++ [d, c, d] ++ v)) := by
  have h := closureLink_braid u v c d c hd rfl (by simp [hs])
  have e1 : (⟨d.gen, c.positive⟩ : BraidCrossing n) = d := by rw [← hs]
  have e2 : (⟨c.gen, d.positive⟩ : BraidCrossing n) = c := by rw [hs]
  rwa [e1, e2] at h

end GeomBraid

end QOU.MathlibExt.PL

