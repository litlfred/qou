import MathlibExt.MisraMiwa.FockSpace
import MathlibExt.MisraMiwa.RibbonStep

/-!
# The operators that add `k` ribbons of `e` nodes to a partition

For `e ≥ 2` and `k ≥ 0` the operator `ribbon k` on the Fock space sends a partition `l` to the sum
of the partitions that arise when `k` beads of `l` move by `e` places, with the coefficient
`(-q)^c`, where `c` counts the pairs of a moving bead and a resting bead that change their order.

`ribbon_E`: **these operators commute with all `E i`.**

-- Ref: [kashiwara-miwa-stern1995] M. Kashiwara, T. Miwa, E. Stern, Decomposition of q-deformed Fock
--   spaces, Selecta Math. 1 (1995)
-/

set_option autoImplicit false

universe v

namespace MisraMiwa.Rows

open Finset QuantumStrings Flips Ribbon

/-- `1` at the beads. -/
def bd (l : Rows) (x : ℤ) : ℤ := if l.maya.bead x then 1 else 0

variable {e : ℕ}

theorem bd_mem (l : Rows) (x : ℤ) : 0 ≤ bd l x ∧ bd l x ≤ 1 := by unfold bd; split_ifs <;> decide

theorem sig_eq_sg (l : Rows) (i : ZMod e) (x : ℤ) : Maya.sig l.maya i x = sg i (bd l) x := rfl

theorem bd_injective : Function.Injective bd := fun l l' h => maya_injective (Maya.ext fun x => by
  have := congrFun h x
  unfold bd at this
  cases h1 : l.maya.bead x <;> cases h2 : l'.maya.bead x <;> simp_all)

theorem exists_window (l : Rows) : ∃ m n, (∀ x < m, bd l x = 1) ∧ ∀ x, n ≤ x → bd l x = 0 := by
  obtain ⟨m, hm⟩ := l.maya.left
  obtain ⟨n, hn⟩ := l.maya.right
  exact ⟨m, n, fun x hx => by rw [bd, hm x hx, if_pos rfl], fun x hx => by rw [bd, hn x hx]; rfl⟩

/-- The beads of the partition with a node added or removed on the diagonal `p`. -/
theorem bd_turn {l : Rows} {i : ZMod e} {p : ℤ} (h : Maya.sig l.maya i p ≠ 0) (x : ℤ) :
    bd (turn p l) x = bd l x - Maya.sig l.maya i p * (if x = p then 1 else 0) +
      Maya.sig l.maya i p * if x = p + 1 then 1 else 0 := by
  obtain ⟨h1, ⟨h2, h3⟩ | ⟨h2, h3⟩⟩ := sig_cases h
  · rw [h2]; unfold bd
    by_cases e1 : x = p
    · subst e1; rw [h3.h1, h3.h1', if_neg (show ¬ x = x + 1 by omega)]; simp
    · by_cases e2 : x = p + 1
      · subst e2; rw [h3.h2, h3.h2', if_neg e1]; simp
      · rw [h3.other x e1 e2, if_neg e1, if_neg e2]; simp
  · rw [h2]; unfold bd
    by_cases e1 : x = p
    · subst e1; rw [h3.h1, h3.h1', if_neg (show ¬ x = x + 1 by omega)]; simp
    · by_cases e2 : x = p + 1
      · subst e2; rw [h3.h2, h3.h2', if_neg e1]; simp
      · rw [h3.other x e1 e2, if_neg e1, if_neg e2]; simp

/-! ### Heights -/

/-- The solution `s` of `s x - s (x - e) = D x` that vanishes far to the left. -/
noncomputable def hgt (e : ℕ) (D : ℤ → ℤ) (x : ℤ) : ℤ := ∑ᶠ j : ℕ, D (x - j * e)

theorem hgt_eq (he : 2 ≤ e) {D : ℤ → ℤ} {m : ℤ} (hD : ∀ x < m, D x = 0) (x : ℤ) {K : ℕ}
    (hK : x - m < K) : hgt e D x = ∑ j ∈ range K, D (x - j * e) := by
  refine finsum_eq_sum_of_support_subset _ fun j hj => ?_
  by_contra h
  refine hj (hD _ ?_)
  rw [coe_range, Set.mem_Iio, not_lt] at h
  have : (j : ℤ) ≤ j * e := le_mul_of_one_le_right (by omega) (by omega)
  omega

theorem hgt_left (he : 2 ≤ e) {D : ℤ → ℤ} {m : ℤ} (hD : ∀ x < m, D x = 0) {x : ℤ} (hx : x < m) :
    hgt e D x = 0 := by rw [hgt_eq he hD x (K := 0) (by omega)]; rfl

theorem hgt_step (he : 2 ≤ e) {D : ℤ → ℤ} {m : ℤ} (hD : ∀ x < m, D x = 0) (x : ℤ) :
    hgt e D x - hgt e D (x - e) = D x := by
  rw [hgt_eq he hD x (K := (x - m).toNat + 1 + 1) (by omega), sum_range_succ',
    hgt_eq he hD (x - e) (K := (x - m).toNat + 1) (by omega)]
  have : ∀ j : ℕ, x - ((j + 1 : ℕ) : ℤ) * e = x - e - j * e := fun j => by push_cast; ring
  simp_rw [this]
  simp

/-- The height function is unique. -/
theorem hgt_unique (he : 2 ≤ e) {D s : ℤ → ℤ} {m : ℤ} (hD : ∀ x < m, D x = 0)
    (hs : ∀ x, s x - s (x - e) = D x) (hs' : ∀ x < m, s x = 0) : hgt e D = s := by
  have key : ∀ (k : ℕ) (x : ℤ), x < m + k → hgt e D x = s x := by
    intro k
    induction k with
    | zero => intro x hx; rw [hgt_left he hD (by simpa using hx), hs' x (by simpa using hx)]
    | succ k ih =>
      intro x hx
      have h1 := hgt_step he hD x
      have h2 := hs x
      have h3 := ih (x - e) (by push_cast at hx; omega)
      linarith
  exact funext fun x => key (x - m + 1).toNat x (by omega)

noncomputable section

variable {R : Type v} [CommRing R] (q : Rˣ)

/-- The number of pairs of a moving and a resting bead that change their order. -/
def cross (e : ℕ) (M s : ℤ → ℤ) : ℤ := ∑ᶠ x : ℤ, s x * ∑ d ∈ Ico 1 e, (M (x + d) - s (x + d))

/-- The coefficient of `l'` in the sum of the partitions that arise from `l` by moving beads. -/
def rib (e : ℕ) (l l' : Rows) : R :=
  Set.indicator {s | Ok (bd l) s} (fun s => pw (-q) (cross e (bd l) s))
    (hgt e fun x => bd l x - bd l' x)

theorem rib_pos {l l' : Rows} {s : ℤ → ℤ} (h : hgt e (fun x => bd l x - bd l' x) = s)
    (hs : Ok (bd l) s) : rib q e l l' = (pw (-q) (cross e (bd l) s) : R) := by
  subst h; exact Set.indicator_of_mem (s := {s | Ok (bd l) s}) hs _

theorem rib_neg {l l' : Rows} {s : ℤ → ℤ} (h : hgt e (fun x => bd l x - bd l' x) = s)
    (hs : ¬ Ok (bd l) s) : rib q e l l' = (0 : R) := by
  subst h; exact Set.indicator_of_notMem (s := {s | Ok (bd l) s}) hs _

theorem cross_eq {M s : ℤ → ℤ} {m n : ℤ} (h : ∀ x, x < m ∨ n ≤ x → s x = 0) :
    cross e M s = cr e s (fun x => M x - s x) m n := by
  refine finsum_eq_sum_of_support_subset _ fun x hx => ?_
  rw [coe_Ico, Set.mem_Ico]
  by_contra h1
  exact hx (by beta_reduce; rw [h x (by omega), zero_mul])

/-- The identity of the matrix coefficients of `E i` and of the sum of all `ribbon k`. -/
theorem rib_comm (he : 2 ≤ e) (i : ZMod e) (l l' : Rows) : ∃ m n : ℤ, ∀ m' n' : ℤ, m' ≤ m → n ≤ n' →
    ∑ p ∈ Ico m' n', (if Maya.sig l'.maya i p = 1 then
      rib q e l (turn p l') * pw q (-part (Maya.sig (turn p l').maya i) (p + 1) n') else 0 : R) =
    ∑ p ∈ Ico m' n', if Maya.sig l.maya i p = -1 then
      pw q (-part (Maya.sig l.maya i) (p + 1) n') * rib q e (turn p l) l' else 0 := by
  obtain ⟨m₁, n₁, h1, h2⟩ := exists_window l
  obtain ⟨m₂, n₂, h3, h4⟩ := exists_window l'
  refine ⟨min m₁ m₂ - 5 * e - 5, max (max n₁ n₂) (min m₁ m₂) + 5 * e + 5, fun m' n' hm hn => ?_⟩
  set s := hgt e fun x => bd l x - bd l' x with hs
  have hD : ∀ x < min m₁ m₂, bd l x - bd l' x = 0 := fun x hx => by
    rw [h1 x (by omega), h3 x (by omega)]; rfl
  have hD' : ∀ x < min m₁ m₂ - 2, bd l x - bd l' x = 0 := fun x hx => hD x (by omega)
  have hs0 : ∀ x < min m₁ m₂, s x = 0 := fun x hx => hgt_left he hD hx
  -- the window of the telescoping sum
  set m := m' - e with hm'
  set n := n' - e with hn'
  have H : Heights e (bd l) (bd l') s m n :=
    ⟨he, bd_mem l, bd_mem l', hgt_step he hD, fun x hx => hs0 x (by omega),
      fun x hx => ⟨h2 x (by omega), h4 x (by omega)⟩, by omega⟩
  have hsum := H.sum_eq (R := R) (q := q) (i := i) (fun x hx => hs0 x (by omega))
    fun x hx => h2 x (by omega)
  have key : ∀ (f g : ℤ → R), (∀ p, p < n - 1 → m' ≤ p → f p = g p) →
      (∀ p, n - 1 ≤ p → p < n' → f p = 0) →
      ∑ p ∈ Ico m' n', f p = ∑ p ∈ Ico (m + e) (n - 1), g p := fun f g h5 h6 => by
    rw [show m + (e : ℤ) = m' by omega]
    refine (sum_subset (Ico_subset_Ico le_rfl (by omega)) fun p hp hp' => h6 p ?_ ?_).symm.trans
      (sum_congr rfl fun p hp => h5 p (mem_Ico.1 hp).2 (mem_Ico.1 hp).1)
    · rw [mem_Ico] at hp hp'; omega
    · exact (mem_Ico.1 hp).2
  have hne : n + (e : ℤ) = n' := by omega
  -- heights after a change of one bead
  have hh : ∀ (p : ℤ) (a b : Rows), min m₁ m₂ - 2 ≤ p →
      (∀ x, bd a x - bd b x = bd l x - bd l' x + (if x = p then 1 else 0) -
        if x = p + 1 then 1 else 0) →
      hgt e (fun x => bd a x - bd b x) = fun x => s x + stp e p x := fun p a b hp h5 => by
    refine hgt_unique he (m := min m₁ m₂ - 2) (fun x hx => ?_) (fun x => ?_) fun x hx => ?_
    · rw [h5, hD x (by omega), if_neg (by omega), if_neg (by omega)]; rfl
    · have h6 : stp e p (x - e) = stp e (p + e) x := by
        unfold stp ray
        rw [if_congr (show p ≤ x - e ∧ (e : ℤ) ∣ x - e - p ↔ p + e ≤ x ∧ (e : ℤ) ∣ x - (p + e) by
            rw [show x - e - p = x - (p + e) by ring]
            exact and_congr_left' (by omega)) rfl rfl,
          if_congr (show p ≤ x - e - 1 ∧ (e : ℤ) ∣ x - e - 1 - p ↔
              p + e ≤ x - 1 ∧ (e : ℤ) ∣ x - 1 - (p + e) by
            rw [show x - e - 1 - p = x - 1 - (p + e) by ring]
            exact and_congr_left' (by omega)) rfl rfl]
      have h7 := H.hs x
      rw [h5, h6, stp_add he]; linarith
    · rw [hs0 x (by omega), stp_lt (by omega)]; rfl
  have hleft : ∀ (a : Rows) {p : ℤ}, (∀ x < min m₁ m₂, bd a x = 1) → Maya.sig a.maya i p ≠ 0 →
      min m₁ m₂ - 2 ≤ p := fun a p h5 h6 => by
    by_contra h7
    rw [sig_eq_sg, sg, h5 p (by omega), h5 (p + 1) (by omega)] at h6
    split_ifs at h6
    · exact h6 rfl
    · exact h6 rfl
  have hok : ∀ {a : Rows} {σ : ℤ → ℤ} {p : ℤ}, min m₁ m₂ - 2 ≤ p → σ = (fun x => s x + stp e p x) →
      (∀ x, n ≤ x → bd a x = 0) → Ok (bd a) σ → ∀ x, x < m ∨ n ≤ x → σ x = 0 := by
    intro a σ p h5 h6 h7 h8 x hx
    rcases hx with hx | hx
    · rw [h6]; beta_reduce; rw [hs0 x (by omega), stp_lt (by omega)]; rfl
    · have := h8 x; rw [h7 x hx] at this; omega
  rw [key _ (tL q (bd l) (bd l') s m n i) ?_ ?_, key _ (tR q (bd l) s m n i) ?_ ?_, hsum]
  · -- the second sum
    intro p hp hp'
    by_cases h5 : Maya.sig l.maya i p = -1
    · have h6 : Maya.sig l.maya i p ≠ 0 := by rw [h5]; decide
      have h7 := hleft l (fun x hx => h1 x (by omega)) h6
      have h8 := bd_turn h6
      rw [h5] at h8
      have h9 := hh p (turn p l) l' h7 fun x => by rw [h8]; ring
      obtain ⟨g1, g2, g3⟩ := Maya.sig_eq_neg_one_iff.1 h5
      have g4 : bd l p = 0 := by rw [bd, g2]; rfl
      have g5 : bd l (p + 1) = 1 := by rw [bd, g3]; rfl
      have g6 : ∀ x, bd (turn p l) x - (s x + stp e p x) = bd l x - s x - stp e (p + e) x :=
        fun x => by rw [h8, stp_add he]; ring
      rw [if_pos h5]
      by_cases hV : Val e (bd l) s p (p + e)
      · have hV' : Ok (bd (turn p l)) fun x => s x + stp e p x := fun x => by
          rw [g6]; exact hV x
        rw [tR_pos ⟨g1, g4, g5, hV⟩, rib_pos q h9 hV', cross_eq (hok h7 rfl (fun x hx => by
          rw [h8, h2 x (by omega), if_neg (by omega), if_neg (by omega)]; rfl) hV'), hne, mul_comm]
        simp_rw [g6]; rfl
      · rw [tR_neg fun h => hV h.2.2.2, rib_neg q h9 fun h => hV fun x => by
          rw [← g6]; exact h x, mul_zero]
    · rw [if_neg h5, tR_neg]
      rintro ⟨g1, g2, g3, -⟩
      refine h5 ?_
      rw [sig_eq_sg, sg, if_pos g1, g2, g3]; rfl
  · intro p hp hp'
    refine if_neg fun h5 => ?_
    rw [sig_eq_sg, sg, h2 p (by omega), h2 (p + 1) (by omega)] at h5
    split_ifs at h5; all_goals exact absurd h5 (by decide)
  · -- the first sum
    intro p hp hp'
    by_cases h5 : Maya.sig l'.maya i p = 1
    · have h6 : Maya.sig l'.maya i p ≠ 0 := by rw [h5]; decide
      have h7 := hleft l' (fun x hx => h3 x (by omega)) h6
      have h8 := bd_turn h6
      rw [h5] at h8
      have h9 := hh p l (turn p l') h7 fun x => by rw [h8]; ring
      obtain ⟨g1, g2, g3⟩ := Maya.sig_eq_one_iff.1 h5
      have g4 : bd l' p = 1 := by rw [bd, g2]; rfl
      have g5 : bd l' (p + 1) = 0 := by rw [bd, g3]; rfl
      have g6 : ∀ x, bd l x - (s x + stp e p x) = bd l x - s x - stp e p x := fun x => by ring
      have g7 : part (Maya.sig (turn p l').maya i) (p + 1) n' = part (sg i (bd l')) (p + 1) n' :=
        part_congr fun x hx _ => ((signs (by omega : e ≠ 1)).sys i).flip_other h6 (by omega)
      rw [if_pos h5, g7]
      by_cases hV : Val e (bd l) s p p
      · have hV' : Ok (bd l) fun x => s x + stp e p x := fun x => by rw [g6]; exact hV x
        rw [tL_pos ⟨g1, g4, g5, hV⟩, rib_pos q h9 hV',
          cross_eq (hok h7 rfl (fun x hx => h2 x (by omega)) hV'), hne]
        simp_rw [g6]; rfl
      · rw [tL_neg fun h => hV h.2.2.2, rib_neg q h9 fun h => hV fun x => by
          rw [← g6]; exact h x, zero_mul]
    · rw [if_neg h5, tL_neg]
      rintro ⟨g1, g2, g3, -⟩
      refine h5 ?_
      rw [sig_eq_sg, sg, if_pos g1, g2, g3]; rfl
  · intro p hp hp'
    refine if_neg fun h5 => ?_
    rw [sig_eq_sg, sg, h4 p (by omega), h4 (p + 1) (by omega)] at h5
    split_ifs at h5 <;> exact absurd h5 (by decide)

/-! ### The number of nodes -/

omit [CommRing R] in
theorem size_eq (l : Rows) {n n' : ℕ} (h : l.len n = 0) (h' : n ≤ n') : l.size n' = l.size n := by
  refine (sum_subset (range_subset_range.2 h') fun j _ hj => ?_).symm
  have h1 := l.anti (not_lt.1 fun h2 => hj (mem_range.2 h2))
  omega

/-- The number of nodes. -/
def nodes (l : Rows) : ℕ := l.size (Nat.find l.fin)

theorem nodes_eq (l : Rows) {n : ℕ} (h : l.len n = 0) : l.nodes = l.size n :=
  (size_eq l (Nat.find_spec l.fin) (Nat.find_min' l.fin h)).symm

theorem len_of_le (l : Rows) {j k : ℕ} (h : l.len j = 0) (hk : j ≤ k) : l.len k = 0 :=
  Nat.le_zero.1 (h ▸ l.anti hk)

/-- Two partitions vanish from a common row on. -/
theorem exists_common (l l' : Rows) (n₀ : ℕ) : ∃ n, n₀ ≤ n ∧ l.len n = 0 ∧ l'.len n = 0 := by
  obtain ⟨n, hn⟩ := l.fin
  obtain ⟨n', hn'⟩ := l'.fin
  exact ⟨n₀ + n + n', by omega, len_of_le l hn (by omega), len_of_le l' hn' (by omega)⟩

theorem Adds.nodes {l l' : Rows} {j : ℕ} (h : Adds l j l') : l'.nodes = l.nodes + 1 := by
  obtain ⟨n, h1, h2, h3⟩ := exists_common l l' (j + 1)
  rw [nodes_eq l h2, nodes_eq l' h3, size, size, ← sum_erase_add _ _ (mem_range.2 h1),
    ← sum_erase_add _ l.len (mem_range.2 h1), h.1, add_assoc]
  congr 1
  exact sum_congr rfl fun k hk => h.2 k (mem_erase.1 hk).1

theorem nodes_moves {l l' : Rows} {p : ℤ} (h : Maya.Moves l.maya l'.maya p) :
    l'.nodes = l.nodes + 1 := by
  obtain ⟨j, l'', rfl, h1, h2⟩ := exists_adds h
  obtain rfl := maya_injective h2
  exact h1.nodes

theorem nodes_turn {l : Rows} {i : ZMod e} {p : ℤ} (h : Maya.sig l.maya i p = 1) :
    (turn p l).nodes = l.nodes + 1 := by
  obtain ⟨-, ⟨-, h3⟩ | ⟨h2, -⟩⟩ := sig_cases (i := i) (l := l) (p := p) (by rw [h]; decide)
  · exact nodes_moves h3
  · rw [h] at h2; exact absurd h2 (by decide)

theorem nodes_turn' {l : Rows} {i : ZMod e} {p : ℤ} (h : Maya.sig l.maya i p = -1) :
    (turn p l).nodes + 1 = l.nodes := by
  obtain ⟨-, ⟨h2, -⟩ | ⟨-, h3⟩⟩ := sig_cases (i := i) (l := l) (p := p) (by rw [h]; decide)
  · rw [h] at h2; exact absurd h2 (by decide)
  · exact (nodes_moves h3).symm

/-- There are finitely many partitions with a given number of nodes. -/
theorem finite_nodes (K : ℕ) : {l : Rows | l.nodes = K}.Finite := by
  have key : ∀ l : Rows, l.nodes = K → (∀ j, l.len j ≤ K) ∧ l.len K = 0 := by
    intro l hl
    have hs : ∀ n, l.len n = 0 → l.size n = K := fun n hn => by rw [← nodes_eq l hn, hl]
    obtain ⟨n, hn⟩ := l.fin
    refine ⟨fun j => ?_, ?_⟩
    · rw [← hs (n + j + 1) (len_of_le l hn (by omega))]
      exact single_le_sum (f := l.len) (fun _ _ => Nat.zero_le _) (mem_range.2 (by omega))
    · by_contra h0
      have h1 : ∑ _j ∈ range (K + 1), 1 ≤ ∑ j ∈ range (K + 1), l.len j :=
        sum_le_sum fun j hj => by
          have := l.anti (Nat.lt_succ_iff.1 (mem_range.1 hj)); omega
      have h2 : ∑ j ∈ range (K + 1), l.len j ≤ l.size (n + K + 1) :=
        sum_le_sum_of_subset (range_subset_range.2 (by omega))
      rw [hs (n + K + 1) (len_of_le l hn (by omega))] at h2
      simp at h1; omega
  refine Set.Finite.of_injOn (f := fun (l : Rows) (j : _root_.Fin K) => l.len j)
    (t := Set.pi Set.univ fun _ => Set.Iic K) (fun l hl j _ => (key l hl).1 j) ?_
    (Set.Finite.pi fun _ => Set.finite_Iic K)
  intro l hl l' hl' h
  refine ext fun j => ?_
  by_cases hj : j < K
  · exact congrFun h ⟨j, hj⟩
  · rw [len_of_le l (key l hl).2 (not_lt.1 hj), len_of_le l' (key l' hl').2 (not_lt.1 hj)]

/-- The partitions with a given number of nodes. -/
def ofNodes (K : ℕ) : Finset Rows := (finite_nodes K).toFinset

theorem mem_ofNodes {K : ℕ} {l : Rows} : l ∈ ofNodes K ↔ l.nodes = K := by
  rw [ofNodes, Set.Finite.mem_toFinset]; rfl

theorem exists_supp_finset {T : Set Rows} (hT : T.Finite) :
    ∃ m n, ∀ m' n' : ℤ, m' ≤ m → n ≤ n' → ∀ l ∈ T, ∀ i : ZMod e, Supp (Maya.sig l.maya i) m' n' :=
        by
  induction T, hT using Set.Finite.induction_on with
  | empty => exact ⟨0, 0, fun _ _ _ _ l hl => absurd hl (Set.notMem_empty l)⟩
  | @insert l T _ _ ih =>
    obtain ⟨m, n, h⟩ := ih
    obtain ⟨m₁, n₁, h₁⟩ := exists_supp (e := e) l
    refine ⟨min m m₁, max n n₁, fun m' n' hm hn l' hl' i => ?_⟩
    rcases hl' with rfl | hl'
    · exact (h₁ i).mono (by omega) (by omega)
    · exact h m' n' (by omega) (by omega) l' hl' i

/-! ### The operators -/

/-- The sum of the partitions that arise when `k` beads move by `e` places, with coefficients. -/
def ribbon (e k : ℕ) : (Rows →₀ R) →ₗ[R] (Rows →₀ R) :=
  Finsupp.lsum ℕ fun l => LinearMap.toSpanSingleton R _
    (∑ l' ∈ ofNodes (l.nodes + k * e), rib q e l l' • Finsupp.single l' 1)

theorem ribbon_single (k : ℕ) (l : Rows) : ribbon q e k (Finsupp.single l (1 : R)) =
    ∑ l' ∈ ofNodes (l.nodes + k * e), rib q e l l' • Finsupp.single l' 1 := by
  rw [ribbon, Finsupp.lsum_single, LinearMap.toSpanSingleton_apply, one_smul]

theorem sum_smul_single_apply {T : Finset Rows} (f : Rows → R) (l : Rows) (hf : l ∉ T → f l = 0) :
    (∑ l' ∈ T, f l' • Finsupp.single l' (1 : R)) l = f l := by
  rw [Finsupp.finset_sum_apply]
  by_cases h : l ∈ T
  · rw [sum_eq_single l, Finsupp.smul_apply, Finsupp.single_eq_same, smul_eq_mul, mul_one]
    · intro l' _ hne; rw [Finsupp.smul_apply, Finsupp.single_eq_of_ne hne.symm, smul_zero]
    · exact fun h' => absurd h h'
  · rw [hf h]
    refine sum_eq_zero fun l' hl' => ?_
    rw [Finsupp.smul_apply, Finsupp.single_eq_of_ne (fun h' => h (by rwa [h'])), smul_zero]

/-- **The ribbon operators commute with all `E i`.** -/
theorem ribbon_E (he : 2 ≤ e) (he' : e ≠ 1) (k : ℕ) (i : ZMod e) (x : Rows →₀ R) :
    (signs he').E q (fun _ => 1) i (ribbon q e k x) =
      ribbon q e k ((signs he').E q (fun _ => 1) i x) := by
  suffices h : (signs he').E q (fun _ => 1) i ∘ₗ ribbon q e k =
      ribbon q e k ∘ₗ (signs he').E q (fun _ => 1) i from LinearMap.congr_fun h x
  refine eq_all fun l => Finsupp.ext fun N => ?_
  set T := ofNodes (l.nodes + k * e) with hT
  obtain ⟨m₁, n₁, h₁⟩ := rib_comm q he i l N
  obtain ⟨m₂, n₂, h₂⟩ := exists_supp_finset (e := e) (T.finite_toSet.insert l)
  have h3 := h₁ (min m₁ m₂) (max n₁ n₂) (min_le_left _ _) (le_max_left _ _)
  have h4 := fun a ha => h₂ (min m₁ m₂) (max n₁ n₂) (min_le_right _ _) (le_max_right _ _) a ha i
  generalize min m₁ m₂ = m at h3 h4
  generalize max n₁ n₂ = n at h3 h4
  have hE : ∀ a ∈ insert l (T : Set Rows), (signs he').E q (fun _ => 1) i (Finsupp.single a
      (1 : R)) =
      ∑ p ∈ Ico m n, (if Maya.sig a.maya i p = -1 then pw q (-part (Maya.sig a.maya i) (p + 1) n)
        else 0) • Finsupp.single (turn p a) 1 := fun a ha => by
    have h5 := opE_eq (q ^ 1) ((signs he').fin i) (m := m) (n := n)
      (Finsupp.single_mem_supported R (1 : R) (show a ∈ {s | Supp _ m n} from h4 a ha))
    rw [SignSystem.E, h5, raise_single, pow_one]; rfl
  rw [LinearMap.comp_apply, LinearMap.comp_apply, ribbon_single, map_sum, hE l (Set.mem_insert _ _),
    map_sum, Finsupp.finset_sum_apply, Finsupp.finset_sum_apply]
  have hL : ∀ P ∈ T, ((signs he').E q (fun _ => 1) i (rib q e l P • Finsupp.single P (1 : R))) N =
      ∑ p ∈ Ico m n, rib q e l P * ((if Maya.sig P.maya i p = -1 then
        pw q (-part (Maya.sig P.maya i) (p + 1) n) else 0) *
          Finsupp.single (turn p P) (1 : R) N) := fun P hP => by
    rw [map_smul, hE P (Set.mem_insert_of_mem _ hP), Finsupp.smul_apply, Finsupp.finset_sum_apply,
      smul_sum]
    exact sum_congr rfl fun p _ => by rw [Finsupp.smul_apply, smul_eq_mul, smul_eq_mul]
  rw [sum_congr rfl hL, sum_comm]
  have hw : ∀ (a : Rows) (p : ℤ), Maya.sig a.maya i p ≠ 0 → turn p (turn p a) = a := fun a p h =>
    ((signs he').sys i).flip_flip h
  have hw' : ∀ (a : Rows) (p : ℤ), Maya.sig a.maya i p ≠ 0 →
      Maya.sig (turn p a).maya i p = -Maya.sig a.maya i p := fun a p h =>
    ((signs he').sys i).flip_self h
  -- the terms on both sides, for a fixed place
  have h5 : ∀ p ∈ Ico m n, (∑ P ∈ T, rib q e l P * ((if Maya.sig P.maya i p = -1 then
        pw q (-part (Maya.sig P.maya i) (p + 1) n) else 0) *
          Finsupp.single (turn p P) (1 : R) N)) =
      if N.nodes + 1 = l.nodes + k * e then (if Maya.sig N.maya i p = 1 then rib q e l (turn p N) *
        pw q (-part (Maya.sig (turn p N).maya i) (p + 1) n) else 0) else 0 := fun p _ => by
    by_cases h6 : Maya.sig N.maya i p = 1
    · have h7 := nodes_turn h6
      have h8 : Maya.sig (turn p N).maya i p = -1 := by rw [hw' N p (by omega), h6]
      have h9 : ∀ P ∈ T, P ≠ turn p N → rib q e l P * ((if Maya.sig P.maya i p = -1 then
          pw q (-part (Maya.sig P.maya i) (p + 1) n) else 0) *
            Finsupp.single (turn p P) (1 : R) N) = 0 := fun P _ hne => by
        by_cases h10 : Maya.sig P.maya i p = -1
        · rw [Finsupp.single_eq_of_ne, mul_zero, mul_zero]
          rintro rfl
          exact hne (hw P p (by omega)).symm
        · rw [if_neg h10, zero_mul, mul_zero]
      by_cases h11 : turn p N ∈ T
      · rw [sum_eq_single_of_mem _ h11 h9, if_pos h8, hw N p (by omega), Finsupp.single_eq_same,
          mul_one, if_pos h6, if_pos (by rw [← h7]; exact mem_ofNodes.1 h11)]
      · rw [sum_eq_zero fun P hP => h9 P hP fun h => h11 (h ▸ hP),
          if_neg fun h => h11 (mem_ofNodes.2 (h7.trans h))]
    · rw [if_neg h6, ite_self]
      refine sum_eq_zero fun P _ => ?_
      by_cases h10 : Maya.sig P.maya i p = -1
      · rw [Finsupp.single_eq_of_ne, mul_zero, mul_zero]
        rintro rfl
        exact h6 (by rw [hw' P p (by omega), h10]; rfl)
      · rw [if_neg h10, zero_mul, mul_zero]
  have h6 : ∀ p ∈ Ico m n, (ribbon q e k ((if Maya.sig l.maya i p = -1 then
      pw q (-part (Maya.sig l.maya i) (p + 1) n) else 0) • Finsupp.single (turn p l) (1 : R))) N =
      if N.nodes + 1 = l.nodes + k * e then (if Maya.sig l.maya i p = -1 then
        pw q (-part (Maya.sig l.maya i) (p + 1) n) * rib q e (turn p l) N else 0) else 0 :=
    fun p _ => by
      by_cases h7 : Maya.sig l.maya i p = -1
      · have h8 := nodes_turn' h7
        rw [if_pos h7, if_pos h7, map_smul, ribbon_single, Finsupp.smul_apply, smul_eq_mul]
        by_cases h9 : N.nodes + 1 = l.nodes + k * e
        · rw [if_pos h9, sum_smul_single_apply _ _ fun h => absurd (mem_ofNodes.2 (by omega)) h]
        · rw [if_neg h9, Finsupp.finset_sum_apply, sum_eq_zero, mul_zero]
          intro P hP
          rw [Finsupp.smul_apply, Finsupp.single_eq_of_ne, smul_zero]
          rintro rfl
          have := mem_ofNodes.1 hP
          omega
      · rw [if_neg h7, if_neg h7, zero_smul, map_zero, ite_self]; rfl
  rw [sum_congr rfl h5, sum_congr rfl h6]
  by_cases h7 : N.nodes + 1 = l.nodes + k * e
  · simp_rw [if_pos h7]; exact h3
  · simp_rw [if_neg h7]

end

end MisraMiwa.Rows
