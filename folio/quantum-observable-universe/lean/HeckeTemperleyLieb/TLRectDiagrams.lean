import HeckeTemperleyLieb.RTL.LoopsAssoc

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Diagram calculus for the rectangular Temperley–Lieb category (milestones M4a, M4c, M5)

The corpus encodes a Temperley–Lieb diagram `n → m` as a balanced word (`RTL.TLDiagram`), and
stacking as a walk through the glued picture (`RTL.TLDiagram.comp`); associativity of stacking
for all sizes is `RTL.Assoc.assoc_full`. The unit laws were checked only for strand counts `< 5`
(`RTL.idCheck_small`, by `decide`). This file proves them in general, and computes the
stackings of generator diagrams that the Temperley–Lieb relations and the fusion rule need.

## Main statements

* `id_comp_diag`, `comp_id_diag`: for every `d : TLDiagram n m`,
  `(id n).comp d = some (d, 0)` and `d.comp (id m) = some (d, 0)`. The identity joins bottom
  point `i` to top point `i`, so each glued strand is a strand of `d` lengthened by one segment,
  and every middle point lies on a strand: there is no closed loop.
* `comp_eq_some`: to compute a composite it is enough to give its boundary matching and its
  loop count; the composite exists by the corpus planarity theorem (`comp_planar`) and a diagram
  is determined by its matching (`wordOf_partner`).
* `loops_zero`, `loops_one`: the loop count is `0` when every middle point is on a boundary
  path, and `1` when exactly the pair `{a, a+1}` is closed (via the corpus `compRaw_loops`).
* The diagrams `U N i` (the generator `Uᵢ` on `N` strands), `Cup N : N → N + 2`,
  `Cap N : N + 2 → N`, given by explicit matchings (`mkD`, `sw4`), and the composites
  `U_comp_U` (`UᵢUᵢ = δUᵢ`), `U_comp_Usucc`, `A_comp_U`, `Usucc_comp_U`, `B_comp_Usucc`
  (`UᵢUᵢ₊₁Uᵢ = Uᵢ`, `Uᵢ₊₁UᵢUᵢ₊₁ = Uᵢ₊₁`), `U_comp_U_far`, `U_comp_U_far'` (far commutation),
  `Cup_comp_Cap` (one loop), `Cap_comp_Cup` (`= Uₙ` on `n + 2` strands), and the naturality
  squares `U_comp_Cup`, `Cup_comp_U`, `U_comp_Cap`, `Cap_comp_U`.

Each composite is computed point by point: for each boundary point the walk through the two
diagrams is evaluated by the defining cases of the matchings, with `omega` deciding which case
applies (`tl_fin`, `tl_cases`). The matchings are checked to be non-crossing involutions once,
for abstract positions (`shU_invol`, …, `shZ_nc`).

No `sorry`, no axiom, no `native_decide`, no `decide` on large instances.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLRect

open RTL RTL.Assoc

/-! ## The identity diagram as an involution of boundary positions -/

/-- The identity word `trueⁿ falseⁿ` is the word of the reflection `p ↦ 2n − 1 − p`. -/
theorem idWord_eq_wordOf (n : ℕ) : idWord n = wordOf (n + n) (fun p => n + n - 1 - p) := by
  apply List.ext_getElem (by simp [idWord, wordOf_length])
  intro p h1 h2
  simp only [idWord, List.length_append, List.length_replicate] at h1
  simp only [wordOf, List.getElem_map, List.getElem_range]
  simp only [idWord, List.getElem_append, List.length_replicate, List.getElem_replicate]
  split_ifs with h
  · exact (decide_eq_true (by omega)).symm
  · exact (decide_eq_false (by omega)).symm

theorem refl_isInvol (n : ℕ) : IsInvol (n + n) (fun p => n + n - 1 - p) := by
  intro p hp; dsimp only; refine ⟨by omega, by omega, by omega⟩

theorem refl_nonCross (n : ℕ) : NonCross (n + n) (fun p => n + n - 1 - p) := by
  intro a _ b _ ha hb; dsimp only at ha hb ⊢; omega

/-- In the identity diagram every bottom point `i` is joined to the top point `i`: the boundary
partner of position `p` is `2n − 1 − p`. -/
theorem partner_idWord (n : ℕ) {p : ℕ} (hp : p < n + n) : partner (idWord n) p = n + n - 1 - p := by
  rw [idWord_eq_wordOf]; exact (ofInvol _ _ (refl_isInvol n) (refl_nonCross n)).2 p hp

/-! ## Walk bookkeeping -/

theorem walk_seen (f1 f2 : Pt → Pt) {x : ℕ} :
    ∀ fuel b j seen, x ∈ seen → x ∈ (walk f1 f2 fuel b j seen).2
  | 0, _, _, _, h => h
  | fuel + 1, true, j, seen, h => by
    simp only [walk]
    split
    · exact walk_seen f1 f2 fuel _ _ _ (List.mem_cons_of_mem _ h)
    · exact h
  | fuel + 1, false, j, seen, h => by
    simp only [walk]
    split
    · exact walk_seen f1 f2 fuel _ _ _ (List.mem_cons_of_mem _ h)
    · exact h

theorem countLoops_zero (m : ℕ) (f1 f2 : Pt → Pt) (seen : List ℕ) :
    ∀ l : List ℕ, (∀ x ∈ l, x ∈ seen) → countLoops m f1 f2 l seen = 0
  | [], _ => rfl
  | x :: l, h => by
    simp only [countLoops]
    rw [if_pos (by simpa using h x (by simp))]
    exact countLoops_zero m f1 f2 seen l (fun y hy => h y (by simp [hy]))

/-- If every middle point lies on a path from the boundary, the composite has no loops. -/
theorem loops_zero {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k)
    (h : ∀ x < m, x ∈ pathMids d1 d2) : (compRaw n m k d1.w d2.w).2 = 0 := by
  rw [compRaw_snd]
  exact countLoops_zero _ _ _ _ _ (fun x hx => h x (List.mem_range.mp hx))

/-- The walk entered from the bottom point `i` lists its first middle point. -/
theorem mem_pathMids_bot {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) {i j : ℕ}
    (hi : i < n) (h : P1 n m d1.w (.bot i) = .mid j) : j ∈ pathMids d1 d2 := by
  refine List.mem_flatMap.mpr ⟨i, List.mem_range.mpr (by omega), ?_⟩
  simp only [ptOf, if_pos hi, endOf, h]
  exact walk_seen _ _ _ _ _ _ (by simp)

/-- The walk entered from the top point `l` lists its first middle point. -/
theorem mem_pathMids_top {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) {l j : ℕ}
    (hl : l < k) (h : P2 m k d2.w (.top l) = .mid j) : j ∈ pathMids d1 d2 := by
  refine List.mem_flatMap.mpr ⟨n + k - 1 - l, List.mem_range.mpr (by omega), ?_⟩
  have e : ptOf n k (n + k - 1 - l) = .top l := by
    simp only [ptOf]; rw [if_neg (by omega)]; congr 1; omega
  simp only [e, endOf, h]
  exact walk_seen _ _ _ _ _ _ (by simp)

theorem mem_pathMids_bot_at {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (i : ℕ) {j : ℕ}
    (hi : i < n) (h : P1 n m d1.w (.bot i) = .mid j) : j ∈ pathMids d1 d2 :=
  mem_pathMids_bot d1 d2 hi h

theorem mem_pathMids_top_at {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (l : ℕ) {j : ℕ}
    (hl : l < k) (h : P2 m k d2.w (.top l) = .mid j) : j ∈ pathMids d1 d2 :=
  mem_pathMids_top d1 d2 hl h

/-- A diagram is its own word read through its partner map. -/
theorem eq_of_partner {n m : ℕ} (d : TLDiagram n m) (w : List Bool) (hl : w.length = n + m)
    (h : ∀ p < n + m, decide (p < partner d.w p) = w.getD p false) : w = d.w := by
  rw [← wordOf_partner d.w d.bal, d.len]
  apply List.ext_getElem (by simp [hl, wordOf_length])
  intro p h1 h2
  rw [hl] at h1
  simp only [wordOf, List.getElem_map, List.getElem_range]
  rw [h p h1]; simp [List.getD_eq_getElem?_getD, h1, hl]

/-! ## The general identity law -/

theorem two_mul_add_two (m : ℕ) : 2 * m + 2 = (2 * m + 1) + 1 := rfl

/-- **Left unit law, diagram level.** Stacking any diagram `d : n → m` on the identity of `n`
gives back `d` with no closed loop: each bottom point `i` of `d` is reached from the bottom
point `i` of the composite by one through strand of the identity, so every strand of the
composite is a strand of `d`, and every middle point lies on such a strand. -/
theorem id_comp_diag {n m : ℕ} (d : TLDiagram n m) : (TLDiagram.id n).comp d = some (d, 0) := by
  have hP1b : ∀ i < n, P1 n n (idWord n) (.bot i) = .mid i := fun i hi => by
    simp only [P1]; rw [partner_idWord n (by omega), if_neg (by omega)]; congr 1; omega
  have hP1m : ∀ j < n, P1 n n (idWord n) (.mid j) = .bot j := fun j hj => by
    simp only [P1]; rw [partner_idWord n (by omega), if_pos (by omega)]; congr 1; omega
  have hcp : ∀ p < n + m, posOf n m (endOf n (P1 n n (idWord n)) (P2 n m d.w) (ptOf n m p)).1 =
      partner d.w p := fun p hp => by
    obtain ⟨hpp, -, hlt⟩ := partner_invol d.w d.bal (p := p) (by rw [d.len]; omega)
    rw [d.len] at hlt
    by_cases h : p < n
    · simp only [ptOf, if_pos h, endOf, hP1b p h]
      rw [two_mul_add_two]
      simp only [walk, P2]
      split_ifs with h2
      · simp only; rw [hP1m _ h2]; rfl
      · simp only [posOf]; omega
    · simp only [ptOf, if_neg h, endOf, P2]
      rw [show n + m - 1 - (n + m - 1 - p) = p by omega]
      split_ifs with h2
      · rw [two_mul_add_two]; simp only [walk]; rw [hP1m _ h2]; rfl
      · simp only [posOf]; omega
  have hw : (compRaw n n m (idWord n) d.w).1 = d.w := by
    refine eq_of_partner d _ (by simp [compRaw]) fun p hp => ?_
    simp only [compRaw, List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range hp,
      Option.map_some, Option.getD_some]
    rw [hcp p hp]
  have hL : (compRaw n n m (idWord n) d.w).2 = 0 :=
    loops_zero (TLDiagram.id n) d fun x hx => mem_pathMids_bot (TLDiagram.id n) d hx (hP1b x hx)
  unfold TLDiagram.comp
  simp only [TLDiagram.id]
  rw [dif_pos ⟨by rw [hw, d.len], by rw [hw]; exact d.bal⟩]
  simp only [Option.some.injEq, Prod.mk.injEq]
  exact ⟨TLDiagram.ext' hw, hL⟩

/-- **Right unit law, diagram level.** Symmetric to `id_comp_diag`: each top point `l` of `d`
continues through the identity of `m` to the top point `l` of the composite. -/
theorem comp_id_diag {n m : ℕ} (d : TLDiagram n m) : d.comp (TLDiagram.id m) = some (d, 0) := by
  have hP2m : ∀ j < m, P2 m m (idWord m) (.mid j) = .top j := fun j hj => by
    simp only [P2]; rw [partner_idWord m (by omega), if_neg (by omega)]; congr 1; omega
  have hP2t : ∀ l < m, P2 m m (idWord m) (.top l) = .mid l := fun l hl => by
    simp only [P2]; rw [partner_idWord m (by omega), if_pos (by omega)]; congr 1; omega
  have hcp : ∀ p < n + m, posOf n m (endOf m (P1 n m d.w) (P2 m m (idWord m)) (ptOf n m p)).1 =
      partner d.w p := fun p hp => by
    obtain ⟨hpp, -, hlt⟩ := partner_invol d.w d.bal (p := p) (by rw [d.len]; omega)
    rw [d.len] at hlt
    by_cases h : p < n
    · simp only [ptOf, if_pos h, endOf, P1]
      split_ifs with h2
      · rfl
      · rw [two_mul_add_two]; simp only [walk]; rw [hP2m _ (by omega)]
        simp only [posOf]; omega
    · have hl : n + m - 1 - p < m := by omega
      simp only [ptOf, if_neg h, endOf, hP2t _ hl]
      rw [two_mul_add_two]
      simp only [walk, P1]
      rw [show n + m - 1 - (n + m - 1 - p) = p by omega]
      split_ifs with h2
      · rfl
      · simp only; rw [hP2m _ (by omega)]
        simp only [posOf]; omega
  have hw : (compRaw n m m d.w (idWord m)).1 = d.w := by
    refine eq_of_partner d _ (by simp [compRaw]) fun p hp => ?_
    simp only [compRaw, List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range hp,
      Option.map_some, Option.getD_some]
    rw [hcp p hp]
  have hL : (compRaw n m m d.w (idWord m)).2 = 0 :=
    loops_zero d (TLDiagram.id m) fun x hx => mem_pathMids_top d (TLDiagram.id m) hx (hP2t x hx)
  unfold TLDiagram.comp
  simp only [TLDiagram.id]
  rw [dif_pos ⟨by rw [hw, d.len], by rw [hw]; exact d.bal⟩]
  simp only [Option.some.injEq, Prod.mk.injEq]
  exact ⟨TLDiagram.ext' hw, hL⟩


/-! ## Diagrams from non-crossing involutions, and a calculus for stacking them -/

/-- The diagram whose boundary matching is the non-crossing fixed-point-free involution `π` of
the positions `[0, n + m)`. -/
def mkD (n m : ℕ) (π : ℕ → ℕ) (hI : IsInvol (n + m) π) (hX : NonCross (n + m) π) :
    TLDiagram n m :=
  ⟨wordOf (n + m) π, wordOf_length _ _, (ofInvol _ _ hI hX).1⟩

theorem partner_mkD {n m : ℕ} {π : ℕ → ℕ} {hI : IsInvol (n + m) π} {hX : NonCross (n + m) π}
    {p : ℕ} (hp : p < n + m) : partner (mkD n m π hI hX).w p = π p :=
  (ofInvol _ _ hI hX).2 p hp

/-- Two diagrams with the same boundary matching are equal. -/
theorem ext_partner {n m : ℕ} {a b : TLDiagram n m} (h : ∀ p < n + m, partner a.w p = partner b.w p) :
    a = b := by
  apply TLDiagram.ext'
  rw [← wordOf_partner a.w a.bal, ← wordOf_partner b.w b.bal, a.len, b.len]
  simp only [wordOf]
  exact List.map_congr_left fun p hp => by rw [h p (List.mem_range.mp hp)]

/-- **Computing a composite.** If the glued boundary map is the matching of `e` and the glued
picture has `L` closed loops, then stacking gives `(e, L)`. The composite exists by planarity
(`comp_planar`), and a diagram is determined by its matching. -/
theorem comp_eq_some {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (e : TLDiagram n k)
    (L : ℕ) (hp : ∀ p < n + k, compPartner d1 d2 p = partner e.w p)
    (hL : (compRaw n m k d1.w d2.w).2 = L) : d1.comp d2 = some (e, L) := by
  obtain ⟨e', L', h, hpe⟩ := comp_planar d1 d2
  rw [h, comp_snd h, hL, ext_partner (a := e') (b := e) fun p hp' => by rw [hpe p hp', hp p hp']]

/-- One step of the gluing walk from a middle point, using `d₁`, when fuel remains. -/
theorem walk_true_pos (f1 f2 : Pt → Pt) {fuel : ℕ} (hf : 0 < fuel) (j : ℕ) (seen : List ℕ) :
    walk f1 f2 fuel true j seen =
      match f1 (.mid j) with
      | .mid j' => walk f1 f2 (fuel - 1) false j' (j' :: seen)
      | e => (e, seen) := by
  obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
  rfl

/-- One step of the gluing walk from a middle point, using `d₂`, when fuel remains. -/
theorem walk_false_pos (f1 f2 : Pt → Pt) {fuel : ℕ} (hf : 0 < fuel) (j : ℕ) (seen : List ℕ) :
    walk f1 f2 fuel false j seen =
      match f2 (.mid j) with
      | .mid j' => walk f1 f2 (fuel - 1) true j' (j' :: seen)
      | e => (e, seen) := by
  obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
  rfl

theorem ptOf_lt {n k p : ℕ} (h : p < n) : ptOf n k p = .bot p := by simp [ptOf, h]

theorem ptOf_ge {n k p : ℕ} (h : ¬p < n) : ptOf n k p = .top (n + k - 1 - p) := by simp [ptOf, h]

theorem compPartner_def {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (p : ℕ) :
    compPartner d1 d2 p = posOf n k (endOf m (P1 n m d1.w) (P2 m k d2.w) (ptOf n k p)).1 := rfl

/-- `P1`, `P2` on a diagram given by an involution. -/
theorem P1_bot {n m : ℕ} (w : List Bool) (i : ℕ) :
    P1 n m w (.bot i) = if partner w i < n then .bot (partner w i)
      else .mid (n + m - 1 - partner w i) := rfl

theorem P1_mid {n m : ℕ} (w : List Bool) (j : ℕ) :
    P1 n m w (.mid j) = if partner w (n + m - 1 - j) < n then .bot (partner w (n + m - 1 - j))
      else .mid (n + m - 1 - partner w (n + m - 1 - j)) := rfl

theorem P2_mid {m k : ℕ} (w : List Bool) (j : ℕ) :
    P2 m k w (.mid j) = if partner w j < m then .mid (partner w j)
      else .top (m + k - 1 - partner w j) := rfl

theorem P2_top {m k : ℕ} (w : List Bool) (l : ℕ) :
    P2 m k w (.top l) = if partner w (m + k - 1 - l) < m then .mid (partner w (m + k - 1 - l))
      else .top (m + k - 1 - partner w (m + k - 1 - l)) := rfl

/-! ## Matchings given by at most four transpositions on a reflection

Every diagram this file needs is the identity-like reflection `p ↦ T − 1 − p` of the boundary
positions `[0, T)` (each bottom point to the top point above it), modified on at most four
pairs of positions. -/

/-- The reflection of `[0, T)` with the pairs `a ↔ b`, `c ↔ d`, `e ↔ f`, `g ↔ h` swapped in. -/
def sw4 (T a b c d e f g h : ℕ) (p : ℕ) : ℕ :=
  if p = a then b else if p = b then a else if p = c then d else if p = d then c
  else if p = e then f else if p = f then e else if p = g then h else if p = h then g
  else T - 1 - p

section sw4
variable {T a b c d e f g h p : ℕ}
theorem sw4_a (h1 : p = a) : sw4 T a b c d e f g h p = b := by
  subst h1; simp [sw4]
theorem sw4_b (h1 : p = b) : sw4 T a b c d e f g h p = a := by
  unfold sw4; split_ifs <;> omega
theorem sw4_c (x1 : p ≠ a) (x2 : p ≠ b) (h1 : p = c) : sw4 T a b c d e f g h p = d := by
  unfold sw4; split_ifs <;> omega
theorem sw4_d (x1 : p ≠ a) (x2 : p ≠ b) (x3 : p ≠ c) (h1 : p = d) :
    sw4 T a b c d e f g h p = c := by
  unfold sw4; split_ifs <;> omega
theorem sw4_e (x1 : p ≠ a) (x2 : p ≠ b) (x3 : p ≠ c) (x4 : p ≠ d) (h1 : p = e) :
    sw4 T a b c d e f g h p = f := by
  unfold sw4; split_ifs <;> omega
theorem sw4_f (x1 : p ≠ a) (x2 : p ≠ b) (x3 : p ≠ c) (x4 : p ≠ d) (x5 : p ≠ e)
    (h1 : p = f) : sw4 T a b c d e f g h p = e := by
  unfold sw4; split_ifs <;> omega
theorem sw4_g (x1 : p ≠ a) (x2 : p ≠ b) (x3 : p ≠ c) (x4 : p ≠ d) (x5 : p ≠ e)
    (x6 : p ≠ f) (h1 : p = g) : sw4 T a b c d e f g h p = h := by
  unfold sw4; split_ifs <;> omega
theorem sw4_h (x1 : p ≠ a) (x2 : p ≠ b) (x3 : p ≠ c) (x4 : p ≠ d) (x5 : p ≠ e)
    (x6 : p ≠ f) (x7 : p ≠ g) (h1 : p = h) : sw4 T a b c d e f g h p = g := by
  unfold sw4; split_ifs <;> omega
theorem sw4_r (x1 : p ≠ a) (x2 : p ≠ b) (x3 : p ≠ c) (x4 : p ≠ d) (x5 : p ≠ e)
    (x6 : p ≠ f) (x7 : p ≠ g) (x8 : p ≠ h) : sw4 T a b c d e f g h p = T - 1 - p := by
  unfold sw4; split_ifs <;> omega
end sw4

/-- `partner` of the identity diagram, as a rewrite rule. -/
theorem partner_id {n p : ℕ} (hp : p < n + n) : partner (TLDiagram.id n).w p = n + n - 1 - p :=
  partner_idWord n hp

/-- Evaluate one boundary point of a composite: follow the walk through both diagrams, evaluating
each matching by its defining case, with `omega` deciding which case applies. -/
macro "tl_fin" : tactic => `(tactic| (simp (disch := omega) only [ptOf_lt, ptOf_ge, endOf, P1_bot,
    P2_mid, P1_mid, P2_top, partner_mkD, partner_id, walk_true_pos, walk_false_pos, sw4_a, sw4_b,
    sw4_c, sw4_d, sw4_e, sw4_f, sw4_g, sw4_h, sw4_r, if_pos, if_neg, ↓reduceIte, posOf]
    <;> first | done | omega))

/-- Split the boundary point `p` into the cases `p = a` for each listed breakpoint `a`, and the
generic case, and finish each with `tl_fin`. -/
syntax "tl_cases " ident " with " term,+ : tactic
macro_rules
  | `(tactic| tl_cases $p with $a) =>
    `(tactic| (by_cases hb : $p = $a
               · tl_fin
               · tl_fin))
  | `(tactic| tl_cases $p with $a, $rest,*) =>
    `(tactic| (by_cases hb : $p = $a
               · tl_fin
               · tl_cases $p with $rest,*))

/-- Evaluate a single matching at a point. -/
macro "tl_eval" : tactic => `(tactic| (simp (disch := omega) only [P1_bot, P2_mid, P1_mid, P2_top,
    partner_mkD, partner_id, sw4_a, sw4_b, sw4_c, sw4_d, sw4_e, sw4_f, sw4_g, sw4_h, sw4_r, if_pos,
    if_neg, ↓reduceIte, Pt.mid.injEq] <;> first | done | omega))

/-- Evaluate `sw4` at the points in the goal and hypotheses, then close by linear arithmetic. -/
macro "sw_fin" : tactic => `(tactic| (simp (disch := omega) only [sw4_a, sw4_b, sw4_c, sw4_d, sw4_e,
    sw4_f, sw4_g, sw4_h, sw4_r] at * <;> first | done | omega))

/-- Split `p` on the listed values and finish every case with `sw_fin`. -/
syntax "sw_split " ident " with " "[" term,+ "]" : tactic
macro_rules
  | `(tactic| sw_split $p with [$a]) =>
    `(tactic| (by_cases hs : $p = $a <;> sw_fin))
  | `(tactic| sw_split $p with [$a, $rest,*]) =>
    `(tactic| (by_cases hs : $p = $a <;> [sw_fin; sw_split $p with [$rest,*]]))

/-- Split `x` and then `y` on the listed values and finish every case with `sw_fin`. -/
syntax "sw_split2 " ident ident " with " "[" term,+ "]" " in " "[" term,+ "]" : tactic
macro_rules
  | `(tactic| sw_split2 $x $y with [$a] in [$full,*]) =>
    `(tactic| (by_cases hs : $x = $a <;> sw_split $y with [$full,*]))
  | `(tactic| sw_split2 $x $y with [$a, $rest,*] in [$full,*]) =>
    `(tactic| (by_cases hs : $x = $a <;>
      [sw_split $y with [$full,*]; sw_split2 $x $y with [$rest,*] in [$full,*]]))

/-! ### The shapes used, checked once with abstract positions

Each check is a finite case analysis on which defining case of `sw4` applies, closed by linear
arithmetic. The positions are kept abstract (`c` for the mirror image of a bottom position) so
that no truncated subtraction other than the reflection `T − 1 − p` enters. -/

section Shapes
variable {T M a b c d m : ℕ}

/-- Shape check: involution. -/
macro "sh_invol" "[" l:term,+ "]" : tactic =>
  `(tactic| (intro p hp; refine ⟨?_, ?_, ?_⟩ <;> sw_split p with [$l,*]))

/-- Shape check: non-crossing. -/
macro "sh_nc" "[" l:term,+ "]" : tactic =>
  `(tactic| (intro x hx y hy h1 h2; sw_split2 x y with [$l,*] in [$l,*]))

theorem shU_invol (hM : M + M = T) (hT : a + c + 2 = T) (ha : a + 1 < c) :
    IsInvol T (sw4 T a (a + 1) (c + 1) c a (a + 1) a (a + 1)) := by
  sh_invol [a, a + 1, c + 1, c]
theorem shU_nc (hM : M + M = T) (hT : a + c + 2 = T) (ha : a + 1 < c) :
    NonCross T (sw4 T a (a + 1) (c + 1) c a (a + 1) a (a + 1)) := by
  sh_nc [a, a + 1, c + 1, c]

theorem shC_invol (hT : m + m + 2 = T) :
    IsInvol T (sw4 T m (m + 1) m (m + 1) m (m + 1) m (m + 1)) := by
  sh_invol [m, m + 1]
theorem shC_nc (hT : m + m + 2 = T) :
    NonCross T (sw4 T m (m + 1) m (m + 1) m (m + 1) m (m + 1)) := by
  sh_nc [m, m + 1]

set_option maxHeartbeats 4000000 in
theorem shA_invol (hM : M + M = T) (hT : a + c + 3 = T) (ha : a + 2 < c) :
    IsInvol T (sw4 T a (a + 1) (c + 1) c (a + 2) (c + 2) a (a + 1)) := by
  sh_invol [a, a + 1, c + 1, c, a + 2, c + 2]
set_option maxHeartbeats 4000000 in
theorem shA_nc (hM : M + M = T) (hT : a + c + 3 = T) (ha : a + 2 < c) :
    NonCross T (sw4 T a (a + 1) (c + 1) c (a + 2) (c + 2) a (a + 1)) := by
  sh_nc [a, a + 1, c + 1, c, a + 2, c + 2]

set_option maxHeartbeats 4000000 in
theorem shB_invol (hM : M + M = T) (hT : a + c + 3 = T) (ha : a + 2 < c) :
    IsInvol T (sw4 T (a + 1) (a + 2) (c + 2) (c + 1) a c (a + 1) (a + 2)) := by
  sh_invol [a + 1, a + 2, c + 2, c + 1, a, c]
set_option maxHeartbeats 4000000 in
theorem shB_nc (hM : M + M = T) (hT : a + c + 3 = T) (ha : a + 2 < c) :
    NonCross T (sw4 T (a + 1) (a + 2) (c + 2) (c + 1) a c (a + 1) (a + 2)) := by
  sh_nc [a + 1, a + 2, c + 2, c + 1, a, c]

set_option maxHeartbeats 4000000 in
theorem shW_invol (hM : M + M = T) (hT : a + c + 2 = T) (hT' : b + d + 2 = T) (hab : a + 2 ≤ b)
    (hb : b + 1 < d) : IsInvol T (sw4 T a (a + 1) (c + 1) c b (b + 1) (d + 1) d) := by
  sh_invol [a, a + 1, c + 1, c, b, b + 1, d + 1, d]
set_option maxHeartbeats 4000000 in
theorem shW_nc (hM : M + M = T) (hT : a + c + 2 = T) (hT' : b + d + 2 = T) (hab : a + 2 ≤ b)
    (hb : b + 1 < d) : NonCross T (sw4 T a (a + 1) (c + 1) c b (b + 1) (d + 1) d) := by
  sh_nc [a, a + 1, c + 1, c, b, b + 1, d + 1, d]

set_option maxHeartbeats 4000000 in
theorem shZ_invol (hT : a + c + 2 = T) (hm : m + m + 2 = T) (ha : a + 1 < m) :
    IsInvol T (sw4 T a (a + 1) (c + 1) c m (m + 1) a (a + 1)) := by
  sh_invol [a, a + 1, c + 1, c, m, m + 1]
set_option maxHeartbeats 4000000 in
theorem shZ_nc (hT : a + c + 2 = T) (hm : m + m + 2 = T) (ha : a + 1 < m) :
    NonCross T (sw4 T a (a + 1) (c + 1) c m (m + 1) a (a + 1)) := by
  sh_nc [a, a + 1, c + 1, c, m, m + 1]

end Shapes

/-! ## The diagrams -/

section Diagrams

variable (N : ℕ)

/-- The generator `Uᵢ` on `N` strands: cap on bottom `i, i+1`, cup on top `i, i+1`. -/
def U (i : ℕ) (h : i + 1 < N) : TLDiagram N N :=
  mkD N N (sw4 (N + N) i (i + 1) (N + N - 2 - i + 1) (N + N - 2 - i) i (i + 1) i (i + 1))
    (shU_invol (M := N) rfl (by omega) (by omega)) (shU_nc (M := N) rfl (by omega) (by omega))

/-- `Uᵢ` then `Uᵢ₊₁`: cap on bottom `i, i+1`, cup on top `i+1, i+2`, and a strand from bottom
`i+2` to top `i`. -/
def A (i : ℕ) (h : i + 2 < N) : TLDiagram N N :=
  mkD N N (sw4 (N + N) i (i + 1) (N + N - 3 - i + 1) (N + N - 3 - i) (i + 2) (N + N - 3 - i + 2)
    i (i + 1)) (shA_invol (M := N) rfl (by omega) (by omega))
    (shA_nc (M := N) rfl (by omega) (by omega))

/-- `Uᵢ₊₁` then `Uᵢ`: cap on bottom `i+1, i+2`, cup on top `i, i+1`, and a strand from bottom `i`
to top `i+2`. -/
def B (i : ℕ) (h : i + 2 < N) : TLDiagram N N :=
  mkD N N (sw4 (N + N) (i + 1) (i + 2) (N + N - 3 - i + 2) (N + N - 3 - i + 1) i (N + N - 3 - i)
    (i + 1) (i + 2)) (shB_invol (M := N) rfl (by omega) (by omega))
    (shB_nc (M := N) rfl (by omega) (by omega))

/-- `UᵢUⱼ = UⱼUᵢ` for `j ≥ i + 2`: caps and cups at `i, i+1` and at `j, j+1`. -/
def W (i j : ℕ) (hij : i + 2 ≤ j) (h : j + 1 < N) : TLDiagram N N :=
  mkD N N (sw4 (N + N) i (i + 1) (N + N - 2 - i + 1) (N + N - 2 - i) j (j + 1)
    (N + N - 2 - j + 1) (N + N - 2 - j))
    (shW_invol (M := N) rfl (by omega) (by omega) hij (by omega))
    (shW_nc (M := N) rfl (by omega) (by omega) hij (by omega))

/-- The cup `N → N + 2`: through strands on `0, …, N−1` and a cup joining the new top points
`N, N+1`. -/
def Cup : TLDiagram N (N + 2) :=
  mkD N (N + 2) (sw4 (N + (N + 2)) N (N + 1) N (N + 1) N (N + 1) N (N + 1))
    (shC_invol (by omega)) (shC_nc (by omega))

/-- The cap `N + 2 → N`: through strands on `0, …, N−1` and a cap joining the bottom points
`N, N+1`. -/
def Cap : TLDiagram (N + 2) N :=
  mkD (N + 2) N (sw4 ((N + 2) + N) N (N + 1) N (N + 1) N (N + 1) N (N + 1))
    (shC_invol (by omega)) (shC_nc (by omega))

/-- `Uᵢ` then the cup (equal to the cup then `Uᵢ`): a diagram `N → N + 2`. -/
def Zc (i : ℕ) (h : i + 1 < N) : TLDiagram N (N + 2) :=
  mkD N (N + 2) (sw4 (N + (N + 2)) i (i + 1) (N + N - i + 1) (N + N - i) N (N + 1) i (i + 1))
    (shZ_invol (by omega) (by omega) (by omega)) (shZ_nc (by omega) (by omega) (by omega))

/-- `Uᵢ` then the cap (equal to the cap then `Uᵢ`): a diagram `N + 2 → N`. -/
def Zk (i : ℕ) (h : i + 1 < N) : TLDiagram (N + 2) N :=
  mkD (N + 2) N (sw4 ((N + 2) + N) i (i + 1) (N + N - i + 1) (N + N - i) N (N + 1) i (i + 1))
    (shZ_invol (by omega) (by omega) (by omega)) (shZ_nc (by omega) (by omega) (by omega))

end Diagrams

/-! ## Loop counts -/

/-- A middle point joined (inside one of the two diagrams) to a middle point on a boundary path
is itself on that path. -/
theorem mem_pathMids_adj {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) {x y : ℕ}
    (hy : y ∈ pathMids d1 d2) (hym : y < m) (hxm : x < m)
    (h : P1 n m d1.w (.mid y) = .mid x ∨ P2 m k d2.w (.mid y) = .mid x) :
    x ∈ pathMids d1 d2 := by
  rw [mem_pathMids d1 d2 hxm]
  intro hc
  refine (mem_pathMids d1 d2 hym).mp hy (closed_conn hc (Relation.EqvGen.symm _ _
    (Relation.EqvGen.rel _ _ ?_)))
  rcases h with h | h
  · exact ⟨true, show y < m from hym, h⟩
  · exact ⟨false, show y < m from hym, h⟩

/-- **One closed loop.** If the middle points `a, a+1` are joined to each other in both diagrams,
and every other middle point lies on a boundary path, the glued picture has exactly one closed
loop. The pair `{a, a+1}` is closed under both matchings, so it is a component without boundary
points; `compRaw_loops` counts components by their least middle point, and `a` is the only one. -/
theorem loops_one {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (a : ℕ) (ha : a + 1 < m)
    (h1a : P1 n m d1.w (.mid a) = .mid (a + 1)) (h1b : P1 n m d1.w (.mid (a + 1)) = .mid a)
    (h2a : P2 m k d2.w (.mid a) = .mid (a + 1)) (h2b : P2 m k d2.w (.mid (a + 1)) = .mid a)
    (hpath : ∀ x < m, x ≠ a → x ≠ a + 1 → x ∈ pathMids d1 d2) :
    (compRaw n m k d1.w d2.w).2 = 1 := by
  rw [compRaw_loops]
  have H := walkHyp d1 d2
  have hS : ∀ u, (u = .mid a ∨ u = .mid (a + 1)) → ∀ b, DG n m k b u →
      (F (P1 n m d1.w) (P2 m k d2.w) b u = .mid a ∨
        F (P1 n m d1.w) (P2 m k d2.w) b u = .mid (a + 1)) := by
    rintro u (rfl | rfl) b _ <;> cases b <;> simp [F, h1a, h1b, h2a, h2b]
  have hcl : ∀ x, (x = a ∨ x = a + 1) →
      Closed (P1 n m d1.w) (P2 m k d2.w) m (DG n m k) (.mid x) := by
    intro x hx v hv
    have := (conn_closed H (S := fun u => u = .mid a ∨ u = .mid (a + 1)) hS hv).mp
      (by rcases hx with rfl | rfl <;> simp)
    rcases this with rfl | rfl
    · show a < m; omega
    · show a + 1 < m; omega
  have hna : a ∉ pathMids d1 d2 := fun h =>
    (mem_pathMids d1 d2 (by omega)).mp h (hcl a (Or.inl rfl))
  have hnb : a + 1 ∉ pathMids d1 d2 := fun h =>
    (mem_pathMids d1 d2 ha).mp h (hcl (a + 1) (Or.inr rfl))
  have hconn : MidConn d1 d2 a (a + 1) :=
    Relation.EqvGen.rel _ _ ⟨true, show a < m by omega, h1a⟩
  rw [Finset.card_eq_one]
  refine ⟨a, ?_⟩
  ext x
  simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_singleton, IsRep]
  constructor
  · rintro ⟨hx, hxP, hmin⟩
    by_contra hne
    by_cases hx1 : x = a + 1
    · subst hx1
      have := hmin a (by omega) hna hconn
      omega
    · exact hxP (hpath x hx hne hx1)
  · rintro rfl
    refine ⟨by omega, hna, fun y hy hyP _ => ?_⟩
    by_contra hlt
    exact hyP (hpath y hy (by omega) (by omega))

/-- Membership of a middle point in a boundary path, through a strand of either diagram. -/
macro "tl_mid " x:term : tactic => `(tactic| first
  | (refine mem_pathMids_bot_at _ _ $x ?_ ?_ <;> first | omega | tl_eval)
  | (refine mem_pathMids_top_at _ _ $x ?_ ?_ <;> first | omega | tl_eval))

/-- Split a middle point on the listed values and find a boundary path for it in each case. -/
syntax "tl_mids " ident " with " "[" term,+ "]" : tactic
macro_rules
  | `(tactic| tl_mids $x with [$a]) =>
    `(tactic| (by_cases hm : $x = $a <;> tl_mid $x))
  | `(tactic| tl_mids $x with [$a, $rest,*]) =>
    `(tactic| (by_cases hm : $x = $a <;> [tl_mid $x; tl_mids $x with [$rest,*]]))

/-! ## The composites -/

section Composites

-- The case analyses below run many `omega` calls; the whole-proof budget is lifted here.
set_option maxHeartbeats 0

variable {N : ℕ}

/-- **`Uᵢ Uᵢ = δ Uᵢ`, diagram level.** Stacking `Uᵢ` on itself gives `Uᵢ` back and one closed
loop, made of the cup of the lower copy and the cap of the upper copy. -/
theorem U_comp_U {i : ℕ} (h : i + 1 < N) : (U N i h).comp (U N i h) = some (U N i h, 1) := by
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) ?_
  · simp only [U]; rw [compPartner_def]
    by_cases hpn : p < N
    · tl_cases p with i, i + 1
    · tl_cases p with N + N - 1 - i, N + N - 2 - i
  · refine loops_one _ _ i h (by simp only [U]; tl_eval) (by simp only [U]; tl_eval)
      (by simp only [U]; tl_eval) (by simp only [U]; tl_eval) fun x hx h1 h2 => ?_
    simp only [U]; tl_mid x

/-- **`Uᵢ Uᵢ₊₁ = A`.** -/
theorem U_comp_Usucc {i : ℕ} (h : i + 2 < N) :
    (U N i (by omega)).comp (U N (i + 1) h) = some (A N i h, 0) := by
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) (loops_zero _ _ fun x hx => ?_)
  · simp only [U, A]; rw [compPartner_def]
    by_cases hpn : p < N
    · tl_cases p with i, i + 1, i + 2
    · tl_cases p with N + N - 1 - i, N + N - 2 - i, N + N - 3 - i
  · simp only [U]
    by_cases h1 : x = i + 1
    · subst h1
      refine mem_pathMids_adj _ _ (y := i) ?_ (by omega) hx (Or.inl (by tl_eval))
      tl_mid i
    · tl_mids x with [i]

/-- **`A Uᵢ = Uᵢ`**, hence `Uᵢ Uᵢ₊₁ Uᵢ = Uᵢ`. -/
theorem A_comp_U {i : ℕ} (h : i + 2 < N) :
    (A N i h).comp (U N i (by omega)) = some (U N i (by omega), 0) := by
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) (loops_zero _ _ fun x hx => ?_)
  · simp only [U, A]; rw [compPartner_def]
    by_cases hpn : p < N
    · tl_cases p with i, i + 1, i + 2
    · tl_cases p with N + N - 1 - i, N + N - 2 - i, N + N - 3 - i
  · simp only [U, A]
    by_cases h0 : x = i
    · subst h0; exact mem_pathMids_bot_at _ _ (x + 2) (by omega) (by tl_eval)
    by_cases h1 : x = i + 1
    · subst h1
      refine mem_pathMids_adj _ _ (y := i) ?_ (by omega) hx (Or.inr (by tl_eval))
      exact mem_pathMids_bot_at _ _ (i + 2) (by omega) (by tl_eval)
    · tl_mid x

/-- **`Uᵢ₊₁ Uᵢ = B`.** -/
theorem Usucc_comp_U {i : ℕ} (h : i + 2 < N) :
    (U N (i + 1) h).comp (U N i (by omega)) = some (B N i h, 0) := by
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) (loops_zero _ _ fun x hx => ?_)
  · simp only [U, B]; rw [compPartner_def]
    by_cases hpn : p < N
    · tl_cases p with i, i + 1, i + 2
    · tl_cases p with N + N - 1 - i, N + N - 2 - i, N + N - 3 - i
  · simp only [U]
    by_cases h1 : x = i + 1
    · subst h1
      refine mem_pathMids_adj _ _ (y := i + 2) ?_ (by omega) hx (Or.inl (by tl_eval))
      tl_mid i + 2
    · tl_mids x with [i + 2]

/-- **`B Uᵢ₊₁ = Uᵢ₊₁`**, hence `Uᵢ₊₁ Uᵢ Uᵢ₊₁ = Uᵢ₊₁`. -/
theorem B_comp_Usucc {i : ℕ} (h : i + 2 < N) :
    (B N i h).comp (U N (i + 1) h) = some (U N (i + 1) h, 0) := by
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) (loops_zero _ _ fun x hx => ?_)
  · simp only [U, B]; rw [compPartner_def]
    by_cases hpn : p < N
    · tl_cases p with i, i + 1, i + 2
    · tl_cases p with N + N - 1 - i, N + N - 2 - i, N + N - 3 - i
  · simp only [U, B]
    by_cases h0 : x = i + 2
    · subst h0; exact mem_pathMids_bot_at _ _ (i) (by omega) (by tl_eval)
    by_cases h1 : x = i + 1
    · subst h1
      refine mem_pathMids_adj _ _ (y := i + 2) ?_ (by omega) hx (Or.inr (by tl_eval))
      exact mem_pathMids_bot_at _ _ (i) (by omega) (by tl_eval)
    · tl_mid x

/-- **Far commutation, one order:** `Uᵢ Uⱼ = W` for `j ≥ i + 2`. -/
theorem U_comp_U_far {i j : ℕ} (hij : i + 2 ≤ j) (h : j + 1 < N) :
    (U N i (by omega)).comp (U N j h) = some (W N i j hij h, 0) := by
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) (loops_zero _ _ fun x hx => ?_)
  · simp only [U, W]; rw [compPartner_def]
    by_cases hpn : p < N
    · tl_cases p with i, i + 1, j, j + 1
    · tl_cases p with N + N - 1 - i, N + N - 2 - i, N + N - 1 - j, N + N - 2 - j
  · simp only [U]; tl_mids x with [i, i + 1]

/-- **Far commutation, other order:** `Uⱼ Uᵢ = W` for `j ≥ i + 2`. -/
theorem U_comp_U_far' {i j : ℕ} (hij : i + 2 ≤ j) (h : j + 1 < N) :
    (U N j h).comp (U N i (by omega)) = some (W N i j hij h, 0) := by
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) (loops_zero _ _ fun x hx => ?_)
  · simp only [U, W]; rw [compPartner_def]
    by_cases hpn : p < N
    · tl_cases p with i, i + 1, j, j + 1
    · tl_cases p with N + N - 1 - i, N + N - 2 - i, N + N - 1 - j, N + N - 2 - j
  · simp only [U]; tl_mids x with [j, j + 1]

/-- **Cup then cap is a loop:** `cap ∘ cup = δ · id`, diagram level. -/
theorem Cup_comp_Cap : (Cup N).comp (Cap N) = some (TLDiagram.id N, 1) := by
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) ?_
  · simp only [Cup, Cap]; rw [compPartner_def]
    by_cases hpn : p < N
    · tl_fin
    · tl_fin
  · refine loops_one _ _ N (by omega) (by simp only [Cup]; tl_eval) (by simp only [Cup]; tl_eval)
      (by simp only [Cap]; tl_eval) (by simp only [Cap]; tl_eval) fun x hx h1 h2 => ?_
    simp only [Cup]; tl_mid x

/-- **Cap then cup is the generator on the last two strands:** `cup ∘ cap = U_N` on `N + 2`
strands. -/
theorem Cap_comp_Cup : (Cap N).comp (Cup N) = some (U (N + 2) N (by omega), 0) := by
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) (loops_zero _ _ fun x hx => ?_)
  · simp only [Cup, Cap, U]; rw [compPartner_def]
    by_cases hpn : p < N + 2
    · tl_cases p with N, N + 1
    · tl_cases p with N + 2, N + 3
  · simp only [Cap]; tl_mid x

/-- **Naturality of the cup, left side:** `Uᵢ` then the cup. -/
theorem U_comp_Cup {i : ℕ} (h : i + 1 < N) : (U N i h).comp (Cup N) = some (Zc N i h, 0) := by
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) (loops_zero _ _ fun x hx => ?_)
  · simp only [Cup, Zc, U]; rw [compPartner_def]
    by_cases hpn : p < N
    · tl_cases p with i, i + 1
    · tl_cases p with N + N + 1 - i, N + N - i, N, N + 1
  · simp only [U, Cup]; tl_mids x with [i, i + 1]

/-- **Naturality of the cup, right side:** the cup then `Uᵢ` on `N + 2` strands. -/
theorem Cup_comp_U {i : ℕ} (h : i + 1 < N) :
    (Cup N).comp (U (N + 2) i (by omega)) = some (Zc N i h, 0) := by
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) (loops_zero _ _ fun x hx => ?_)
  · simp only [Cup, Zc, U]; rw [compPartner_def]
    by_cases hpn : p < N
    · tl_cases p with i, i + 1
    · tl_cases p with N + N + 1 - i, N + N - i, N, N + 1
  · simp only [U, Cup]; tl_mids x with [N, N + 1]

/-- **Naturality of the cap, left side:** `Uᵢ` on `N + 2` strands then the cap. -/
theorem U_comp_Cap {i : ℕ} (h : i + 1 < N) :
    (U (N + 2) i (by omega)).comp (Cap N) = some (Zk N i h, 0) := by
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) (loops_zero _ _ fun x hx => ?_)
  · simp only [Cap, Zk, U]; rw [compPartner_def]
    by_cases hpn : p < N + 2
    · tl_cases p with i, i + 1, N, N + 1
    · tl_cases p with N + N + 1 - i, N + N - i
  · simp only [U, Cap]; tl_mids x with [i, i + 1]

/-- **Naturality of the cap, right side:** the cap then `Uᵢ`. -/
theorem Cap_comp_U {i : ℕ} (h : i + 1 < N) : (Cap N).comp (U N i h) = some (Zk N i h, 0) := by
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) (loops_zero _ _ fun x hx => ?_)
  · simp only [Cap, Zk, U]; rw [compPartner_def]
    by_cases hpn : p < N + 2
    · tl_cases p with i, i + 1, N, N + 1
    · tl_cases p with N + N + 1 - i, N + N - i
  · simp only [U, Cap]; tl_mid x


end Composites

end QOU.HeckeTemperleyLieb.TLRect
