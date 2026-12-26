import HeckeTemperleyLieb.TLExceptionalSix
import HeckeTemperleyLieb.TLExceptionalEight
import HeckeTemperleyLieb.TLLocalModules

/-!
# The modules over the algebras of type `E₆` and `E₈`

* `modules_eight`: over the algebra `V_0 ⊕ V_10 ⊕ V_18 ⊕ V_28` at level `28` there is one module
  for each of the eight vertices of `E₈`. They have scalar endomorphisms and no morphisms between
  different ones, and every module is a direct summand of a sum of them. The local ones are the
  algebra itself and `V_6 ⊕ V_12 ⊕ V_16 ⊕ V_22`.
* `modules_six`: the same for `V_0 ⊕ V_6` at level `10` and the six vertices of `E₆`. The local
  ones are the algebra itself, `V_4 ⊕ V_10` and `V_3 ⊕ V_7`.

-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, §6
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLPathPresheaf

open CategoryTheory MonoidalCategory Finset _root_.MathlibExt Module
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebPath QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLGluedBraided
open QOU.HeckeTemperleyLieb.TLExceptional SeparableAlgebra LinPresheafCat
open IdempotentRankAtStalk

/-! ### Paths to a fixed vertex -/

section Reach

variable {V : Type*} {A : V → V → Prop}

/-- There is a path of positive length from `c` to `v` that goes on forever. -/
def Reach (A : V → V → Prop) (v c : V) : Prop :=
  ∃ (n : ℕ) (g : IPath A), g.1 0 = c ∧ g.1 (n + 1) = v

theorem Reach.cons {v x c : V} (h : A c x) (hx : Reach A v x) : Reach A v c := by
  obtain ⟨n, g, h0, hn⟩ := hx
  refine ⟨n + 1, ⟨fun t => Nat.casesOn t c g.1, fun t => ?_⟩, rfl, hn⟩
  cases t with
  | zero => show A c (g.1 0); rwa [h0]
  | succ t => exact g.2 t

theorem Reach.base (hA : ∀ a b, A a b → A b a) {v x : V} (h : A v x) : Reach A v v :=
  ⟨1, ⟨fun t => if t % 2 = 0 then v else x, fun t => by
    dsimp only
    rcases Nat.mod_two_eq_zero_or_one t with h1 | h1
    · rw [if_pos h1, if_neg (by omega)]; exact h
    · rw [if_neg (by omega), if_pos (by omega)]; exact hA _ _ h⟩, rfl, rfl⟩

end Reach

variable {K : Type*} [CommRing K] {δ ε : K}

/-- The colours of the vertices of a tree whose vertices alternate along the longest arm. -/
def colour {m : ℕ} (b : Fin m → Bool) (a : Fin m) : ℕ := if b a then 1 else 0

theorem colour_le {m : ℕ} (b : Fin m → Bool) (a : Fin m) : colour b a ≤ 1 := by
  unfold colour; split_ifs <;> omega

/-- The numbers of the `V_i` in the module of the vertex `c`, from a table. -/
def mult {m : ℕ} (L : List (List ℕ)) (v c : Fin m) : ℕ → ℕ
  | 0 => if v = c then 1 else 0
  | n + 1 => entry L n c

/-! ### Type `E₈` -/

/-- The colours of the vertices of `E₈`. -/
def colourEight : Fin 8 → ℕ := colour ![false, true, false, true, false, true, false, true]

theorem colourEight_spec : ∀ a x, Adj (m := 8) edgesEight a x →
    (colourEight a + colourEight x) % 2 = 1 := by decide

theorem colourEight_le (a : Fin 8) : colourEight a ≤ 1 := colour_le _ a

theorem reach_eight : ∀ c, Reach (Adj (m := 8) edgesEight) 0 c := by
  have h0 : Reach (Adj (m := 8) edgesEight) 0 0 :=
    Reach.base (adj_symm _) (x := 1) (by decide)
  have h1 := Reach.cons (c := 1) (by decide) h0
  have h2 := Reach.cons (c := 2) (by decide) h1
  have h3 := Reach.cons (c := 3) (by decide) h2
  have h4 := Reach.cons (c := 4) (by decide) h3
  have h5 := Reach.cons (c := 5) (by decide) h4
  have h6 := Reach.cons (c := 6) (by decide) h5
  have h7 := Reach.cons (c := 7) (by decide) h4
  intro c
  fin_cases c <;> assumption

theorem rank_eight (hg : ∀ j ≤ 28, IsUnit (qint δ (j + 1))) (h0 : qint δ (28 + 2) = 0)
    (T : MarkovTower δ ε) (hε : δ * ε = 1) (c : Fin 8) (n : ℕ) (hn : n < 28) :
    rk (cutE (actionEight T hε hg h0).symm (· = 0) c (actionEight T hε hg h0).inv
      (actionEight T hε hg h0).sum n (jw δ n)) = fun _ => mult endTableEight 0 c (n + 1) :=
  rk_end_eight hg h0 n (by omega) c

theorem mult_eight_zero : ∀ i ≤ 28, mult endTableEight (0 : Fin 8) 0 i =
    if i = 0 ∨ i = 10 ∨ i = 18 ∨ i = 28 then 1 else 0 := by decide

theorem mult_eight_six : ∀ i ≤ 28, mult endTableEight (0 : Fin 8) 6 i =
    if i = 6 ∨ i = 12 ∨ i = 16 ∨ i = 22 then 1 else 0 := by decide

/-- Two labels for every vertex that is not local. -/
theorem pairs_eight : ∀ c : Fin 8, ¬ (c = 0 ∨ c = 6) →
    (∀ i ≤ 10, mult endTableEight 0 c i ≤ 1) ∧ ∃ i ≤ 10, ∃ j ≤ 10,
      mult endTableEight 0 c i = 1 ∧ mult endTableEight 0 c j = 1 ∧ i % 2 = j % 2 ∧
        ∃ d ≤ 29, i * (i + 2) = j * (j + 2) + 4 * d ∧ 1 ≤ d := by decide

/-- **The modules over the algebra of type `E₈`.** Over any commutative ring with the hypotheses of
the modular category at level `28`, the algebra `B = V_0 ⊕ V_10 ⊕ V_18 ⊕ V_28` is commutative and
separable and has one module `M c` for every vertex `c` of `E₈`. The modules `M c` have only scalar
endomorphisms, there are no morphisms between different ones, and every module is a direct summand
of a sum of them. The local ones are `M 0 ≅ B` and `M 6 = V_6 ⊕ V_12 ⊕ V_16 ⊕ V_22`, and every
local module is a direct summand of a sum of copies of these two. -/
theorem modules_eight (T : MarkovTower δ ε) (hε : δ * ε = 1)
    (hg : ∀ j ≤ 28, IsUnit (qint δ (j + 1))) {q ι : K} (hq : IsUnit q)
    (hδ : δ = q ^ 2 + Ring.inverse q ^ 2) (hι : ι ^ 2 = -1) (h0 : qint δ (28 + 2) = 0)
    (hz : (-q ^ 2) ^ (28 + 2) = -1) (hℓ : IsUnit (2 * (((28 : ℕ) : K) + 2))) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    ∃ (B : TLMonObj T hε) (_ : MonObj B) (M : Fin 8 → Mod_ (TLMonObj T hε) B),
      IsSumOf (fun l : Fin (28 + 1) => obj T hε hg l (by omega)) B
        (fun l => if (l : ℕ) = 0 ∨ (l : ℕ) = 10 ∨ (l : ℕ) = 18 ∨ (l : ℕ) = 28 then 1 else 0) ∧
      IsCommMonObj B ∧ Separable B ∧ Nonempty (M 0 ≅ Mod_.regular B) ∧
      IsSumOf (fun l : Fin (28 + 1) => obj T hε hg l (by omega)) (M 6).X
        (fun l => if (l : ℕ) = 6 ∨ (l : ℕ) = 12 ∨ (l : ℕ) = 16 ∨ (l : ℕ) = 22 then 1 else 0) ∧
      IsModuleList K M fun c => c = 0 ∨ c = 6 := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  obtain ⟨B, R, hB, hcs⟩ := exists_rep_eight T hε hg hq hδ hι h0 hz hℓ
  let H := actionEight T hε hg h0
  rw [← monObj_repCat H hε (fun _ _ _ => rfl) colourEight_spec colourEight_le R] at hcs
  have h4 : ι ^ 4 = 1 := by linear_combination (ι ^ 2 - 1) * hι
  have hq60 : q ^ 60 = -1 := by
    have h : (-q ^ 2) ^ (28 + 2) = q ^ 60 := by ring
    rw [← h, hz]
  have hq120 : q ^ 120 = 1 := by
    rw [show 120 = 60 * 2 from rfl, pow_mul, hq60]; norm_num
  have hS := isSumOf_obj_tensor (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ ⟨14, by omega⟩
    ⟨14, by omega⟩
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  have hM := isModularFamily (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ
  have hB' : IsSumOf (fun l : Fin (28 + 1) => obj T hε hg l (by omega)) B
      fun l => mult endTableEight (0 : Fin 8) 0 l := by
    convert hB using 2 with l
    exact mult_eight_zero l l.is_le
  refine Exists.elim (exists_isModuleList H hε (fun _ _ _ => rfl) colourEight_spec
    colourEight_le hg hq hδ hι h0 hz hℓ R reach_eight hcs.2 (mult endTableEight 0) (fun _ => rfl)
    (fun c n hn => rank_eight hg h0 T hε c n hn) (fun c => c = 0 ∨ c = 6)
    (fun c => if c = 0 then 1 else q ^ 48) (Or.inl rfl) rfl hB' ?_ ?_ ?_ ?_) ?_
  · rintro c (rfl | rfl) i hi
    · rw [mult_eight_zero i hi]; split_ifs <;> omega
    · rw [mult_eight_six i hi]; split_ifs <;> omega
  · rintro c (rfl | rfl)
    · exact ⟨B, hB'⟩
    · refine exists_isSumOf_le hS (fun l m hlm f => hM.hom_eq_zero hlm f) fun l => ?_
      rw [mult_eight_six l l.is_le]
      unfold fusionN
      split_ifs <;> first | omega | (dsimp only at *; omega)
  · rintro c (rfl | rfl) i hi hne
    · rw [mult_eight_zero i hi] at hne
      have : i = 0 ∨ i = 10 ∨ i = 18 ∨ i = 28 := by by_contra h; exact hne (if_neg h)
      change θval ι q i = 1
      obtain rfl | rfl | rfl | rfl := this
      · simp [θval]
      · rw [θval, show 10 * 10 = 4 * 25 from rfl, show 10 * (10 + 2) = 120 * 1 from rfl,
          pow_mul, pow_mul, h4, hq120]; simp
      · rw [θval, show 18 * 18 = 4 * 81 from rfl, show 18 * (18 + 2) = 120 * 3 from rfl,
          pow_mul, pow_mul, h4, hq120]; simp
      · rw [θval, show 28 * 28 = 4 * 196 from rfl, show 28 * (28 + 2) = 120 * 7 from rfl,
          pow_mul, pow_mul, h4, hq120]; simp
    · rw [mult_eight_six i hi] at hne
      have : i = 6 ∨ i = 12 ∨ i = 16 ∨ i = 22 := by by_contra h; exact hne (if_neg h)
      change θval ι q i = q ^ 48
      obtain rfl | rfl | rfl | rfl := this
      · rw [θval, show 6 * 6 = 4 * 9 from rfl, pow_mul, h4]; simp
      · rw [θval, show 12 * 12 = 4 * 36 from rfl, show 12 * (12 + 2) = 120 * 1 + 48 from rfl,
          pow_add, pow_mul, pow_mul, h4, hq120]; simp
      · rw [θval, show 16 * 16 = 4 * 64 from rfl, show 16 * (16 + 2) = 120 * 2 + 48 from rfl,
          pow_add, pow_mul, pow_mul, h4, hq120]; simp
      · rw [θval, show 22 * 22 = 4 * 121 from rfl, show 22 * (22 + 2) = 120 * 4 + 48 from rfl,
          pow_add, pow_mul, pow_mul, h4, hq120]; simp
  · intro c hc
    obtain ⟨h1, i, hi, j, hj, h2, h3, h5, d, hd, h6, h7⟩ := pairs_eight c hc
    exact ⟨10, by omega, h1, i, hi, j, hj, h2, h3, h5, d, h6, h7, by omega⟩
  · rintro M ⟨hreg, hsum, hlist⟩
    refine ⟨B, _, M, hB, hcs.1, hcs.2, hreg, ?_, hlist⟩
    convert hsum 6 (Or.inr rfl) using 2 with l
    exact (mult_eight_six l l.is_le).symm

/-! ### Type `E₆` -/

/-- The colours of the vertices of `E₆`. -/
def colourSix : Fin 6 → ℕ := colour ![false, true, false, true, false, true]

theorem colourSix_spec : ∀ a x, Adj (m := 6) edgesSix a x →
    (colourSix a + colourSix x) % 2 = 1 := by decide

theorem colourSix_le (a : Fin 6) : colourSix a ≤ 1 := colour_le _ a

theorem reach_six : ∀ c, Reach (Adj (m := 6) edgesSix) 0 c := by
  have h0 : Reach (Adj (m := 6) edgesSix) 0 0 := Reach.base (adj_symm _) (x := 1) (by decide)
  have h1 := Reach.cons (c := 1) (by decide) h0
  have h2 := Reach.cons (c := 2) (by decide) h1
  have h3 := Reach.cons (c := 3) (by decide) h2
  have h4 := Reach.cons (c := 4) (by decide) h3
  have h5 := Reach.cons (c := 5) (by decide) h2
  intro c
  fin_cases c <;> assumption

theorem rank_six (hg : ∀ j ≤ 10, IsUnit (qint δ (j + 1))) (h0 : qint δ (10 + 2) = 0)
    (T : MarkovTower δ ε) (hε : δ * ε = 1) (c : Fin 6) (n : ℕ) (hn : n < 10) :
    rk (cutE (actionSix T hε hg h0).symm (· = 0) c (actionSix T hε hg h0).inv
      (actionSix T hε hg h0).sum n (jw δ n)) = fun _ => mult endTableSix 0 c (n + 1) :=
  rk_end_six hg h0 n (by omega) c

theorem mult_six_zero : ∀ i ≤ 10, mult endTableSix (0 : Fin 6) 0 i =
    if i = 0 ∨ i = 6 then 1 else 0 := by decide

theorem mult_six_four : ∀ i ≤ 10, mult endTableSix (0 : Fin 6) 4 i =
    if i = 4 ∨ i = 10 then 1 else 0 := by decide

theorem mult_six_five : ∀ i ≤ 10, mult endTableSix (0 : Fin 6) 5 i =
    if i = 3 ∨ i = 7 then 1 else 0 := by decide

/-- Two labels for every vertex that is not local. -/
theorem pairs_six : ∀ c : Fin 6, ¬ (c = 0 ∨ c = 4 ∨ c = 5) →
    (∀ i ≤ 10, mult endTableSix 0 c i ≤ 1) ∧ ∃ i ≤ 10, ∃ j ≤ 10,
      mult endTableSix 0 c i = 1 ∧ mult endTableSix 0 c j = 1 ∧ i % 2 = j % 2 ∧
        ∃ d ≤ 11, i * (i + 2) = j * (j + 2) + 4 * d ∧ 1 ≤ d := by decide

/-- **The modules over the algebra of type `E₆`.** Over any commutative ring with the hypotheses of
the modular category at level `10`, the algebra `B = V_0 ⊕ V_6` is commutative and separable and
has one module `M c` for every vertex `c` of `E₆`. The modules `M c` have only scalar
endomorphisms, there are no morphisms between different ones, and every module is a direct summand
of a sum of them. The local ones are `M 0 ≅ B`, `M 4 = V_4 ⊕ V_10` and `M 5 = V_3 ⊕ V_7`, and every
local module is a direct summand of a sum of copies of these three. -/
theorem modules_six (T : MarkovTower δ ε) (hε : δ * ε = 1)
    (hg : ∀ j ≤ 10, IsUnit (qint δ (j + 1))) {q ι : K} (hq : IsUnit q)
    (hδ : δ = q ^ 2 + Ring.inverse q ^ 2) (hι : ι ^ 2 = -1) (h0 : qint δ (10 + 2) = 0)
    (hz : (-q ^ 2) ^ (10 + 2) = -1) (hℓ : IsUnit (2 * (((10 : ℕ) : K) + 2))) :
    letI := braidedCategory (T := T) (hε := hε) hq hδ hι
    ∃ (B : TLMonObj T hε) (_ : MonObj B) (M : Fin 6 → Mod_ (TLMonObj T hε) B),
      IsSumOf (fun l : Fin (10 + 1) => obj T hε hg l (by omega)) B
        (fun l => if (l : ℕ) = 0 ∨ (l : ℕ) = 6 then 1 else 0) ∧
      IsCommMonObj B ∧ Separable B ∧ Nonempty (M 0 ≅ Mod_.regular B) ∧
      IsSumOf (fun l : Fin (10 + 1) => obj T hε hg l (by omega)) (M 4).X
        (fun l => if (l : ℕ) = 4 ∨ (l : ℕ) = 10 then 1 else 0) ∧
      IsSumOf (fun l : Fin (10 + 1) => obj T hε hg l (by omega)) (M 5).X
        (fun l => if (l : ℕ) = 3 ∨ (l : ℕ) = 7 then 1 else 0) ∧
      IsModuleList K M fun c => c = 0 ∨ c = 4 ∨ c = 5 := by
  letI := braidedCategory (T := T) (hε := hε) hq hδ hι
  obtain ⟨B, R, hB, hcs⟩ := exists_rep_six T hε hg hq hδ hι h0 hz hℓ
  let H := actionSix T hε hg h0
  rw [← monObj_repCat H hε (fun _ _ _ => rfl) colourSix_spec colourSix_le R] at hcs
  have h4 : ι ^ 4 = 1 := by linear_combination (ι ^ 2 - 1) * hι
  have hq24 : q ^ 24 = -1 := by
    have h : (-q ^ 2) ^ (10 + 2) = q ^ 24 := by ring
    rw [← h, hz]
  have hq48 : q ^ 48 = 1 := by
    rw [show 48 = 24 * 2 from rfl, pow_mul, hq24]; norm_num
  have hS := isSumOf_obj_tensor (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ ⟨5, by omega⟩
    ⟨5, by omega⟩
  have hS' := isSumOf_obj_tensor (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ ⟨5, by omega⟩
    ⟨4, by omega⟩
  letI := ribbonCategory (T := T) (hε := hε) hq hδ hι
  have hM := isModularFamily (T := T) (hε := hε) hg hq hδ hι h0 hz hℓ
  have hB' : IsSumOf (fun l : Fin (10 + 1) => obj T hε hg l (by omega)) B
      fun l => mult endTableSix (0 : Fin 6) 0 l := by
    convert hB using 2 with l
    exact mult_six_zero l l.is_le
  refine Exists.elim (exists_isModuleList H hε (fun _ _ _ => rfl) colourSix_spec
    colourSix_le hg hq hδ hι h0 hz hℓ R reach_six hcs.2 (mult endTableSix 0) (fun _ => rfl)
    (fun c n hn => rank_six hg h0 T hε c n hn) (fun c => c = 0 ∨ c = 4 ∨ c = 5)
    (fun c => if c = 0 then 1 else if c = 4 then q ^ 24 else ι * q ^ 15) (Or.inl rfl) rfl hB'
    ?_ ?_ ?_ ?_) ?_
  · rintro c (rfl | rfl | rfl) i hi
    · rw [mult_six_zero i hi]; split_ifs <;> omega
    · rw [mult_six_four i hi]; split_ifs <;> omega
    · rw [mult_six_five i hi]; split_ifs <;> omega
  · rintro c (rfl | rfl | rfl)
    · exact ⟨B, hB'⟩
    · refine exists_isSumOf_le hS (fun l m hlm f => hM.hom_eq_zero hlm f) fun l => ?_
      rw [mult_six_four l l.is_le]
      unfold fusionN
      split_ifs <;> first | omega | (dsimp only at *; omega)
    · refine exists_isSumOf_le hS' (fun l m hlm f => hM.hom_eq_zero hlm f) fun l => ?_
      rw [mult_six_five l l.is_le]
      unfold fusionN
      split_ifs <;> first | omega | (dsimp only at *; omega)
  · rintro c (rfl | rfl | rfl) i hi hne
    · rw [mult_six_zero i hi] at hne
      have : i = 0 ∨ i = 6 := by by_contra h; exact hne (if_neg h)
      change θval ι q i = 1
      obtain rfl | rfl := this
      · simp [θval]
      · rw [θval, show 6 * 6 = 4 * 9 from rfl, show 6 * (6 + 2) = 48 from rfl, pow_mul, h4, hq48]
        simp
    · rw [mult_six_four i hi] at hne
      have : i = 4 ∨ i = 10 := by by_contra h; exact hne (if_neg h)
      change θval ι q i = q ^ 24
      obtain rfl | rfl := this
      · rw [θval, show 4 * 4 = 4 * 4 from rfl, pow_mul, h4]; simp
      · rw [θval, show 10 * 10 = 4 * 25 from rfl, show 10 * (10 + 2) = 48 * 2 + 24 from rfl,
          pow_add, pow_mul, pow_mul, h4, hq48]; simp
    · rw [mult_six_five i hi] at hne
      have : i = 3 ∨ i = 7 := by by_contra h; exact hne (if_neg h)
      change θval ι q i = ι * q ^ 15
      obtain rfl | rfl := this
      · rw [θval, show 3 * 3 = 4 * 2 + 1 from rfl, pow_add, pow_mul, h4]; simp
      · rw [θval, show 7 * 7 = 4 * 12 + 1 from rfl, show 7 * (7 + 2) = 48 * 1 + 15 from rfl,
          pow_add, pow_add, pow_mul, pow_mul, h4, hq48]; simp
  · intro c hc
    obtain ⟨h1, i, hi, j, hj, h2, h3, h5, d, hd, h6, h7⟩ := pairs_six c hc
    exact ⟨10, by omega, h1, i, hi, j, hj, h2, h3, h5, d, h6, h7, by omega⟩
  · rintro M ⟨hreg, hsum, hlist⟩
    refine ⟨B, _, M, hB, hcs.1, hcs.2, hreg, ?_, ?_, hlist⟩
    · convert hsum 4 (Or.inr (Or.inl rfl)) using 2 with l
      exact (mult_six_four l l.is_le).symm
    · convert hsum 5 (Or.inr (Or.inr rfl)) using 2 with l
      exact (mult_six_five l l.is_le).symm

end QOU.HeckeTemperleyLieb.TLPathPresheaf
