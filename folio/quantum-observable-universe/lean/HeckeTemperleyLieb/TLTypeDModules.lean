import HeckeTemperleyLieb.TLTypeDGraph
import HeckeTemperleyLieb.TLExceptionalModules
import HeckeTemperleyLieb.TLGluedTypeD

/-!
# The modules over the algebra of type `D`

`modules_D`: let `4 ∣ k` and `m = k / 2`. Over any commutative ring with the hypotheses of the modular category at
level `k`, the algebra `B = V_0 ⊕ V_k` is commutative and separable and has one module `M c` for every vertex `c`
of the graph `D_{m+2}`. These modules have only scalar endomorphisms, there are no morphisms between different
ones, and every module is a direct summand of a sum of them. The local ones are

* `M c = V_c ⊕ V_{k-c}` for the even `c < m`, with `M 0 ≅ B`;
* `M m` and `M (m+1)`, two different modules on the same object `V_m`.

Every local module is a direct summand of a sum of copies of these.

-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, §4 and §7
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLPathPresheaf

open CategoryTheory MonoidalCategory Finset _root_.MathlibExt Module
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebPath QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLGluedBraided
open QOU.HeckeTemperleyLieb.TLExceptional QOU.HeckeTemperleyLieb.TLTypeD SeparableAlgebra LinPresheafCat
open IdempotentRankAtStalk

variable {K : Type*} [CommRing K] {δ ε : K} {m : ℕ}

/-- The Temperley–Lieb category at level `2m` acts on the paths of `D_{m+2}`. -/
theorem actionD (T : MarkovTower δ ε) (hε : δ * ε = 1) (hm : 2 ≤ m) (he : m % 2 = 0)
    (hg : ∀ j ≤ 2 * m, IsUnit (qint δ (j + 1))) (h2 : IsUnit (2 : K)) (h0 : qint δ (2 * m + 2) = 0) :
    GraphAction T (AdjD m) (weightD hg h2) where
  symm := adjD_symm m
  inv := (weight_of_eigenvector _ (eigen_D hm hg h2 h0)).1
  sum := (weight_of_eigenvector _ (eigen_D hm hg h2 h0)).2
  negl := act_eq_zero_of_negl _ _ _ T hε (k := 2 * m)
    (fun i hi => jw_spec_of_isUnit δ i fun j hj => hg j (by omega)) (isUnit_tau T hε hg)
    (jw_D hm he hg h2 h0)

/-- The numbers of the `V_i` in the module of the vertex `c`. -/
theorem endD_zero (hm : 2 ≤ m) {i : ℕ} : endD m 0 i = if i = 0 ∨ i = 2 * m then 1 else 0 := by
  unfold endD; split_ifs <;> omega

/-- The colours of the vertices. -/
def colourD (m : ℕ) (a : Fin (m + 2)) : ℕ := if (a : ℕ) ≤ m then a % 2 else 0

theorem colourD_spec (he : m % 2 = 0) (a x : Fin (m + 2)) (h : AdjD m a x) :
    (colourD m a + colourD m x) % 2 = 1 := by
  unfold AdjD Step at h
  unfold colourD
  split_ifs <;> omega

theorem colourD_le (a : Fin (m + 2)) : colourD m a ≤ 1 := by unfold colourD; split_ifs <;> omega

theorem reach_D (hm : 2 ≤ m) (c : Fin (m + 2)) : Reach (AdjD m) 0 c := by
  have key : ∀ n (hn : n ≤ m), Reach (AdjD m) 0 ⟨n, by omega⟩ := by
    intro n
    induction n with
    | zero => exact fun _ => Reach.base (adjD_symm m) (x := ⟨1, by omega⟩) (Or.inl (Or.inl ⟨rfl, by
        show 1 ≤ m; omega⟩))
    | succ n ih => exact fun hn => Reach.cons (Or.inr (Or.inl ⟨rfl, hn⟩)) (ih (by omega))
  obtain ⟨c, hc⟩ := c
  rcases Nat.lt_or_ge m c with h | h
  · obtain rfl : c = m + 1 := by omega
    exact Reach.cons (Or.inr (Or.inr ⟨by show m - 1 + 1 = m; omega, rfl⟩)) (key (m - 1) (by omega))
  · exact key c h

section Twists

variable {q ι : K}

/-- Moving the label `c` to `2m - c` multiplies the twist by `(-1)^(m-c)`. -/
theorem θval_flip (he : m % 2 = 0) (hι : ι ^ 2 = -1) (hz : (-q ^ 2) ^ (2 * m + 2) = -1) {c : ℕ} (hc : c ≤ m) :
    θval ι q (2 * m - c) = (-1) ^ (m - c) * θval ι q c := by
  have hz' : q ^ (2 * (2 * m + 2)) = -1 := by
    rw [pow_mul, ← hz, Even.neg_pow (by rw [Nat.even_iff]; omega)]
  have h4 : ι ^ 4 = 1 := by linear_combination (ι ^ 2 - 1) * hι
  obtain ⟨d, rfl⟩ : ∃ d, m = c + d := ⟨m - c, by omega⟩
  rw [show 2 * (c + d) - c = c + 2 * d by omega, show c + d - c = d by omega, θval, θval,
    show (c + 2 * d) * (c + 2 * d) = 4 * (c * d + d * d) + c * c by ring,
    show (c + 2 * d) * (c + 2 * d + 2) = 2 * (2 * (c + d) + 2) * d + c * (c + 2) by ring,
    pow_add, pow_add, pow_mul ι 4, h4, one_pow, pow_mul q _ d, hz']
  ring

/-- The twists are units. -/
theorem isUnit_θval (hι : ι ^ 2 = -1) (hq : IsUnit q) (i : ℕ) : IsUnit (θval ι q i) :=
  ((isUnit_of_mul_eq_one ι (-ι) (by linear_combination -hι)).pow _).mul (hq.pow _)

/-- The power of `ι q` that decides the twist of `V_{2m}` is `1`. -/
theorem top_pow (he : m % 2 = 0) (hι : ι ^ 2 = -1) (hz : (-q ^ 2) ^ (2 * m + 2) = -1) :
    (ι * q) ^ (2 * m * (2 * m + 2)) = 1 := by
  rw [show 2 * m * (2 * m + 2) = 2 * (2 * m + 2) * m by ring, pow_mul, pow_mul,
    show (ι * q) ^ 2 = -q ^ 2 by rw [mul_pow, hι]; ring, hz]
  exact Even.neg_one_pow (Nat.even_iff.2 he)

end Twists

/-- **The algebra of type `D`** with its universal element: the object `V_0 ⊕ V_{2m}` represents the closed
functions at the end `0` of the arm, and it is commutative and separable. -/
theorem exists_rep_D (T : MarkovTower δ ε) (hε : δ * ε = 1) (hm : 2 ≤ m) (he : m % 2 = 0)
    (hg : ∀ j ≤ 2 * m, IsUnit (qint δ (j + 1))) (h2 : IsUnit (2 : K)) {q ι : K} (hq : IsUnit q)
    (hδ : δ = q ^ 2 + Ring.inverse q ^ 2) (hι : ι ^ 2 = -1) (h0 : qint δ (2 * m + 2) = 0)
    (hz : (-q ^ 2) ^ (2 * m + 2) = -1) (hℓ : IsUnit (2 * (((2 * m : ℕ) : K) + 2))) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    ∃ (B : TLMonObj T hε) (R : (pathAlg (actionD T hε hm he hg h2 h0) hε 0 (μ := vecD hg h2)
      (fun _ _ _ => rfl)).Rep B), IsSumOf (fun l : Fin (2 * m + 1) =>
      obj T hε hg l (by omega)) B (fun l => endD m 0 l) ∧
        letI := R.monObj
        IsCommMonObj B ∧ SeparableAlgebra.Separable B := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  let H := actionD T hε hm he hg h2 h0
  have hμ : ∀ a x, AdjD m a x → weightD hg h2 a x = ((vecD hg h2 x * (vecD hg h2 a)⁻¹ : Kˣ) : K) :=
    fun _ _ _ => rfl
  have ht0 : endD m 0 0 = 1 := by rw [endD_zero hm, if_pos (Or.inl rfl)]
  have ht : ∀ i, endD m 0 i ≤ 1 := fun i => by rw [endD_zero hm]; split_ifs <;> omega
  have ht' : ∀ i, endD m 0 i ≠ 0 → i = 0 ∨ i = 2 * m := fun i h => by
    by_contra h'; exact h ((endD_zero hm).trans (if_neg h'))
  have hodd : ∀ i ≤ 2 * m, i % 2 = 1 → endD m 0 i = 0 := fun i _ hi =>
    (endD_zero hm).trans (if_neg (by omega))
  have hr : ∀ n < 2 * m, rk (cutE H.symm (· = (0 : Fin (m + 2))) 0 H.inv H.sum n (jw δ n)) =
      fun _ => endD m 0 (n + 1) := fun n hn => rk_end_D hm hg h2 h0 n (by omega) 0
  have hF := free_elems_obj H hε 0 hg (endD m 0) ht0 (fun i _ => ht i) hr
  obtain ⟨B, hB, ⟨R⟩⟩ := exists_monObj H hε 0 hg hq hδ hι h0 hz hℓ hμ (endD m 0) ht0 (fun i _ => ht i) hodd
    (even_two_mul m) hr
  obtain ⟨d, hd⟩ := h2.exists_left_inv
  have hsum : d * ∑ l : Fin (2 * m + 1), (endD m 0 l : K) * qint δ (l + 1) = 1 := by
    have h1 : ∀ l : Fin (2 * m + 1), (endD m 0 l : K) * qint δ (l + 1) =
        (if l = 0 then 1 else 0) + if l = Fin.last (2 * m) then 1 else 0 := fun l => by
      rw [endD_zero hm]
      by_cases h : (l : ℕ) = 0
      · obtain rfl : l = 0 := Fin.ext h
        rw [if_pos (Or.inl h), if_pos rfl, if_neg fun e => by
          have := congrArg Fin.val e; simp at this; omega]
        simp [qint_one]
      by_cases h' : (l : ℕ) = 2 * m
      · obtain rfl : l = Fin.last (2 * m) := Fin.ext h'
        rw [if_pos (Or.inr h'), if_neg fun e => h (congrArg Fin.val e), if_pos rfl, Fin.val_last,
          TLGluedBraided.qint_last hq hδ h0 hz hℓ (even_two_mul m)]
        simp
      · rw [if_neg (not_or.2 ⟨h, h'⟩), if_neg fun e => h (congrArg Fin.val e),
          if_neg fun e => h' (congrArg Fin.val e)]
        simp
    rw [sum_congr rfl fun l _ => h1 l, sum_add_distrib, sum_ite_eq', sum_ite_eq', if_pos (mem_univ _),
      if_pos (mem_univ _), one_add_one_eq_two, hd]
  refine ⟨B, R, hB, comm_and_separable H hε 0 hμ hg hq hδ hι h0 hz hℓ hF (by omega) ht0
    (fun i _ => ht i) (fun l _ hl => ?_) (fun i hi j hj hti htj x y => ?_) hsum hB R⟩
  · obtain rfl | rfl := ht' l hl
    · exact ⟨rfl, by rw [zero_mul, pow_zero]⟩
    · exact ⟨by omega, top_pow he hι hz⟩
  · obtain rfl | rfl := ht' i hti
    · exact (com_zero H hε 0 hμ hq hδ hι y x).2
    obtain rfl | rfl := ht' j htj
    · exact (com_zero H hε 0 hμ hq hδ hι x y).1
    refine com_same H hε 0 hμ hg hq hδ hι h0 hz hℓ hF (by omega) hodd (by omega) hi (ht _)
      (fun a _ ha _ => ?_) x y
    obtain rfl : a = 0 := by omega
    rw [top_pow he hι hz, Nat.sub_zero, Even.neg_one_pow (even_two_mul m)]
    simp

/-- **The modules over the algebra of type `D`.** Let `m ≥ 2` be even and `k = 2 m`. Over any commutative ring with
the hypotheses of the modular category at level `k`, the algebra `B = V_0 ⊕ V_k` is commutative and separable and
has one module `M c` for every vertex `c` of `D_{m+2}`. The modules `M c` have only scalar endomorphisms, there are
no morphisms between different ones, and every module is a direct summand of a sum of them. The local ones are
`M c = V_c ⊕ V_{k-c}` for the even `c < m` and the two modules `M m` and `M (m+1)` on `V_m`, and every local module
is a direct summand of a sum of copies of these. -/
theorem modules_D (T : MarkovTower δ ε) (hε : δ * ε = 1) (hm : 2 ≤ m) (he : m % 2 = 0)
    (hg : ∀ j ≤ 2 * m, IsUnit (qint δ (j + 1))) {q ι : K} (hq : IsUnit q)
    (hδ : δ = q ^ 2 + Ring.inverse q ^ 2) (hι : ι ^ 2 = -1) (h0 : qint δ (2 * m + 2) = 0)
    (hz : (-q ^ 2) ^ (2 * m + 2) = -1) (hℓ : IsUnit (2 * (((2 * m : ℕ) : K) + 2))) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    ∃ (B : TLMonObj T hε) (_ : MonObj B) (M : Fin (m + 2) → Mod_ (TLMonObj T hε) B),
      IsSumOf (fun l : Fin (2 * m + 1) => obj T hε hg l (by omega)) B
        (fun l => if (l : ℕ) = 0 ∨ (l : ℕ) = 2 * m then 1 else 0) ∧
      IsCommMonObj B ∧ Separable B ∧ Nonempty (M 0 ≅ Mod_.regular B) ∧
      (∀ c : Fin (m + 2), (c : ℕ) < m → (c : ℕ) % 2 = 0 →
        IsSumOf (fun l : Fin (2 * m + 1) => obj T hε hg l (by omega)) (M c).X
          fun l => if (l : ℕ) = c ∨ (l : ℕ) + c = 2 * m then 1 else 0) ∧
      (∀ c : Fin (m + 2), m ≤ (c : ℕ) →
        IsSumOf (fun l : Fin (2 * m + 1) => obj T hε hg l (by omega)) (M c).X
          fun l => if (l : ℕ) = m then 1 else 0) ∧
      IsModuleList K M fun c => (c : ℕ) % 2 = 0 ∨ (c : ℕ) = m + 1 := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  have h2 : IsUnit (2 : K) := isUnit_of_mul_isUnit_left hℓ
  obtain ⟨B, R, hB, hcs⟩ := exists_rep_D T hε hm he hg h2 hq hδ hι h0 hz hℓ
  let H := actionD T hε hm he hg h2 h0
  rw [← monObj_repCat H hε (fun _ _ _ => rfl) (colourD_spec he) colourD_le R] at hcs
  have hS := isSumOf_obj_tensor (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ ⟨m, by omega⟩ ⟨m, by omega⟩
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  have hM := isModularFamily (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ
  have hle : ∀ (c : Fin (m + 2)) i, endD m c i ≤ 1 := fun c i => by unfold endD; split_ifs <;> omega
  refine Exists.elim (exists_isModuleList_of_isUnit H hε (fun _ _ _ => rfl) (colourD_spec he) colourD_le hg hq
    hδ hι h0 hz hℓ R (reach_D hm) hcs.2 (fun c i => endD m c i) (fun c => ?_)
    (fun c n hn => rk_end_D hm hg h2 h0 n (by omega) c) (fun c => (c : ℕ) % 2 = 0 ∨ (c : ℕ) = m + 1)
    (fun c => θval ι q (if (c : ℕ) < m then c else m)) (Or.inl rfl) ?_ hB (fun c _ i _ => hle c i)
    (fun c hc => ?_) (fun c hc i hi hne => ?_) fun c hc => ?_) ?_
  · have h1 : (0 = c) ↔ (c : ℕ) = 0 := ⟨fun h => h ▸ rfl, fun h => (Fin.ext h).symm⟩
    simp only [h1]
    unfold endD
    split_ifs <;> omega
  · show θval ι q (if ((0 : Fin (m + 2)) : ℕ) < m then ((0 : Fin (m + 2)) : ℕ) else m) = 1
    rw [if_pos (show ((0 : Fin (m + 2)) : ℕ) < m by rw [Fin.val_zero]; omega), Fin.val_zero]
    simp [θval]
  · refine exists_isSumOf_le hS (fun l m hlm f => hM.hom_eq_zero hlm f) fun l => ?_
    have h1 := l.2
    have h3 := c.2
    dsimp only
    have h4 : endD m c l = 0 ∨ ((l : ℕ) ≤ 2 * m ∧ (l : ℕ) % 2 = 0) := by
      rcases Nat.lt_or_ge (c : ℕ) m with h | h
      · have := endD_arm h l
        omega
      · have := endD_end h l
        omega
    unfold fusionN
    rcases h4 with h4 | h4
    · rw [h4]; exact Nat.zero_le _
    · rw [if_pos (by omega)]; exact hle c l
  · dsimp only at hc hne ⊢
    by_cases h : (c : ℕ) < m
    · rw [if_pos h]
      by_cases h' : i = c
      · rw [h']
      obtain rfl : i = 2 * m - c := by
        by_contra h''
        have := endD_arm h i
        omega
      rw [θval_flip he hι hz h.le, Even.neg_one_pow (Nat.even_iff.2 (by omega)), _root_.one_mul]
    · rw [if_neg h]
      have h' : i = m := by
        by_contra h''
        have := endD_end (not_lt.1 h) i
        omega
      rw [h']
  · have hcm : (c : ℕ) < m := by have := c.2; dsimp only at hc; omega
    refine ⟨2 * m, le_rfl, fun i _ => hle c i, c, by omega, 2 * m - c, by omega, ?_, ?_, ?_⟩
    · have := endD_arm hcm c
      dsimp only
      omega
    · have := endD_arm hcm (2 * m - c)
      dsimp only
      omega
    · rw [θval_flip he hι hz hcm.le, Odd.neg_one_pow (Nat.odd_iff.2 (by omega))]
      have := h2.mul (isUnit_θval hι hq c)
      convert this using 1
      ring
  · rintro M ⟨hreg, hsum, hlist⟩
    refine ⟨B, _, M, ?_, hcs.1, hcs.2, hreg, fun c h h' => ?_, fun c h => ?_, hlist⟩
    · convert hB using 2 with l
      exact (endD_zero hm).symm
    · convert hsum c (Or.inl h') using 2 with l
      exact (if_pos h).symm
    · convert hsum c (by have := c.2; omega) using 2 with l
      exact (if_neg (not_lt.2 h)).symm

end QOU.HeckeTemperleyLieb.TLPathPresheaf
