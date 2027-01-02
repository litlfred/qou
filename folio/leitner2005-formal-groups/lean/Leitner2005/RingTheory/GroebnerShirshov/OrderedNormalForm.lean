import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.FreeMonoid.Basic
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Data.List.Sort
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Abel

/-!
# Normal forms of words for a skew bracket satisfying the Jacobi identity

`A` is any linearly ordered set, `k` a commutative ring, and `br a b` a vector of
the free module on `A`, alternating in `a, b`.  A word with a descent `… a b …`,
`b < a`, is rewritten as `… b a …  + … [a, b] …`.  Under the Jacobi identity the
result `nf w` does not depend on the descent chosen, so `nf` kills the two-sided
ideal of the relations `a b - b a - [a, b]`.

The rewriting stops because the length drops, or stays and the number of
inversions drops.  No well-ordering or finiteness of `A` is needed.
-/

namespace GroebnerShirshov.PBW

universe u v

variable {A : Type u} {k : Type v} [CommRing k]

/-- Noncommutative polynomials on the alphabet `A`. -/
abbrev Poly (A : Type u) (k : Type v) [CommRing k] := MonoidAlgebra k (FreeMonoid A)

/-- The word `w` as a polynomial. -/
noncomputable def word (w : List A) : Poly A k := MonoidAlgebra.of k (FreeMonoid A) (FreeMonoid.ofList w)

theorem word_append (u v : List A) : (word (u ++ v) : Poly A k) = word u * word v := by
  simp only [word, FreeMonoid.ofList_append, map_mul]

/-- A vector of the free module on `A`, as a polynomial of degree one. -/
noncomputable def lin : (A →₀ k) →ₗ[k] Poly A k :=
  (MonoidAlgebra.coeffLinearEquiv k).symm.toLinearMap ∘ₗ
    Finsupp.lmapDomain k k fun a => FreeMonoid.ofList [a]

theorem lin_single (a : A) (c : k) : (lin (Finsupp.single a c) : Poly A k) = c • word [a] := by
  refine MonoidAlgebra.coeff_injective ?_
  show Finsupp.mapDomain _ _ = c • Finsupp.single _ _
  rw [Finsupp.mapDomain_single, Finsupp.smul_single_one]

theorem lin_eq_sum (x : A →₀ k) : (lin x : Poly A k) = x.sum fun a c => c • word [a] := by
  conv_lhs => rw [← x.sum_single]
  rw [Finsupp.sum, map_sum]
  exact Finset.sum_congr rfl fun a _ => lin_single a _

/-! ### Descents and inversions -/

variable [LinearOrder A]

/-- The number of inversions of a word. -/
def inv : List A → ℕ
  | [] => 0
  | a :: t => t.countP (· < a) + inv t

theorem inv_swap_lt {a b : A} (h : b < a) (v : List A) :
    ∀ u : List A, inv (u ++ b :: a :: v) < inv (u ++ a :: b :: v)
  | [] => by
    simp only [List.nil_append, inv, List.countP_cons, h, h.not_gt, decide_true, decide_false]
    simp
    omega
  | c :: u => by
    simp only [List.cons_append, inv]
    have h1 := inv_swap_lt h v u
    have h2 : (u ++ b :: a :: v).countP (· < c) = (u ++ a :: b :: v).countP (· < c) :=
      List.Perm.countP_eq _ ((List.Perm.swap a b v).append_left u)
    omega

/-- The first descent of a word: `w = u ++ a :: b :: v` with `b < a`. -/
def descent : List A → Option (List A × A × A × List A)
  | a :: b :: t =>
    if b < a then some ([], a, b, t) else (descent (b :: t)).map fun d => (a :: d.1, d.2)
  | _ => none

theorem descent_some : ∀ {w u v : List A} {a b : A}, descent w = some (u, a, b, v) →
    w = u ++ a :: b :: v ∧ b < a
  | [], _, _, _, _, h => by simp [descent] at h
  | [_], _, _, _, _, h => by simp [descent] at h
  | x :: y :: t, u, v, a, b, h => by
    rw [descent] at h
    split_ifs at h with hxy
    · simp only [Option.some.injEq, Prod.mk.injEq] at h
      obtain ⟨rfl, rfl, rfl, rfl⟩ := h
      exact ⟨rfl, hxy⟩
    · obtain ⟨⟨u', a', b', v'⟩, hd, he⟩ := Option.map_eq_some_iff.1 h
      simp only [Prod.mk.injEq] at he
      obtain ⟨rfl, rfl, rfl, rfl⟩ := he
      obtain ⟨h1, h2⟩ := descent_some hd
      exact ⟨by rw [h1]; rfl, h2⟩

theorem descent_none : ∀ {w : List A}, descent w = none ↔ w.IsChain (· ≤ ·)
  | [] => by simp [descent]
  | [_] => by simp [descent]
  | x :: y :: t => by
    rw [descent, List.isChain_cons_cons, ← descent_none (w := y :: t)]
    split_ifs with h
    · simp [h]
    · simp [not_lt.1 h]

/-! ### The normal form -/

variable (br : A → A → A →₀ k)

/-- The normal form of a word. -/
noncomputable def nf (w : List A) : Poly A k :=
  match _h : descent w with
  | none => word w
  | some (u, a, b, v) =>
    nf (u ++ b :: a :: v) + (br a b).sum fun e c => c • nf (u ++ e :: v)
termination_by (w.length, inv w)
decreasing_by
  · obtain ⟨rfl, hba⟩ := descent_some _h
    have : (u ++ b :: a :: v).length = (u ++ a :: b :: v).length := by simp
    rw [this]
    exact Prod.Lex.right _ (inv_swap_lt hba v u)
  · obtain ⟨rfl, -⟩ := descent_some _h
    exact Prod.Lex.left _ _ (by simp)

theorem nf_sorted {w : List A} (h : w.IsChain (· ≤ ·)) : nf br w = word w := by
  rw [nf]; split
  · rfl
  · next h' => rw [descent_none.2 h] at h'; cases h'

/-- The normal form of a polynomial. -/
noncomputable def nfL : Poly A k →ₗ[k] Poly A k :=
  (Finsupp.linearCombination k fun w : FreeMonoid A => nf br w.toList) ∘ₗ
    (MonoidAlgebra.coeffLinearEquiv k).toLinearMap

theorem nfL_word (w : List A) : nfL br (word w) = nf br w := by
  show Finsupp.linearCombination k _ (Finsupp.single _ _) = _
  rw [Finsupp.linearCombination_single, one_smul]; rfl

/-- The relation `a b - b a - [a, b]`. -/
noncomputable def rel (a b : A) : Poly A k := word [a] * word [b] - word [b] * word [a] - lin (br a b)

theorem nfL_lin (u v : List A) (x : A →₀ k) :
    nfL br (word u * lin x * word v) = x.sum fun e c => c • nf br (u ++ e :: v) := by
  rw [lin_eq_sum, Finsupp.sum, Finset.mul_sum, Finset.sum_mul, map_sum]
  refine Finset.sum_congr rfl fun e _ => ?_
  rw [mul_smul_comm, smul_mul_assoc, map_smul, ← word_append, ← word_append, nfL_word]
  simp

theorem nfL_rel_iff (u v : List A) (a b : A) :
    nfL br (word u * rel br a b * word v) = 0 ↔
      nf br (u ++ a :: b :: v) =
        nf br (u ++ b :: a :: v) + (br a b).sum fun e c => c • nf br (u ++ e :: v) := by
  have h1 : (word u * rel br a b * word v : Poly A k) =
      word (u ++ a :: b :: v) - word (u ++ b :: a :: v) - word u * lin (br a b) * word v := by
    have e : ∀ x y : A, (word (u ++ x :: y :: v) : Poly A k) =
        word u * (word [x] * word [y]) * word v := by
      intro x y
      rw [← word_append, ← word_append, ← word_append]; simp
    rw [e, e, rel]; noncomm_ring
  rw [h1, map_sub, map_sub, nfL_word, nfL_word, nfL_lin, sub_sub, sub_eq_zero]

/-- The bracket of a vector with a letter. -/
noncomputable def brL (x : A →₀ k) (b : A) : A →₀ k := x.sum fun e c => c • br e b

variable {br}

/-- If `nf` respects the relations between `u` and `v`, it respects them for vectors. -/
theorem nfL_brL {u v : List A} {b : A} (h : ∀ e, nfL br (word u * rel br e b * word v) = 0)
    (x : A →₀ k) :
    nfL br (word u * (lin x * word [b] - word [b] * lin x) * word v) =
      nfL br (word u * lin (brL br x b) * word v) := by
  rw [← sub_eq_zero, ← map_sub]
  have e : (word u * (lin x * word [b] - word [b] * lin x) * word v -
      word u * lin (brL br x b) * word v : Poly A k) =
      x.sum fun e c => c • (word u * rel br e b * word v) := by
    have h1 : (lin (brL br x b) : Poly A k) = x.sum fun e c => c • lin (br e b) := by
      rw [brL, Finsupp.sum, map_sum]
      exact Finset.sum_congr rfl fun _ _ => map_smul _ _ _
    rw [h1, lin_eq_sum]
    simp only [Finsupp.sum, rel, Finset.mul_sum, Finset.sum_mul, ← Finset.sum_sub_distrib,
      mul_sub, sub_mul, smul_sub, mul_smul_comm, smul_mul_assoc]
  rw [e, Finsupp.sum, map_sum]
  exact Finset.sum_eq_zero fun e _ => by rw [map_smul, h, smul_zero]

/-- The bracket is alternating and satisfies the Jacobi identity on letters. -/
structure IsLie (br : A → A → A →₀ k) : Prop where
  alt : ∀ a, br a a = 0
  skew : ∀ a b, br b a = -br a b
  jacobi : ∀ a b c, brL br (br a b) c + brL br (br b c) a + brL br (br c a) b = 0

/-- The value of a word rewritten at a descent. -/
theorem nf_descent {w u v : List A} {a b : A} (h : descent w = some (u, a, b, v)) :
    nfL br (word u * rel br a b * word v) = 0 := by
  rw [nfL_rel_iff]
  obtain ⟨rfl, -⟩ := descent_some h
  conv_lhs => rw [nf]
  split
  · next h' => rw [h] at h'; cases h'
  · next h' =>
    rw [h] at h'
    simp only [Option.some.injEq, Prod.mk.injEq] at h'
    obtain ⟨rfl, rfl, rfl, rfl⟩ := h'
    rfl

omit [LinearOrder A] in
/-- A relation at `(a, b)` holds if and only if it holds at `(b, a)`. -/
theorem rel_swap (hL : IsLie br) (a b : A) : rel br b a = -rel br a b := by
  simp only [rel, hL.skew a b, map_neg]; abel

omit [LinearOrder A] in
theorem rel_self (hL : IsLie br) (a : A) : rel br a a = 0 := by
  simp [rel, hL.alt]

/-- Two rewritings of a word at an overlap `a b c` agree modulo relations around
shorter words: the difference is the Jacobi sum. -/
theorem overlap {u v : List A} {a b c : A} (hL : IsLie br)
    (hs : ∀ e d, nfL br (word u * rel br e d * word v) = 0)
    (h1 : nfL br (word (u ++ [b]) * rel br a c * word v) = 0)
    (h2 : nfL br (word u * rel br b c * word (a :: v)) = 0)
    (h3 : nfL br (word u * rel br a c * word (b :: v)) = 0)
    (h4 : nfL br (word (u ++ [c]) * rel br a b * word v) = 0) :
    nfL br (word (u ++ [a]) * rel br b c * word v) =
      nfL br (word u * rel br a b * word (c :: v)) := by
  have c1 := nfL_brL (b := c) (fun e => hs e c) (br a b)
  have c2 := nfL_brL (b := a) (fun e => hs e a) (br b c)
  have c3 := nfL_brL (b := b) (fun e => hs e b) (br c a)
  have j : nfL br (word u * lin (brL br (br a b) c) * word v) +
      nfL br (word u * lin (brL br (br b c) a) * word v) +
      nfL br (word u * lin (brL br (br c a) b) * word v) = 0 := by
    rw [← map_add, ← map_add, ← add_mul, ← add_mul, ← mul_add, ← mul_add, ← map_add, ← map_add,
      hL.jacobi]
    simp
  rw [← c1, ← c2, ← c3] at j
  have cons : ∀ x : A, (word (x :: v) : Poly A k) = word [x] * word v := fun x => by
    rw [← word_append]; rfl
  have e : (word (u ++ [a]) * rel br b c * word v : Poly A k) =
      word u * rel br a b * word (c :: v) + word (u ++ [b]) * rel br a c * word v +
      word u * rel br b c * word (a :: v) - word u * rel br a c * word (b :: v)
      - word (u ++ [c]) * rel br a b * word v
      + (word u * (lin (br a b) * word [c] - word [c] * lin (br a b)) * word v +
        word u * (lin (br b c) * word [a] - word [a] * lin (br b c)) * word v +
        word u * (lin (br c a) * word [b] - word [b] * lin (br c a)) * word v) := by
    rw [cons, cons, cons, word_append, word_append, word_append, hL.skew a c]
    simp only [rel, map_neg]
    noncomm_ring
  rw [e]
  simp only [map_add, map_sub, h1, h2, h3, h4, j]
  simp

/-- **Independence of the descent.**  Under the Jacobi identity the normal form
respects every relation in every context. -/
theorem nfL_rel (hL : IsLie br) : ∀ (n i : ℕ) (u v : List A) (a b : A),
    (u ++ a :: b :: v).length = n → b < a → inv (u ++ a :: b :: v) = i →
    nfL br (word u * rel br a b * word v) = 0 := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n IHn =>
  -- relations in shorter contexts, without the condition `b < a`
  have short : ∀ (u v : List A) (a b : A), (u ++ a :: b :: v).length < n →
      nfL br (word u * rel br a b * word v) = 0 := by
    intro u v a b hl
    rcases lt_trichotomy a b with h | rfl | h
    · have h1 := IHn _ (by simpa using hl) _ u v b a rfl h rfl
      rw [rel_swap hL b a]
      simpa using h1
    · simp [rel_self hL]
    · exact IHn _ hl _ u v a b rfl h rfl
  intro i
  induction i using Nat.strong_induction_on with
  | _ i IHi =>
  -- two descents at different places, the first one being used by `nf`, or not
  have disj : ∀ (u m v : List A) (a b c d : A),
      (u ++ a :: b :: (m ++ c :: d :: v)).length = n →
      inv (u ++ a :: b :: (m ++ c :: d :: v)) = i → b < a → d < c →
      nfL br (word u * rel br a b * word (m ++ c :: d :: v)) =
        nfL br (word (u ++ a :: b :: m) * rel br c d * word v) := by
    intro u m v a b c d hn hi hab hcd
    -- both relations differ by relations with fewer inversions or shorter words
    have i1 : nfL br (word u * rel br a b * word (m ++ d :: c :: v)) = 0 := by
      refine IHi _ ?_ u _ a b (by simpa using hn) hab rfl
      rw [← hi]
      simpa using inv_swap_lt hcd v (u ++ a :: b :: m)
    have i2 : nfL br (word (u ++ b :: a :: m) * rel br c d * word v) = 0 := by
      refine IHi _ ?_ _ v c d (by simpa using hn) hcd rfl
      rw [← hi]
      simpa using inv_swap_lt hab (m ++ c :: d :: v) u
    have i3 : nfL br (word u * rel br a b * (word m * lin (br c d) * word v)) = 0 := by
      have : (word u * rel br a b * (word m * lin (br c d) * word v) : Poly A k) =
          (br c d).sum fun e t => t • (word u * rel br a b * word (m ++ e :: v)) := by
        rw [lin_eq_sum]
        simp only [Finsupp.sum, Finset.mul_sum, Finset.sum_mul, mul_smul_comm, smul_mul_assoc]
        refine Finset.sum_congr rfl fun e _ => ?_
        rw [← word_append, ← word_append]; simp
      rw [this, Finsupp.sum, map_sum]
      refine Finset.sum_eq_zero fun e _ => ?_
      rw [map_smul, short _ _ _ _ (by rw [← hn]; simp), smul_zero]
    have i4 : nfL br (word u * lin (br a b) * word m * rel br c d * word v) = 0 := by
      have : (word u * lin (br a b) * word m * rel br c d * word v : Poly A k) =
          (br a b).sum fun e t => t • (word (u ++ e :: m) * rel br c d * word v) := by
        rw [lin_eq_sum]
        simp only [Finsupp.sum, Finset.mul_sum, Finset.sum_mul, mul_smul_comm, smul_mul_assoc]
        refine Finset.sum_congr rfl fun e _ => ?_
        rw [← word_append, ← word_append]; simp
      rw [this, Finsupp.sum, map_sum]
      refine Finset.sum_eq_zero fun e _ => ?_
      rw [map_smul, short _ _ _ _ (by rw [← hn]; simp), smul_zero]
    have two : ∀ (l : List A) (x y : A) (r : List A), (word (l ++ x :: y :: r) : Poly A k) =
        word l * (word [x] * word [y]) * word r := by
      intro l x y r
      rw [← word_append, ← word_append, ← word_append]; simp
    have e : (word u * rel br a b * word (m ++ c :: d :: v) : Poly A k) -
        word (u ++ a :: b :: m) * rel br c d * word v =
        word u * rel br a b * word (m ++ d :: c :: v) -
        word (u ++ b :: a :: m) * rel br c d * word v +
        word u * rel br a b * (word m * lin (br c d) * word v) -
        word u * lin (br a b) * word m * rel br c d * word v := by
      rw [two, two, two, two]
      simp only [rel]
      noncomm_ring
    rw [← sub_eq_zero, ← map_sub, e]
    simp only [map_sub, map_add, i1, i2, i3, i4]
    simp
  have over : ∀ (u v : List A) (a b c : A), (u ++ a :: b :: c :: v).length = n →
      inv (u ++ a :: b :: c :: v) = i → b < a → c < b →
      nfL br (word (u ++ [a]) * rel br b c * word v) =
        nfL br (word u * rel br a b * word (c :: v)) := by
    intro u v a b c hn hi hab hbc
    have l1 : inv (u ++ b :: a :: c :: v) < i := hi ▸ inv_swap_lt hab (c :: v) u
    have l2 : inv (u ++ b :: c :: a :: v) < i := by
      refine lt_trans ?_ l1
      simpa using inv_swap_lt (hbc.trans hab) v (u ++ [b])
    have l3 : inv (u ++ a :: c :: b :: v) < i := by
      rw [← hi]; simpa using inv_swap_lt hbc v (u ++ [a])
    have l4 : inv (u ++ c :: a :: b :: v) < i :=
      lt_trans (inv_swap_lt (hbc.trans hab) (b :: v) u) l3
    refine overlap hL (fun e d => short _ _ _ _ (by rw [← hn]; simp)) ?_ ?_ ?_ ?_
    · exact IHi _ (by simpa using l1) _ _ _ _ (by simpa using hn) (hbc.trans hab) rfl
    · exact IHi _ l2 _ _ _ _ (by simpa using hn) hbc rfl
    · exact IHi _ l3 _ _ _ _ (by simpa using hn) (hbc.trans hab) rfl
    · exact IHi _ (by simpa using l4) _ _ _ _ (by simpa using hn) hab rfl
  intro u v a b hn hab hi
  -- compare with the descent used by `nf`
  obtain ⟨⟨u', a', b', v'⟩, hd⟩ : ∃ d, descent (u ++ a :: b :: v) = some d := by
    rw [← Option.ne_none_iff_exists']
    intro h0
    have h1 := (List.isChain_append.1 (descent_none.1 h0)).2.1
    exact absurd (List.isChain_cons_cons.1 h1).1 (not_le.2 hab)
  have h0 := nf_descent (br := br) hd
  obtain ⟨hw, hab'⟩ := descent_some hd
  rcases List.append_eq_append_iff.1 hw with ⟨t, ht1, ht2⟩ | ⟨t, ht1, ht2⟩
  · -- `nf` uses a descent at the same place or further right
    rcases t with _ | ⟨x, _ | ⟨y, m⟩⟩
    · simp at ht2 ht1
      obtain ⟨rfl, rfl, rfl⟩ := ht2
      rw [← ht1]; exact h0
    · simp at ht2
      obtain ⟨rfl, rfl, rfl⟩ := ht2
      rw [← over u v' a b b' hn hi hab hab', ← ht1]; exact h0
    · simp at ht2
      obtain ⟨rfl, rfl, rfl⟩ := ht2
      rw [disj u m v' a b a' b' (by simpa using hn) (by simpa using hi) hab hab']
      rw [ht1] at h0; exact h0
  · rcases t with _ | ⟨x, _ | ⟨y, m⟩⟩
    · simp at ht2 ht1
      obtain ⟨rfl, rfl, rfl⟩ := ht2
      rw [ht1]; exact h0
    · simp at ht2
      obtain ⟨rfl, rfl, rfl⟩ := ht2
      subst ht1
      rw [over u' v a' b' b (by simpa using hn) (by simpa using hi) hab' hab]; exact h0
    · simp at ht2
      obtain ⟨rfl, rfl, rfl⟩ := ht2
      subst ht1
      rw [disj u' m v a' b' a b (by simpa using hn) (by simpa using hi) hab' hab] at h0
      exact h0

end GroebnerShirshov.PBW
