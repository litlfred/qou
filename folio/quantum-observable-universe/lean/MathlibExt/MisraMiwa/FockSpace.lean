import MathlibExt.MisraMiwa.SignCrystal
import MathlibExt.MisraMiwa.Diagram

/-!
# The Fock space of partitions and its crystal base

Let `e ≠ 1` and `i ∈ ℤ/e` (`e = 0` gives `ℤ`). The partitions are a sign system: the place `p` of a
partition carries, for `i ≡ p`, the sign `1` if a node can be added on the diagonal `p` and `-1` if
a node can be removed there. The free module over the partitions, with the operators `E i`, `F i` of
this system, is the Fock space of level one. The weight of a partition is `Λ₀ - ∑ c_j α_j`, where
`c_j` is the number of nodes of residue `j`; it is kept as the pair `(1, c)`.

* `Rows.fock_isCrystalBase`: **the partitions are a crystal base of the Fock space**, over every
  commutative ring `R` with a unit `q` in the Jacobson radical of a subring `A`.
* `Rows.fock_low_iff`: `f̃ i` adds the good node of residue `i`.

With `Rows.reach_iff`, the component of the empty partition consists of the restricted partitions.

-- Ref: [misra-miwa1990] K. C. Misra, T. Miwa, Crystal base for the basic representation of
--   U_q(sl^(n)), Comm. Math. Phys. 134 (1990)
-/

set_option autoImplicit false

universe v

namespace MisraMiwa

open Finset QuantumStrings

theorem part_window {w : ℤ → ℤ} {m n m' n' : ℤ} (h : Supp w m n) (hm : m' ≤ m) (hn : n ≤ n') :
    part w m' n' = part w m n := by
  rw [← part_add w hm (h.le.trans hn), ← part_add w h.le hn, part_eq_zero fun x _ hx => h.left x hx,
    part_eq_zero (a := n) fun x hx _ => h.right x hx, zero_add, add_zero]

namespace Rows

variable {e : ℕ}

/-- The partition with a node added or removed on the diagonal `p`, if this is possible. -/
noncomputable def turn (p : ℤ) (l : Rows) : Rows :=
  if h : l.maya.bead p = true ∧ l.maya.bead (p + 1) = false then
    (exists_adds (Maya.exists_moves h.1 h.2).choose_spec).choose_spec.choose
  else if h : l.maya.bead p = false ∧ l.maya.bead (p + 1) = true then
    (exists_adds' (Maya.exists_moves' h.1 h.2).choose_spec).choose_spec.choose
  else l

theorem moves_turn {p : ℤ} {l : Rows} (h1 : l.maya.bead p = true)
    (h2 : l.maya.bead (p + 1) = false) : Maya.Moves l.maya (turn p l).maya p := by
  have h := (exists_adds (Maya.exists_moves h1 h2).choose_spec).choose_spec.choose_spec
  rw [turn, dif_pos ⟨h1, h2⟩, h.2.2]
  exact (Maya.exists_moves h1 h2).choose_spec

theorem turn_moves {p : ℤ} {l : Rows} (h1 : l.maya.bead p = false)
    (h2 : l.maya.bead (p + 1) = true) : Maya.Moves (turn p l).maya l.maya p := by
  have h := (exists_adds' (Maya.exists_moves' h1 h2).choose_spec).choose_spec.choose_spec
  rw [turn, dif_neg (by simp [h1]), dif_pos ⟨h1, h2⟩, h.2.2]
  exact (Maya.exists_moves' h1 h2).choose_spec

theorem sig_cases {l : Rows} {i : ZMod e} {p : ℤ} (h : Maya.sig l.maya i p ≠ 0) :
    (p : ZMod e) = i ∧ ((Maya.sig l.maya i p = 1 ∧ Maya.Moves l.maya (turn p l).maya p) ∨
      (Maya.sig l.maya i p = -1 ∧ Maya.Moves (turn p l).maya l.maya p)) := by
  have h1 := Maya.sig_le l.maya i p
  have h2 := Maya.le_sig l.maya i p
  rcases (by omega : Maya.sig l.maya i p = 1 ∨ Maya.sig l.maya i p = -1) with h3 | h3
  · obtain ⟨h4, h5, h6⟩ := Maya.sig_eq_one_iff.1 h3
    exact ⟨h4, .inl ⟨h3, moves_turn h5 h6⟩⟩
  · obtain ⟨h4, h5, h6⟩ := Maya.sig_eq_neg_one_iff.1 h3
    exact ⟨h4, .inr ⟨h3, turn_moves h5 h6⟩⟩

theorem bead_turn {l : Rows} {i : ZMod e} {p : ℤ} (h : Maya.sig l.maya i p ≠ 0) (x : ℤ) :
    (turn p l).maya.bead x = l.maya.bead (if x = p then p + 1 else if x = p + 1 then p else x) := by
  obtain ⟨-, ⟨-, h⟩ | ⟨-, h⟩⟩ := sig_cases h
  · split_ifs with h1 h2
    · rw [h1, h.h1', h.h2]
    · rw [h2, h.h2', h.h1]
    · exact (h.other x h1 h2).symm
  · split_ifs with h1 h2
    · rw [h1, h.h1, h.h2']
    · rw [h2, h.h2, h.h1']
    · exact h.other x h1 h2

/-- The number of nodes of each residue, as a sum over `n` rows. -/
noncomputable def cont (e : ℕ) (l : Rows) (n : ℕ) : ZMod e →₀ ℤ :=
  ∑ j ∈ range n, ∑ c ∈ range (l.len j), Finsupp.single ((c - j : ℤ) : ZMod e) 1

theorem cont_eq (l : Rows) {n n' : ℕ} (h : l.len n = 0) (h' : n ≤ n') :
    cont e l n' = cont e l n := by
  refine (sum_subset (range_subset_range.2 h') fun j _ hj => ?_).symm
  have h1 := l.anti (not_lt.1 fun h2 => hj (mem_range.2 h2))
  rw [show l.len j = 0 by omega, range_zero, sum_empty]

theorem Adds.cont {l l' : Rows} {j n : ℕ} (h : Adds l j l') (hj : j < n) :
    Rows.cont e l' n = Rows.cont e l n + Finsupp.single ((l.pos j : ℤ) : ZMod e) 1 := by
  rw [Rows.cont, Rows.cont, ← sum_erase_add _ _ (mem_range.2 hj),
    ← sum_erase_add _ (fun j => ∑ c ∈ range (l.len j), _) (mem_range.2 hj), h.1, sum_range_succ,
    add_assoc]
  congr 1
  exact sum_congr rfl fun k hk => by rw [h.2 k (mem_erase.1 hk).1]

/-- The number of nodes of each residue. -/
noncomputable def content (e : ℕ) (l : Rows) : ZMod e →₀ ℤ := cont e l (Nat.find l.fin)

theorem content_eq (l : Rows) {n : ℕ} (h : l.len n = 0) : content e l = cont e l n :=
  (cont_eq l (Nat.find_spec l.fin) (Nat.find_min' l.fin h)).symm

theorem Adds.content {l l' : Rows} {j : ℕ} (h : Adds l j l') :
    Rows.content e l' = Rows.content e l + Finsupp.single ((l.pos j : ℤ) : ZMod e) 1 := by
  obtain ⟨n, hn⟩ := l.fin
  obtain ⟨n', hn'⟩ := l'.fin
  have h1 := l.anti (show n ≤ n + n' + j + 1 by omega)
  have h2 := l'.anti (show n' ≤ n + n' + j + 1 by omega)
  rw [content_eq l (n := n + n' + j + 1) (by omega), content_eq l' (n := n + n' + j + 1) (by omega),
    h.cont (by omega)]

theorem content_moves {l l' : Rows} {p : ℤ} (h : Maya.Moves l.maya l'.maya p) :
    content e l' = content e l + Finsupp.single (p : ZMod e) 1 := by
  obtain ⟨j, l'', rfl, h1, h2⟩ := exists_adds h
  obtain rfl := maya_injective h2
  exact h1.content

/-- `Λ₀ - ∑ c_j α_j`, kept as `(1, c)`. -/
abbrev Wt (e : ℕ) : Type := ℤ × (ZMod e →₀ ℤ)

/-- The coroot `h i`, with `⟨h i, Λ₀⟩ = δ_{i0}` and `⟨h i, α_j⟩ = a_{ij}`. -/
noncomputable def coroot (i : ZMod e) : Wt e →+ ℤ :=
  (AddMonoidHom.mulRight (if (0 : ZMod e) = i then 1 else 0)).comp (AddMonoidHom.fst _ _) -
    (Finsupp.liftAddHom fun j => AddMonoidHom.mulRight (cartan i j)).comp (AddMonoidHom.snd _ _)

theorem coroot_apply (i : ZMod e) (k : ℤ) (c : ZMod e →₀ ℤ) :
    coroot i (k, c) = k * (if (0 : ZMod e) = i then 1 else 0) - c.sum fun j a => a * cartan i j :=
  rfl

theorem cartan_self (he : e ≠ 1) (i : ZMod e) : cartan i i = 2 := by
  have : Fact (1 < e) ∨ e = 0 := by
    rcases Nat.eq_zero_or_pos e with h | h
    · exact .inr h
    · exact .inl ⟨by omega⟩
  have h1 : (1 : ZMod e) ≠ 0 := by
    have := Maya.cast_ne (e := e) he (x := 1) (y := 0) (.inl rfl)
    simpa using this
  rw [cartan, if_pos rfl, if_neg, if_neg]
  · rfl
  · intro h; exact h1 (by linear_combination h)
  · intro h; exact h1 (by linear_combination -h)

/-- **The sign system of the partitions.** -/
noncomputable def signs (he : e ≠ 1) : SignSystem Rows (ZMod e) (Wt e) where
  sys i :=
    { w := fun l => Maya.sig l.maya i
      flip := turn
      wt := fun l => (1, content e l)
      α := (0, -Finsupp.single i 1)
      val := fun l x => by
        have h1 := Maya.sig_le l.maya i x
        have h2 := Maya.le_sig l.maya i x
        omega
      flip_self := fun {l p} h => by
        obtain ⟨h1, ⟨h2, h3⟩ | ⟨h2, h3⟩⟩ := sig_cases h
        · rw [h2, Maya.sig_eq_neg_one_iff.2 ⟨h1, h3.h1', h3.h2'⟩]
        · rw [h2, Maya.sig_eq_one_iff.2 ⟨h1, h3.h1, h3.h2⟩]; rfl
      flip_other := fun {l p x} h hx => by
        obtain ⟨h1, ⟨-, h3⟩ | ⟨-, h3⟩⟩ := sig_cases h
        · exact (h3.sig_eq he h1 hx).symm
        · exact h3.sig_eq he h1 hx
      flip_flip := fun {l p} h => by
        obtain ⟨h1, ⟨h2, h3⟩ | ⟨h2, h3⟩⟩ := sig_cases h
        · exact maya_injective ((turn_moves h3.h1' h3.h2').unique_left h3)
        · exact maya_injective ((moves_turn h3.h1 h3.h2).unique h3)
      flip_comm := fun {l p p'} hp h h' => by
        have h1 := (sig_cases h).1
        have h1' := (sig_cases h').1
        have h2 : p' ≠ p + 1 := fun h2 => Maya.cast_ne he (.inl h2) (h1'.trans h1.symm)
        have h2' : p ≠ p' + 1 := fun h2 => Maya.cast_ne he (.inl h2) (h1.trans h1'.symm)
        have h3 : ∀ {p p' : ℤ}, p ≠ p' → Maya.sig l.maya i p ≠ 0 → Maya.sig l.maya i p' ≠ 0 →
            Maya.sig (turn p' l).maya i p ≠ 0 := fun hp h h' => by
          obtain ⟨h1, ⟨-, h3⟩ | ⟨-, h3⟩⟩ := sig_cases h'
          · rwa [← h3.sig_eq he h1 hp]
          · rwa [h3.sig_eq he h1 hp]
        refine maya_injective (Maya.ext fun x => ?_)
        rw [bead_turn (h3 hp h h'), bead_turn h', bead_turn (h3 hp.symm h' h), bead_turn h]
        congr 1
        split_ifs <;> omega
      wt_flip := fun {l p} h => by
        obtain ⟨h1, ⟨h2, h3⟩ | ⟨h2, h3⟩⟩ := sig_cases h
        · rw [h2, content_moves (e := e) h3, h1]
          ext <;> simp
        · rw [h2, content_moves (e := e) h3, h1]
          ext <;> simp }
  wt l := (1, content e l)
  h := coroot
  wt_eq _ := rfl
  cartan i := by
    show coroot i (0, -Finsupp.single i 1) = 2
    rw [coroot_apply, ← Finsupp.single_neg, Finsupp.sum_single_index (by simp), cartan_self he]
    ring
  supp i l := by
    obtain ⟨m, n, h⟩ := exists_supp (e := e) l
    obtain ⟨k, hk⟩ := l.fin
    have hk' : l.len (k + m.natAbs) = 0 := Nat.le_zero.1 (hk ▸ l.anti (Nat.le_add_right _ _))
    have h1 : -((k + m.natAbs : ℕ) : ℤ) ≤ m := by omega
    have h2 : n ≤ max n (l.len 0 + 1) := le_max_left _ _
    refine ⟨m, n, h i, ?_⟩
    show part _ m n = coroot i (1, content e l)
    rw [← part_window (h i) h1 h2, total_eq l i hk' (by omega), coroot_apply, one_mul,
      content_eq l hk', cont, ← Finsupp.sum_finset_sum_index (by simp) (by intros; ring)]
    congr 1
    refine sum_congr rfl fun j _ => ?_
    rw [← Finsupp.sum_finset_sum_index (by simp) (by intros; ring)]
    exact sum_congr rfl fun c _ => by rw [Finsupp.sum_single_index (by simp), one_mul]

/-- **The operator `f̃ i` adds the good node** of residue `i`. -/
theorem fock_low_iff (he : e ≠ 1) {i : ZMod e} {l l' : Rows} :
    ((signs he).sys i).Low l l' ↔ Low l i l' := by
  rw [← low_maya_iff]
  constructor
  · rintro ⟨p, hp, rfl⟩
    have h1 := Maya.sig_eq_one_iff.1 hp.val
    exact ⟨p, moves_turn h1.2.1 h1.2.2, hp⟩
  · rintro ⟨p, h, hp⟩
    exact ⟨p, hp, maya_injective (h.unique (moves_turn h.h1 h.h2))⟩

/-- The sum of the numbers of nodes of all residues. -/
theorem degree_content (l : Rows) {n : ℕ} (h : l.len n = 0) :
    (content e l).sum (fun _ a => a) = l.size n := by
  rw [content_eq l h, cont, ← Finsupp.sum_finset_sum_index (by simp) (by simp), size, Nat.cast_sum]
  refine sum_congr rfl fun j _ => ?_
  rw [← Finsupp.sum_finset_sum_index (by simp) (by simp)]
  simp

/-- Each weight occurs finitely often. -/
theorem finite_wt (he : e ≠ 1) (μ : Wt e) : {l | (signs he).wt l = μ}.Finite := by
  set K := (μ.2.sum fun _ a => a).toNat with hK
  have key : ∀ l : Rows, (signs he).wt l = μ → (∀ j, l.len j ≤ K) ∧ l.len K = 0 := by
    intro l hl
    have hs : ∀ n, l.len n = 0 → l.size n = K := fun n hn => by
      have h1 := degree_content (e := e) l hn
      rw [show content e l = μ.2 from congrArg Prod.snd hl] at h1
      omega
    obtain ⟨n, hn⟩ := l.fin
    have hle : ∀ j, l.len j ≤ K := fun j => by
      rw [← hs (n + j + 1) (Nat.le_zero.1 (hn ▸ l.anti (by omega)))]
      exact single_le_sum (f := l.len) (fun _ _ => Nat.zero_le _) (mem_range.2 (by omega))
    refine ⟨hle, ?_⟩
    by_contra h0
    have h1 : ∑ _j ∈ range (K + 1), 1 ≤ ∑ j ∈ range (K + 1), l.len j := sum_le_sum fun j hj => by
      have := l.anti (Nat.lt_succ_iff.1 (mem_range.1 hj)); omega
    have h2 : ∑ j ∈ range (K + 1), l.len j ≤ l.size (n + K + 1) :=
      sum_le_sum_of_subset (range_subset_range.2 (by omega))
    rw [hs (n + K + 1) (Nat.le_zero.1 (hn ▸ l.anti (by omega)))] at h2
    simp at h1; omega
  refine Set.Finite.of_injOn (f := fun (l : Rows) (j : _root_.Fin K) => l.len j)
    (t := Set.pi Set.univ fun _ => Set.Iic K) (fun l hl j _ => (key l hl).1 j) ?_
    (Set.Finite.pi fun _ => Set.finite_Iic K)
  intro l hl l' hl' h
  refine ext fun j => ?_
  by_cases hj : j < K
  · exact congrFun h ⟨j, hj⟩
  · have h1 := l.anti (not_lt.1 hj)
    have h2 := l'.anti (not_lt.1 hj)
    rw [(key l hl).2] at h1
    rw [(key l' hl').2] at h2
    omega

variable {R : Type v} [CommRing R] {q : Rˣ} {A : Subring R} {t : A}

/-- The Fock space is an integrable module. -/
theorem fock_integrable (he : e ≠ 1) (hu : ∀ _ : ZMod e, Sl2.Units' (q ^ 1)) :
    Integrable q (fun _ => 1) (signs he).α (signs he).h ((signs he).V R) ((signs he).E q fun _ => 1)
      ((signs he).F q fun _ => 1) := (signs he).integrable q _ hu

/-- **The partitions are a crystal base of the Fock space.** `A` is a subring of `R`, and
`q = t ∈ A` lies in the Jacobson radical of `A`, for example `R = ℚ(q)` and `A` the ring of rational
functions without a pole at `0`. -/
theorem fock_isCrystalBase (he : e ≠ 1) (ht : (t : R) = q)
    (hr : t ∈ Ideal.jacobson (⊥ : Ideal A)) :
    IsCrystalBase (fock_integrable he fun _ => SignSystem.units' ht hr le_rfl) (signs he).isInternal
      A t (SignSystem.L Rows A) (SignSystem.classes Rows t) :=
  (signs he).isCrystalBase ht (fun _ => le_rfl) (fun _ => SignSystem.units' ht hr le_rfl) hr
    (finite_wt he)

/-- `f̃ i l ≡ l'` modulo `t` when `l'` arises from `l` by adding the good node of residue `i`, and
`f̃ i l ≡ 0` when there is no such node. -/
theorem fock_fT (he : e ≠ 1) (ht : (t : R) = q) (hr : t ∈ Ideal.jacobson (⊥ : Ideal A))
    (i : ZMod e) (l : Rows) :
    let f := (fock_integrable he fun _ => SignSystem.units' ht hr le_rfl).fT (signs he).isInternal i
    (∃ l', Low l i l' ∧ f (Finsupp.single l 1) - Finsupp.single l' 1 ∈ tL t (SignSystem.L Rows A)) ∨
      (∀ l', ¬ Low l i l') ∧ f (Finsupp.single l 1) ∈ tL t (SignSystem.L Rows A) := by
  have h := (signs he).fT_next (q := q) ht (fun _ => le_rfl)
    (fun _ => SignSystem.units' ht hr le_rfl) hr (finite_wt he) i (s := l)
    (y := Finsupp.single l 1) (by rw [sub_self]; exact zero_mem _)
  simpa only [SignSystem.IsNext, fock_low_iff] using h

end Rows

end MisraMiwa

