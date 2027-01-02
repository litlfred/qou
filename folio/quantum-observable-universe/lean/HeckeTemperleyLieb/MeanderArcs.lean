import Mathlib.Data.List.GetD
import HeckeTemperleyLieb.TLRectMonoidal
import HeckeTemperleyLieb.TLRectGenerators
import MathlibExt.QuantumSL2.ArcDiagrams

/-!
# Noncrossing diagrams as words, and bending the last strand

`MathlibExt.QuantumSL2.Arc m k` is the recursive type of the noncrossing diagrams with `m` ends of which `k` pass; `RTL.TLDiagram`
encodes a diagram by the word of its boundary. This file joins the two.

* `arcD D : TLDiagram k m` and `arcC D : TLDiagram m k`: the diagram of `D`, read upwards and downwards, by explicit words.
* `exists_arcD`: every diagram `k ⟶ m` whose `k` bottom points all open an arc is the diagram of one `D`.
* `cup_addD`, `addD_cap`: joining the last bottom point of a diagram to a new last top point keeps its word. So the diagrams of
  `Arc.close` and `Arc.keep` are a cup followed by one more strand, and one more strand (`cup_arcD`, `addD_arcD`).
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.Meander

open RTL RTL.Assoc QOU.HeckeTemperleyLieb.TLRect
open MathlibExt.QuantumSL2 (Arc)

/-! ## Bending -/

section Bend

variable {k n : ℕ}

/-- The same matching, with the last bottom point counted as the last top point. -/
def rotD (d : TLDiagram (k + 1) n) : TLDiagram k (n + 1) := ⟨d.w, by rw [d.len]; omega, d.bal⟩

/-- The same matching, with the last top point counted as the last bottom point. -/
def rotC (d : TLDiagram n (k + 1)) : TLDiagram (n + 1) k := ⟨d.w, by rw [d.len]; omega, d.bal⟩

theorem partner_add_low (d : TLDiagram (k + 1) n) {p : ℕ} (hp : p < k + 1) :
    partner (addD d).w p = sh (k + 1) (partner d.w p) := by
  rw [partner_addD d (by omega), ← sh_of_lt hp, addPi_sh, sh_of_lt hp]

theorem partner_add_high (d : TLDiagram (k + 1) n) {p : ℕ} (h1 : k + 1 ≤ p) (h2 : p < k + 1 + n) :
    partner (addD d).w (p + 2) = sh (k + 1) (partner d.w p) := by
  rw [partner_addD d (by omega), ← sh_of_ge h1, addPi_sh]

theorem partner_add_a (d : TLDiagram (k + 1) n) : partner (addD d).w (k + 1) = k + 2 := by
  rw [partner_addD d (by omega), addPi_n]

theorem partner_add_b (d : TLDiagram (k + 1) n) : partner (addD d).w (k + 2) = k + 1 := by
  rw [partner_addD d (by omega), addPi_n1]

theorem tail_rot (d : TLDiagram (k + 1) n) {fuel : ℕ} (hf : 3 ≤ fuel) (seen : List ℕ) {r : ℕ} (hr : r < k + 1) :
    posOf k (n + 1) (walk (P1 k (k + 2) (Cup k).w) (P2 (k + 2) (n + 1) (addD d).w) fuel true r seen).1 = r := by
  have hb := partner_add_a d
  simp only [Cup]
  by_cases h : r = k
  · simp (disch := omega) only [walk_true_pos, walk_false_pos, P1_mid, P2_mid, partner_mkD, sw4_a, sw4_b, if_neg,
      posOf, hb, show k + (k + 2) - 1 - r = k + 1 by omega,
      show k + (k + 2) - 1 - k = k + 1 by omega]
    omega
  · simp (disch := omega) only [walk_true_pos, P1_mid, partner_mkD, sw4_r, if_pos, posOf]
    omega

theorem cup_bot {p : ℕ} (h : p < k) : P1 k (k + 2) (Cup k).w (.bot p) = .mid p := by
  simp only [Cup]
  simp (disch := omega) only [P1_bot, partner_mkD, sw4_r, if_neg]
  congr 1; omega

theorem compPartner_cup (d : TLDiagram (k + 1) n) {p : ℕ} (hp : p < k + (n + 1)) :
    compPartner (Cup k) (addD d) p = partner d.w p := by
  obtain ⟨-, -, hlt⟩ := pinv d (p := p) (by omega)
  rw [compPartner_def]
  rcases lt_trichotomy p k with h | h | h
  · rw [ptOf_lt h]
    simp only [endOf, cup_bot h]
    rw [walk_false_pos _ _ (by omega), P2_mid, partner_add_low d (by omega)]
    by_cases hq : partner d.w p < k + 1
    · rw [sh_of_lt hq, if_pos (by omega)]; exact tail_rot d (by omega) _ hq
    · rw [sh_of_ge (by omega), if_neg (by omega)]; simp only [posOf]; omega
  · subst h
    rw [ptOf_ge (by omega)]
    simp only [endOf]
    rw [P2_top, show p + 2 + (n + 1) - 1 - (p + (n + 1) - 1 - p) = p + 2 by omega, partner_add_b, if_pos (by omega)]
    simp only []
    rw [walk_true_pos _ _ (by omega), show P1 p (p + 2) (Cup p).w (.mid (p + 1)) = .mid p by simp only [Cup]; tl_eval]
    simp only []
    rw [walk_false_pos _ _ (by omega), P2_mid, partner_add_low d (by omega)]
    by_cases hq : partner d.w p < p + 1
    · rw [sh_of_lt (by omega), if_pos (by omega)]; exact tail_rot d (by omega) _ hq
    · rw [sh_of_ge (by omega), if_neg (by omega)]; simp only [posOf]; omega
  · rw [ptOf_ge (by omega)]
    simp only [endOf]
    rw [P2_top, show k + 2 + (n + 1) - 1 - (k + (n + 1) - 1 - p) = p + 2 by omega, partner_add_high d (by omega) (by omega)]
    by_cases hq : partner d.w p < k + 1
    · rw [sh_of_lt hq, if_pos (by omega)]; exact tail_rot d (by omega) _ hq
    · rw [sh_of_ge (by omega), if_neg (by omega)]; simp only [posOf]; omega

/-- **Bending upwards.** A cup on two new strands, followed by a diagram with one more strand on its right, is the same
matching with the last bottom point moved to the top. No loop is closed. -/
theorem cup_addD (d : TLDiagram (k + 1) n) : (Cup k).comp (addD d) = some (rotD d, 0) := by
  refine comp_eq_some _ _ _ _ (fun p hp => compPartner_cup d hp) (loops_zero _ _ fun x hx => ?_)
  have h1 : k + 1 ∈ pathMids (Cup k) (addD d) := mem_pathMids_top_at _ _ n (by omega) (by
    rw [P2_top, show k + 2 + (n + 1) - 1 - n = k + 2 by omega, partner_add_b, if_pos (by omega)])
  rcases lt_trichotomy x k with h | h | h
  · exact mem_pathMids_bot_at _ _ x h (cup_bot h)
  · subst h
    exact mem_pathMids_adj _ _ h1 (by omega) hx (.inl (by simp only [Cup]; tl_eval))
  · rwa [show x = k + 1 by omega]

theorem partner_add_lowC (d : TLDiagram n (k + 1)) {p : ℕ} (hp : p < n) :
    partner (addD d).w p = sh n (partner d.w p) := by
  rw [partner_addD d (by omega), ← sh_of_lt hp, addPi_sh, sh_of_lt hp]

theorem partner_add_highC (d : TLDiagram n (k + 1)) {p : ℕ} (h1 : n ≤ p) (h2 : p < n + (k + 1)) :
    partner (addD d).w (p + 2) = sh n (partner d.w p) := by
  rw [partner_addD d (by omega), ← sh_of_ge h1, addPi_sh]

theorem partner_add_aC (d : TLDiagram n (k + 1)) : partner (addD d).w n = n + 1 := by
  rw [partner_addD d (by omega), addPi_n]

theorem partner_add_bC (d : TLDiagram n (k + 1)) : partner (addD d).w (n + 1) = n := by
  rw [partner_addD d (by omega), addPi_n1]

theorem cap_top {l : ℕ} (h : l < k) : P2 (k + 2) k (Cap k).w (.top l) = .mid l := by
  simp only [Cap]
  simp (disch := omega) only [P2_top, partner_mkD, sw4_r, if_pos]
  congr 1; omega

theorem tail_rotC (d : TLDiagram n (k + 1)) {fuel : ℕ} (hf : 3 ≤ fuel) (seen : List ℕ) {r : ℕ} (hr : r < k + 1) :
    posOf (n + 1) k (walk (P1 (n + 1) (k + 2) (addD d).w) (P2 (k + 2) k (Cap k).w) fuel false r seen).1 = n + k - r := by
  have hb := partner_add_bC d
  simp only [Cap]
  by_cases h : r = k
  · simp (disch := omega) only [walk_true_pos, walk_false_pos, P1_mid, P2_mid, partner_mkD, sw4_a, if_pos,
      posOf, show n + 1 + (k + 2) - 1 - (k + 1) = n + 1 by omega, hb]
    omega
  · simp (disch := omega) only [walk_false_pos, P2_mid, partner_mkD, sw4_r, if_neg, posOf]
    omega

theorem compPartner_cap (d : TLDiagram n (k + 1)) {p : ℕ} (hp : p < n + 1 + k) :
    compPartner (addD d) (Cap k) p = partner d.w p := by
  obtain ⟨-, -, hlt⟩ := pinv d (p := p) (by omega)
  rw [compPartner_def]
  rcases lt_trichotomy p n with h | h | h
  · rw [ptOf_lt (by omega)]
    simp only [endOf]
    rw [P1_bot, partner_add_lowC d h]
    by_cases hq : partner d.w p < n
    · rw [sh_of_lt hq, if_pos (by omega)]; simp only [posOf]
    · rw [sh_of_ge (by omega), if_neg (by omega)]
      simp only []
      rw [tail_rotC d (by omega) _ (by omega)]; omega
  · subst h
    rw [ptOf_lt (by omega)]
    simp only [endOf]
    rw [P1_bot, partner_add_aC, if_neg (by omega), show p + 1 + (k + 2) - 1 - (p + 1) = k + 1 by omega]
    simp only []
    rw [walk_false_pos _ _ (by omega), show P2 (k + 2) k (Cap k).w (.mid (k + 1)) = .mid k by simp only [Cap]; tl_eval]
    simp only []
    rw [walk_true_pos _ _ (by omega), P1_mid, show p + 1 + (k + 2) - 1 - k = p + 2 by omega,
      partner_add_highC d (by omega) (by omega)]
    by_cases hq : partner d.w p < p
    · rw [sh_of_lt (by omega), if_pos (by omega)]; simp only [posOf]
    · rw [sh_of_ge (by omega), if_neg (by omega)]
      simp only []
      rw [tail_rotC d (by omega) _ (by omega)]; omega
  · rw [ptOf_ge (by omega)]
    simp only [endOf]
    rw [cap_top (by omega)]
    simp only []
    rw [walk_true_pos _ _ (by omega), P1_mid, show n + 1 + (k + 2) - 1 - (n + 1 + k - 1 - p) = p + 2 by omega,
      partner_add_highC d (by omega) (by omega)]
    by_cases hq : partner d.w p < n
    · rw [sh_of_lt (by omega), if_pos (by omega)]; simp only [posOf]
    · rw [sh_of_ge (by omega), if_neg (by omega)]
      simp only []
      rw [tail_rotC d (by omega) _ (by omega)]; omega

/-- **Bending downwards.** A diagram with one more strand on its right, followed by the cap on the last two strands, is the same
matching with the last top point moved to the bottom. No loop is closed. -/
theorem addD_cap (d : TLDiagram n (k + 1)) : (addD d).comp (Cap k) = some (rotC d, 0) := by
  refine comp_eq_some _ _ _ _ (fun p hp => compPartner_cap d hp) (loops_zero _ _ fun x hx => ?_)
  have h1 : k + 1 ∈ pathMids (addD d) (Cap k) := mem_pathMids_bot_at _ _ n (by omega) (by
    rw [P1_bot, partner_add_aC, if_neg (by omega)]; congr 1; omega)
  rcases lt_trichotomy x k with h | h | h
  · exact mem_pathMids_top_at _ _ x h (cap_top h)
  · subst h
    exact mem_pathMids_adj _ _ h1 (by omega) hx (.inr (by simp only [Cap]; tl_eval))
  · rwa [show x = k + 1 by omega]

end Bend

/-! ## Words of the recursive diagrams -/

section Words

/-- The top half of the word of `D`, read from the last end to the first: a passing strand closes, an arc opens at its last end. -/
def up : ∀ {m k : ℕ}, Arc m k → List Bool
  | _, _, .nil => []
  | _, _, .keep D => false :: up D
  | _, _, .close D => true :: up D

/-- The bottom half of the word of `D`, read from the first end to the last. -/
def dn : ∀ {m k : ℕ}, Arc m k → List Bool
  | _, _, .nil => []
  | _, _, .keep D => dn D ++ [true]
  | _, _, .close D => dn D ++ [false]

theorem up_length : ∀ {m k : ℕ} (D : Arc m k), (up D).length = m
  | _, _, .nil => rfl
  | _, _, .keep D => congrArg (· + 1) (up_length D)
  | _, _, .close D => congrArg (· + 1) (up_length D)

theorem dn_length : ∀ {m k : ℕ} (D : Arc m k), (dn D).length = m
  | _, _, .nil => rfl
  | _, _, .keep D => by rw [dn, List.length_append, dn_length D]; rfl
  | _, _, .close D => by rw [dn, List.length_append, dn_length D]; rfl

theorem dn_eq : ∀ {m k : ℕ} (D : Arc m k), dn D = ((up D).map not).reverse
  | _, _, .nil => rfl
  | _, _, .keep D => by rw [dn, dn_eq D, up, List.map_cons, List.reverse_cons]; rfl
  | _, _, .close D => by rw [dn, dn_eq D, up, List.map_cons, List.reverse_cons]; rfl

theorem balGo_up : ∀ {m k : ℕ} (D : Arc m k), balGo k (up D) = true
  | _, _, .nil => rfl
  | _, _, .keep D => balGo_up D
  | _, _, .close D => by rw [up, balGo]; exact balGo_up D

theorem balGo_dn : ∀ {m k : ℕ} (D : Arc m k) (v : List Bool), balGo 0 (dn D ++ v) = balGo k v
  | _, _, .nil, _ => rfl
  | _, _, .keep D, v => by rw [dn, List.append_assoc, balGo_dn D, List.singleton_append, balGo]
  | _, _, .close D, v => by rw [dn, List.append_assoc, balGo_dn D]; rfl

theorem balGo_true_append : ∀ (k c : ℕ) (v : List Bool), balGo c (List.replicate k true ++ v) = balGo (c + k) v
  | 0, _, _ => rfl
  | k + 1, c, v => by rw [List.replicate_succ, List.cons_append, balGo, balGo_true_append k, show c + 1 + k = c + (k + 1) by omega]

theorem up_injective : ∀ {m k : ℕ} {D E : Arc m k}, up D = up E → D = E
  | _, _, .nil, .nil, _ => rfl
  | _, _, .keep D, .keep E, h => by rw [up_injective (List.cons.inj h).2]
  | _, _, .close D, .close E, h => by rw [up_injective (List.cons.inj h).2]
  | _, _, .keep _, .close _, h => absurd (List.cons.inj h).1 (by decide)
  | _, _, .close _, .keep _, h => absurd (List.cons.inj h).1 (by decide)

theorem exists_up : ∀ (m k : ℕ) (u : List Bool), u.length = m → balGo k u = true → ∃ D : Arc m k, up D = u
  | 0, 0, [], _, _ => ⟨.nil, rfl⟩
  | 0, k + 1, [], _, h => absurd h (by simp [balGo])
  | m + 1, k, true :: u, hl, h =>
    let ⟨D, hD⟩ := exists_up m (k + 1) u (Nat.succ.inj hl) (by rwa [balGo] at h)
    ⟨.close D, congrArg (true :: ·) hD⟩
  | m + 1, k + 1, false :: u, hl, h =>
    let ⟨D, hD⟩ := exists_up m k u (Nat.succ.inj hl) h
    ⟨.keep D, congrArg (false :: ·) hD⟩
  | m + 1, 0, false :: u, _, h => absurd h (by simp [balGo])

/-- **The diagram of `D`, read upwards:** `k` bottom points, `m` top points. -/
def arcD {m k : ℕ} (D : Arc m k) : TLDiagram k m :=
  ⟨List.replicate k true ++ up D, by rw [List.length_append, List.length_replicate, up_length], by
    rw [balanced, balGo_true_append, Nat.zero_add, balGo_up]⟩

/-- **The diagram of `D`, read downwards:** `m` bottom points, `k` top points. -/
def arcC {m k : ℕ} (D : Arc m k) : TLDiagram m k :=
  ⟨dn D ++ List.replicate k false, by rw [List.length_append, List.length_replicate, dn_length], by
    rw [balanced, balGo_dn, balGo_replicate_false]⟩

theorem arcD_injective {m k : ℕ} : Function.Injective (arcD : Arc m k → _) := fun _ _ h =>
  up_injective (List.append_cancel_left (congrArg TLDiagram.w h))

/-- The downward diagram is the reflection of the upward one: the word is read backwards with opening and closing exchanged. -/
theorem arcC_w {m k : ℕ} (D : Arc m k) : (arcC D).w = ((arcD D).w.map not).reverse := by
  simp [arcC, arcD, dn_eq]

/-- **Every diagram whose bottom points all open an arc is the diagram of one `D`.** -/
theorem exists_arcD {m k : ℕ} (d : TLDiagram k m) (h : ∀ p < k, d.w.getD p false = true) : ∃ D : Arc m k, arcD D = d := by
  have ht : d.w.take k = List.replicate k true := by
    refine List.ext_getElem (by rw [List.length_take, List.length_replicate, d.len]; omega) fun i h1 h2 => ?_
    rw [List.length_replicate] at h2
    have := h i h2
    rw [List.getD_eq_getElem _ _ (by rw [d.len]; omega)] at this
    rw [List.getElem_take, List.getElem_replicate, this]
  have hs : d.w = List.replicate k true ++ d.w.drop k := by rw [← ht, List.take_append_drop]
  have hb : balGo k (d.w.drop k) = true := by
    have := d.bal
    rwa [balanced, hs, balGo_true_append, Nat.zero_add] at this
  obtain ⟨D, hD⟩ := exists_up m k (d.w.drop k) (by rw [List.length_drop, d.len]; omega) hb
  exact ⟨D, TLDiagram.ext' (by rw [hs, ← hD]; rfl)⟩

theorem getD_eq_partner {n m : ℕ} (d : TLDiagram n m) {p : ℕ} (hp : p < n + m) :
    d.w.getD p false = decide (p < partner d.w p) := by
  have h : d = mkD n m (partner d.w) (isInvol_partner d) (nonCross_partner d) := ext_partner fun q hq => (partner_mkD hq).symm
  conv_lhs => rw [h]
  exact wordOf_getD _ _ hp

/-- Adding a strand on the right inserts an opening and a closing letter where the bottom ends and the top begins. -/
theorem addD_w {n m : ℕ} (d : TLDiagram n m) : (addD d).w = d.w.take n ++ true :: false :: d.w.drop n := by
  have hl := d.len
  refine (eq_of_partner (addD d) _ (by simp [hl]; omega) fun p hp => ?_).symm
  rw [partner_addD d hp]
  rcases lt_trichotomy p n with h | h | h
  · rw [List.getD_append _ _ _ _ (by simp [hl]; omega), List.getD_eq_getElem _ _ (by simp [hl]; omega), List.getElem_take,
      ← List.getD_eq_getElem _ false, getD_eq_partner d (by omega), decide_eq_decide, ← sh_of_lt h, addPi_sh, sh_lt_sh, sh_of_lt h]
  · subst h
    rw [addPi_n, List.getD_append_right _ _ _ _ (by simp)]
    simp [hl]
  · rcases Nat.lt_or_ge p (n + 2) with h' | h'
    · obtain rfl : p = n + 1 := by omega
      rw [addPi_n1, List.getD_append_right _ _ _ _ (by simp)]
      simp [hl]
    · obtain ⟨q, rfl⟩ : ∃ q, p = q + 2 := ⟨p - 2, by omega⟩
      rw [← sh_of_ge (show n ≤ q by omega), addPi_sh, sh_of_ge (show n ≤ q by omega), List.getD_append_right _ _ _ _ (by simp; omega),
        List.length_take, hl, show q + 2 - min n (n + m) = q - n + 1 + 1 by omega, List.getD_cons_succ, List.getD_cons_succ,
        List.getD_eq_getElem?_getD, List.getElem?_drop, show n + (q - n) = q by omega, ← List.getD_eq_getElem?_getD,
        getD_eq_partner d (by omega), decide_eq_decide, ← sh_of_ge (show n ≤ q by omega),
        sh_lt_sh]

/-- One more strand on the right is `Arc.keep`. -/
theorem addD_arcD {m k : ℕ} (D : Arc m k) : addD (arcD D) = arcD (.keep D) := TLDiagram.ext' (by
  rw [addD_w]
  simp only [arcD, up]
  rw [List.take_append_of_le_length (by simp), List.drop_append_of_le_length (by simp)]
  simp [List.replicate_succ'])

theorem addD_arcC {m k : ℕ} (D : Arc m k) : addD (arcC D) = arcC (.keep D) := TLDiagram.ext' (by
  rw [addD_w]
  simp only [arcC, dn]
  rw [List.take_append_of_le_length (dn_length D).ge, List.drop_append_of_le_length (dn_length D).ge,
    List.take_of_length_le (dn_length D).le, List.drop_eq_nil_of_le (dn_length D).le]
  simp [List.replicate_succ])

/-- **`Arc.close` is a cup, then one more strand.** -/
theorem cup_arcD {m k : ℕ} (D : Arc m (k + 1)) : (Cup k).comp (addD (arcD D)) = some (arcD (.close D), 0) := by
  rw [cup_addD, show rotD (arcD D) = arcD (.close D) from TLDiagram.ext' (by simp [rotD, arcD, up, List.replicate_succ'])]

/-- The reflected statement. -/
theorem arcC_cap {m k : ℕ} (D : Arc m (k + 1)) : (addD (arcC D)).comp (Cap k) = some (arcC (.close D), 0) := by
  rw [addD_cap, show rotC (arcC D) = arcC (.close D) from TLDiagram.ext' (by simp [rotC, arcC, dn, List.replicate_succ])]

end Words

end QOU.HeckeTemperleyLieb.Meander
