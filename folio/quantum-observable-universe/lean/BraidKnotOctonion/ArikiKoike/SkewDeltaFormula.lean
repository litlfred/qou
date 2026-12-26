import BraidKnotOctonion.ArikiKoike.BorderStrips
import BraidKnotOctonion.ArikiKoike.Characters

/-!
# The scalars of the skew shapes in closed form (Halverson–Ram, Theorem 2.17)

`skewDelta q u k s t` is the sum (2.14) over the standard fillings of the skew shape `t / s`. Let `S` be the
sharp corners, `D` the dull corners, and `cc` the number of connected components of the shape.

* If the shape contains a `2 × 2` block, the sum is zero (`halverson_ram_theorem_2_17_block`).
* If it does not, its components are border strips, and the sum is an explicit product for `k = 0`
  (`halverson_ram_theorem_2_17_zero`), and for `k > 0` the same product times a sum of products of elementary
  symmetric functions of the contents of `D` and complete homogeneous functions of the contents of `S`
  (`halverson_ram_theorem_2_17_pos`).

The parameters are elements of a commutative ring, separated as in `Sep`. The sum over the fillings is the product
over the boxes `sum_wt`; the sum over the first box is a sum of residues.
-/

set_option autoImplicit false

namespace ArikiKoike

open MathlibExt

variable {ι : Type*} [DecidableEq ι] {R : Type*} [CommRing R] {q : Rˣ} {u : ι → Rˣ} {n : ℕ}

/-- The content of a box, as an element of the ring. -/
def cont (q : Rˣ) (u : ι → Rˣ) (b : Box ι) : R := (ct q u b : R)

/-- The scalar `q - q⁻¹`. -/
def qd (q : Rˣ) : R := (q : R) - ((q⁻¹ : Rˣ) : R)

omit [DecidableEq ι] in
theorem adj_cons (l : List (Box ι)) (a : Box ι) :
    adj q u (a :: l) = qd q ^ l.length * (l.map (cont q u)).prod * wt (cont q u) (cont q u a) l := by
  induction l generalizing a with
  | nil => simp [adj, wt]
  | cons b l ih =>
    rw [adj, ih, wt, aa, List.map_cons, List.prod_cons, List.length_cons, pow_succ]
    simp only [cont, qd]
    ring

section Shape

variable {s t : Finset (Box ι)}

theorem unit_cont (S : Sep q u n) (ht : IsLowerSet (t : Set (Box ι))) (hn : t.card ≤ n + 1) :
    ∀ a ∈ t \ s, ∀ b ∈ t \ s, (a.comp = b.comp → a.diag ≠ b.diag) →
      IsUnit (cont q u a - cont q u b) :=
  fun _ ha _ hb => S.unit_sub ht hn (Finset.mem_sdiff.1 ha).1 (Finset.mem_sdiff.1 hb).1

/-- The sum over the fillings as a sum of residues over the sharp corners. -/
theorem skewDelta_eq_sum (S : Sep q u n) (hs : IsLowerSet (s : Set (Box ι)))
    (ht : IsLowerSet (t : Set (Box ι))) (hn : t.card ≤ n + 1) (hne : (t \ s).Nonempty) (k : ℕ) :
    skewDelta q u k s t = qd q ^ ((t \ s).card - 1) * (∏ b ∈ t \ s, cst (cont q u) (t \ s) b) *
      ∑ a ∈ sharp (t \ s), cont q u a ^ k * (∏ b ∈ (t \ s).erase a, cont q u b) *
        ((∏ d ∈ dull (t \ s), (cont q u d - cont q u a)) *
          ∏ b ∈ (sharp (t \ s)).erase a, Ring.inverse (cont q u b - cont q u a)) := by
  have hP := isSkew_sdiff hs ht
  have hX := unit_cont (s := s) S ht hn
  rw [skewDelta, sum_fillings_cons ht hne, Finset.mul_sum]
  refine Finset.sum_congr rfl fun a ha => ?_
  have haP := (Finset.mem_filter.1 ha).1
  have hins : t \ insert a s = (t \ s).erase a := by
    ext b; simp only [Finset.mem_sdiff, Finset.mem_insert, Finset.mem_erase]; tauto
  have h1 : ∀ l ∈ fillings (insert a s) t, delta q u k (a :: l) =
      cont q u a ^ k * (qd q ^ ((t \ s).card - 1) * ∏ b ∈ (t \ s).erase a, cont q u b) *
        wt (cont q u) (cont q u a) l := fun l hl => by
    have hlen := length_of_mem_fillings hl
    obtain ⟨n1, n2, -⟩ := mem_fillings.1 hl
    rw [hins, Finset.card_erase_of_mem haP] at hlen
    rw [delta, adj_cons, hlen, ← hins, ← n2, List.prod_toFinset _ n1]
    change cont q u a ^ k * _ = _
    ring
  rw [Finset.sum_congr rfl h1, ← Finset.mul_sum,
    sum_wt (cont q u) ht (fun x hx y hy => S.unit_sub ht hn hx hy) _ _ (isLowerSet_insert hs ht ha) rfl _
      (fun b hb => unit_of_sharp_erase _ hP hX ha (hins ▸ hb)), hins, prod_erase_fac _ hX ha]
  ring

/-- **Halverson–Ram, Theorem 2.17 (a)**: the scalar of a skew shape with a `2 × 2` block is zero.
Cited result: 9511222v1#theorem:2.17 -/
theorem halverson_ram_theorem_2_17_block (S : Sep q u n) (hs : IsLowerSet (s : Set (Box ι)))
    (ht : IsLowerSet (t : Set (Box ι))) (hn : t.card ≤ n + 1) (hB : HasBlock (t \ s)) (k : ℕ) :
    skewDelta q u k s t = 0 := by
  obtain ⟨b, hb, hr, hd, hdr⟩ := hB
  have h0 : cst (cont q u) (t \ s) b.down.right = 0 := by
    have h1 : HasUp (t \ s) b.down.right := ⟨Nat.succ_pos _, hr⟩
    have h2 : HasLeft (t \ s) b.down.right := ⟨Nat.succ_pos _, hd⟩
    have h3 : b.down.right.nw = b := rfl
    have h4 : cont q u b.down.right = cont q u b := by
      simp only [cont, ct, Box.diag, Box.down, Box.right, Nat.cast_add, Nat.cast_one, add_sub_add_right_eq_sub]
    rw [cst, if_pos (c := _ ∧ _ ∧ _) ⟨h1, h2, h3 ▸ hb⟩, h3, h4, sub_self, mul_zero]
  rw [skewDelta_eq_sum S hs ht hn ⟨b, hb⟩, Finset.prod_eq_zero hdr h0, mul_zero, zero_mul]

variable (q) in
/-- **The product over the border strips** `K`: `q ^ (c(K) - 1) * (-q⁻¹) ^ (r(K) - 1)`, where `c(K)` is
the number of columns and `r(K)` the number of rows of `K`. -/
def stripProd (P : Finset (Box ι)) : R :=
  ∏ K : (boxGraph P).ConnectedComponent,
    (q : R) ^ (((strip P K).image Box.col).card - 1) *
      (-((q⁻¹ : Rˣ) : R)) ^ (((strip P K).image Box.row).card - 1)

/-- The product over the strips, box by box. -/
theorem stripProd_eq {P : Finset (Box ι)} (hP : IsSkew P) (hB : ¬ HasBlock P) :
    stripProd q P = ∏ b ∈ P, ((if HasLeft P b then (q : R) else 1) *
      if HasUp P b then -((q⁻¹ : Rˣ) : R) else 1) := by
  rw [prod_strip, stripProd]
  refine Finset.prod_congr rfl fun K _ => ?_
  rw [Finset.prod_mul_distrib, ← Finset.prod_filter, ← Finset.prod_filter, Finset.prod_const,
    Finset.prod_const, ← card_hasLeft hP hB K, ← card_hasUp hP hB K, Nat.add_sub_cancel, Nat.add_sub_cancel]

omit [DecidableEq ι] in
/-- The factor of a box to the right of another. -/
theorem mul_inverse_left {b : Box ι} (h : 0 < b.col) (hu : IsUnit (cont q u b - cont q u b.left)) :
    qd q * cont q u b * Ring.inverse (cont q u b - cont q u b.left) = (q : R) := by
  have e : cont q u b = (q : R) ^ 2 * cont q u b.left := by
    have h1 : ct q u b = q ^ (2 : ℤ) * ct q u b.left := by
      have : 2 * b.diag = 2 + 2 * b.left.diag := by simp only [Box.diag, Box.left]; omega
      rw [ct, this, zpow_add, ct]
      change _ = _ * (u b.comp * _)
      exact mul_left_comm _ _ _
    simp only [cont, h1, Units.val_mul, zpow_ofNat, Units.val_pow_eq_pow_val]
  have h2 := Ring.mul_inverse_cancel _ hu
  have h3 : ((q⁻¹ : Rˣ) : R) * q = 1 := q.inv_mul
  have h4 : qd q * cont q u b = (q : R) * (cont q u b - cont q u b.left) := by
    rw [e, qd]; linear_combination (-(q : R) * cont q u b.left) * h3
  rw [h4, mul_assoc, h2, mul_one]

omit [DecidableEq ι] in
/-- The factor of a box below another. -/
theorem mul_inverse_up {b : Box ι} (h : 0 < b.row) (hu : IsUnit (cont q u b - cont q u b.up)) :
    qd q * cont q u b * Ring.inverse (cont q u b - cont q u b.up) = -((q⁻¹ : Rˣ) : R) := by
  have e : cont q u b.up = (q : R) ^ 2 * cont q u b := by
    have h1 : ct q u b.up = q ^ (2 : ℤ) * ct q u b := by
      have : 2 * b.up.diag = 2 + 2 * b.diag := by simp only [Box.diag, Box.up]; omega
      rw [ct, this, zpow_add, ct]
      change u b.comp * _ = _
      exact mul_left_comm _ _ _
    simp only [cont, h1, Units.val_mul, zpow_ofNat, Units.val_pow_eq_pow_val]
  have h2 := Ring.mul_inverse_cancel _ hu
  have h3 : ((q⁻¹ : Rˣ) : R) * q = 1 := q.inv_mul
  have h4 : qd q * cont q u b = -((q⁻¹ : Rˣ) : R) * (cont q u b - cont q u b.up) := by
    rw [e, qd]; linear_combination (-(q : R) * cont q u b) * h3
  rw [h4, mul_assoc, h2, mul_one]

/-- The boxes with a box above, those with a box to the left, and the components number the boxes. -/
theorem card_up_add_left {P : Finset (Box ι)} (hP : IsSkew P) (hB : ¬ HasBlock P) :
    (P.filter (HasUp P)).card + (P.filter (HasLeft P)).card +
      Fintype.card (boxGraph P).ConnectedComponent = P.card := by
  have h1 := card_sharp hP
  rw [show (P.filter fun b => ¬ HasUp P b ∧ b.right ∉ P) = P.filter (IsEnd P) from rfl, card_ends hP] at h1
  have h2 := Finset.filter_card_add_filter_neg_card_eq_card (s := P) (HasUp P)
  have h3 := Finset.filter_card_add_filter_neg_card_eq_card (s := P.filter fun b => ¬ HasUp P b) (HasLeft P)
  have h4 := Finset.filter_card_add_filter_neg_card_eq_card (s := P.filter (HasLeft P)) (HasUp P)
  have h5 : (P.filter fun b => ¬ HasUp P b).filter (fun b => ¬ HasLeft P b) = sharp P := by
    rw [Finset.filter_filter]; rfl
  have h6 : (P.filter (HasLeft P)).filter (HasUp P) = dull P := by
    ext b
    simp only [dull, Finset.mem_filter]
    exact ⟨fun h => ⟨h.1.1, h.2, h.1.2, fun hn => hB (hasBlock_of_nw h.1.1 h.2 h.1.2 hn)⟩,
      fun h => ⟨⟨h.1, h.2.2.1⟩, h.2.1⟩⟩
  have h7 : (P.filter (HasLeft P)).filter (fun b => ¬ HasUp P b) =
      (P.filter fun b => ¬ HasUp P b).filter (HasLeft P) := Finset.filter_comm _ _ _
  rw [h5] at h3
  rw [h6, h7] at h4
  omega

/-- The product of the factors that do not depend on the first box. -/
theorem prod_cst (S : Sep q u n) (hs : IsLowerSet (s : Set (Box ι))) (ht : IsLowerSet (t : Set (Box ι)))
    (hn : t.card ≤ n + 1) (hne : (t \ s).Nonempty) (hB : ¬ HasBlock (t \ s)) :
    qd q ^ ((t \ s).card - 1) * (∏ b ∈ t \ s, cst (cont q u) (t \ s) b) * (∏ b ∈ t \ s, cont q u b) *
        ∏ d ∈ dull (t \ s), cont q u d =
      qd q ^ (Fintype.card (boxGraph (t \ s)).ConnectedComponent - 1) * stripProd q (t \ s) *
        ∏ a ∈ sharp (t \ s), cont q u a := by
  have hP := isSkew_sdiff hs ht
  have hX := unit_cont (s := s) S ht hn
  have hc := card_up_add_left hP hB
  have hcc : 0 < Fintype.card (boxGraph (t \ s)).ConnectedComponent := by
    obtain ⟨b, hb⟩ := hne
    exact Fintype.card_pos_iff.2 ⟨(boxGraph (t \ s)).connectedComponentMk ⟨b, hb⟩⟩
  have hd : (t \ s).card - 1 = Fintype.card (boxGraph (t \ s)).ConnectedComponent - 1 +
      ((t \ s).filter (HasUp (t \ s))).card + ((t \ s).filter (HasLeft (t \ s))).card := by omega
  rw [hd, pow_add, pow_add, stripProd_eq hP hB, dull, sharp, ← Finset.prod_const, ← Finset.prod_const,
    Finset.prod_filter, Finset.prod_filter, Finset.prod_filter, Finset.prod_filter]
  simp only [mul_assoc]
  congr 1
  simp only [← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun b hb => ?_
  have hnb : ¬ (HasUp (t \ s) b ∧ HasLeft (t \ s) b ∧ b.nw ∈ t \ s) := fun h =>
    hB (hasBlock_of_nw hb h.1 h.2.1 h.2.2)
  have hL : HasLeft (t \ s) b →
      qd q * cont q u b * Ring.inverse (cont q u b - cont q u b.left) = (q : R) := fun h =>
    mul_inverse_left h.1 (hX _ hb _ h.2 fun _ => by have := h.1; simp only [Box.diag, Box.left]; omega)
  have hU : HasUp (t \ s) b →
      qd q * cont q u b * Ring.inverse (cont q u b - cont q u b.up) = -((q⁻¹ : Rˣ) : R) := fun h =>
    mul_inverse_up h.1 (hX _ hb _ h.2 fun _ => by have := h.1; simp only [Box.diag, Box.up]; omega)
  rw [cst, if_neg hnb]
  by_cases h1 : HasUp (t \ s) b <;> by_cases h2 : HasLeft (t \ s) b
  · have hn : b.nw ∉ t \ s := fun h => hnb ⟨h1, h2, h⟩
    simp only [h1, h2, hn, if_true, not_true, not_false_eq_true, and_self, if_false, mul_one]
    linear_combination (qd q * cont q u b * Ring.inverse (cont q u b - cont q u b.up)) * hL h2 +
      (q : R) * hU h1
  · simp only [h1, h2, if_true, if_false, not_true, false_and, and_false, mul_one, one_mul]
    linear_combination hU h1
  · simp only [h1, h2, if_true, if_false, not_true, false_and, and_false, mul_one, one_mul]
    linear_combination hL h2
  · simp only [h1, h2, if_true, if_false, not_false_eq_true, false_and, and_self, mul_one, one_mul]

omit [DecidableEq ι] in
theorem isUnit_cont (b : Box ι) : IsUnit (cont q u b) := (ct q u b).isUnit

/-- **Halverson–Ram, Theorem 2.17 (b), for `k = 0`.** Let the skew shape `t / s` be a broken border strip with
`cc` components: it is not empty and contains no `2 × 2` block. Then its scalar is `(q - q⁻¹) ^ (cc - 1)` times the product
over the border strips. Cited result: 9511222v1#theorem:2.17 -/
theorem halverson_ram_theorem_2_17_zero (S : Sep q u n) (hs : IsLowerSet (s : Set (Box ι)))
    (ht : IsLowerSet (t : Set (Box ι))) (hn : t.card ≤ n + 1) (hne : (t \ s).Nonempty)
    (hB : ¬ HasBlock (t \ s)) :
    skewDelta q u 0 s t = ((q : R) - ((q⁻¹ : Rˣ) : R)) ^
      (Fintype.card (boxGraph (t \ s)).ConnectedComponent - 1) * stripProd q (t \ s) := by
  have hP := isSkew_sdiff hs ht
  have hX := unit_cont (s := s) S ht hn
  have key := sum_partial_fractions (cont q u) (cont q u) (dull (t \ s)) (sharp (t \ s))
    (card_dull_lt hP hne) (fun a ha b hb hab => hX a (Finset.mem_filter.1 ha).1 b
      (Finset.mem_filter.1 hb).1 (sharp_ne_diag hP ha hb hab)) (z := 0)
    (fun a _ => by rw [sub_zero]; exact isUnit_cont a)
  simp only [sub_zero] at key
  have h1 : ∀ a ∈ sharp (t \ s), cont q u a ^ 0 * (∏ b ∈ (t \ s).erase a, cont q u b) *
        ((∏ d ∈ dull (t \ s), (cont q u d - cont q u a)) *
          ∏ b ∈ (sharp (t \ s)).erase a, Ring.inverse (cont q u b - cont q u a)) =
      (∏ b ∈ t \ s, cont q u b) * (Ring.inverse (cont q u a) *
        ((∏ d ∈ dull (t \ s), (cont q u d - cont q u a)) *
          ∏ b ∈ (sharp (t \ s)).erase a, Ring.inverse (cont q u b - cont q u a))) := fun a ha => by
    rw [← Finset.mul_prod_erase _ (cont q u) (Finset.mem_filter.1 ha).1]
    have := Ring.mul_inverse_cancel _ (isUnit_cont (q := q) (u := u) a)
    linear_combination (-(∏ b ∈ (t \ s).erase a, cont q u b) *
      ((∏ d ∈ dull (t \ s), (cont q u d - cont q u a)) *
          ∏ b ∈ (sharp (t \ s)).erase a, Ring.inverse (cont q u b - cont q u a))) * this
  have h2 : (∏ a ∈ sharp (t \ s), cont q u a) * ∏ a ∈ sharp (t \ s), Ring.inverse (cont q u a) = 1 := by
    rw [← Finset.prod_mul_distrib]
    exact Finset.prod_eq_one fun a _ => Ring.mul_inverse_cancel _ (isUnit_cont a)
  have h3 := prod_cst S hs ht hn hne hB
  rw [skewDelta_eq_sum S hs ht hn hne, Finset.sum_congr rfl h1, ← Finset.mul_sum, key]
  change _ = qd q ^ _ * _
  linear_combination (∏ a ∈ sharp (t \ s), Ring.inverse (cont q u a)) * h3 +
    (qd q ^ (Fintype.card (boxGraph (t \ s)).ConnectedComponent - 1) * stripProd q (t \ s)) * h2

/-- The elementary symmetric function of degree `m` in the values `X d`, `d ∈ D`. -/
def efun {σ : Type*} (D : Finset σ) (X : σ → R) (m : ℕ) : R := ∑ T ∈ D.powersetCard m, ∏ d ∈ T, X d

/-- **Halverson–Ram, Theorem 2.17 (b), for `k > 0`.** Let the skew shape `t / s` be a broken border strip with
`cc` components, sharp corners `S` and dull corners `D`. Then its scalar is
`(-q + q⁻¹) ^ (cc - 1) * ∏_S ct * ∏_D ct⁻¹ * ∑_m (-1) ^ m * e_m(ct D) * h_{k - m - cc}(ct S)` times the product over the
border strips, where `h` of negative degree is zero. Cited result: 9511222v1#theorem:2.17 -/
theorem halverson_ram_theorem_2_17_pos (S : Sep q u n) (hs : IsLowerSet (s : Set (Box ι)))
    (ht : IsLowerSet (t : Set (Box ι))) (hn : t.card ≤ n + 1) (hne : (t \ s).Nonempty)
    (hB : ¬ HasBlock (t \ s)) {k : ℕ} (hk : 0 < k) :
    skewDelta q u k s t = (-(q : R) + ((q⁻¹ : Rˣ) : R)) ^
        (Fintype.card (boxGraph (t \ s)).ConnectedComponent - 1) *
      (∏ a ∈ sharp (t \ s), (ct q u a : R)) * (∏ d ∈ dull (t \ s), (((ct q u d)⁻¹ : Rˣ) : R)) *
      (∑ m ∈ Finset.range ((dull (t \ s)).card + 1), (-1) ^ m *
        efun (dull (t \ s)) (fun b => (ct q u b : R)) m *
          if m + Fintype.card (boxGraph (t \ s)).ConnectedComponent ≤ k then
            hfun (sharp (t \ s)) (fun b => (ct q u b : R))
              (k - m - Fintype.card (boxGraph (t \ s)).ConnectedComponent) else 0) *
      stripProd q (t \ s) := by
  have hP := isSkew_sdiff hs ht
  have hX := unit_cont (s := s) S ht hn
  have hXS : ∀ a ∈ sharp (t \ s), ∀ b ∈ sharp (t \ s), a ≠ b → IsUnit (cont q u a - cont q u b) :=
    fun a ha b hb hab => hX a (Finset.mem_filter.1 ha).1 b (Finset.mem_filter.1 hb).1
      (sharp_ne_diag hP ha hb hab)
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
  have hcard : (sharp (t \ s)).card = (dull (t \ s)).card +
      Fintype.card (boxGraph (t \ s)).ConnectedComponent := by rw [card_sharp hP, ← card_ends hP]; rfl
  have hcc : 0 < Fintype.card (boxGraph (t \ s)).ConnectedComponent := by
    obtain ⟨b, hb⟩ := hne
    exact Fintype.card_pos_iff.2 ⟨(boxGraph (t \ s)).connectedComponentMk ⟨b, hb⟩⟩
  have key := sum_prod_sub_div (cont q u) (cont q u) (dull (t \ s)) k (sharp (t \ s))
    (Finset.card_pos.1 (by omega)) hXS
  have h1 : ∀ a ∈ sharp (t \ s), cont q u a ^ (k + 1) * (∏ b ∈ (t \ s).erase a, cont q u b) *
        ((∏ d ∈ dull (t \ s), (cont q u d - cont q u a)) *
          ∏ b ∈ (sharp (t \ s)).erase a, Ring.inverse (cont q u b - cont q u a)) =
      ((∏ b ∈ t \ s, cont q u b) * (-1) ^ ((sharp (t \ s)).card - 1)) * (cont q u a ^ k *
        (∏ d ∈ dull (t \ s), (cont q u d - cont q u a)) *
          ∏ b ∈ (sharp (t \ s)).erase a, Ring.inverse (cont q u a - cont q u b)) := fun a ha => by
    have : ∏ b ∈ (sharp (t \ s)).erase a, Ring.inverse (cont q u b - cont q u a) =
        (-1) ^ ((sharp (t \ s)).card - 1) *
          ∏ b ∈ (sharp (t \ s)).erase a, Ring.inverse (cont q u a - cont q u b) := by
      rw [← Finset.card_erase_of_mem ha, ← Finset.prod_const, ← Finset.prod_mul_distrib]
      refine Finset.prod_congr rfl fun b hb => ?_
      rw [inverse_sub_comm (hXS a ha b (Finset.mem_of_mem_erase hb) (Finset.ne_of_mem_erase hb).symm),
        neg_one_mul]
    rw [this, ← Finset.mul_prod_erase _ (cont q u) (Finset.mem_filter.1 ha).1]
    ring
  have h2 : (∏ d ∈ dull (t \ s), cont q u d) * ∏ d ∈ dull (t \ s), (((ct q u d)⁻¹ : Rˣ) : R) = 1 := by
    rw [← Finset.prod_mul_distrib]
    exact Finset.prod_eq_one fun d _ => (ct q u d).mul_inv
  have h3 := prod_cst S hs ht hn hne hB
  -- the sum over the subsets of the dull corners, by their number of elements
  have h4 : (-1) ^ ((sharp (t \ s)).card - 1) * (∑ T ∈ (dull (t \ s)).powerset, (∏ d ∈ T, cont q u d) *
        (-1) ^ (dull (t \ s) \ T).card *
        if (sharp (t \ s)).card ≤ k + (dull (t \ s) \ T).card + 1 then
          hfun (sharp (t \ s)) (cont q u) (k + (dull (t \ s) \ T).card + 1 - (sharp (t \ s)).card) else 0) =
      (-1) ^ (Fintype.card (boxGraph (t \ s)).ConnectedComponent - 1) *
        ∑ m ∈ Finset.range ((dull (t \ s)).card + 1), (-1) ^ m * efun (dull (t \ s)) (cont q u) m *
          if m + Fintype.card (boxGraph (t \ s)).ConnectedComponent ≤ k + 1 then
            hfun (sharp (t \ s)) (cont q u)
              (k + 1 - m - Fintype.card (boxGraph (t \ s)).ConnectedComponent) else (0 : R) := by
    rw [Finset.sum_powerset, Finset.mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun m hm => ?_
    have hm := Nat.lt_succ_iff.1 (Finset.mem_range.1 hm)
    rw [efun, Finset.mul_sum, Finset.mul_sum, Finset.sum_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun T hT => ?_
    obtain ⟨hTD, hTm⟩ := Finset.mem_powersetCard.1 hT
    rw [Finset.card_sdiff_of_subset hTD, hTm]
    have e1 : ((sharp (t \ s)).card ≤ k + ((dull (t \ s)).card - m) + 1) ↔
        (m + Fintype.card (boxGraph (t \ s)).ConnectedComponent ≤ k + 1) := by omega
    have e2 : k + ((dull (t \ s)).card - m) + 1 - (sharp (t \ s)).card =
        k + 1 - m - Fintype.card (boxGraph (t \ s)).ConnectedComponent := by omega
    have e3 : (-1 : R) ^ ((sharp (t \ s)).card - 1) * (-1) ^ ((dull (t \ s)).card - m) =
        (-1) ^ (Fintype.card (boxGraph (t \ s)).ConnectedComponent - 1) * (-1) ^ m := by
      rw [← pow_add, ← pow_add, show (sharp (t \ s)).card - 1 + ((dull (t \ s)).card - m) =
        Fintype.card (boxGraph (t \ s)).ConnectedComponent - 1 + m + 2 * ((dull (t \ s)).card - m) by omega,
        pow_add _ _ (2 * _), pow_mul, neg_one_sq, one_pow, mul_one]
    simp only [e1, e2]
    linear_combination ((∏ d ∈ T, cont q u d) *
      if m + Fintype.card (boxGraph (t \ s)).ConnectedComponent ≤ k + 1 then
            hfun (sharp (t \ s)) (cont q u)
              (k + 1 - m - Fintype.card (boxGraph (t \ s)).ConnectedComponent) else 0) * e3
  rw [skewDelta_eq_sum S hs ht hn hne, Finset.sum_congr rfl h1, ← Finset.mul_sum, key]
  have h5 : (-(q : R) + ((q⁻¹ : Rˣ) : R)) ^
        (Fintype.card (boxGraph (t \ s)).ConnectedComponent - 1) =
      (-1) ^ (Fintype.card (boxGraph (t \ s)).ConnectedComponent - 1) *
        qd q ^ (Fintype.card (boxGraph (t \ s)).ConnectedComponent - 1) := by
    rw [← mul_pow, qd]; congr 1; ring
  rw [h5]
  have aux : ∀ d C PX DX DI SX dc st e₁ S₁ e₂ S₂ : R, d * C * PX * DX = dc * st * SX → DX * DI = 1 →
      e₁ * S₁ = e₂ * S₂ → d * C * (PX * e₁ * S₁) = e₂ * dc * SX * DI * S₂ * st := by
    intro d C PX DX DI SX dc st e₁ S₁ e₂ S₂ h3 h2 h4
    linear_combination d * C * PX * h4 + e₂ * S₂ * DI * h3 - e₂ * S₂ * d * C * PX * h2
  exact aux _ _ _ _ _ _ _ _ _ _ _ _ h3 h2 h4

end Shape

end ArikiKoike
