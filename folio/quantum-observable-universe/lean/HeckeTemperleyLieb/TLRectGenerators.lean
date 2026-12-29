import HeckeTemperleyLieb.TLRectDiagrams

/-!
# Every Temperley–Lieb diagram is a product of generators (milestone M4c, combinatorial half)

The bridge `toEnd : TL_{n+1}(δ) → End_{TLCat}(n + 1)` (`TLRectCategory.lean`) sends `eᵢ` to the
generator diagram `Uᵢ`. It is surjective exactly when every planar matching of `n + 1` bottom
and `n + 1` top points is, with no closed loop, a product of the `Uᵢ`. This file proves the
diagram calculus behind that, for diagrams given by their boundary matchings (`RTL.partner`),
over all strand counts, with no `decide`.

## Main statements

* `comp_U_right`, `comp_U_left`: stacking `Uᵢ` on top of a diagram `d` (or `d` on top of `Uᵢ`)
  whose top (bottom) points `i, i+1` are not joined gives one diagram, with no loop, whose
  matching is `swapF`: `i ↔ i+1`, and the former partners of `i` and `i + 1` are joined to each
  other. Each is a walk through the glued picture, two or three steps long.
* `comp_U_right_loop`, `comp_U_left_loop`: if those points are joined (a cup, resp. a cap), the
  stacking gives `d` back with one closed loop.
* `top_move`, `bot_move`: a cup on the top points `i, i+1` moves to `i+1, i+2` by right
  multiplication with `Uᵢ₊₁`, and back by `Uᵢ` (the zigzag `UᵢUᵢ₊₁Uᵢ = Uᵢ` read on diagrams);
  likewise for caps on the bottom.
* `open_step`: a diagram with a cap on its last two bottom points and a cup on its last two top
  points is `X · U_{N−2}`, where `X` replaces them by two through strands. `X` is built from its
  matching (`openF`), which is checked to be a non-crossing involution.
* `exists_top_cup`, `exists_bot_cap`, `eq_id_of_bot`, `eq_id_of_top`: a diagram other than the
  identity has a cup and a cap on neighbouring points (an innermost arc is adjacent,
  `exists_adj`); a diagram whose bottom points all go through is the identity (non-crossing
  forces the through strands to keep their order, `decr_exact`).
* `rect_exists_bot_cap`, `rect_exists_top_cup`: a diagram `n → m` with `m < n` has a cap on two
  neighbouring bottom points, and with `n < m` a cup on two neighbouring top points (else
  `partner` would inject the larger side into the smaller).
* `capCount`, the number of bottom points on caps, is the induction measure: the moves keep it,
  `open_step` lowers it.

The induction itself, and the algebra consequences, are in `TLRectBridge.lean`.

No `sorry`, no axiom, no `decide`, no `native_decide`.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLRect

open RTL RTL.Assoc

/-- The matching `π` re-paired at `a, b`: `a ↔ b`, and the former partners `π a ↔ π b`; every
other point keeps its partner. This is what stacking a generator `Uᵢ` does to a diagram. -/
def swapF (π : ℕ → ℕ) (a b p : ℕ) : ℕ :=
  if p = a then b else if p = b then a else if p = π a then π b else if p = π b then π a else π p

/-- `swapF` at `a`. -/
theorem swapF_a (π : ℕ → ℕ) (a b : ℕ) : swapF π a b a = b := by simp [swapF]
/-- `swapF` at `b`. -/
theorem swapF_b (π : ℕ → ℕ) {a b : ℕ} (h : a ≠ b) : swapF π a b b = a := by
  simp [swapF, Ne.symm h]
/-- `swapF` at the former partner of `a`. -/
theorem swapF_pa (π : ℕ → ℕ) {a b p : ℕ} (h1 : p ≠ a) (h2 : p ≠ b) (hp : π p = a)
    (hpp : π (π p) = p) : swapF π a b p = π b := by
  have : p = π a := by rw [← hp, hpp]
  simp [swapF, h1, h2, ← this]
/-- `swapF` at the former partner of `b`. -/
theorem swapF_pb (π : ℕ → ℕ) {a b p : ℕ} (h1 : p ≠ a) (h2 : p ≠ b) (hp : π p = b) (hpa : π p ≠ a)
    (hpp : π (π p) = p) (ha : π (π a) = a) : swapF π a b p = π a := by
  have : p = π b := by rw [← hp, hpp]
  have h3 : p ≠ π a := fun e => hpa (by rw [e, ha])
  simp [swapF, h1, h2, h3, ← this]
/-- `swapF` away from the four re-paired points. -/
theorem swapF_else (π : ℕ → ℕ) {a b p : ℕ} (h1 : p ≠ a) (h2 : p ≠ b) (hpa : π p ≠ a)
    (hpb : π p ≠ b) (ha : π (π a) = a) (hb : π (π b) = b) : swapF π a b p = π p := by
  have h3 : p ≠ π a := fun e => hpa (by rw [e, ha])
  have h4 : p ≠ π b := fun e => hpb (by rw [e, hb])
  simp [swapF, h1, h2, h3, h4]

/-- The matching of a diagram is a fixed-point-free involution of its boundary positions. -/
theorem pinv {n m : ℕ} (d : TLDiagram n m) {p : ℕ} (hp : p < n + m) :
    partner d.w (partner d.w p) = p ∧ partner d.w p ≠ p ∧ partner d.w p < n + m := by
  have := partner_invol d.w d.bal (p := p) (by rw [d.len]; exact hp)
  rw [d.len] at this; exact this

/-- Where position `q` of a diagram `n → N` sits in the glued picture, as a point of the lower
diagram. -/
def at1 (n N q : ℕ) : Pt := if q < n then .bot q else .mid (n + N - 1 - q)

/-- The lower diagram at a bottom point, through `at1`. -/
theorem P1_bot' {n N : ℕ} (w : List Bool) (k : ℕ) : P1 n N w (.bot k) = at1 n N (partner w k) := rfl

/-- The lower diagram at the middle point under its top position `q`. -/
theorem P1_mid' {n N : ℕ} (w : List Bool) {q : ℕ} (h1 : n ≤ q) (h2 : q < n + N) :
    P1 n N w (.mid (n + N - 1 - q)) = at1 n N (partner w q) := by
  simp only [P1, at1]; rw [Nat.sub_sub_self (by omega)]

/-- The lower diagram at the middle point `j`, through `at1`. -/
theorem P1_mid_at {n N : ℕ} (w : List Bool) (j : ℕ) :
    P1 n N w (.mid j) = at1 n N (partner w (n + N - 1 - j)) := rfl

/-- `Uᵢ` as the upper diagram, entered from the middle: its cap joins `i, i+1`, every other
middle point goes straight up. -/
theorem U_P2_mid {N i : ℕ} (h : i + 1 < N) {j : ℕ} (hj : j < N) :
    P2 N N (U N i h).w (.mid j) =
      if j = i then .mid (i + 1) else if j = i + 1 then .mid i else .top j := by
  simp only [U]; rw [P2_mid]
  by_cases h1 : j = i
  · subst h1; simp (disch := omega) only [partner_mkD, sw4_a, if_pos, if_true]
  by_cases h2 : j = i + 1
  · subst h2; simp (disch := omega) only [partner_mkD, sw4_b, if_pos, if_true, if_neg]
  simp (disch := omega) only [partner_mkD, sw4_r, if_neg, if_false, h1, h2]
  congr 1; omega

/-- `Uᵢ` as the upper diagram, entered from the top: its cup joins `i, i+1`, every other top
point goes straight down. -/
theorem U_P2_top {N i : ℕ} (h : i + 1 < N) {l : ℕ} (hl : l < N) :
    P2 N N (U N i h).w (.top l) =
      if l = i then .top (i + 1) else if l = i + 1 then .top i else .mid l := by
  simp only [U]; rw [P2_top]
  by_cases h1 : l = i
  · subst h1; simp (disch := omega) only [partner_mkD, sw4_c, if_true, if_neg]
    congr 1; omega
  by_cases h2 : l = i + 1
  · subst h2; simp (disch := omega) only [partner_mkD, sw4_d, if_true, if_neg]
    congr 1; omega
  simp (disch := omega) only [partner_mkD, sw4_r, if_neg, if_false, h1, h2, if_pos]
  congr 1; omega


section Right
variable {n N i : ℕ} (d : TLDiagram n N) (h : i + 1 < N)

/-- After the walk reaches the middle point under position `q` of `d`, it ends at `q` itself,
unless `q` is one of the two top points joined by the cap of `Uᵢ`; then it crosses the cap and
ends at the partner of the other one. -/
theorem tail_right (hne : partner d.w (n + N - 1 - i) ≠ n + N - 2 - i) {fuel : ℕ} (hf : 3 ≤ fuel)
    (seen : List ℕ) {q : ℕ} (hq1 : n ≤ q) (hq2 : q < n + N) :
    posOf n N (walk (P1 n N d.w) (P2 N N (U N i h).w) fuel false (n + N - 1 - q) seen).1 =
      if q = n + N - 1 - i then partner d.w (n + N - 2 - i)
      else if q = n + N - 2 - i then partner d.w (n + N - 1 - i) else q := by
  obtain ⟨hAA, hAne, hAlt⟩ := pinv d (p := n + N - 1 - i) (by omega)
  obtain ⟨hBB, hBne, hBlt⟩ := pinv d (p := n + N - 2 - i) (by omega)
  rw [walk_false_pos _ _ (by omega), U_P2_mid h (by omega)]
  by_cases hA : q = n + N - 1 - i
  · rw [if_pos (by omega), if_pos hA]
    dsimp only
    rw [walk_true_pos _ _ (by omega)]
    have e : n + N - 1 - (i + 1) = n + N - 2 - i := by omega
    rw [P1_mid_at, e]
    by_cases hb : partner d.w (n + N - 2 - i) < n
    · simp [at1, hb, posOf]
    · simp only [at1, if_neg hb]
      rw [walk_false_pos _ _ (by omega), U_P2_mid h (by omega)]
      have hb1 : partner d.w (n + N - 2 - i) ≠ n + N - 1 - i := fun e => hne (by rw [← e, hBB])
      rw [if_neg (by omega), if_neg (by omega)]
      simp only [posOf]; omega
  by_cases hB : q = n + N - 2 - i
  · rw [if_neg (by omega), if_pos (by omega), if_neg hA, if_pos hB]
    dsimp only
    rw [walk_true_pos _ _ (by omega)]
    rw [P1_mid_at]
    by_cases hb : partner d.w (n + N - 1 - i) < n
    · simp [at1, hb, posOf]
    · simp only [at1, if_neg hb]
      rw [walk_false_pos _ _ (by omega), U_P2_mid h (by omega)]
      rw [if_neg (by omega), if_neg (by omega)]
      simp only [posOf]; omega
  · rw [if_neg (by omega), if_neg (by omega), if_neg hA, if_neg hB]
    simp only [posOf]; omega

/-- **Stacking `Uᵢ` on a diagram, boundary matching.** If the top points `i`, `i+1` of `d` are not
joined to each other, then in `d` followed by `Uᵢ` they are (the cup of `Uᵢ`), and their former
partners are joined to each other through the cap of `Uᵢ`; every other point keeps its
partner. -/
theorem compPartner_U_right (hne : partner d.w (n + N - 1 - i) ≠ n + N - 2 - i) {p : ℕ}
    (hp : p < n + N) :
    compPartner d (U N i h) p = swapF (partner d.w) (n + N - 1 - i) (n + N - 2 - i) p := by
  obtain ⟨hAA, hAne, hAlt⟩ := pinv d (p := n + N - 1 - i) (by omega)
  obtain ⟨hBB, hBne, hBlt⟩ := pinv d (p := n + N - 2 - i) (by omega)
  obtain ⟨hPP, hPne, hPlt⟩ := pinv d hp
  rw [compPartner_def]
  by_cases hpn : p < n
  · rw [ptOf_lt hpn]
    simp only [endOf, P1_bot']
    by_cases hq : partner d.w p < n
    · simp only [at1, if_pos hq, posOf]
      rw [swapF_else _ (by omega) (by omega) (by omega) (by omega) hAA hBB]
    · simp only [at1, if_neg hq]
      rw [tail_right d h hne (by omega) _ (by omega) hPlt]
      by_cases hA : partner d.w p = n + N - 1 - i
      · rw [if_pos hA, swapF_pa _ (by omega) (by omega) hA hPP]
      by_cases hB : partner d.w p = n + N - 2 - i
      · rw [if_neg hA, if_pos hB, swapF_pb _ (by omega) (by omega) hB hA hPP hAA]
      · rw [if_neg hA, if_neg hB, swapF_else _ (by omega) (by omega) hA hB hAA hBB]
  · rw [ptOf_ge hpn]
    simp only [endOf]
    rw [U_P2_top h (by omega)]
    by_cases hA : p = n + N - 1 - i
    · rw [if_pos (by omega), hA, swapF_a]
      simp only [posOf]
      omega
    by_cases hB : p = n + N - 2 - i
    · rw [if_neg (by omega), if_pos (by omega), hB, swapF_b _ (by omega)]
      simp only [posOf]
    rw [if_neg (by omega), if_neg (by omega)]
    dsimp only
    rw [walk_true_pos _ _ (by omega), P1_mid' d.w (by omega) hp]
    by_cases hq : partner d.w p < n
    · simp only [at1, if_pos hq, posOf]
      rw [swapF_else _ hA hB (by omega) (by omega) hAA hBB]
    · simp only [at1, if_neg hq]
      rw [tail_right d h hne (by omega) _ (by omega) hPlt]
      by_cases hA' : partner d.w p = n + N - 1 - i
      · rw [if_pos hA', swapF_pa _ hA hB hA' hPP]
      by_cases hB' : partner d.w p = n + N - 2 - i
      · rw [if_neg hA', if_pos hB', swapF_pb _ hA hB hB' hA' hPP hAA]
      · rw [if_neg hA', if_neg hB', swapF_else _ hA hB hA' hB' hAA hBB]


/-- A middle point under a top position `q` of `d` whose partner is not a top point joined to
`Uᵢ`'s cap lies on a boundary path. -/
theorem mid_mem_right {j : ℕ} (hj : j < N)
    (hq1 : partner d.w (n + N - 1 - j) ≠ n + N - 1 - i)
    (hq2 : partner d.w (n + N - 1 - j) ≠ n + N - 2 - i) : j ∈ pathMids d (U N i h) := by
  obtain ⟨hPP, hPne, hPlt⟩ := pinv d (p := n + N - 1 - j) (by omega)
  by_cases hq : partner d.w (n + N - 1 - j) < n
  · refine mem_pathMids_bot_at _ _ (partner d.w (n + N - 1 - j)) hq ?_
    rw [P1_bot', hPP]; simp only [at1, if_neg (show ¬ n + N - 1 - j < n by omega)]
    congr 1; omega
  · set j' := n + N - 1 - partner d.w (n + N - 1 - j) with hj'
    have hy : j' ∈ pathMids d (U N i h) := by
      refine mem_pathMids_top_at _ _ j' (by omega) ?_
      rw [U_P2_top h (by omega), if_neg (by omega), if_neg (by omega)]
    refine mem_pathMids_adj _ _ hy (by omega) hj (Or.inl ?_)
    rw [P1_mid_at, hj', Nat.sub_sub_self (by omega), hPP]
    simp only [at1, if_neg (show ¬ n + N - 1 - j < n by omega)]
    congr 1; omega

/-- **Stacking `Uᵢ` on a diagram closes no loop** when the top points `i`, `i+1` of `d` are not
joined: every middle point is on a boundary path. -/
theorem loops_U_right (hne : partner d.w (n + N - 1 - i) ≠ n + N - 2 - i) :
    (compRaw n N N d.w (U N i h).w).2 = 0 := by
  obtain ⟨hAA, hAne, hAlt⟩ := pinv d (p := n + N - 1 - i) (by omega)
  obtain ⟨hBB, hBne, hBlt⟩ := pinv d (p := n + N - 2 - i) (by omega)
  refine loops_zero _ _ fun x hx => ?_
  by_cases h0 : x = i
  · subst h0
    exact mid_mem_right d h hx hAne hne
  by_cases h1 : x = i + 1
  · subst h1
    have e : n + N - 1 - (i + 1) = n + N - 2 - i := by omega
    refine mid_mem_right d h hx ?_ ?_ <;> rw [e]
    · exact fun e' => hne (by rw [← e', hBB])
    · exact hBne
  · exact mem_pathMids_top_at _ _ x hx (by rw [U_P2_top h hx, if_neg h0, if_neg h1])

/-- **Right multiplication by `Uᵢ`.** If the top points `i`, `i+1` of `d` are not joined, then
`d` followed by `Uᵢ` is a single diagram, with no loop, whose matching is `swapF`. -/
theorem comp_U_right (hne : partner d.w (n + N - 1 - i) ≠ n + N - 2 - i) :
    ∃ e : TLDiagram n N, d.comp (U N i h) = some (e, 0) ∧
      ∀ p < n + N, partner e.w p = swapF (partner d.w) (n + N - 1 - i) (n + N - 2 - i) p := by
  obtain ⟨e, L, he, hp⟩ := comp_planar d (U N i h)
  refine ⟨e, ?_, fun p hp' => by rw [hp p hp', compPartner_U_right d h hne hp']⟩
  rw [he, comp_snd he, loops_U_right d h hne]

end Right


/-- Where position `r` of a diagram `N → m` sits in the glued picture, as a point of the upper
diagram. -/
def at2 (N m r : ℕ) : Pt := if r < N then .mid r else .top (N + m - 1 - r)

/-- The upper diagram at the middle point `j`, through `at2`. -/
theorem P2_mid_at {N m : ℕ} (w : List Bool) (j : ℕ) : P2 N m w (.mid j) = at2 N m (partner w j) :=
  rfl

/-- The upper diagram at its top position `p`, through `at2`. -/
theorem P2_top_at {N m : ℕ} (w : List Bool) {p : ℕ} (hp : p < N + m) :
    P2 N m w (.top (N + m - 1 - p)) = at2 N m (partner w p) := by
  simp only [P2, at2]; rw [Nat.sub_sub_self (by omega)]

/-- `Uᵢ` as the lower diagram, entered from the bottom: its cap joins `i, i+1`, every other
bottom point goes straight up. -/
theorem U_P1_bot {N i : ℕ} (h : i + 1 < N) {k : ℕ} (hk : k < N) :
    P1 N N (U N i h).w (.bot k) =
      if k = i then .bot (i + 1) else if k = i + 1 then .bot i else .mid k := by
  simp only [U]; rw [P1_bot]
  by_cases h1 : k = i
  · subst h1; simp (disch := omega) only [partner_mkD, sw4_a, if_pos, if_true]
  by_cases h2 : k = i + 1
  · subst h2; simp (disch := omega) only [partner_mkD, sw4_b, if_pos, if_true, if_neg]
  simp (disch := omega) only [partner_mkD, sw4_r, if_neg, if_false, h1, h2]
  congr 1; omega

/-- `Uᵢ` as the lower diagram, entered from the middle: its cup joins `i, i+1`, every other
middle point goes straight down. -/
theorem U_P1_mid {N i : ℕ} (h : i + 1 < N) {j : ℕ} (hj : j < N) :
    P1 N N (U N i h).w (.mid j) =
      if j = i then .mid (i + 1) else if j = i + 1 then .mid i else .bot j := by
  simp only [U]; rw [P1_mid]
  by_cases h1 : j = i
  · subst h1; simp (disch := omega) only [partner_mkD, sw4_c, if_true, if_neg]
    congr 1; omega
  by_cases h2 : j = i + 1
  · subst h2; simp (disch := omega) only [partner_mkD, sw4_d, if_true, if_neg]
    congr 1; omega
  simp (disch := omega) only [partner_mkD, sw4_r, if_neg, if_false, h1, h2, if_pos]
  congr 1; omega

section Left
variable {N m i : ℕ} (d : TLDiagram N m) (h : i + 1 < N)

/-- After the walk reaches the middle point `r` from `d`'s side, it ends at the bottom point `r`,
unless `r` is joined by the cup of `Uᵢ`; then it crosses that cup and ends at the partner of the
other point. -/
theorem tail_left (hne : partner d.w i ≠ i + 1) {fuel : ℕ} (hf : 3 ≤ fuel) (seen : List ℕ)
    {r : ℕ} (hr : r < N) :
    posOf N m (walk (P1 N N (U N i h).w) (P2 N m d.w) fuel true r seen).1 =
      if r = i then partner d.w (i + 1) else if r = i + 1 then partner d.w i else r := by
  obtain ⟨hAA, hAne, hAlt⟩ := pinv d (p := i) (by omega)
  obtain ⟨hBB, hBne, hBlt⟩ := pinv d (p := i + 1) (by omega)
  rw [walk_true_pos _ _ (by omega), U_P1_mid h hr]
  by_cases hA : r = i
  · rw [if_pos hA, if_pos hA]
    dsimp only
    rw [walk_false_pos _ _ (by omega), P2_mid_at]
    by_cases hb : partner d.w (i + 1) < N
    · have hb1 : partner d.w (i + 1) ≠ i := fun e => hne (by have := hBB; rw [e] at this; exact this)
      simp only [at2, if_pos hb]
      rw [walk_true_pos _ _ (by omega), U_P1_mid h hb, if_neg hb1, if_neg hBne]
      simp only [posOf]
    · simp only [at2, if_neg hb, posOf]; omega
  by_cases hB : r = i + 1
  · rw [if_neg hA, if_pos hB, if_neg hA, if_pos hB]
    dsimp only
    rw [walk_false_pos _ _ (by omega), P2_mid_at]
    by_cases hb : partner d.w i < N
    · simp only [at2, if_pos hb]
      rw [walk_true_pos _ _ (by omega), U_P1_mid h hb, if_neg hAne, if_neg hne]
      simp only [posOf]
    · simp only [at2, if_neg hb, posOf]; omega
  · rw [if_neg hA, if_neg hB, if_neg hA, if_neg hB]
    simp only [posOf]

/-- **Stacking a diagram on `Uᵢ`, boundary matching.** If the bottom points `i`, `i+1` of `d` are
not joined to each other, then in `Uᵢ` followed by `d` they are (the cap of `Uᵢ`), their former
partners are joined to each other through the cup of `Uᵢ`, and every other point keeps its
partner. -/
theorem compPartner_U_left (hne : partner d.w i ≠ i + 1) {p : ℕ} (hp : p < N + m) :
    compPartner (U N i h) d p = swapF (partner d.w) i (i + 1) p := by
  obtain ⟨hAA, hAne, hAlt⟩ := pinv d (p := i) (by omega)
  obtain ⟨hBB, hBne, hBlt⟩ := pinv d (p := i + 1) (by omega)
  obtain ⟨hPP, hPne, hPlt⟩ := pinv d hp
  rw [compPartner_def]
  by_cases hpn : p < N
  · rw [ptOf_lt hpn]
    simp only [endOf]
    rw [U_P1_bot h hpn]
    by_cases hA : p = i
    · rw [if_pos hA, hA, swapF_a]; simp only [posOf]
    by_cases hB : p = i + 1
    · rw [if_neg hA, if_pos hB, hB, swapF_b _ (by omega)]; simp only [posOf]
    rw [if_neg hA, if_neg hB]
    dsimp only
    rw [walk_false_pos _ _ (by omega), P2_mid_at]
    by_cases hq : partner d.w p < N
    · simp only [at2, if_pos hq]
      rw [tail_left d h hne (by omega) _ hq]
      by_cases hA' : partner d.w p = i
      · rw [if_pos hA', swapF_pa _ hA hB hA' hPP]
      by_cases hB' : partner d.w p = i + 1
      · rw [if_neg hA', if_pos hB', swapF_pb _ hA hB hB' hA' hPP hAA]
      · rw [if_neg hA', if_neg hB', swapF_else _ hA hB hA' hB' hAA hBB]
    · simp only [at2, if_neg hq, posOf]
      rw [swapF_else _ hA hB (by omega) (by omega) hAA hBB]; omega
  · rw [ptOf_ge hpn]
    simp only [endOf]
    rw [P2_top_at d.w hp]
    by_cases hq : partner d.w p < N
    · simp only [at2, if_pos hq]
      rw [tail_left d h hne (by omega) _ hq]
      by_cases hA' : partner d.w p = i
      · rw [if_pos hA', swapF_pa _ (by omega) (by omega) hA' hPP]
      by_cases hB' : partner d.w p = i + 1
      · rw [if_neg hA', if_pos hB', swapF_pb _ (by omega) (by omega) hB' hA' hPP hAA]
      · rw [if_neg hA', if_neg hB', swapF_else _ (by omega) (by omega) hA' hB' hAA hBB]
    · simp only [at2, if_neg hq, posOf]
      rw [swapF_else _ (by omega) (by omega) (by omega) (by omega) hAA hBB]; omega

/-- A middle point whose partner in `d` is not on the cup of `Uᵢ` lies on a boundary path. -/
theorem mid_mem_left {j : ℕ} (hj : j < N) (hq1 : partner d.w j ≠ i) (hq2 : partner d.w j ≠ i + 1) :
    j ∈ pathMids (U N i h) d := by
  obtain ⟨hPP, hPne, hPlt⟩ := pinv d (p := j) (by omega)
  by_cases hq : partner d.w j < N
  · have hy : partner d.w j ∈ pathMids (U N i h) d :=
      mem_pathMids_bot_at _ _ (partner d.w j) hq (by rw [U_P1_bot h hq, if_neg hq1, if_neg hq2])
    refine mem_pathMids_adj _ _ hy hq hj (Or.inr ?_)
    rw [P2_mid_at, hPP]; simp only [at2, if_pos hj]
  · refine mem_pathMids_top_at _ _ (N + m - 1 - partner d.w j) (by omega) ?_
    rw [P2_top_at d.w hPlt, hPP]; simp only [at2, if_pos hj]

/-- **Stacking a diagram on `Uᵢ` closes no loop** when the bottom points `i`, `i+1` of `d` are
not joined. -/
theorem loops_U_left (hne : partner d.w i ≠ i + 1) : (compRaw N N m (U N i h).w d.w).2 = 0 := by
  obtain ⟨hAA, hAne, hAlt⟩ := pinv d (p := i) (by omega)
  obtain ⟨hBB, hBne, hBlt⟩ := pinv d (p := i + 1) (by omega)
  refine loops_zero _ _ fun x hx => ?_
  by_cases h0 : x = i
  · subst h0; exact mid_mem_left d h hx hAne hne
  by_cases h1 : x = i + 1
  · subst h1; exact mid_mem_left d h hx (fun e' => hne (by have := hBB; rw [e'] at this; exact this)) hBne
  · exact mem_pathMids_bot_at _ _ x hx (by rw [U_P1_bot h hx, if_neg h0, if_neg h1])

/-- **Left multiplication by `Uᵢ`.** If the bottom points `i`, `i+1` of `d` are not joined, then
`Uᵢ` followed by `d` is a single diagram, with no loop, whose matching is `swapF`. -/
theorem comp_U_left (hne : partner d.w i ≠ i + 1) :
    ∃ e : TLDiagram N m, (U N i h).comp d = some (e, 0) ∧
      ∀ p < N + m, partner e.w p = swapF (partner d.w) i (i + 1) p := by
  obtain ⟨e, L, he, hp⟩ := comp_planar (U N i h) d
  refine ⟨e, ?_, fun p hp' => by rw [hp p hp', compPartner_U_left d h hne hp']⟩
  rw [he, comp_snd he, loops_U_left d h hne]

end Left


/-! ## Matchings: adjacent arcs and the identity -/

section Matchings

/-- **An innermost arc is adjacent.** Inside an arc `(p, π p)` of a non-crossing matching there is an
arc joining two neighbouring positions: if `π p ≠ p + 1`, the partner of `p + 1` lies strictly
inside `(p, π p)` (either other place would cross the arc at `p`), and the arc at `p + 1` is
shorter. -/
theorem exists_adj {T : ℕ} {π : ℕ → ℕ} (hI : IsInvol T π) (hX : NonCross T π) :
    ∀ (g p : ℕ), p < T → p < π p → π p - p = g → ∃ P, p ≤ P ∧ P + 1 ≤ π p ∧ π P = P + 1 := by
  intro g
  induction g using Nat.strong_induction_on with
  | _ g ih =>
    intro p hp hlt hg
    by_cases h1 : π p = p + 1
    · exact ⟨p, le_rfl, by omega, h1⟩
    obtain ⟨hpT, hpne, hpp⟩ := hI p hp
    have hp1 : p + 1 < T := by omega
    obtain ⟨hqT, hqne, hqq⟩ := hI (p + 1) hp1
    have hq1 : p + 1 < π (p + 1) := by
      by_contra hc
      have hqp : π (p + 1) ≠ p := fun e => h1 (by have := hqq; rw [e] at this; exact this)
      exact hX (π (p + 1)) hqT p hp (by omega) hlt ⟨by omega, by omega, by omega⟩
    have hq2 : π (p + 1) < π p := by
      by_contra hc
      have hqp : π (p + 1) ≠ π p := fun e => by
        have := congrArg π e; rw [hqq, hpp] at this; omega
      exact hX p hp (p + 1) hp1 hlt hq1 ⟨by omega, by omega, by omega⟩
    obtain ⟨P, h1P, h2P, h3P⟩ := ih (π (p + 1) - (p + 1)) (by omega) (p + 1) hp1 hq1 rfl
    exact ⟨P, by omega, by omega, h3P⟩

/-- A strictly decreasing map of `[0, N)` into itself is the reflection `k ↦ N − 1 − k`. -/
theorem decr_exact {N : ℕ} {g : ℕ → ℕ} (hlt : ∀ k < N, g k < N)
    (hdec : ∀ k, k + 1 < N → g (k + 1) < g k) : ∀ k < N, g k = N - 1 - k := by
  have lo : ∀ t, t < N → t ≤ g (N - 1 - t) := by
    intro t
    induction t with
    | zero => intro _; omega
    | succ t ih =>
      intro ht
      have := hdec (N - 1 - (t + 1)) (by omega)
      rw [show N - 1 - (t + 1) + 1 = N - 1 - t by omega] at this
      have := ih (by omega); omega
  have hi : ∀ k, k < N → g k ≤ N - 1 - k := by
    intro k
    induction k with
    | zero => intro h; have := hlt 0 h; omega
    | succ k ih => intro h; have := hdec k h; have := ih (by omega); omega
  intro k hk
  have := lo (N - 1 - k) (by omega)
  rw [show N - 1 - (N - 1 - k) = k by omega] at this
  have := hi k hk; omega

variable {N : ℕ}

/-- The matching of a diagram is non-crossing. -/
theorem nonCross_d {n m : ℕ} (d : TLDiagram n m) : NonCross (n + m) (partner d.w) := by
  have := partner_nonCross d.w d.bal; rwa [d.len] at this

/-- The matching of a diagram is a fixed-point-free involution (`IsInvol` form). -/
theorem isInvol_d {n m : ℕ} (d : TLDiagram n m) : IsInvol (n + m) (partner d.w) := fun p hp => by
  obtain ⟨a, b, c⟩ := pinv d hp; exact ⟨c, b, a⟩

/-- **A diagram whose bottom points all go through is the identity.** Non-crossing forces the
through strands to keep their order, so bottom `p` is joined to top `p`. -/
theorem eq_id_of_bot (d : TLDiagram N N) (h : ∀ p < N, N ≤ partner d.w p) : d = TLDiagram.id N := by
  have hX := nonCross_d d
  have hdec : ∀ k, k + 1 < N → partner d.w (k + 1) - N < partner d.w k - N := by
    intro k hk
    obtain ⟨hkk, -, hklt⟩ := pinv d (p := k) (by omega)
    obtain ⟨hk1, -, hk1lt⟩ := pinv d (p := k + 1) (by omega)
    have h0 := h k (by omega); have h1 := h (k + 1) hk
    by_contra hc
    have hne : partner d.w k ≠ partner d.w (k + 1) := fun e => by
      have := congrArg (partner d.w) e; rw [hkk, hk1] at this; omega
    exact hX k (by omega) (k + 1) (by omega) (by omega) (by omega) ⟨by omega, by omega, by omega⟩
  have hex := decr_exact (N := N) (g := fun k => partner d.w k - N)
    (fun k hk => by
      show partner d.w k - N < N
      have := (pinv d (p := k) (by omega)).2.2; have := h k hk; omega) hdec
  have hb : ∀ k < N, partner d.w k = N + N - 1 - k := fun k hk => by
    have := hex k hk; have := h k hk; (try simp only at *); omega
  refine ext_partner fun p hp => ?_
  rw [partner_id hp]
  by_cases hpN : p < N
  · exact hb p hpN
  · have e := hb (N + N - 1 - p) (by omega)
    rw [show N + N - 1 - (N + N - 1 - p) = p by omega] at e
    have := (pinv d (p := N + N - 1 - p) (by omega)).1
    rw [e] at this; exact this

/-- **A diagram whose top points all go through is the identity.** -/
theorem eq_id_of_top (d : TLDiagram N N) (h : ∀ p, N ≤ p → p < N + N → partner d.w p < N) :
    d = TLDiagram.id N := by
  refine eq_id_of_bot d fun p hp => ?_
  have hX := nonCross_d d
  have hdec : ∀ k, k + 1 < N → partner d.w (N + (k + 1)) < partner d.w (N + k) := by
    intro k hk
    obtain ⟨hkk, -, -⟩ := pinv d (p := N + k) (by omega)
    obtain ⟨hk1, -, -⟩ := pinv d (p := N + (k + 1)) (by omega)
    have h0 := h (N + k) (by omega) (by omega); have h1 := h (N + (k + 1)) (by omega) (by omega)
    by_contra hc
    have hne : partner d.w (N + k) ≠ partner d.w (N + (k + 1)) := fun e => by
      have := congrArg (partner d.w) e; rw [hkk, hk1] at this; omega
    refine hX (partner d.w (N + k)) (by omega) (partner d.w (N + (k + 1))) (by omega)
      (by rw [hkk]; omega) (by rw [hk1]; omega) ⟨by omega, by omega, ?_⟩
    rw [hkk, hk1]; omega
  have hex := decr_exact (N := N) (g := fun k => partner d.w (N + k))
    (fun k hk => h (N + k) (by omega) (by omega)) hdec
  have e := hex (N - 1 - p) (by omega)
  try simp only at e
  rw [show N - 1 - (N - 1 - p) = p by omega] at e
  have := (pinv d (p := N + (N - 1 - p)) (by omega)).1
  rw [e] at this; omega

/-- **Every diagram other than the identity has a cup joining two neighbouring top points.** -/
theorem exists_top_cup (d : TLDiagram N N) (hne : d ≠ TLDiagram.id N) :
    ∃ i, i + 1 < N ∧ partner d.w (N + N - 1 - i) = N + N - 2 - i := by
  have : ∃ p, N ≤ p ∧ p < N + N ∧ N ≤ partner d.w p := by
    by_contra hc
    push_neg at hc
    exact hne (eq_id_of_top d fun p h1 h2 => hc p h1 h2)
  obtain ⟨p, h1, h2, h3⟩ := this
  obtain ⟨hpp, hpne, hplt⟩ := pinv d h2
  have key : ∀ p0, N ≤ p0 → p0 < N + N → p0 < partner d.w p0 →
      ∃ i, i + 1 < N ∧ partner d.w (N + N - 1 - i) = N + N - 2 - i := by
    intro p0 h1 h2 h3
    obtain ⟨P, hP1, hP2, hP3⟩ := exists_adj (isInvol_d d) (nonCross_d d) _ p0 h2 h3 rfl
    have hlt := (pinv d (p := p0) h2).2.2
    refine ⟨N + N - 2 - P, by omega, ?_⟩
    have := (pinv d (p := P) (by omega)).1
    rw [hP3] at this
    rw [show N + N - 1 - (N + N - 2 - P) = P + 1 by omega, this]; omega
  rcases Nat.lt_or_gt_of_ne hpne with hl | hl
  · exact key (partner d.w p) h3 hplt (by rw [hpp]; exact hl)
  · exact key p h1 h2 hl

/-- **A diagram with a cap has a cap joining two neighbouring bottom points.** -/
theorem exists_bot_cap (d : TLDiagram N N) {p : ℕ} (hp : p < N) (hq : partner d.w p < N) :
    ∃ a, a + 1 < N ∧ partner d.w a = a + 1 := by
  obtain ⟨hpp, hpne, hplt⟩ := pinv d (p := p) (by omega)
  have key : ∀ p0, p0 < N → partner d.w p0 < N → p0 < partner d.w p0 →
      ∃ a, a + 1 < N ∧ partner d.w a = a + 1 := by
    intro p0 h1 h2 h3
    obtain ⟨P, hP1, hP2, hP3⟩ := exists_adj (isInvol_d d) (nonCross_d d) _ p0 (by omega) h3 rfl
    exact ⟨P, by omega, hP3⟩
  rcases Nat.lt_or_gt_of_ne hpne with hl | hl
  · exact key (partner d.w p) hq (by rw [hpp]; exact hp) (by rw [hpp]; exact hl)
  · exact key p hp hq hl


/-- Re-pairing twice restores the matching: with `a ↔ b` and `c ↔ x` in `π`, first re-pairing at
`b, c` gives `b ↔ c`, `a ↔ x`; re-pairing that at `a, b` gives back `a ↔ b`, `c ↔ x`. -/
theorem swapF_swapF {π : ℕ → ℕ} {a b c x : ℕ} (hab : π a = b) (hba : π b = a) (hcx : π c = x)
    (hxc : π x = c) (h1 : a ≠ b) (h2 : a ≠ c) (h3 : a ≠ x) (h4 : b ≠ c) (h5 : b ≠ x) (h6 : c ≠ x)
    (p : ℕ) : swapF (swapF π b c) a b p = π p := by
  have sa : swapF π b c a = x := by simp [swapF, h1, h2, hba, hcx]
  have sb : swapF π b c b = c := by simp [swapF]
  have e : swapF (swapF π b c) a b p = if p = a then b else if p = b then a else
      if p = x then c else if p = c then x else swapF π b c p := by
    simp only [swapF.eq_1 (swapF π b c) a b p, sa, sb]
  rw [e]
  by_cases q1 : p = a
  · subst q1; simp [hab]
  by_cases q2 : p = b
  · subst q2; simp [q1, hba]
  by_cases q3 : p = x
  · subst q3; simp [q1, q2, hxc]
  by_cases q4 : p = c
  · subst q4; simp [q1, q2, q3, hcx]
  have q5 : p ≠ π b := by rw [hba]; exact q1
  have q6 : p ≠ π c := by rw [hcx]; exact q3
  simp [q1, q2, q3, q4, swapF, q5, q6]

/-- `swapF` only reads the matching at `a`, `b` and the point itself. -/
theorem swapF_congr {π π' : ℕ → ℕ} {a b p : ℕ} (ha : π a = π' a) (hb : π b = π' b)
    (hp : π p = π' p) : swapF π a b p = swapF π' a b p := by
  simp only [swapF, ha, hb, hp]

end Matchings


/-! ## Moving cups and caps, and opening a cup–cap pair -/

section Moves

variable {N : ℕ}

/-- The number of bottom points that lie on caps. -/
def capCount (d : TLDiagram N N) : ℕ := ((Finset.range N).filter (fun p => partner d.w p < N)).card

set_option maxHeartbeats 1600000 in
/-- **Moving a top cup one step.** If `d` has a cup on the top points `i, i+1` and `i + 2 < N`,
then `e = d · Uᵢ₊₁` has its cup on `i+1, i+2`, and `e · Uᵢ = d` with no loop (the zigzag
`Uᵢ Uᵢ₊₁ Uᵢ = Uᵢ` read on diagrams). Bottom points keep whether they lie on a cap. -/
theorem top_move (d : TLDiagram N N) {i : ℕ} (hi : i + 2 < N)
    (hcup : partner d.w (N + N - 1 - i) = N + N - 2 - i) :
    ∃ e : TLDiagram N N, e.comp (U N i (by omega)) = some (d, 0) ∧
      partner e.w (N + N - 1 - (i + 1)) = N + N - 2 - (i + 1) ∧
      ∀ p < N, (partner e.w p < N ↔ partner d.w p < N) := by
  obtain ⟨A, hA⟩ : ∃ A, A = N + N - 1 - i := ⟨_, rfl⟩
  obtain ⟨B, hB⟩ : ∃ B, B = N + N - 2 - i := ⟨_, rfl⟩
  have eB : N + N - 1 - (i + 1) = B := by omega
  have eC : N + N - 2 - (i + 1) = B - 1 := by omega
  rw [← hA, ← hB] at hcup
  rw [eB, eC]
  obtain ⟨hAA, hAne, hAlt⟩ := pinv d (p := A) (by omega)
  obtain ⟨hBB, hBne, hBlt⟩ := pinv d (p := B) (by omega)
  obtain ⟨hCC, hCne, hClt⟩ := pinv d (p := B - 1) (by omega)
  have hBA : partner d.w B = A := by rw [← hcup, hAA]
  have hne : partner d.w (N + N - 1 - (i + 1)) ≠ N + N - 2 - (i + 1) := by
    rw [eB, eC, hBA]; omega
  obtain ⟨e, -, hpe0⟩ := comp_U_right d hi hne
  have hpe : ∀ p < N + N, partner e.w p = swapF (partner d.w) B (B - 1) p := by
    intro p hp; rw [hpe0 p hp, eB, eC]
  have hxA : partner d.w (B - 1) ≠ A := fun h => by
    have := hCC; rw [h, hcup] at this; omega
  have hxB : partner d.w (B - 1) ≠ B := fun h => by
    have := hCC; rw [h, hBA] at this; omega
  have heA : partner e.w A = partner d.w (B - 1) := by
    rw [hpe A (by omega)]; exact swapF_pa _ (by omega) (by omega) hcup hAA
  have hne2 : partner e.w (N + N - 1 - i) ≠ N + N - 2 - i := by
    rw [← hA, ← hB, heA]; exact hxB
  obtain ⟨d', hd', hpd'0⟩ := comp_U_right e (i := i) (by omega) hne2
  have hdd : d' = d := by
    refine ext_partner fun p hp => ?_
    rw [hpd'0 p hp, ← hA, ← hB]
    rw [swapF_congr (π' := swapF (partner d.w) B (B - 1)) (hpe A (by omega)) (hpe B (by omega))
      (hpe p hp)]
    exact swapF_swapF hcup hBA rfl hCC (by omega) (by omega) hxA.symm (by omega) hxB.symm
      hCne.symm p
  rw [hdd] at hd'
  refine ⟨e, hd', ?_, fun p hp => ?_⟩
  · rw [hpe B (by omega)]; exact swapF_a _ _ _
  · clear hd' hpd'0 hpe0
    rw [hpe p (by omega)]
    obtain ⟨hPP, -, -⟩ := pinv d (p := p) (by omega)
    have hpB : p ≠ B := by omega
    have hpC : p ≠ B - 1 := by omega
    have hxB' : partner d.w p ≠ B := fun h => by
      have h2 : partner d.w B = p := by rw [← h, hPP]
      rw [hBA] at h2
      exact absurd h2 (by omega)
    by_cases hx : partner d.w p = B - 1
    · rw [swapF_pb _ hpB hpC hx hxB' hPP hBB, hBA, hx]; omega
    · rw [swapF_else _ hpB hpC hxB' hx hBB hCC]

set_option maxHeartbeats 1600000 in
/-- **Moving a bottom cap one step.** If `d` has a cap on the bottom points `a, a+1` and
`a + 2 < N`, then `e = Uₐ₊₁ · d` has its cap on `a+1, a+2`, and `Uₐ · e = d` with no loop.
Top points on cups keep their partners, and the number of bottom points on caps is unchanged
(the two points `a` and `a + 2` trade places). -/
theorem bot_move (d : TLDiagram N N) {a : ℕ} (ha : a + 2 < N) (hcap : partner d.w a = a + 1) :
    ∃ e : TLDiagram N N, (U N a (by omega)).comp e = some (d, 0) ∧ partner e.w (a + 1) = a + 2 ∧
      (∀ p, N ≤ p → p < N + N → N ≤ partner d.w p → partner e.w p = partner d.w p) ∧
      capCount e = capCount d := by
  obtain ⟨hAA, hAne, hAlt⟩ := pinv d (p := a) (by omega)
  obtain ⟨hBB, hBne, hBlt⟩ := pinv d (p := a + 1) (by omega)
  obtain ⟨hCC, hCne, hClt⟩ := pinv d (p := a + 2) (by omega)
  have hBA : partner d.w (a + 1) = a := by rw [← hcap, hAA]
  have hne : partner d.w (a + 1) ≠ a + 1 + 1 := by rw [hBA]; omega
  obtain ⟨e, -, hpe0⟩ := comp_U_left d (i := a + 1) (by omega) hne
  have hpe : ∀ p < N + N, partner e.w p = swapF (partner d.w) (a + 1) (a + 2) p := hpe0
  have hxA : partner d.w (a + 2) ≠ a := fun h => by
    have := hCC; rw [h, hcap] at this; omega
  have hxB : partner d.w (a + 2) ≠ a + 1 := fun h => by
    have := hCC; rw [h, hBA] at this; omega
  have heA : partner e.w a = partner d.w (a + 2) := by
    rw [hpe a (by omega)]; exact swapF_pa _ (by omega) (by omega) hcap hAA
  have hne2 : partner e.w a ≠ a + 1 := by rw [heA]; exact hxB
  obtain ⟨d', hd', hpd'⟩ := comp_U_left e (i := a) (by omega) hne2
  have hdd : d' = d := by
    refine ext_partner fun p hp => ?_
    rw [hpd' p hp]
    rw [swapF_congr (π' := swapF (partner d.w) (a + 1) (a + 2)) (hpe a (by omega))
      (hpe (a + 1) (by omega)) (hpe p hp)]
    exact swapF_swapF hcap hBA rfl hCC (by omega) (by omega) hxA.symm (by omega) hxB.symm
      hCne.symm p
  refine ⟨e, hdd ▸ hd', by rw [hpe (a + 1) (by omega)]; exact swapF_a _ _ _, ?_, ?_⟩
  · intro p h1 h2 h3
    rw [hpe p h2]
    obtain ⟨hPP, -, -⟩ := pinv d (p := p) (by omega)
    exact swapF_else _ (by omega) (by omega) (by omega) (by omega) hBB hCC
  · -- the bottom points on caps of `e` are those of `d` with `a` and `a + 2` exchanged
    have pe : ∀ r < N, partner e.w r = swapF (partner d.w) (a + 1) (a + 2) r :=
      fun r hr => hpe r (by omega)
    have hset : (Finset.range N).filter (fun p => partner e.w p < N) =
        ((Finset.range N).filter (fun p => partner d.w p < N)).map
          (Equiv.swap a (a + 2)).toEmbedding := by
      ext q
      rw [Finset.mem_map_equiv, Equiv.symm_swap]
      simp only [Finset.mem_filter, Finset.mem_range]
      by_cases q1 : q = a
      · rw [q1, Equiv.swap_apply_left, heA]; omega
      by_cases q2 : q = a + 2
      · rw [q2, Equiv.swap_apply_right, pe _ ha, swapF_b _ (by omega), hcap]; omega
      rw [Equiv.swap_apply_of_ne_of_ne q1 q2]
      by_cases hq : q < N
      · rw [pe q hq]
        obtain ⟨hPP, -, -⟩ := pinv d (p := q) (by omega)
        by_cases q3 : q = a + 1
        · rw [q3, swapF_a, hBA]; omega
        by_cases hx : partner d.w q = a + 2
        · rw [swapF_pb _ q3 q2 hx (by omega) hPP hBB, hBA, hx]; omega
        · rw [swapF_else _ q3 q2 (fun h => q1 (by rw [← hPP, h, hBA])) hx hBB hCC]
      · omega
    unfold capCount
    rw [hset, Finset.card_map]


/-- Re-pair a cap `c ↔ c+1` and a cup `c+2 ↔ c+3` on four neighbouring positions into the two
through strands `c ↔ c+3`, `c+1 ↔ c+2`. -/
def openF (π : ℕ → ℕ) (c p : ℕ) : ℕ :=
  if p = c then c + 3 else if p = c + 3 then c else if p = c + 1 then c + 2
  else if p = c + 2 then c + 1 else π p

section Open
variable {T : ℕ} {π : ℕ → ℕ} {c : ℕ} (hI : IsInvol T π) (hX : NonCross T π)
  (h1 : π c = c + 1) (h2 : π (c + 2) = c + 3) (hT : c + 3 < T)
include hI h1 h2 hT

/-- A point outside the block `[c, c+3]` has its partner outside the block. -/
theorem out_block {p : ℕ} (hp : p < T) (hout : p < c ∨ c + 3 < p) : π p < c ∨ c + 3 < π p := by
  obtain ⟨-, hne, hpp⟩ := hI p hp
  have hc1 : π (c + 1) = c := by rw [← h1]; exact (hI c (by omega)).2.2
  have hc3 : π (c + 3) = c + 2 := by rw [← h2]; exact (hI (c + 2) (by omega)).2.2
  by_contra hc
  have : π p = c ∨ π p = c + 1 ∨ π p = c + 2 ∨ π p = c + 3 := by omega
  rcases this with h | h | h | h
  · rw [h, h1] at hpp; omega
  · rw [h, hc1] at hpp; omega
  · rw [h, h2] at hpp; omega
  · rw [h, hc3] at hpp; omega

/-- The opened matching is a fixed-point-free involution. -/
theorem openF_invol : IsInvol T (openF π c) := by
  intro p hp
  by_cases hb : c ≤ p ∧ p ≤ c + 3
  · unfold openF; split_ifs <;> omega
  · have ho := out_block hI h1 h2 hT hp (by omega)
    obtain ⟨hlt, hne, hpp⟩ := hI p hp
    have e : openF π c p = π p := by unfold openF; split_ifs <;> omega
    refine ⟨by rw [e]; exact hlt, by rw [e]; exact hne, ?_⟩
    rw [e]
    have e2 : openF π c (π p) = π (π p) := by unfold openF; split_ifs <;> omega
    rw [e2, hpp]

include hX in
/-- The opened matching is non-crossing: the four re-paired points are neighbours, and no
other arc has an end among them. -/
theorem openF_nc : NonCross T (openF π c) := by
  intro a ha b hb hab hbb hc
  have hoa := out_block hI h1 h2 hT ha
  have hob := out_block hI h1 h2 hT hb
  by_cases hA : c ≤ a ∧ a ≤ c + 3
  · by_cases hB : c ≤ b ∧ b ≤ c + 3
    · unfold openF at hab hbb hc; split_ifs at hab hbb hc <;> omega
    · have eb : openF π c b = π b := by unfold openF; split_ifs <;> omega
      have hob' := hob (by omega)
      rw [eb] at hbb hc
      unfold openF at hab hc; split_ifs at hab hc <;> omega
  · have ea : openF π c a = π a := by unfold openF; split_ifs <;> omega
    have hoa' := hoa (by omega)
    rw [ea] at hab hc
    by_cases hB : c ≤ b ∧ b ≤ c + 3
    · unfold openF at hbb hc; split_ifs at hbb hc <;> omega
    · have eb : openF π c b = π b := by unfold openF; split_ifs <;> omega
      rw [eb] at hbb hc
      exact hX a ha b hb hab hbb hc

end Open

/-- **Opening a cup–cap pair at the right end.** If `f` (on `N = c + 2` strands) has a cap on its
last two bottom points and a cup on its last two top points, it is `X · U_c`, where `X` joins
those four points by two through strands instead; `X` has two fewer bottom points on caps. -/
theorem open_step (f : TLDiagram N N) {c : ℕ} (hc : c + 2 = N) (h1 : partner f.w c = c + 1)
    (h2 : partner f.w (c + 3) = c + 2) :
    ∃ X : TLDiagram N N, X.comp (U N c (by omega)) = some (f, 0) ∧ capCount X < capCount f := by
  have h2' : partner f.w (c + 2) = c + 3 := by
    rw [← h2]; exact (pinv f (p := c + 3) (by omega)).1
  have hI := isInvol_d f
  have hX := nonCross_d f
  let X : TLDiagram N N := mkD N N (openF (partner f.w) c)
    (openF_invol hI h1 h2' (by omega)) (openF_nc hI hX h1 h2' (by omega))
  have hpX : ∀ p < N + N, partner X.w p = openF (partner f.w) c p := fun p hp => partner_mkD hp
  have hne : partner X.w (N + N - 1 - c) ≠ N + N - 2 - c := by
    rw [hpX _ (by omega)]; unfold openF; split_ifs <;> omega
  obtain ⟨f', hf', hpf'⟩ := comp_U_right X (i := c) (by omega) hne
  have hff : f' = f := by
    refine ext_partner fun p hp => ?_
    rw [hpf' p hp]
    rw [swapF_congr (π' := openF (partner f.w) c) (hpX _ (by omega)) (hpX _ (by omega))
      (hpX p hp)]
    rw [show N + N - 1 - c = c + 3 by omega, show N + N - 2 - c = c + 2 by omega]
    have hc1 : partner f.w (c + 1) = c := by rw [← h1]; exact (pinv f (p := c) (by omega)).1
    unfold swapF
    by_cases q1 : p = c + 3
    · subst q1; simp [h2]
    by_cases q2 : p = c + 2
    · subst q2; simp [h2']
    by_cases q3 : p = c
    · subst q3; simp [openF, h1]
    by_cases q4 : p = c + 1
    · subst q4; simp [openF, hc1]
    have ho := out_block hI h1 h2' (by omega) hp (by omega)
    simp only [openF, q1, q2, q3, q4, if_false, if_true]
    split_ifs <;> omega
  rw [hff] at hf'
  refine ⟨X, hf', Finset.card_lt_card ?_⟩
  rw [Finset.ssubset_iff_of_subset]
  · refine ⟨c, ?_, ?_⟩
    · simp only [Finset.mem_filter, Finset.mem_range]; omega
    · simp only [Finset.mem_filter, Finset.mem_range, hpX c (by omega), openF]; simp
      intro; omega
  · intro p hp
    simp only [Finset.mem_filter, Finset.mem_range] at hp ⊢
    refine ⟨hp.1, ?_⟩
    have h := hp.2
    rw [hpX p (by omega)] at h
    unfold openF at h
    split_ifs at h <;> omega

end Moves


/-! ## A generator on a cup or a cap closes a loop -/

section Loops

set_option maxHeartbeats 1600000 in
/-- **`Uᵢ` on a cup closes one loop.** If the top points `i`, `i+1` of `d` are joined, then `d`
followed by `Uᵢ` is `d` again with one closed loop (the cup of `d` and the cap of `Uᵢ`). -/
theorem comp_U_right_loop {n N i : ℕ} (d : TLDiagram n N) (h : i + 1 < N)
    (hcup : partner d.w (n + N - 1 - i) = n + N - 2 - i) : d.comp (U N i h) = some (d, 1) := by
  obtain ⟨hAA, hAne, hAlt⟩ := pinv d (p := n + N - 1 - i) (by omega)
  have hBA : partner d.w (n + N - 2 - i) = n + N - 1 - i := by rw [← hcup, hAA]
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) ?_
  · obtain ⟨hPP, hPne, hPlt⟩ := pinv d hp
    have hx1 : p ≠ n + N - 1 - i → partner d.w p ≠ n + N - 2 - i := fun h1 h2 => h1 (by
      rw [← hPP, h2, hBA])
    have hx2 : p ≠ n + N - 2 - i → partner d.w p ≠ n + N - 1 - i := fun h1 h2 => h1 (by
      rw [← hPP, h2, hcup])
    rw [compPartner_def]
    by_cases hpn : p < n
    · rw [ptOf_lt hpn]
      simp only [endOf, P1_bot']
      by_cases hq : partner d.w p < n
      · simp only [at1, if_pos hq, posOf]
      · simp only [at1, if_neg hq]
        have h1 := hx1 (by omega); have h2 := hx2 (by omega)
        rw [walk_false_pos _ _ (by omega), U_P2_mid h (by omega), if_neg (by omega),
          if_neg (by omega)]
        simp only [posOf]; omega
    · rw [ptOf_ge hpn]
      simp only [endOf]
      rw [U_P2_top h (by omega)]
      by_cases hA : p = n + N - 1 - i
      · rw [if_pos (by omega), hA, hcup]; simp only [posOf]; omega
      by_cases hB : p = n + N - 2 - i
      · rw [if_neg (by omega), if_pos (by omega), hB, hBA]; simp only [posOf]
      rw [if_neg (by omega), if_neg (by omega)]
      dsimp only
      rw [walk_true_pos _ _ (by omega), P1_mid' d.w (by omega) hp]
      by_cases hq : partner d.w p < n
      · simp only [at1, if_pos hq, posOf]
      · simp only [at1, if_neg hq]
        have h1 := hx1 hA; have h2 := hx2 hB
        rw [walk_false_pos _ _ (by omega), U_P2_mid h (by omega), if_neg (by omega),
          if_neg (by omega)]
        simp only [posOf]; omega
  · refine loops_one _ _ i h ?_ ?_ (by rw [U_P2_mid h (by omega), if_pos rfl])
      (by rw [U_P2_mid h (by omega), if_neg (by omega), if_pos rfl]) fun x hx h0 h1 =>
        mem_pathMids_top_at _ _ x hx (by rw [U_P2_top h hx, if_neg h0, if_neg h1])
    · rw [P1_mid_at, hcup]; simp only [at1, if_neg (show ¬ n + N - 2 - i < n by omega)]
      congr 1; omega
    · rw [P1_mid_at, show n + N - 1 - (i + 1) = n + N - 2 - i by omega, hBA]
      simp only [at1, if_neg (show ¬ n + N - 1 - i < n by omega)]
      congr 1; omega

set_option maxHeartbeats 1600000 in
/-- **`Uᵢ` under a cap closes one loop.** If the bottom points `i`, `i+1` of `d` are joined, then
`Uᵢ` followed by `d` is `d` again with one closed loop. -/
theorem comp_U_left_loop {N m i : ℕ} (d : TLDiagram N m) (h : i + 1 < N)
    (hcap : partner d.w i = i + 1) : (U N i h).comp d = some (d, 1) := by
  obtain ⟨hAA, hAne, hAlt⟩ := pinv d (p := i) (by omega)
  have hBA : partner d.w (i + 1) = i := by rw [← hcap, hAA]
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) ?_
  · obtain ⟨hPP, hPne, hPlt⟩ := pinv d hp
    have hx1 : p ≠ i → partner d.w p ≠ i + 1 := fun h1 h2 => h1 (by rw [← hPP, h2, hBA])
    have hx2 : p ≠ i + 1 → partner d.w p ≠ i := fun h1 h2 => h1 (by rw [← hPP, h2, hcap])
    rw [compPartner_def]
    by_cases hpn : p < N
    · rw [ptOf_lt hpn]
      simp only [endOf]
      rw [U_P1_bot h hpn]
      by_cases hA : p = i
      · rw [if_pos hA, hA, hcap]; simp only [posOf]
      by_cases hB : p = i + 1
      · rw [if_neg hA, if_pos hB, hB, hBA]; simp only [posOf]
      rw [if_neg hA, if_neg hB]
      dsimp only
      rw [walk_false_pos _ _ (by omega), P2_mid_at]
      by_cases hq : partner d.w p < N
      · have h1 := hx1 hA; have h2 := hx2 hB
        simp only [at2, if_pos hq]
        rw [walk_true_pos _ _ (by omega), U_P1_mid h hq, if_neg h2, if_neg h1]
        simp only [posOf]
      · simp only [at2, if_neg hq, posOf]; omega
    · rw [ptOf_ge hpn]
      simp only [endOf]
      rw [P2_top_at d.w hp]
      by_cases hq : partner d.w p < N
      · have h1 := hx1 (by omega); have h2 := hx2 (by omega)
        simp only [at2, if_pos hq]
        rw [walk_true_pos _ _ (by omega), U_P1_mid h hq, if_neg h2, if_neg h1]
        simp only [posOf]
      · simp only [at2, if_neg hq, posOf]; omega
  · refine loops_one _ _ i h (by rw [U_P1_mid h (by omega), if_pos rfl])
      (by rw [U_P1_mid h (by omega), if_neg (by omega), if_pos rfl]) ?_ ?_ fun x hx h0 h1 =>
        mem_pathMids_bot_at _ _ x hx (by rw [U_P1_bot h hx, if_neg h0, if_neg h1])
    · rw [P2_mid_at, hcap]; simp only [at2, if_pos h]
    · rw [P2_mid_at, hBA]; simp only [at2, if_pos (show i < N by omega)]

end Loops

/-! ## Rectangular diagrams: more bottom points than top points force a cap -/

section Rect

variable {n m : ℕ}

/-- **A diagram `n → m` with `m < n` has a cap on two neighbouring bottom points.** If every
bottom point went through, `partner` would inject the `n` bottom points into the `m` top
points. -/
theorem rect_exists_bot_cap (d : TLDiagram n m) (h : m < n) :
    ∃ a, a + 1 < n ∧ partner d.w a = a + 1 := by
  have : ∃ p < n, partner d.w p < n := by
    by_contra hc
    push_neg at hc
    have hle := Finset.card_le_card_of_injOn (partner d.w) (s := Finset.range n)
      (t := Finset.Ico n (n + m))
      (fun p hp => by
        have hp' := Finset.mem_range.mp hp
        have := (pinv d (p := p) (by omega)).2.2
        have := hc p hp'
        simp only [Finset.coe_Ico, Set.mem_Ico]; omega)
      (fun p hp q hq hpq => by
        have h1 := (pinv d (p := p) (by have := Finset.mem_range.mp hp; omega)).1
        have h2 := (pinv d (p := q) (by have := Finset.mem_range.mp hq; omega)).1
        rw [← h1, ← h2, hpq])
    simp only [Finset.card_range, Nat.card_Ico] at hle
    omega
  obtain ⟨p, hp, hq⟩ := this
  obtain ⟨hpp, hpne, hplt⟩ := pinv d (p := p) (by omega)
  have key : ∀ p0, p0 < n → partner d.w p0 < n → p0 < partner d.w p0 →
      ∃ a, a + 1 < n ∧ partner d.w a = a + 1 := by
    intro p0 h1 h2 h3
    obtain ⟨P, hP1, hP2, hP3⟩ := exists_adj (isInvol_d d) (nonCross_d d) _ p0 (by omega) h3 rfl
    exact ⟨P, by omega, hP3⟩
  rcases Nat.lt_or_gt_of_ne hpne with hl | hl
  · exact key (partner d.w p) hq (by rw [hpp]; exact hp) (by rw [hpp]; exact hl)
  · exact key p hp hq hl

/-- **A diagram `n → m` with `n < m` has a cup on two neighbouring top points.** -/
theorem rect_exists_top_cup (d : TLDiagram n m) (h : n < m) :
    ∃ i, i + 1 < m ∧ partner d.w (n + m - 1 - i) = n + m - 2 - i := by
  have : ∃ p, n ≤ p ∧ p < n + m ∧ n ≤ partner d.w p := by
    by_contra hc
    push_neg at hc
    have hle := Finset.card_le_card_of_injOn (partner d.w) (s := Finset.Ico n (n + m))
      (t := Finset.range n)
      (fun p hp => by
        simp only [Finset.coe_Ico, Set.mem_Ico] at hp
        simp only [Finset.coe_range, Set.mem_Iio]; exact hc p hp.1 hp.2)
      (fun p hp q hq hpq => by
        simp only [Finset.coe_Ico, Set.mem_Ico] at hp hq
        have h1 := (pinv d (p := p) hp.2).1
        have h2 := (pinv d (p := q) hq.2).1
        rw [← h1, ← h2, hpq])
    simp only [Finset.card_range, Nat.card_Ico] at hle
    omega
  obtain ⟨p, h1, h2, h3⟩ := this
  obtain ⟨hpp, hpne, hplt⟩ := pinv d h2
  have key : ∀ p0, n ≤ p0 → p0 < n + m → p0 < partner d.w p0 →
      ∃ i, i + 1 < m ∧ partner d.w (n + m - 1 - i) = n + m - 2 - i := by
    intro p0 h1 h2 h3
    obtain ⟨P, hP1, hP2, hP3⟩ := exists_adj (isInvol_d d) (nonCross_d d) _ p0 h2 h3 rfl
    have hlt := (pinv d (p := p0) h2).2.2
    refine ⟨n + m - 2 - P, by omega, ?_⟩
    have := (pinv d (p := P) (by omega)).1
    rw [hP3] at this
    rw [show n + m - 1 - (n + m - 2 - P) = P + 1 by omega, this]; omega
  rcases Nat.lt_or_gt_of_ne hpne with hl | hl
  · exact key (partner d.w p) h3 hplt (by rw [hpp]; exact hl)
  · exact key p h1 h2 hl

end Rect

end QOU.HeckeTemperleyLieb.TLRect
