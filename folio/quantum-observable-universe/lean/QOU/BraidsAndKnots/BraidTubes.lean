import QOU.BraidsAndKnots.ArtinFaithful
import Mathlib.GroupTheory.NoncommPiCoprod
import Mathlib.GroupTheory.Perm.Closure

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Braids in tubes

Split the first `m (k + 1)` strands of a braid group into `m` tubes of `k + 1` strands.

* `cross` is the braid in which two neighbouring blocks of strands cross; `cross_up` and
  `cross_down` say that it carries the generators of one block to those of the other. This holds in
  every group with elements that satisfy the braid relations.
* `tube i : B_{k+1} → B_{L+1}` places a braid in the tube `i`. Braids in different tubes commute
  (`tube_commute`), and for every permutation of the tubes some braid realises it by conjugation
  (`exists_perm`).
* `tubes_injective`: the product of the braid groups of the tubes embeds. The proof uses Artin's
  theorem (`artinRep_injective`): a braid in one tube does not move the letters of the others.

-- Ref: [paris-rolfsen2000] L. Paris, D. Rolfsen, *Geometric subgroups of mapping class groups*,
-- J. reine angew. Math. 521 (2000).
-/

namespace QOU.BraidsAndKnots.BraidTubes

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.ArtinRepresentation

/-! ### Crossing two blocks of strands -/

section
variable {G : Type*} [Group G] {n : ℕ} {s : ℕ → G}

/-- `s (t+m) ⋯ s (t+1) s t`. -/
def row (s : ℕ → G) (t : ℕ) : ℕ → G
  | 0 => s t
  | m + 1 => s (t + m + 1) * row s t m

/-- The block of the strands `t, …, t+k` crosses the block of the strands `t+k+1, …, t+k+m+1`. -/
def cross (s : ℕ → G) (t m : ℕ) : ℕ → G
  | 0 => row s t m
  | k + 1 => cross s t m k * row s (t + k + 1) m

theorem row_far (h : Comb.Rel n s) {t i : ℕ} : ∀ m, t + m ≤ n → i ≤ n →
    (i + 2 ≤ t ∨ t + m + 2 ≤ i) → Commute (row s t m) (s i)
  | 0, h1, h2, h3 => by
    rcases h3 with h3 | h3
    · exact (h.far i t h3 h1).symm
    · exact h.far t i h3 h2
  | m + 1, h1, h2, h3 => by
    refine Commute.mul_left ?_ (row_far h m (by omega) h2 (by omega))
    rcases h3 with h3 | h3
    · exact (h.far i _ (by omega) (by omega)).symm
    · exact h.far _ i (by omega) h2

/-- A row lowers the generators of the strands that it crosses. -/
theorem row_mul (h : Comb.Rel n s) {t : ℕ} : ∀ m, t + m ≤ n → ∀ i, t ≤ i → i < t + m →
    row s t m * s (i + 1) = s i * row s t m
  | 0, _, i, _, _ => by omega
  | m + 1, h1, i, h2, h3 => by
    rcases Nat.lt_or_ge i (t + m) with h4 | h4
    · rw [row, mul_assoc, row_mul h m (by omega) i h2 h4, ← mul_assoc,
        ← h.far i (t + m + 1) (by omega) (by omega), mul_assoc]
    · obtain rfl : i = t + m := by omega
      cases m with
      | zero =>
        show s (t + 1) * s t * s (t + 1) = s t * (s (t + 1) * s t)
        rw [← h.braid t (by omega), mul_assoc]
      | succ m =>
        have c := (row_far h (t := t) (i := t + m + 2) m (by omega) (by omega) (by omega)).eq
        have b := h.braid (t + m + 1) (by omega)
        show s (t + m + 2) * (s (t + m + 1) * row s t m) * s (t + m + 2) =
          s (t + m + 1) * (s (t + m + 2) * (s (t + m + 1) * row s t m))
        calc _ = s (t + m + 2) * s (t + m + 1) * (row s t m * s (t + m + 2)) := by
              simp only [mul_assoc]
          _ = s (t + m + 1 + 1) * s (t + m + 1) * s (t + m + 1 + 1) * row s t m := by
              rw [c]; simp only [mul_assoc]
          _ = _ := by rw [← b]; simp only [mul_assoc]

/-- Two neighbouring rows raise the generator of their two strands. -/
theorem row_row (h : Comb.Rel n s) {t : ℕ} : ∀ m, t + m + 1 ≤ n →
    row s t m * row s (t + 1) m * s t = s (t + m + 1) * (row s t m * row s (t + 1) m)
  | 0, h1 => by
    show s t * s (t + 1) * s t = s (t + 1) * (s t * s (t + 1))
    rw [h.braid t h1, mul_assoc]
  | m + 1, h1 => by
    have ih := row_row h (t := t) m (by omega)
    have c := (row_far h (t := t) (i := t + m + 2) m (by omega) (by omega) (by omega)).eq
    have b := h.braid (t + m + 1) (by omega)
    have e : row s (t + 1) (m + 1) = s (t + m + 2) * row s (t + 1) m := by
      rw [row]; congr 2; omega
    have e' : row s t (m + 1) * row s (t + 1) (m + 1) =
        s (t + m + 1) * s (t + m + 2) * (row s t m * row s (t + 1) m) := by
      rw [e, row]
      calc _ = s (t + m + 1) * (row s t m * s (t + m + 2)) * row s (t + 1) m := by
            simp only [mul_assoc]
        _ = _ := by rw [c]; simp only [mul_assoc]
    rw [e', mul_assoc, ih]
    calc _ = s (t + m + 1) * s (t + m + 1 + 1) * s (t + m + 1) * (row s t m * row s (t + 1) m) := by
          simp only [mul_assoc]
      _ = _ := by rw [b]; simp only [mul_assoc]; rfl

theorem cross_far (h : Comb.Rel n s) {t m i : ℕ} : ∀ k, t + k + m ≤ n → i ≤ n →
    (i + 2 ≤ t ∨ t + k + m + 2 ≤ i) → Commute (cross s t m k) (s i)
  | 0, h1, h2, h3 => row_far h m (by omega) h2 (by omega)
  | k + 1, h1, h2, h3 => (cross_far h k (by omega) h2 (by omega)).mul_left
      (row_far h m (by omega) h2 (by omega))

/-- The upper block moves down. -/
theorem cross_down (h : Comb.Rel n s) {t m i : ℕ} : ∀ k, t + k + m ≤ n → t ≤ i → i < t + m →
    cross s t m k * s (i + k + 1) = s i * cross s t m k
  | 0, h1, h2, h3 => row_mul h m (by omega) i h2 h3
  | k + 1, h1, h2, h3 => by
    rw [cross, mul_assoc, show i + (k + 1) + 1 = (i + k + 1) + 1 by omega,
      row_mul h m (by omega) (i + k + 1) (by omega) (by omega), ← mul_assoc,
      cross_down h k (by omega) h2 h3, mul_assoc]

/-- The lower block moves up. -/
theorem cross_up (h : Comb.Rel n s) {t m i : ℕ} : ∀ k, t + k + m ≤ n → t ≤ i → i < t + k →
    cross s t m k * s i = s (i + m + 1) * cross s t m k
  | 0, _, _, _ => by omega
  | k + 1, h1, h2, h3 => by
    rcases Nat.lt_or_ge i (t + k) with h4 | h4
    · rw [cross, mul_assoc, (row_far h m (by omega) (by omega) (by omega)).eq, ← mul_assoc,
        cross_up h k (by omega) h2 h4, mul_assoc]
    · obtain rfl : i = t + k := by omega
      cases k with
      | zero => exact row_row h m (by omega)
      | succ k =>
        have r := row_row h (t := t + k + 1) m (by omega)
        have c := (cross_far h (t := t) (m := m) (i := t + k + 1 + m + 1) k (by omega) (by omega)
          (by omega)).eq
        show cross s t m k * row s (t + k + 1) m * row s (t + k + 1 + 1) m * s (t + k + 1) =
          s (t + k + 1 + m + 1) * (cross s t m k * row s (t + k + 1) m * row s (t + k + 1 + 1) m)
        calc _ = cross s t m k *
              (row s (t + k + 1) m * row s (t + k + 1 + 1) m * s (t + k + 1)) := by
              simp only [mul_assoc]
          _ = cross s t m k * s (t + k + 1 + m + 1) *
              (row s (t + k + 1) m * row s (t + k + 1 + 1) m) := by rw [r]; simp only [mul_assoc]
          _ = _ := by rw [c]; simp only [mul_assoc]

end

/-! ### A tube of `k + 1` strands inside a braid group -/

variable {k L : ℕ}

theorem gen_rel' (L : ℕ) (h : 0 < L) : Comb.Rel (L - 1) (gen L) := by
  obtain ⟨n, rfl⟩ : ∃ n, L = n + 1 := ⟨L - 1, by omega⟩
  exact gen_rel n

theorem gen_comm {i j : ℕ} (hij : i + 2 ≤ j) : Commute (gen L i) (gen L j) := by
  by_cases h : j < L
  · exact (gen_rel' L (by omega)).far i j hij (by omega)
  · rw [show gen L j = 1 from dif_neg h]; exact Commute.one_right _

/-- The braids of `k + 1` strands, placed on the strands `o, …, o + k`. -/
def shift (o : ℕ) (h : o + k ≤ L) : BraidGroup k →* BraidGroup L :=
  PresentedGroup.toGroup (f := fun i : Fin k => gen L (o + i)) <| by
    rintro r (⟨i, j, hij, rfl⟩ | ⟨i, hi, rfl⟩)
    · simp only [_root_.map_mul, _root_.map_inv, FreeGroup.lift_apply_of]
      rw [(gen_comm (L := L) (i := o + i) (j := o + j) (by omega)).eq]
      group
    · simp only [_root_.map_mul, _root_.map_inv, FreeGroup.lift_apply_of]
      rw [mul_inv_eq_one]
      exact (gen_rel' L (by omega)).braid (o + i) (by omega)

theorem shift_σ (o : ℕ) (h : o + k ≤ L) (i : Fin k) : shift o h (σ i) = gen L (o + i) :=
  PresentedGroup.toGroup.of _

/-- Two homomorphisms from a braid group agree if they agree on the generators. -/
theorem hom_ext {G : Type*} [Group G] {f g : BraidGroup k →* G} (h : ∀ i, f (σ i) = g (σ i)) :
    f = g := PresentedGroup.ext h

theorem commute_of_gen {o : ℕ} (h : o + k ≤ L) {w : BraidGroup L}
    (hw : ∀ i < k, Commute (gen L (o + i)) w) (b : BraidGroup k) : Commute (shift o h b) w := by
  have e : (MulAut.conj w).toMonoidHom.comp (shift o h) = shift o h := hom_ext fun i => by
    show w * shift o h (σ i) * w⁻¹ = shift o h (σ i)
    rw [shift_σ, ← (hw i i.2).eq, mul_inv_cancel_right]
  have := DFunLike.congr_fun e b
  exact (mul_inv_eq_iff_eq_mul.1 this).symm

theorem shift_commute {o o' : ℕ} (h : o + k ≤ L) (h' : o' + k ≤ L) (d : o + k + 1 ≤ o')
    (a b : BraidGroup k) : Commute (shift o h a) (shift o' h' b) :=
  commute_of_gen h (fun i hi =>
    (commute_of_gen h' (fun j hj => (gen_comm (by omega)).symm) b).symm) a

/-- The action of a tube on the letters of its own strands. -/
theorem artinRep_shift (o : ℕ) (h : o + k ≤ L) (b : BraidGroup k) (w : F k) :
    artinRep L (shift o h b)
        (FreeGroup.map (fun j : Fin (k + 1) => (⟨o + j, by omega⟩ : Fin (L + 1))) w) =
      FreeGroup.map (fun j : Fin (k + 1) => (⟨o + j, by omega⟩ : Fin (L + 1)))
        (artinRep k b w) := by
  set φ : F k →* F L := FreeGroup.map (fun j : Fin (k + 1) => (⟨o + j, by omega⟩ : Fin (L + 1)))
  have hy : ∀ j ≤ k, φ (y k j) = y L (o + j) := fun j hj => by
    rw [y, y, dif_pos (by omega), dif_pos (by omega)]; exact FreeGroup.map.of
  -- the braids for which this holds form a subgroup
  let S : Subgroup (BraidGroup k) :=
    { carrier := {b | ∀ w, artinRep L (shift o h b) (φ w) = φ (artinRep k b w)}
      one_mem' := fun w => by simp
      mul_mem' := fun {a b} ha hb w => by
        rw [_root_.map_mul, act_mul, hb, ha, act_mul]
      inv_mem' := fun {a} ha w => by
        rw [_root_.map_inv]
        apply act_inv
        rw [ha, ← act_mul, mul_inv_cancel, _root_.map_one]; rfl }
  suffices S = ⊤ by
    have hb : b ∈ S := this ▸ Subgroup.mem_top b
    exact hb w
  rw [eq_top_iff, ← PresentedGroup.closure_range_of (braidRelators k), Subgroup.closure_le]
  rintro _ ⟨i, rfl⟩ w
  have e : (PresentedGroup.of i : BraidGroup k) = gen k i := by rw [gen, dif_pos i.2]; rfl
  have e' : shift o h (PresentedGroup.of i) = gen L (o + i) := shift_σ o h i
  rw [e', e]
  suffices H : (artinRep L (gen L (o + i))).toMonoidHom.comp φ =
      φ.comp (artinRep k (gen k i)).toMonoidHom from DFunLike.congr_fun H w
  apply hom_ext_y; intro j hj
  show artinRep L _ (φ _) = φ (artinRep k _ _)
  rw [hy j hj]
  by_cases h1 : j = i
  · subst h1
    rw [act_a (by omega), act_a i.2, _root_.map_mul, _root_.map_mul, _root_.map_inv, hy _ hj,
      hy _ (by omega), add_assoc]
  · by_cases h2 : j = i + 1
    · subst h2
      rw [← add_assoc, act_b (by omega), act_b i.2, hy _ (by omega)]
    · rw [act_c (by omega) (by omega), act_c h1 h2, hy _ hj]

theorem letters_injective (o : ℕ) (h : o + k ≤ L) : Function.Injective
    (FreeGroup.map (fun j : Fin (k + 1) => (⟨o + j, by omega⟩ : Fin (L + 1)))) := by
  obtain ⟨r, hr⟩ := Function.Injective.hasLeftInverse
    (f := fun j : Fin (k + 1) => (⟨o + j, by omega⟩ : Fin (L + 1)))
    (fun a b e => by simpa [Fin.ext_iff] using e)
  refine Function.LeftInverse.injective (g := FreeGroup.map r) fun w => ?_
  rw [FreeGroup.map.comp, hr.comp_eq_id, FreeGroup.map.id]

theorem shift_injective (o : ℕ) (h : o + k ≤ L) : Function.Injective (shift o h) := by
  rw [injective_iff_map_eq_one]
  intro b hb
  apply artinRep_injective k
  ext1 w
  apply letters_injective o h
  rw [← artinRep_shift o h, hb, _root_.map_one, _root_.map_one]; rfl

/-! ### Many tubes -/

variable {m : ℕ} (hL : m * (k + 1) ≤ L + 1)

include hL in
theorem tube_le (i : Fin m) : i * (k + 1) + k ≤ L := by
  have : (i + 1) * (k + 1) ≤ m * (k + 1) := Nat.mul_le_mul_right _ i.2
  rw [Nat.succ_mul] at this; omega

/-- The braids of the tube `i`, when the first `m (k + 1)` strands are split into `m` tubes. -/
def tube (i : Fin m) : BraidGroup k →* BraidGroup L := shift (i * (k + 1)) (tube_le hL i)

theorem tube_gap {i j : ℕ} (h : i < j) : i * (k + 1) + k + 1 ≤ j * (k + 1) := by
  have : (i + 1) * (k + 1) ≤ j * (k + 1) := Nat.mul_le_mul_right _ h
  rw [Nat.succ_mul] at this; omega

theorem tube_commute : Pairwise fun i j : Fin m => ∀ a b, Commute (tube hL i a) (tube hL j b) := by
  intro i j hij a b
  rcases lt_or_gt_of_ne hij with h | h
  · exact shift_commute _ _ (tube_gap h) a b
  · exact (shift_commute _ _ (tube_gap h) b a).symm

/-- The braids that permute the tubes. -/
theorem exists_perm (s : Equiv.Perm (Fin m)) :
    ∃ c : BraidGroup L, ∀ i b, c * tube hL i b * c⁻¹ = tube hL (s i) b := by
  let S : Submonoid (Equiv.Perm (Fin m)) :=
    { carrier := {s | ∃ c : BraidGroup L, ∀ i b, c * tube hL i b * c⁻¹ = tube hL (s i) b}
      one_mem' := ⟨1, fun i b => by simp⟩
      mul_mem' := by
        rintro s t ⟨c, hc⟩ ⟨d, hd⟩
        refine ⟨c * d, fun i b => ?_⟩
        rw [Equiv.Perm.mul_apply, ← hc, ← hd]; group }
  suffices S = ⊤ by
    have hs : s ∈ S := this ▸ Submonoid.mem_top s
    exact hs
  cases m with
  | zero => exact eq_top_iff.2 fun s _ => ⟨1, fun i => i.elim0⟩
  | succ m =>
    rw [eq_top_iff, ← Equiv.Perm.mclosure_swap_castSucc_succ m, Submonoid.closure_le]
    rintro _ ⟨j, rfl⟩
    have hj := tube_le hL j.succ
    have hj' : (j.succ : Fin (m + 1)) * (k + 1) = j * (k + 1) + k + 1 := by
      rw [Fin.val_succ, Nat.succ_mul]; omega
    rw [hj'] at hj
    have R := gen_rel' L (by omega)
    set o := (j : ℕ) * (k + 1) with ho
    refine ⟨cross (gen L) o k k, fun i b => ?_⟩
    rw [mul_inv_eq_iff_eq_mul]
    by_cases h1 : i = j.castSucc
    · subst h1
      rw [Equiv.swap_apply_left]
      refine DFunLike.congr_fun (f := (MulAut.conj (cross (gen L) o k k)).toMonoidHom.comp
        (tube hL j.castSucc)) (g := tube hL j.succ) (hom_ext fun i => ?_) b |>
          mul_inv_eq_iff_eq_mul.1
      show _ * shift _ _ (σ i) * _ = shift _ _ (σ i)
      rw [shift_σ, shift_σ, mul_inv_eq_iff_eq_mul, hj']
      have := cross_up R (t := o) (m := k) (i := o + i) k (by omega) (by omega) (by omega)
      rw [show o + k + 1 + i = o + i + k + 1 by omega]; exact this
    by_cases h2 : i = j.succ
    · subst h2
      rw [Equiv.swap_apply_right]
      refine DFunLike.congr_fun (f := (MulAut.conj (cross (gen L) o k k)).toMonoidHom.comp
        (tube hL j.succ)) (g := tube hL j.castSucc) (hom_ext fun i => ?_) b |>
          mul_inv_eq_iff_eq_mul.1
      show _ * shift _ _ (σ i) * _ = shift _ _ (σ i)
      rw [shift_σ, shift_σ, mul_inv_eq_iff_eq_mul, hj']
      have := cross_down R (t := o) (m := k) (i := o + i) k (by omega) (by omega) (by omega)
      rw [show o + k + 1 + i = o + i + k + 1 by omega]; exact this
    · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]
      refine (commute_of_gen (tube_le hL i) (fun l hl => ?_) b).symm
      have hi := tube_le hL i
      refine (cross_far R (t := o) (m := k) k (by omega) (by omega) ?_).symm
      rcases lt_or_gt_of_ne (fun e => h1 (Fin.ext e) : (i : ℕ) ≠ j) with h | h
      · have := tube_gap (k := k) h; omega
      · have h3 : (j : ℕ) + 1 < i := lt_of_le_of_ne h fun e => h2 (Fin.ext (by simp [e]))
        have := tube_gap (k := k) h3
        rw [Nat.succ_mul] at this; omega

/-- **Braids in separate tubes are independent.** -/
theorem tubes_injective :
    Function.Injective (MonoidHom.noncommPiCoprod (tube hL) (tube_commute hL)) := by
  rw [injective_iff_map_eq_one]
  intro a ha
  funext i
  -- the other tubes do not move the letters of the tube `i`
  have hs : MonoidHom.noncommPiCoprod (tube hL) (tube_commute hL) a =
      tube hL i (a i) * MonoidHom.noncommPiCoprod (tube hL) (tube_commute hL)
        (Function.update a i 1) := by
    rw [← MonoidHom.noncommPiCoprod_mulSingle (hcomm := tube_commute hL), ← _root_.map_mul]
    congr 1; funext j
    by_cases h : j = i
    · subst h; simp
    · simp [h]
  have fix : ∀ c : Fin m → BraidGroup k, c i = 1 → ∀ j ≤ k,
      artinRep L (MonoidHom.noncommPiCoprod (tube hL) (tube_commute hL) c)
        (y L (i * (k + 1) + j)) = y L (i * (k + 1) + j) := by
    intro c hc j hj
    let S : Subgroup (BraidGroup L) :=
      { carrier := {b | artinRep L b (y L (i * (k + 1) + j)) = y L (i * (k + 1) + j)}
        one_mem' := by simp
        mul_mem' := fun {a b} ha hb => by
          show artinRep L (a * b) _ = _
          rw [act_mul, hb, ha]
        inv_mem' := fun {a} ha => act_inv ha }
    show _ ∈ S
    rw [MonoidHom.noncommPiCoprod_apply]
    refine Subgroup.noncommProd_mem S _ fun l _ => ?_
    by_cases h : l = i
    · subst h; rw [hc, _root_.map_one]; exact S.one_mem
    -- each generator of the tube `l` fixes the letter
    have hl := tube_le hL l
    have hi := tube_le hL i
    have far : ∀ t < k, i * (k + 1) + j ≠ l * (k + 1) + t ∧
        i * (k + 1) + j ≠ l * (k + 1) + t + 1 := by
      intro t ht
      rcases lt_or_gt_of_ne (fun e => h (Fin.ext e) : (l : ℕ) ≠ i) with h | h <;>
        have := tube_gap (k := k) h <;> omega
    have hr : (tube hL l).range ≤ S := by
      rw [MonoidHom.range_eq_map, ← PresentedGroup.closure_range_of (braidRelators k),
        MonoidHom.map_closure, Subgroup.closure_le]
      rintro _ ⟨_, ⟨t, rfl⟩, rfl⟩
      show artinRep L (shift _ _ (σ t)) _ = _
      rw [shift_σ]
      exact act_c (far t t.2).1 (far t t.2).2
    exact hr ⟨c l, rfl⟩
  have h1 : artinRep k (a i) = 1 := by
    apply MulEquiv.toMonoidHom_injective
    apply hom_ext_y; intro j hj
    apply letters_injective _ (tube_le hL i)
    show FreeGroup.map _ (artinRep k (a i) (y k j)) = FreeGroup.map _ (y k j)
    rw [← artinRep_shift _ (tube_le hL i)]
    have hy : FreeGroup.map (fun j : Fin (k + 1) =>
        (⟨i * (k + 1) + j, by have := tube_le hL i; omega⟩ : Fin (L + 1))) (y k j) =
        y L (i * (k + 1) + j) := by
      have := tube_le hL i
      rw [y, y, dif_pos (by omega), dif_pos (by omega)]; exact FreeGroup.map.of
    rw [hy]
    have := fix (Function.update a i 1) (by simp) j hj
    conv_lhs => rw [← this]
    rw [← act_mul]
    show artinRep L (tube hL i (a i) * _) _ = _
    rw [← hs, ha, _root_.map_one]; rfl
  exact artinRep_injective k (h1.trans (_root_.map_one _).symm)

end QOU.BraidsAndKnots.BraidTubes
