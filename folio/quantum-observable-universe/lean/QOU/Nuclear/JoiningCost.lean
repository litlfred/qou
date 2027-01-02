import QOU.Nuclear.ActivationCost

set_option autoImplicit false

/-!
# The cost of joining two particles

A word on `m + n` strands: the strands of the first particle stand at the places before `m`, the strands of the second
particle at the places from `m` on. `mixed` counts the crossings between the two particles and `net` adds their signs, so
`net = 0` says that the two particles have total linking zero.

* `length_split`: the crossings of a word are those inside the first particle, those inside the second, and the mixed ones.
* `separate`: with at most three mixed crossings and total linking zero, the word is the same braid as one in which the two
  particles never cross.
* `joining_cost`: so a joined neutral pair costs at least four crossings more than its two particles.
* `sixteen_le_of_joined`: for two nucleons this is sixteen.
* `apart_least`: with no condition of being joined the least is twelve, and it is reached side by side.
* `bond_spec`, `two_nucleons`: the two cores with the bond `(σ₂ σ₃⁻¹)³` reach sixteen, and they are joined.

That a pair is joined is a hypothesis of the bound. Without it the cheapest word is two separate particles.

No representation, ring or value of `q` enters.
-/

namespace QOU.JoiningCost

open QOU.StrandDeletion QOU.ActivationCost

/-- The strands of the first particle. -/
def first (m : ℕ) (j : ℕ) : Bool := decide (j < m)

/-- The signs of the crossings between the two particles, added up. -/
def net (k : ℕ → Bool) : Word → ℤ
  | [] => 0
  | x :: w => (if k x.1 = k (x.1 + 1) then 0 else if x.2 then 1 else -1) + net (sw x.1 k) w

/-- The two particles never cross. -/
def SideBySide (m : ℕ) (w : Word) : Prop := ∀ x ∈ w, x.1 + 1 ≠ m

/-- The word is not the same braid as one in which the two particles never cross. -/
def Joined (m : ℕ) (w : Word) : Prop := ∀ w', SideBySide m w' → ¬ BraidEq w w'

theorem sw_not (i : ℕ) (k : ℕ → Bool) : sw i (fun j => !k j) = fun j => !sw i k j := by
  funext j; simp only [sw]; split_ifs <;> rfl

/-- **Crossings split** into those inside each particle and those between them. -/
theorem length_split (k : ℕ → Bool) (w : Word) :
    w.length = (del k w).length + (del (fun j => !k j) w).length + mixed k w := by
  induction w generalizing k with
  | nil => simp [del, mixed]
  | cons x w ih =>
    have := ih (sw x.1 k)
    have h : ∀ a b : Bool, ((if a && b then [(rk k x.1, x.2)] else []).length +
        (if !a && !b then [(rk (fun j => !k j) x.1, x.2)] else []).length + if a = b then 0 else 1) = 1 := by
      intro a b; cases a <;> cases b <;> rfl
    have := h (k x.1) (k (x.1 + 1))
    simp only [del, mixed, List.length_append, List.length_cons, sw_not]
    omega

theorem mixed_append (k : ℕ → Bool) (u v : Word) : mixed k (u ++ v) = mixed k u + mixed (after k u) v := by
  induction u generalizing k with
  | nil => simp [mixed, after]
  | cons x u ih => simp only [List.cons_append, mixed, after, ih]; omega

theorem net_append (k : ℕ → Bool) (u v : Word) : net k (u ++ v) = net k u + net (after k u) v := by
  induction u generalizing k with
  | nil => simp [net, after]
  | cons x u ih => simp only [List.cons_append, net, after, ih]; ring

theorem net_of_mixed_zero {k : ℕ → Bool} {w : Word} (h : mixed k w = 0) : net k w = 0 := by
  induction w generalizing k with
  | nil => rfl
  | cons x w ih =>
    simp only [mixed] at h
    have hx : k x.1 = k (x.1 + 1) := by by_contra hn; simp [hn] at h
    simp only [net, hx, if_true, zero_add]
    exact ih (by omega)

/-- The number of mixed crossings and the sum of their signs have the same parity. -/
theorem net_parity (k : ℕ → Bool) (w : Word) : ∃ z : ℤ, (mixed k w : ℤ) = net k w + 2 * z := by
  induction w generalizing k with
  | nil => exact ⟨0, by simp [mixed, net]⟩
  | cons x w ih =>
    obtain ⟨z, hz⟩ := ih (sw x.1 k)
    simp only [mixed, net]
    split_ifs
    · exact ⟨z, by push_cast; omega⟩
    · exact ⟨z, by push_cast; omega⟩
    · exact ⟨z + 1, by push_cast; omega⟩

/-- The first mixed crossing of a word. -/
theorem split_at_mixed {k : ℕ → Bool} {w : Word} (h : mixed k w ≠ 0) :
    ∃ u x v, w = u ++ x :: v ∧ mixed k u = 0 ∧ k x.1 ≠ k (x.1 + 1) := by
  induction w generalizing k with
  | nil => simp [mixed] at h
  | cons x w ih =>
    by_cases hx : k x.1 = k (x.1 + 1)
    · have hs := sw_eq_self.2 hx
      simp only [mixed, hx, if_true, zero_add, hs] at h
      obtain ⟨u, y, v, rfl, hu, hy⟩ := ih h
      exact ⟨x :: u, y, v, rfl, by simp [mixed, hx, hs, hu], hy⟩
    · exact ⟨[], x, w, rfl, rfl, hx⟩

theorem first_mixed {m i : ℕ} (h : first m i ≠ first m (i + 1)) : i + 1 = m := by
  by_contra hn
  apply h
  simp only [first, decide_eq_decide]
  omega

/-- With no mixed crossing the two particles never cross. -/
theorem sideBySide_of_mixed_zero {m : ℕ} {w : Word} (h : mixed (first m) w = 0) : SideBySide m w := by
  induction w with
  | nil => simp [SideBySide]
  | cons x w ih =>
    simp only [mixed] at h
    have hx : first m x.1 = first m (x.1 + 1) := by by_contra hn; simp [hn] at h
    rw [sw_eq_self.2 hx] at h
    intro y hy
    rcases List.mem_cons.1 hy with rfl | hy
    · intro e
      simp only [first, decide_eq_decide] at hx
      omega
    · exact ih (by omega) y hy

/-- After one mixed crossing the two strands that crossed stand alone among strands of the other particle, so every letter
that is not mixed is far away from the place of that crossing. -/
theorem far_of_unmixed {i : ℕ} {v : Word} (h : mixed (sw i (first (i + 1))) v = 0) :
    ∀ x ∈ v, x.1 + 2 ≤ i ∨ i + 2 ≤ x.1 := by
  induction v with
  | nil => simp
  | cons x v ih =>
    simp only [mixed] at h
    have hx : sw i (first (i + 1)) x.1 = sw i (first (i + 1)) (x.1 + 1) := by by_contra hn; simp [hn] at h
    rw [sw_eq_self.2 hx] at h
    intro y hy
    rcases List.mem_cons.1 hy with rfl | hy
    · by_contra hn
      have : y.1 + 1 = i ∨ y.1 = i ∨ y.1 = i + 1 := by omega
      rcases this with e | e | e
      · have e1 : y.1 ≠ i := by omega
        have e2 : y.1 ≠ i + 1 := by omega
        have e3 : y.1 < i + 1 := by omega
        simp [sw, first, e, e1, e2, e3] at hx
      · simp [sw, first, e] at hx
      · simp [sw, first, e] at hx
    · exact ih (by omega) y hy

/-- A letter passes a word whose letters are all far away. -/
theorem pass (i : ℕ) (s : Bool) {v : Word} (h : ∀ x ∈ v, x.1 + 2 ≤ i ∨ i + 2 ≤ x.1) :
    BraidEq ((i, s) :: v) (v ++ [(i, s)]) := by
  induction v with
  | nil => exact .refl _
  | cons x v ih =>
    have h1 : BraidEq ((i, s) :: x :: v) (x :: (i, s) :: v) := by
      have hb : BraidEq [(i, s), x] [x, (i, s)] := by
        rcases h x (by simp) with hx | hx
        · exact .symm _ _ (.rel _ _ ⟨[], [], _, _, Rel.far x.1 i x.2 s hx, by simp, by simp⟩)
        · exact .rel _ _ ⟨[], [], _, _, Rel.far i x.1 s x.2 hx, by simp, by simp⟩
      simpa using hb.context [] v
    have h2 := (ih fun y hy => h y (by simp [hy])).context [x] []
    simp only [List.append_nil, List.singleton_append] at h2
    exact .trans _ _ _ h1 (by simpa [BraidEq] using h2)

theorem cancel_pair (i : ℕ) {s t : Bool} (h : s ≠ t) : BraidEq [(i, s), (i, t)] [] := by
  have : t = !s := by cases s <;> cases t <;> simp_all
  subst this
  exact .rel _ _ ⟨[], [], _, _, Rel.cancel i s, by simp, by simp⟩

/-- **Two mixed crossings of opposite sign undo each other.** If the strands of the first particle return to their places
and at most three crossings are mixed, with total linking zero, then the word is the same braid as one in which the two
particles never cross. -/
theorem separate {m : ℕ} {w : Word} (hr : after (first m) w = first m) (hn : net (first m) w = 0)
    (h4 : mixed (first m) w < 4) : ∃ w', SideBySide m w' ∧ BraidEq w w' := by
  by_cases h0 : mixed (first m) w = 0
  · exact ⟨w, sideBySide_of_mixed_zero h0, .refl _⟩
  have h2 : mixed (first m) w = 2 := by
    obtain ⟨z, hz⟩ := net_parity (first m) w
    omega
  obtain ⟨u, ⟨i, s⟩, r, rfl, hu, hx⟩ := split_at_mixed h0
  obtain rfl := first_mixed hx
  have au := after_of_mixed_zero hu
  have hr1 : mixed (sw i (first (i + 1))) r = 1 := by
    rw [mixed_append, hu, au] at h2
    simp only [mixed, hx, if_false] at h2
    omega
  obtain ⟨v, ⟨j, t⟩, y, rfl, hv, hy⟩ := split_at_mixed (k := sw i (first (i + 1))) (w := r) (by omega)
  have av := after_of_mixed_zero hv
  have hy0 : mixed (sw j (sw i (first (i + 1)))) y = 0 := by
    rw [mixed_append, hv, av] at hr1
    simp only [mixed, hy, if_false] at hr1
    omega
  have hj : sw j (sw i (first (i + 1))) = first (i + 1) := by
    have := after_of_mixed_zero hy0
    rw [after_append, au] at hr
    simp only [after] at hr
    rw [after_append, av] at hr
    simp only [after] at hr
    rw [this] at hr
    exact hr
  have hji : j = i := by
    by_contra hne
    by_cases hj1 : j + 1 = i
    · have e := congrFun hj (i + 1)
      have a1 : i + 1 ≠ j := by omega
      have a2 : i + 1 ≠ j + 1 := by omega
      simp only [sw, first, a1, a2, if_false] at e
      have a3 : i + 1 ≠ i := by omega
      simp only [a3, if_false, if_true] at e
      simp at e
    · have e := congrFun hj i
      have a1 : i ≠ j := by omega
      have a2 : i ≠ j + 1 := by omega
      simp [sw, first, a1, a2] at e
  subst hji
  have hst : s ≠ t := by
    rintro rfl
    rw [net_append, au, net_of_mixed_zero hu] at hn
    simp only [net, hx, if_false] at hn
    rw [net_append, av, net_of_mixed_zero hv] at hn
    simp only [net, hy, if_false] at hn
    rw [net_of_mixed_zero hy0] at hn
    cases s <;> simp at hn
  refine ⟨u ++ v ++ y, ?_, ?_⟩
  · intro x hx
    simp only [List.mem_append] at hx
    rcases hx with (hx | hx) | hx
    · exact sideBySide_of_mixed_zero hu x hx
    · rcases far_of_unmixed hv x hx with h | h <;> omega
    · rw [hj] at hy0; exact sideBySide_of_mixed_zero hy0 x hx
  · have h1 := (pass j s (far_of_unmixed hv)).context u ((j, t) :: y)
    have h3 := (cancel_pair j hst).context (u ++ v) y
    simp only [List.append_assoc, List.cons_append, List.nil_append] at h1 h3 ⊢
    exact .trans _ _ _ h1 h3

/-- **The cost of joining.** If the strands of the first particle return to their places, the total linking of the two
particles is zero, and the word is joined, then it has at least four crossings more than its two particles together. -/
theorem joining_cost {m : ℕ} {w : Word} (hr : after (first m) w = first m) (hn : net (first m) w = 0)
    (hj : Joined m w) :
    (del (first m) w).length + (del (fun j => !first m j) w).length + 4 ≤ w.length := by
  have h4 : 4 ≤ mixed (first m) w := by
    by_contra h
    obtain ⟨w', h1, h2⟩ := separate hr hn (by omega)
    exact hj w' h1 h2
  have := length_split (first m) w
  omega

/-- **Two nucleons.** If each of the two is neutral and not trivial when the other is deleted, a joined neutral word has at
least sixteen crossings. -/
theorem sixteen_le_of_joined {w : Word} (hr : after (first 3) w = first 3) (hn : net (first 3) w = 0)
    (hj : Joined 3 w) (hA : ZeroLinking (del (first 3) w)) (hA' : ¬ BraidEq (del (first 3) w) [])
    (hB : ZeroLinking (del (fun j => !first 3 j) w)) (hB' : ¬ BraidEq (del (fun j => !first 3 j) w) []) :
    16 ≤ w.length := by
  have h1 : 6 ≤ (del (first 3) w).length := by
    by_contra h; exact hA' (short_trivial hA (by omega))
  have h2 : 6 ≤ (del (fun j => !first 3 j) w).length := by
    by_contra h; exact hB' (short_trivial hB (by omega))
  have := joining_cost hr hn hj
  omega

/-! ### The bond of the paper reaches sixteen -/

/-- `(σ_i σ_{i+1}⁻¹)³`. -/
def triple (i : ℕ) : Word := [(i, true), (i + 1, false), (i, true), (i + 1, false), (i, true), (i + 1, false)]

/-- The two cores with the bond between them, as the paper writes it: eighteen letters. -/
def bonded : Word := triple 0 ++ triple 2 ++ triple 3

/-- The same braid with the last letter of the bond cancelled against the first letter of the second core. -/
def bond : Word := triple 0 ++ [(2, true), (3, false), (2, true), (3, false), (2, true)] ++
  [(4, false), (3, true), (4, false), (3, true), (4, false)]

theorem bonded_eq_bond : BraidEq bonded bond := by
  have := (cancel_pair 3 (s := false) (t := true) (by decide)).context
    (triple 0 ++ [(2, true), (3, false), (2, true), (3, false), (2, true)])
    [(4, false), (3, true), (4, false), (3, true), (4, false)]
  simpa [bonded, bond, triple] using this

/-- Colours of the first three places do not see the second particle when the two never cross. -/
theorem colour_sideBySide {w : Word} (h : SideBySide 3 w) (c : ℕ → ℤ) (hc : ∀ j < 3, c j = 0) :
    ∀ j < 3, colour c w j = 0 := by
  induction w generalizing c with
  | nil => exact hc
  | cons x w ih =>
    refine ih (fun y hy => h y (by simp [hy])) _ fun j hj => ?_
    have hx := h x (by simp)
    have e : ∀ f g : ℤ → ℤ → ℤ, f 0 0 = 0 → g 0 0 = 0 → upd x.1 f g c j = 0 := by
      intro f g hf hg
      unfold upd
      split_ifs with a b
      · rw [hc x.1 (by omega), hc (x.1 + 1) (by omega), hf]
      · rw [hc x.1 (by omega), hc (x.1 + 1) (by omega), hg]
      · exact hc j hj
    unfold ActivationCost.refl
    split_ifs
    · exact e _ _ rfl (by simp)
    · exact e _ _ (by simp) rfl

/-- **Sixteen is reached by the bond of the paper**, and that word meets every condition of `sixteen_le_of_joined`. -/
theorem bond_spec : bond.length = 16 ∧ after (first 3) bond = first 3 ∧ net (first 3) bond = 0 ∧ Joined 3 bond ∧
    del (first 3) bond = nucleon ∧ del (fun j => !first 3 j) bond = nucleon := by
  refine ⟨by decide, ?_, by decide +kernel, ?_, by decide +kernel, ?_⟩
  · funext j
    by_cases hj : j < 6
    · have key : ∀ j < 6, after (first 3) bond j = first 3 j := by decide +kernel
      exact key j hj
    · have hw : ∀ w : Word, (∀ x ∈ w, x.1 < 5) → ∀ k : ℕ → Bool, after k w j = k j := by
        intro w
        induction w with
        | nil => intros; rfl
        | cons x w ih =>
          intro h k
          have hx := h x (by simp)
          rw [after, ih (fun y hy => h y (by simp [hy]))]
          simp only [sw]; split_ifs <;> first | omega | rfl
      exact hw bond (by decide) _
  · intro w' hw' he
    have h1 := congrFun (colour_braidEq he fun j => if j = 4 then 1 else 0) 2
    rw [colour_sideBySide hw' _ (fun j hj => by simp; omega) 2 (by omega)] at h1
    revert h1; decide +kernel
  · decide +kernel

/-- The core of a nucleon is unlinked in pairs, and it is not trivial. -/
theorem nucleon_core : ZeroLinking nucleon ∧ ¬ BraidEq nucleon [] := by
  refine ⟨?_, nucleon_not_trivial⟩
  unfold ZeroLinking; decide +kernel

/-- **The joined pair of nucleons.** At least sixteen crossings, and the two cores with the bond between them reach sixteen
and satisfy every hypothesis of the bound. -/
theorem two_nucleons :
    (∀ w : Word, after (first 3) w = first 3 → net (first 3) w = 0 → Joined 3 w →
      ZeroLinking (del (first 3) w) → ¬ BraidEq (del (first 3) w) [] →
      ZeroLinking (del (fun j => !first 3 j) w) → ¬ BraidEq (del (fun j => !first 3 j) w) [] → 16 ≤ w.length) ∧
    BraidEq bonded bond ∧ bond.length = 16 ∧ after (first 3) bond = first 3 ∧ net (first 3) bond = 0 ∧
      Joined 3 bond ∧ del (first 3) bond = nucleon ∧ del (fun j => !first 3 j) bond = nucleon ∧
      ZeroLinking nucleon ∧ ¬ BraidEq nucleon [] := by
  obtain ⟨b1, b2, b3, b4, b5, b6⟩ := bond_spec
  exact ⟨fun _ h1 h2 h3 h4 h5 h6 h7 => sixteen_le_of_joined h1 h2 h3 h4 h5 h6 h7, bonded_eq_bond, b1, b2, b3, b4, b5, b6,
    nucleon_core⟩

/-- Both cores with no crossing between them. -/
def apart : Word := triple 0 ++ triple 3

/-- **Side by side is cheapest.** Whether or not the two are joined, two nucleons have at least twelve crossings, and the
two cores next to each other reach twelve without ever crossing. -/
theorem apart_least :
    (∀ w : Word, ZeroLinking (del (first 3) w) → ¬ BraidEq (del (first 3) w) [] →
      ZeroLinking (del (fun j => !first 3 j) w) → ¬ BraidEq (del (fun j => !first 3 j) w) [] → 12 ≤ w.length) ∧
    apart.length = 12 ∧ SideBySide 3 apart ∧ del (first 3) apart = nucleon ∧
      del (fun j => !first 3 j) apart = nucleon ∧ ZeroLinking nucleon ∧ ¬ BraidEq nucleon [] := by
  refine ⟨fun w hA hA' hB hB' => ?_, by decide, ?_, by decide +kernel, by decide +kernel, nucleon_core⟩
  · have h1 : 6 ≤ (del (first 3) w).length := by
      by_contra h; exact hA' (short_trivial hA (by omega))
    have h2 : 6 ≤ (del (fun j => !first 3 j) w).length := by
      by_contra h; exact hB' (short_trivial hB (by omega))
    have := length_split (first 3) w
    omega
  · unfold SideBySide; decide

end QOU.JoiningCost
