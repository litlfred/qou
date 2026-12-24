import MathlibExt.MisraMiwa.Partition

/-!
# The strings of the crystal of partitions

For a residue `i` let `ε_i(l)` and `φ_i(l)` be the numbers of times that good nodes of residue `i`
can be removed from `l` and added to `l`.

* `IsEps w m n a`: `-a` is the least initial sum of the signature;
* `Rows.exists_strings`: `ε_i` and `φ_i` exist, and `φ_i - ε_i` is the sum of the signature;
* `Rows.total_eq`: this sum is `δ_{i,0} - ∑_j a_{ij} c_j`, where `c_j` is the number of nodes of
  residue `j` and `a_{ij}` is the Cartan matrix of the cyclic diagram with `e` vertices (of the
  line, for `e = 0`). So `φ_i - ε_i` is the value of the simple coroot `h_i` on the weight
  `Λ₀ - ∑_j c_j α_j`.

-- Ref: [misra-miwa1990] K. C. Misra, T. Miwa, Crystal base for the basic representation of
--   U_q(sl^(n)), Comm. Math. Phys. 134 (1990)
-- Ref: [kashiwara1991] M. Kashiwara, On crystal bases of the q-analogue of universal enveloping
--   algebras, Duke Math. J. 63 (1991)
-/

set_option autoImplicit false

namespace MisraMiwa

open Finset

/-- The letters of `w` at the places outside `m ≤ x < n` are `0`. -/
structure Supp (w : ℤ → ℤ) (m n : ℤ) : Prop where
  le : m ≤ n
  left : ∀ x < m, w x = 0
  right : ∀ x, n ≤ x → w x = 0

theorem Supp.part_right {w : ℤ → ℤ} {m n : ℤ} (h : Supp w m n) {c : ℤ} (hc : n ≤ c) :
    part w m c = part w m n := by
  rw [← part_add w h.le hc, part_eq_zero (a := n) fun x hx _ => h.right x hx, add_zero]

/-- The least initial sum of `w` is `-a`. -/
def IsEps (w : ℤ → ℤ) (m n : ℤ) (a : ℕ) : Prop :=
  (∀ c, m ≤ c → -(a : ℤ) ≤ part w m c) ∧ ∃ c, m ≤ c ∧ c ≤ n ∧ part w m c = -a

theorem exists_isEps {w : ℤ → ℤ} {m n : ℤ} (h : Supp w m n) : ∃ a, IsEps w m n a := by
  obtain ⟨y, hy, hmin⟩ := exists_min_image (Icc m n) (part w m) ⟨m, mem_Icc.2 ⟨le_rfl, h.le⟩⟩
  have h0 : part w m y ≤ 0 := by
    have := hmin m (mem_Icc.2 ⟨le_rfl, h.le⟩)
    rwa [part_self] at this
  rw [mem_Icc] at hy
  refine ⟨(-part w m y).toNat, fun c hc => ?_, y, hy.1, hy.2, by omega⟩
  by_cases hcn : c ≤ n
  · have := hmin c (mem_Icc.2 ⟨hc, hcn⟩); omega
  · rw [h.part_right (c := c) (by omega)]
    have := hmin n (mem_Icc.2 ⟨h.le, le_rfl⟩); omega

/-- There is a place for raising exactly when `ε > 0`. -/
theorem IsEps.pos_iff {w : ℤ → ℤ} (hw : ∀ x, -1 ≤ w x) {m n : ℤ} (h : Supp w m n) {a : ℕ}
    (ha : IsEps w m n a) : 0 < a ↔ ∃ p, IsHigh w p := by
  constructor
  · intro h0
    obtain ⟨c, h1, _, h2⟩ := ha.2
    exact exists_isHigh hw h.left h.right h1 (by omega)
  · rintro ⟨p, hp⟩
    have h1 : m ≤ p := by
      by_contra h1
      have := h.left p (by omega)
      rw [hp.val] at this; omega
    have := hp.left m h1
    have := ha.1 (p + 1) (by omega)
    omega

/-- There is a place for lowering exactly when `φ > 0`, that is, when the sum of all letters is
greater than `-ε`. -/
theorem IsEps.pos_iff' {w : ℤ → ℤ} (hw : ∀ x, w x ≤ 1) {m n : ℤ} (h : Supp w m n) {a : ℕ}
    (ha : IsEps w m n a) : 0 < part w m n + a ↔ ∃ p, IsLow w p := by
  constructor
  · intro h0
    obtain ⟨c, h1, h3, h2⟩ := ha.2
    refine exists_isLow hw h.left h.right (c := c) ?_
    rw [max_eq_right h3]
    have := part_add w h1 h3
    omega
  · rintro ⟨p, hp⟩
    have h1 : m ≤ p := by
      by_contra h1
      have := h.left p (by omega)
      rw [hp.val] at this; omega
    have h2 : p < n := by
      by_contra h2
      have := h.right p (by omega)
      rw [hp.val] at this; omega
    have h3 := part_add w h1 h2.le
    have h4 := ha.1 p h1
    have h5 := hp.right n h2
    omega

/-- **The effect of lowering**: the sum decreases by `2` and `ε` increases by `1`. -/
theorem IsLow.flip {w w' : ℤ → ℤ} {p : ℤ} (hp : IsLow w p) (h' : w' p = -1)
    (hw : ∀ x, x ≠ p → w x = w' x) {m n : ℤ} (h : Supp w m n) :
    Supp w' m n ∧ part w' m n = part w m n - 2 ∧ ∀ a, IsEps w m n a → IsEps w' m n (a + 1) := by
  have h1 : m ≤ p := by
    by_contra h1
    have := h.left p (by omega)
    rw [hp.val] at this; omega
  have h2 : p < n := by
    by_contra h2
    have := h.right p (by omega)
    rw [hp.val] at this; omega
  have hle : ∀ c ≤ p, part w' m c = part w m c := fun c hc =>
    part_congr fun x _ hx => (hw x (by omega)).symm
  have hgt : ∀ c, p < c → part w' m c = part w m c - 2 := fun c hc => by
    rw [← part_add w' h1 hc.le, ← part_add w h1 hc.le, hle p le_rfl,
      ← part_add w' (by omega : p ≤ p + 1) (by omega : p + 1 ≤ c),
      ← part_add w (by omega : p ≤ p + 1) (by omega : p + 1 ≤ c), part_one, part_one, h', hp.val,
      part_congr (w := w') (w' := w) fun x hx _ => (hw x (by omega)).symm]
    ring
  refine ⟨⟨h.le, fun x hx => ?_, fun x hx => ?_⟩, hgt n h2, fun a ha => ⟨fun c hc => ?_, ?_⟩⟩
  · rw [← hw x (by omega)]; exact h.left x hx
  · rw [← hw x (by omega)]; exact h.right x hx
  · by_cases hcp : c ≤ p
    · rw [hle c hcp]
      have := ha.1 c hc
      push_cast; omega
    · have h3 := hp.right c (by omega)
      have h4 := part_add w h1 (by omega : p ≤ c)
      have h5 := ha.1 p h1
      rw [hgt c (by omega)]
      push_cast; omega
  · -- the least initial sum of `w` is the one before `p`
    have h3 : part w m p = -a := by
      obtain ⟨c, hc, _, hca⟩ := ha.2
      have h5 := ha.1 p h1
      rcases le_or_gt c p with h4 | h4
      · have := part_add w hc h4
        have := hp.left c h4
        omega
      · have := part_add w h1 h4.le
        have := hp.right c h4
        omega
    refine ⟨p + 1, by omega, by omega, ?_⟩
    rw [hgt _ (by omega), part_succ w h1, h3, hp.val]
    push_cast; ring

namespace Rows

open Maya

variable {e : ℕ}

/-- The sum of the signature. -/
theorem exists_supp (l : Rows) : ∃ m n, ∀ i : ZMod e, Supp (sig l.maya i) m n := by
  obtain ⟨m, hm⟩ := l.maya.left
  obtain ⟨n, hn⟩ := l.maya.right
  refine ⟨min (m - 1) n, n, fun i => ⟨min_le_right _ _, fun x hx => sig_of_eq ?_,
    fun x hx => sig_of_eq ?_⟩⟩
  · rw [hm x (by omega), hm (x + 1) (by omega)]
  · rw [hn x hx, hn (x + 1) (by omega)]

/-- `l'` arises from `l` by adding `k` good nodes of residue `i`. -/
inductive Chain (i : ZMod e) (l : Rows) : ℕ → Rows → Prop
  | zero : Chain i l 0 l
  | succ {k : ℕ} {l' l'' : Rows} : Chain i l k l' → Low l' i l'' → Chain i l (k + 1) l''

theorem Chain.head {i : ZMod e} {l l' l'' : Rows} {k : ℕ} (h : Low l i l') (h' : Chain i l' k l'') :
    Chain i l (k + 1) l'' := by
  induction h' with
  | zero => exact .succ .zero h
  | succ _ h2 ih => exact .succ ih h2

theorem Low.sig_flip (he : e ≠ 1) {l l' : Rows} {i : ZMod e} (h : Low l i l') {m n : ℤ}
    (hs : Supp (sig l.maya i) m n) : Supp (sig l'.maya i) m n ∧
      part (sig l'.maya i) m n = part (sig l.maya i) m n - 2 ∧
      ∀ a, IsEps (sig l.maya i) m n a → IsEps (sig l'.maya i) m n (a + 1) := by
  obtain ⟨j, h1, h2⟩ := h
  have hi := (sig_eq_one_iff.1 h2.val).1
  exact h2.flip (sig_eq_neg_one_iff.2 ⟨hi, h1.moves.h1', h1.moves.h2'⟩)
    (fun x hx => h1.moves.sig_eq he hi hx) hs

theorem IsEps.unique {w : ℤ → ℤ} {m n : ℤ} {a b : ℕ} (ha : IsEps w m n a) (hb : IsEps w m n b) :
    a = b := by
  obtain ⟨c, h1, _, h2⟩ := ha.2
  obtain ⟨d, h3, _, h4⟩ := hb.2
  have := ha.1 d h3
  have := hb.1 c h1
  omega

theorem exists_low_iff (l : Rows) (i : ZMod e) :
    (∃ l', Low l i l') ↔ ∃ p, IsLow (sig l.maya i) p := by
  constructor
  · rintro ⟨l', j, _, h⟩; exact ⟨_, h⟩
  · rintro ⟨p, hp⟩
    obtain ⟨-, h1, h2⟩ := sig_eq_one_iff.1 hp.val
    obtain ⟨M, hM⟩ := exists_moves h1 h2
    obtain ⟨j, l', rfl, h3, _⟩ := exists_adds hM
    exact ⟨l', j, h3, hp⟩

theorem exists_low_iff' (he : e ≠ 1) (l : Rows) (i : ZMod e) :
    (∃ l', Low l' i l) ↔ ∃ p, IsHigh (sig l.maya i) p := by
  constructor
  · rintro ⟨l', h⟩
    obtain ⟨p, _, hp⟩ := (low_iff he).1 (low_maya_iff.2 h)
    exact ⟨p, hp⟩
  · rintro ⟨p, hp⟩
    obtain ⟨-, h1, h2⟩ := sig_eq_neg_one_iff.1 hp.val
    obtain ⟨M, hM⟩ := exists_moves' h1 h2
    obtain ⟨j, l', _, _, rfl⟩ := exists_adds' hM
    exact ⟨l', low_maya_iff.1 ((low_iff he).2 ⟨p, hM, hp⟩)⟩

/-- **The strings.** There are numbers `a = ε_i(l)` and `b = φ_i(l)` such that good nodes of
residue `i` can be removed exactly `a` times and added exactly `b` times, and `b - a` is the sum of
the signature. -/
theorem exists_strings (he : e ≠ 1) (l : Rows) (i : ZMod e) {m n : ℤ}
    (hs : Supp (sig l.maya i) m n) : ∃ a b : ℕ, (∀ k, (∃ l', Chain i l' k l) ↔ k ≤ a) ∧
      (∀ k, (∃ l', Chain i l k l') ↔ k ≤ b) ∧ (b : ℤ) - a = part (sig l.maya i) m n := by
  obtain ⟨a, ha⟩ := exists_isEps hs
  have hsum : 0 ≤ part (sig l.maya i) m n + a := by have := ha.1 n hs.le; omega
  refine ⟨a, (part (sig l.maya i) m n + a).toNat, fun k => ?_, fun k => ?_, by omega⟩
  · -- removing
    constructor
    · rintro ⟨l', hc⟩
      -- along a chain `ε` grows with the number of steps
      have key : ∀ {l₀ l₁ : Rows} {k : ℕ}, Chain i l₀ k l₁ → Supp (sig l₁.maya i) m n →
          ∀ a, IsEps (sig l₁.maya i) m n a → k ≤ a := by
        intro l₀ l₁ k hc
        induction hc with
        | zero => exact fun _ _ _ => Nat.zero_le _
        | @succ k l₂ l₃ _ h ih =>
          intro hs' a ha
          have hs2 : Supp (sig l₂.maya i) m n := by
            obtain ⟨j, h1, h2⟩ := id h
            have hi := (sig_eq_one_iff.1 h2.val).1
            have hp : sig l₃.maya i (l₂.pos j) = -1 :=
              sig_eq_neg_one_iff.2 ⟨hi, h1.moves.h1', h1.moves.h2'⟩
            refine ⟨hs'.le, fun x hx => ?_, fun x hx => ?_⟩
            · rw [h1.moves.sig_eq he hi fun h' => ?_]
              · exact hs'.left x hx
              · rw [← h', hs'.left x hx] at hp; omega
            · rw [h1.moves.sig_eq he hi fun h' => ?_]
              · exact hs'.right x hx
              · rw [← h', hs'.right x hx] at hp; omega
          obtain ⟨a', ha'⟩ := exists_isEps hs2
          have h1 := ih hs2 a' ha'
          have h2 := IsEps.unique ((h.sig_flip he hs2).2.2 a' ha') ha
          omega
      exact key hc hs a ha
    · -- induction on the number of steps
      have key : ∀ (k : ℕ) (l : Rows), Supp (sig l.maya i) m n → ∀ a, IsEps (sig l.maya i) m n a →
          k ≤ a → ∃ l', Chain i l' k l := by
        intro k
        induction k with
        | zero => exact fun l _ _ _ _ => ⟨l, .zero⟩
        | succ k ih =>
          intro l hs a ha hk
          obtain ⟨l₁, h⟩ := (exists_low_iff' he l i).2 ((ha.pos_iff (le_sig _ _) hs).1 (by omega))
          have hs1 : Supp (sig l₁.maya i) m n := by
            obtain ⟨j, h1, h2⟩ := id h
            have hi := (sig_eq_one_iff.1 h2.val).1
            have hp : sig l.maya i (l₁.pos j) = -1 :=
              sig_eq_neg_one_iff.2 ⟨hi, h1.moves.h1', h1.moves.h2'⟩
            refine ⟨hs.le, fun x hx => ?_, fun x hx => ?_⟩
            · rw [h1.moves.sig_eq he hi fun h' => ?_]
              · exact hs.left x hx
              · rw [← h', hs.left x hx] at hp; omega
            · rw [h1.moves.sig_eq he hi fun h' => ?_]
              · exact hs.right x hx
              · rw [← h', hs.right x hx] at hp; omega
          obtain ⟨a₁, ha₁⟩ := exists_isEps hs1
          have h2 := IsEps.unique ((h.sig_flip he hs1).2.2 a₁ ha₁) ha
          obtain ⟨l', hl'⟩ := ih l₁ hs1 a₁ ha₁ (by omega)
          exact ⟨l', .succ hl' h⟩
      exact key k l hs a ha
  · -- adding
    have key : ∀ (k : ℕ) (l : Rows), Supp (sig l.maya i) m n → ∀ a, IsEps (sig l.maya i) m n a →
        ((∃ l', Chain i l k l') ↔ (k : ℤ) ≤ part (sig l.maya i) m n + a) := by
      intro k
      induction k with
      | zero =>
        intro l hs a ha
        have := ha.1 n hs.le
        exact ⟨fun _ => by push_cast; omega, fun _ => ⟨l, .zero⟩⟩
      | succ k ih =>
        intro l hs a ha
        constructor
        · rintro ⟨l', hc⟩
          obtain ⟨l₁, h1, h2⟩ : ∃ l₁, Low l i l₁ ∧ Chain i l₁ k l' := by
            clear ih ha hs
            generalize hk : k + 1 = k' at hc
            induction hc generalizing k with
            | zero => omega
            | @succ k'' l₂ l₃ h3 h4 ih =>
              cases k with
              | zero =>
                obtain rfl : k'' = 0 := by omega
                cases h3
                exact ⟨l₃, h4, .zero⟩
              | succ k =>
                obtain ⟨l₁, h5, h6⟩ := ih k (by omega)
                exact ⟨l₁, h5, .succ h6 h4⟩
          obtain ⟨g1, g2, g3⟩ := h1.sig_flip he hs
          have := (ih l₁ g1 (a + 1) (g3 a ha)).1 ⟨l', h2⟩
          push_cast at this ⊢; omega
        · intro hk
          obtain ⟨l₁, h⟩ := (exists_low_iff l i).2 ((ha.pos_iff' (sig_le _ _) hs).1 (by
            push_cast at hk; omega))
          obtain ⟨g1, g2, g3⟩ := h.sig_flip he hs
          obtain ⟨l', h2⟩ := (ih l₁ g1 (a + 1) (g3 a ha)).2 (by push_cast at hk ⊢; omega)
          exact ⟨l', .head h h2⟩
    rw [key k l hs a ha]
    omega

/-! ### Weights -/

/-- The entry of the Cartan matrix of the cyclic diagram with `e` vertices, of the double bond for
`e = 2`, and of the line for `e = 0`. -/
def cartan (i j : ZMod e) : ℤ :=
  (if i = j then 2 else 0) - (if i = j + 1 then 1 else 0) - if i = j - 1 then 1 else 0

theorem sum_step (f : ℕ → ℤ) (n : ℕ) : ∑ c ∈ range n, (f (c + 1) - f c) = f n - f 0 :=
  sum_range_sub f n

/-- A sum over the beads is a sum over the rows. -/
theorem sum_bead (l : Rows) {n : ℕ} (hn : l.len n = 0) (N : ℤ) (hN : (l.len 0 : ℤ) < N)
    (f : ℤ → ℤ) : ∑ x ∈ Ico (1 - (n : ℤ)) N, (if l.maya.bead x then f x else 0) =
      ∑ j ∈ range n, f (l.pos j) := by
  rw [← sum_filter]
  refine (sum_nbij l.pos ?_ ?_ ?_ fun _ _ => rfl).symm
  · intro j hj
    rw [mem_range] at hj
    have h1 := l.anti (Nat.zero_le j)
    exact mem_filter.2 ⟨mem_Ico.2 (by unfold pos; omega), l.bead_iff.2 ⟨j, rfl⟩⟩
  · exact fun j _ k _ h => l.pos_inj h
  · intro x hx
    have hx := mem_filter.1 (mem_coe.1 hx)
    obtain ⟨j, rfl⟩ := l.bead_iff.1 hx.2
    refine ⟨j, mem_coe.2 (mem_range.2 ?_), rfl⟩
    by_contra h
    have h1 := l.anti (not_lt.1 h)
    have h2 := (mem_Ico.1 hx.1).1
    unfold pos at h2; omega

/-- **The weight.** The sum of the signature is `δ_{i,0} - ∑_j a_{ij} c_j`, written here as a sum
over the nodes: a node of residue `r` contributes `a_{ir}`. -/
theorem total_eq (l : Rows) (i : ZMod e) {n : ℕ} (hn : l.len n = 0) {N : ℤ}
    (hN : (l.len 0 : ℤ) < N) : part (sig l.maya i) (-n) N = (if (0 : ZMod e) = i then 1 else 0) -
      ∑ j ∈ range n, ∑ c ∈ range (l.len j), cartan i ((c - j : ℤ) : ZMod e) := by
  -- `d x` is the difference of the signs that a bead at `x` contributes
  let u : ℤ → ℤ := fun x => if (x : ZMod e) = i then 1 else 0
  have hb0 : l.maya.bead (-n) = true := l.bead_iff.2 ⟨n, by unfold pos; omega⟩
  have hbN : l.maya.bead N = false := l.bead_false_iff.2 fun j hj => by
    have := l.anti (Nat.zero_le j)
    unfold pos at hj; omega
  have h1 : part (sig l.maya i) (-n) N =
      u (-n) + ∑ x ∈ Ico (1 - (n : ℤ)) N, (if l.maya.bead x then u x - u (x - 1) else 0) := by
    have h2 : ∀ x, sig l.maya i x =
        (if l.maya.bead x then u x else 0) - if l.maya.bead (x + 1) then u x else 0 := fun x => by
      simp only [sig, u]; split_ifs <;> simp
    rw [part, sum_congr rfl fun x _ => h2 x, sum_sub_distrib]
    have h3 : ∑ x ∈ Ico (-(n : ℤ)) N, (if l.maya.bead (x + 1) then u x else 0) =
        ∑ x ∈ Ico (1 - (n : ℤ)) (N + 1), if l.maya.bead x then u (x - 1) else 0 :=
      sum_nbij' (· + 1) (· - 1)
        (fun x hx => by rw [mem_Ico] at hx; exact mem_Ico.2 (by dsimp only; omega))
        (fun x hx => by rw [mem_Ico] at hx; exact mem_Ico.2 (by dsimp only; omega))
        (fun x _ => by ring) (fun x _ => by ring)
        (fun x _ => by dsimp only; rw [add_sub_cancel_right])
    have h4 : Ico (1 - (n : ℤ)) (N + 1) = insert N (Ico (1 - (n : ℤ)) N) := by
      ext x; simp only [mem_insert, mem_Ico]; omega
    have h5 : Ico (-(n : ℤ)) N = insert (-(n : ℤ)) (Ico (1 - (n : ℤ)) N) := by
      ext x; simp only [mem_insert, mem_Ico]; omega
    rw [h3, h4, sum_insert (by simp), hbN, h5, sum_insert (by simp), hb0, if_pos rfl,
      if_neg Bool.false_ne_true, zero_add, add_sub_assoc, ← sum_sub_distrib]
    congr 1
    refine sum_congr rfl fun x _ => ?_
    split_ifs <;> simp
  -- the contribution of one row
  have hrow : ∀ j : ℕ, ∑ c ∈ range (l.len j), cartan i ((c - j : ℤ) : ZMod e) =
      (u (-j) - u (-j - 1)) - (u (l.pos j) - u (l.pos j - 1)) := fun j => by
    have h2 := sum_step (fun c => -(u (c - j) - u (c - j - 1))) (l.len j)
    have h3 : ∀ c : ℕ, cartan i ((c - j : ℤ) : ZMod e) =
        -(u ((c + 1 : ℕ) - j) - u ((c + 1 : ℕ) - j - 1)) - -(u (c - j) - u (c - j - 1)) :=
      fun c => by
        have e1 : (((c + 1 : ℕ) - j : ℤ) : ZMod e) = ((c - j : ℤ) : ZMod e) + 1 := by
          push_cast; ring
        have e2 : (((c + 1 : ℕ) - j - 1 : ℤ) : ZMod e) = ((c - j : ℤ) : ZMod e) := by
          push_cast; ring
        have e3 : ((c - j - 1 : ℤ) : ZMod e) = ((c - j : ℤ) : ZMod e) - 1 := by
          push_cast; ring
        simp only [cartan, u, e1, e2, e3, eq_comm (a := i)]
        split_ifs <;> ring
    rw [sum_congr rfl fun c _ => h3 c, h2, pos, Nat.cast_zero, zero_sub]
    ring
  have h6 : ∑ j ∈ range n, (u (-(j : ℤ)) - u (-(j : ℤ) - 1)) = u 0 - u (-n) := by
    have h7 := sum_step (fun j => -u (-(j : ℤ))) n
    rw [sum_congr rfl fun (j : ℕ) _ => show u (-(j : ℤ)) - u (-(j : ℤ) - 1) =
      -u (-((j + 1 : ℕ) : ℤ)) - -u (-(j : ℤ)) by
        rw [show -((j + 1 : ℕ) : ℤ) = -(j : ℤ) - 1 by push_cast; ring]; ring, h7]
    simp; ring
  have h8 : u 0 = if (0 : ZMod e) = i then 1 else 0 := by simp only [u]; push_cast; rfl
  have h9 : ∑ j ∈ range n, ∑ c ∈ range (l.len j), cartan i ((c - j : ℤ) : ZMod e) =
      (u 0 - u (-n)) - ∑ j ∈ range n, (u (l.pos j) - u (l.pos j - 1)) := by
    rw [← h6, ← sum_sub_distrib]; exact sum_congr rfl fun j _ => hrow j
  rw [h1, l.sum_bead hn N hN fun x => u x - u (x - 1), h9, h8]
  ring

end Rows

end MisraMiwa
