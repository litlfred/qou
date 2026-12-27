import MathlibExt.BirkhoffGuenther.Reduction

/-!
# Classes of block triangular `q`-difference modules and their normal forms

The relation `σ(F)(B + V) = (B + U)F` with `F` unipotent upper triangular is an equivalence
relation on the strictly upper arrays, and each class contains exactly one array with entries in
the groups `N i j` (`LevelRed.normal_bijective`).

Source: Ramis, Sauloy, Zhang, section 3.3 [ramis-sauloy-zhang2013].
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

variable {ι S : Type*} [Fintype ι] [CommRing S]

theorem blockMul_add (F G G' : ι → ι → S) : blockMul F (G + G') = blockMul F G + blockMul F G' :=
  funext fun i => funext fun j => blockMul_add_right F G G' i j

theorem add_blockMul (F F' G : ι → ι → S) : blockMul (F + F') G = blockMul F G + blockMul F' G :=
  funext fun i => funext fun j => blockMul_add_left F F' G i j

variable {σ : S →+* S} {μ : ι → ℤ} {B : ι → ι → S} {N : ι → ι → AddSubgroup S}

omit [Fintype ι] in
theorem Upper.add {X Y : ι → ι → S} (hX : Upper μ X) (hY : Upper μ Y) : Upper μ (X + Y) :=
  fun i j h => by rw [Pi.add_apply, Pi.add_apply, hX i j h, hY i j h, add_zero]

/-- Products of arrays that vanish up to the levels `a` and `b` vanish up to the level `a + b + 1`.
-/
theorem blockMul_level {X Y : ι → ι → S} {a b : ℕ} (hX : ∀ i j, μ j - μ i ≤ a → X i j = 0)
    (hY : ∀ i j, μ j - μ i ≤ b → Y i j = 0) (i j : ι) (h : μ j - μ i ≤ a + b + 1) :
    blockMul X Y i j = 0 := blockMul_eq_zero fun l => by
  by_cases c : μ l - μ i ≤ a
  · exact .inl (hX i l c)
  · exact .inr (hY l j (by omega))

omit [Fintype ι] in
theorem upper_iff {X : ι → ι → S} : Upper μ X ↔ ∀ i j, μ j - μ i ≤ (0 : ℕ) → X i j = 0 :=
  ⟨fun h i j c => h i j (by push_cast at c; omega), fun h i j c => h i j (by push_cast; omega)⟩

theorem Upper.mul {X Y : ι → ι → S} (hX : Upper μ X) (hY : Upper μ Y) : Upper μ (blockMul X Y) :=
  upper_iff.2 fun i j h =>
      blockMul_level (upper_iff.1 hX) (upper_iff.1 hY) i j (by push_cast at h ⊢; omega)

variable [DecidableEq ι]

/-- The identity array. -/
def blockOne : ι → ι → S := fun i j => if i = j then 1 else 0

theorem blockOne_mul (F : ι → ι → S) : blockMul blockOne F = F := by
  funext i j; simp [blockMul, blockOne]

theorem mul_blockOne (F : ι → ι → S) : blockMul F blockOne = F := by
  funext i j; simp [blockMul, blockOne]

/-- A unipotent array has a unipotent right inverse. -/
theorem exists_right_inverse {X : ι → ι → S} (hX : Upper μ X) : ∃ Y, Upper μ Y ∧
    blockMul (blockOne + X) (blockOne + Y) = blockOne := by
  have key : ∀ n : ℕ, ∃ Y E, Upper μ Y ∧ (∀ i j, μ j - μ i ≤ n → E i j = 0) ∧
      blockMul (blockOne + X) (blockOne + Y) = blockOne + E := fun n => by
    induction n with
    | zero => exact ⟨0, X, fun _ _ _ => rfl, upper_iff.1 hX, by rw [add_zero, mul_blockOne]⟩
    | succ n ih =>
      obtain ⟨Y, E, hY, hE, h⟩ := ih
      have hE' : Upper μ E := upper_iff.2 fun i j c => hE i j (by push_cast at c ⊢; omega)
      have hn : Upper μ (-E) := fun i j c => by rw [Pi.neg_apply, Pi.neg_apply, hE' i j c, neg_zero]
      refine ⟨Y + -E + blockMul Y (-E), -blockMul E E, (hY.add hn).add (hY.mul hn),
          fun i j c => ?_, ?_⟩
      · rw [Pi.neg_apply, Pi.neg_apply, blockMul_level hE hE i j (by push_cast at c; omega),
          neg_zero]
      · have e1 : blockOne + (Y + -E + blockMul Y (-E)) = blockMul (blockOne + Y)
          (blockOne + -E) := by
          rw [blockMul_add, mul_blockOne, add_blockMul, blockOne_mul]; abel
        have e2 : blockMul E (-E) = -blockMul E E := by
          funext i j; simp [blockMul]
        rw [e1, ← blockMul_assoc, h, blockMul_add, mul_blockOne, add_blockMul, blockOne_mul,
            e2]; abel
  obtain ⟨D, hD⟩ : ∃ D : ℕ, ∀ i j, μ j - μ i ≤ D := by
    refine ⟨∑ p : ι × ι, (μ p.2 - μ p.1).natAbs, fun i j => Int.le_natAbs.trans ?_⟩
    exact_mod_cast Finset.single_le_sum (f := fun p : ι × ι => (μ p.2 - μ p.1).natAbs)
      (fun _ _ => Nat.zero_le _) (Finset.mem_univ (i, j))
  obtain ⟨Y, E, hY, hE, h⟩ := key D
  exact ⟨Y, hY, by rw [h, show E = 0 from funext fun i => funext fun j => hE i j (hD i j),
      add_zero]⟩

theorem exists_inverse {X : ι → ι → S} (hX : Upper μ X) : ∃ Y, Upper μ Y ∧
    blockMul (blockOne + X) (blockOne + Y) = blockOne ∧
      blockMul (blockOne + Y) (blockOne + X) = blockOne := by
  obtain ⟨Y, hY, h⟩ := exists_right_inverse hX
  obtain ⟨Z, -, h'⟩ := exists_right_inverse hY
  have e : blockOne + X = blockOne + Z := by
    calc blockOne + X = blockMul (blockOne + X) (blockMul (blockOne + Y) (blockOne + Z)) := by
          rw [h', mul_blockOne]
      _ = _ := by rw [← blockMul_assoc, h, blockOne_mul]
  exact ⟨Y, hY, h, by rw [e, h']⟩

theorem gauge_iff {U V X : ι → ι → S} : Gauge σ B U V X ↔
    blockMul (fun i j => σ ((blockOne + X : ι → ι → S) i j)) (B + V) = blockMul (B + U)
        (blockOne + X) := by
  have e : (fun i j => σ ((blockOne + X : ι → ι → S) i j)) = blockOne + fun i j => σ (X i j) := by
    funext i j
    simp only [Pi.add_apply, map_add, blockOne]
    split_ifs <;> simp
  rw [e, blockMul_add, add_blockMul, add_blockMul, blockOne_mul, blockOne_mul, blockMul_add,
      mul_blockOne,
    add_blockMul, Gauge]
  constructor
  · intro h; funext i j; have := h i j
    simp only [Pi.add_apply]; linear_combination this
  · intro h i j
    have := congrFun (congrFun h i) j
    simp only [Pi.add_apply] at this; linear_combination this

/-- `A_U` and `A_V` are equivalent under the unipotent gauge group. -/
def GaugeEquiv (σ : S →+* S) (μ : ι → ℤ) (B U V : ι → ι → S) : Prop := ∃ F : ι → ι → S,
  Upper μ (F - blockOne) ∧ blockMul (fun i j => σ (F i j)) (B + V) = blockMul (B + U) F

theorem gaugeEquiv_iff {U V : ι → ι → S} : GaugeEquiv σ μ B U V ↔ ∃ X,
    Upper μ X ∧ Gauge σ B U V X := by
  constructor
  · rintro ⟨F, h1, h2⟩; exact ⟨F - blockOne, h1, gauge_iff.2 (by rwa [add_sub_cancel])⟩
  · rintro ⟨X, h1, h2⟩; exact ⟨blockOne + X, by rwa [add_sub_cancel_left], gauge_iff.1 h2⟩

theorem gaugeEquiv_equivalence : Equivalence (GaugeEquiv σ μ B) where
  refl U := ⟨blockOne, by rw [sub_self]; exact fun _ _ _ => rfl, by
    have e : (fun i j => σ (blockOne (ι := ι) i j)) = blockOne := by
      funext i j; simp only [blockOne]; split_ifs <;> simp
    rw [e, blockOne_mul, mul_blockOne]⟩
  symm := by
    rintro U V ⟨F, h1, h2⟩
    obtain ⟨Y, hY, h3, h4⟩ := exists_inverse h1
    rw [add_sub_cancel] at h3 h4
    refine ⟨blockOne + Y, by rwa [add_sub_cancel_left], ?_⟩
    set G := blockOne + Y
    have e : (fun i j => σ (blockOne (ι := ι) i j)) = blockOne := by
      funext i j; simp only [blockOne]; split_ifs <;> simp
    have h5 := blockMul_map σ G F
    rw [h4, e] at h5
    calc blockMul (fun i j => σ (G i j)) (B + U)
        = blockMul (blockMul (fun i j => σ (G i j)) (blockMul (B + U) F)) G := by
          rw [← blockMul_assoc, blockMul_assoc _ F G, h3, mul_blockOne]
      _ = blockMul (B + V) G := by rw [← h2, ← blockMul_assoc, ← h5, blockOne_mul]
  trans := by
    rintro U V W ⟨F, h1, h2⟩ ⟨G, h3, h4⟩
    refine ⟨blockMul F G, ?_, ?_⟩
    · have e : blockMul F G - blockOne = (F - blockOne) + (G - blockOne) +
          blockMul (F - blockOne) (G - blockOne) := by
        conv_lhs => rw [← add_sub_cancel (blockOne (S := S)) F,
            ← add_sub_cancel (blockOne (S := S)) G]
        rw [blockMul_add, mul_blockOne, add_blockMul, blockOne_mul]; abel
      rw [e]; exact (h1.add h3).add (h1.mul h3)
    · rw [blockMul_map, blockMul_assoc, h4, ← blockMul_assoc, h2, blockMul_assoc]

/-- The set of isoformal classes: the strictly upper triangular arrays modulo the gauge group. -/
def gaugeSetoid (σ : S →+* S) (μ : ι → ℤ) (B : ι → ι → S) : Setoid {U : ι → ι → S // Upper μ U}
    where
  r U V := GaugeEquiv σ μ B U.1 V.1
  iseqv := ⟨fun U => gaugeEquiv_equivalence.refl U.1, fun h => gaugeEquiv_equivalence.symm h,
    fun h h' => gaugeEquiv_equivalence.trans h h'⟩

/-- **The normal form**: each class contains exactly one array with entries in `N`. -/
theorem LevelRed.normal_bijective (H : LevelRed σ μ B N) :
    Function.Bijective fun V : {V : ι → ι → S // Upper μ V ∧ ∀ i j, V i j ∈ N i j} =>
      (Quotient.mk (gaugeSetoid σ μ B) ⟨V.1, V.2.1⟩) := by
  constructor
  · intro V V' h
    obtain ⟨X, hX, h⟩ := gaugeEquiv_iff.1 (Quotient.exact h)
    have h0 : Gauge σ B V.1 V.1 0 := fun i j => by simp [blockMul]
    exact Subtype.ext (H.unique_normal V.2.1 (fun _ _ _ => rfl) V.2.1 V.2.2 h0 hX V'.2.1 V'.2.2 h).2
  · intro c
    induction c using Quotient.inductionOn with
    | h U =>
      obtain ⟨X, V, hX, hV, hN, h⟩ := H.exists_normal U.2
      exact ⟨⟨V, hV, hN⟩, Quotient.sound (gaugeEquiv_equivalence.symm (gaugeEquiv_iff.2 ⟨X, hX,
          h⟩))⟩

end MathlibExt.BirkhoffGuenther
