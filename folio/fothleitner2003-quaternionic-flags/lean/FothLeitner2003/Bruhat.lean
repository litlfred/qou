import FothLeitner2003.QuaternionicMatrices

/-!
# Strict Bruhat normal form: existence and uniqueness

Proof of existence of `G = U D P_w V` with `U ∈ 𝒰`, `D ∈ 𝒟`, `V ∈ 𝒱_w` over a division ring
[draxl1983, strict Bruhat normal form], by row operations only (adding multiples of a lower
row to a higher row), working from the bottom row upward, so that the left factor is
unitriangular. The index set is first `Fin m`, and the general linear order is reached by
an order isomorphism.

Uniqueness holds over every nontrivial ring (`bruhat_unique`). Existence holds exactly over
division rings (`isUnit_of_bruhat_exists`).
-/

namespace FothLeitner2003

open Matrix

section Core

section Basic

variable {K : Type*} [Ring K]

lemma UU_mul {n : Type*} [Fintype n] [LinearOrder n] {A B : Matrix n n K}
    (hA : A ∈ (UU : Set (Matrix n n K))) (hB : B ∈ (UU : Set (Matrix n n K))) :
    A * B ∈ (UU : Set (Matrix n n K)) := by
  refine ⟨fun i => ?_, fun i j hji => ?_⟩
  · rw [Matrix.mul_apply, Finset.sum_eq_single i]
    · rw [hA.1, hB.1, one_mul]
    · intro k _ hk
      rcases lt_or_gt_of_ne hk with h | h
      · rw [hA.2 _ _ h, zero_mul]
      · rw [hB.2 _ _ h, mul_zero]
    · simp
  · rw [Matrix.mul_apply]
    apply Finset.sum_eq_zero
    intro k _
    by_cases h : k < i
    · rw [hA.2 _ _ h, zero_mul]
    · rw [hB.2 _ _ (lt_of_lt_of_le hji (not_lt.mp h)), mul_zero]

lemma one_mem_UU {n : Type*} [Fintype n] [DecidableEq n] [LinearOrder n] :
    (1 : Matrix n n K) ∈ (UU : Set (Matrix n n K)) :=
  ⟨fun i => one_apply_eq i, fun _ _ h => one_apply_ne (ne_of_gt h)⟩

/-- `(P_w V) i j = V (w⁻¹ i) j`. -/
lemma paperPerm_mul_apply {n : Type*} [Fintype n] [DecidableEq n] (w : Equiv.Perm n)
    (V : Matrix n n K) (i j : n) : ((paperPerm w : Matrix n n K) * V) i j = V (w⁻¹ i) j := by
  rw [Matrix.mul_apply, Finset.sum_eq_single (w⁻¹ i)]
  · simp
  · intro b _ hb
    rw [paperPerm_apply, if_neg, zero_mul]
    rintro rfl
    exact hb (by simp)
  · simp

end Basic

variable {K : Type*} [DivisionRing K]

/-- Row independence: `x ᵥ* G = 0 → x = 0`. -/
def RowInd {n : Type*} [Fintype n] (G : Matrix n n K) : Prop := ∀ x : n → K, x ᵥ* G = 0 → x = 0

/-- The echelon data `H i j = d i * V (w⁻¹ i) j` with the strict pattern. -/
def Echelon {n : Type*} [Fintype n] [LinearOrder n] (H : Matrix n n K) : Prop :=
  ∃ (d : n → K) (w : Equiv.Perm n) (V : Matrix n n K), (∀ i, d i ≠ 0) ∧
    V ∈ (UU : Set (Matrix n n K)) ∧ (∀ a b, a < b → w a < w b → V a b = 0) ∧
    ∀ i j, H i j = d i * V (w⁻¹ i) j

/-- One elimination step: with `p` the first nonzero column of the last row, clearing the rest
of column `p` by adding multiples of the last row. -/
theorem core : ∀ (m : ℕ) (G : Matrix (Fin m) (Fin m) K), RowInd G →
    ∃ U ∈ (UU : Set (Matrix (Fin m) (Fin m) K)), ∃ H, Echelon H ∧ G = U * H := by
  intro m
  induction m with
  | zero =>
    intro G _
    refine ⟨1, one_mem_UU, G, ⟨fun _ => 1, 1, 1, fun i => i.elim0, one_mem_UU,
      fun a => a.elim0, fun i => i.elim0⟩, (one_mul G).symm⟩
  | succ m ih =>
    intro G hG
    classical
    -- the first nonzero column of the last row
    have hne : ∃ j, G (Fin.last m) j ≠ 0 := by
      by_contra h
      push_neg at h
      have := hG (Pi.single (Fin.last m) 1) (by
        funext j
        simp [Matrix.vecMul, dotProduct, Pi.single_apply, h])
      have h1 := congrFun this (Fin.last m)
      simp at h1
    obtain ⟨p, hp0, hpmin⟩ : ∃ p, G (Fin.last m) p ≠ 0 ∧ ∀ q, q < p → G (Fin.last m) q = 0 := by
      let S := Finset.univ.filter (fun j => G (Fin.last m) j ≠ 0)
      have hS : S.Nonempty := by
        obtain ⟨j, hj⟩ := hne
        exact ⟨j, by simp [S, hj]⟩
      refine ⟨S.min' hS, by simpa [S] using S.min'_mem hS, fun q hq => ?_⟩
      by_contra hq'
      have : q ∈ S := by simp [S, hq']
      exact absurd (S.min'_le q this) (not_le.mpr hq)
    set a : Fin (m + 1) → K := fun i => if i = (Fin.last m) then 0 else G i p * (G (Fin.last m) p)⁻¹ with ha
    have ha_last : a (Fin.last m) = 0 := by simp [ha]
    set G1 : Matrix (Fin (m + 1)) (Fin (m + 1)) K := Matrix.of fun i j => G i j - a i * G (Fin.last m) j
      with hG1
    have hG1_last : ∀ j, G1 (Fin.last m) j = G (Fin.last m) j := by intro j; simp [hG1, ha_last]
    have hG1_p : ∀ i, i ≠ (Fin.last m) → G1 i p = 0 := by
      intro i hi
      simp only [hG1, ha, of_apply, if_neg hi]
      rw [mul_assoc, inv_mul_cancel₀ hp0, mul_one, sub_self]
    set X : Matrix (Fin (m + 1)) (Fin (m + 1)) K := Matrix.of fun i j => if j = (Fin.last m) then a i else 0
      with hX
    have hGeq : G = (1 + X) * G1 := by
      rw [add_mul, one_mul]
      ext i j
      simp only [Matrix.add_apply, Matrix.mul_apply, hX, of_apply, ite_mul,
        zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true, hG1_last]
      simp [hG1]
    have hT : (1 + X) ∈ (UU : Set (Matrix (Fin (m + 1)) (Fin (m + 1)) K)) := by
      refine ⟨fun i => ?_, fun i j hji => ?_⟩
      · by_cases hi : i = (Fin.last m)
        · subst hi; simp [hX, ha_last]
        · simp [hX, hi]
      · have hj : j ≠ (Fin.last m) := fun h => absurd (h ▸ hji) (not_lt.mpr (Fin.le_last i))
        simp [hX, hj, Matrix.one_apply_ne (ne_of_gt hji)]
    -- row independence of `G1`
    have hG1ind : RowInd G1 := by
      intro y hy
      set c : K := ∑ i, y i * a i with hc
      set z : Fin (m + 1) → K := y - Pi.single (Fin.last m) c with hz
      have key : ∀ j, (z ᵥ* G) j = (y ᵥ* G1) j := by
        intro j
        simp only [hz, hG1, Matrix.vecMul, dotProduct, Pi.sub_apply, sub_mul, Pi.single_apply,
          ite_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true, mul_sub,
          Finset.sum_sub_distrib, of_apply, hc, Finset.sum_mul, mul_assoc]
      have hz0 : z = 0 := hG z (by funext j; rw [key j, hy])
      have hy' : ∀ i, i ≠ (Fin.last m) → y i = 0 := by
        intro i hi
        have := congrFun hz0 i
        simpa [hz, Pi.single_apply, hi] using this
      have hc0 : c = 0 := by
        apply Finset.sum_eq_zero
        intro i _
        by_cases hi : i = (Fin.last m)
        · subst hi; simp [ha_last]
        · simp [hy' i hi]
      funext i
      by_cases hi : i = (Fin.last m)
      · subst hi
        have := congrFun hz0 (Fin.last m)
        simpa [hz, hc0] using this
      · exact hy' i hi
    -- the minor
    set G2 : Matrix (Fin m) (Fin m) K := Matrix.of fun i j => G1 (Fin.castSucc i) (p.succAbove j)
      with hG2
    have hG2ind : RowInd G2 := by
      intro x hx
      set y : Fin (m + 1) → K := Fin.snoc (α := fun _ => K) x 0 with hy
      have : y = 0 := by
        apply hG1ind
        funext j
        simp only [Matrix.vecMul, dotProduct, Fin.sum_univ_castSucc, hy, Fin.snoc_castSucc,
          Fin.snoc_last, zero_mul, add_zero, Pi.zero_apply]
        obtain rfl | ⟨j', rfl⟩ := Fin.eq_self_or_eq_succAbove p j
        · apply Finset.sum_eq_zero
          intro i _
          rw [hG1_p _ (Fin.castSucc_lt_last i).ne, mul_zero]
        · have := congrFun hx j'
          simpa [Matrix.vecMul, dotProduct, hG2] using this
      funext i
      have := congrFun this (Fin.castSucc i)
      simpa [hy] using this
    obtain ⟨U2, hU2, H2, ⟨d2, w2, V2, hd2, hV2, hV2s, hH2⟩, hGH⟩ := ih G2 hG2ind
    -- assemble
    set U0 : Matrix (Fin (m + 1)) (Fin (m + 1)) K := Matrix.of fun i j =>
      Fin.lastCases (motive := fun _ => K) (if j = (Fin.last m) then 1 else 0)
        (fun i' => Fin.lastCases (motive := fun _ => K) 0 (fun j' => U2 i' j') j) i with hU0
    have hU0mem : U0 ∈ (UU : Set (Matrix (Fin (m + 1)) (Fin (m + 1)) K)) := by
      refine ⟨fun i => ?_, fun i j hji => ?_⟩
      · induction i using Fin.lastCases with
        | last => simp [hU0]
        | cast i' => simp [hU0, hU2.1]
      · induction i using Fin.lastCases with
        | last =>
          induction j using Fin.lastCases with
          | last => exact absurd hji (lt_irrefl _)
          | cast j' => simp [hU0, Fin.castSucc_ne_last]
        | cast i' =>
          induction j using Fin.lastCases with
          | last => exact absurd hji (not_lt.mpr (Fin.le_last _))
          | cast j' =>
            simp only [hU0, of_apply, Fin.lastCases_castSucc]
            exact hU2.2 _ _ (by simpa using hji)
    set H1 : Matrix (Fin (m + 1)) (Fin (m + 1)) K := Matrix.of fun i j =>
      Fin.lastCases (motive := fun _ => K) (G1 (Fin.last m) j)
        (fun i' => Fin.insertNth (α := fun _ => K) p 0 (H2 i') j) i with hH1
    have hG1eq : G1 = U0 * H1 := by
      ext i j
      induction i using Fin.lastCases with
      | last =>
        rw [Matrix.mul_apply, Finset.sum_eq_single (Fin.last m)]
        · simp [hU0, hH1]
        · intro k _ hk
          simp [hU0, hk]
        · simp
      | cast i' =>
        rw [Matrix.mul_apply, Fin.sum_univ_castSucc]
        have h0 : U0 (Fin.castSucc i') (Fin.last m) = 0 := by simp [hU0]
        rw [h0, zero_mul, add_zero]
        obtain rfl | ⟨j', rfl⟩ := Fin.eq_self_or_eq_succAbove p j
        · rw [hG1_p _ (Fin.castSucc_lt_last i').ne]
          symm
          apply Finset.sum_eq_zero
          intro k _
          simp [hU0, hH1]
        · have := congrFun (congrFun hGH i') j'
          simp only [hG2, of_apply, Matrix.mul_apply] at this
          rw [this]
          apply Finset.sum_congr rfl
          intro k _
          simp [hU0, hH1]
    -- the permutation
    set f : Fin (m + 1) → Fin (m + 1) :=
      Fin.lastCases (motive := fun _ => Fin (m + 1)) p (fun i' => p.succAbove (w2⁻¹ i')) with hf
    have hfinj : Function.Injective f := by
      intro x y hxy
      induction x using Fin.lastCases with
      | last =>
        induction y using Fin.lastCases with
        | last => rfl
        | cast y' =>
          simp only [hf, Fin.lastCases_last, Fin.lastCases_castSucc] at hxy
          exact absurd hxy.symm (Fin.succAbove_ne p _)
      | cast x' =>
        induction y using Fin.lastCases with
        | last =>
          simp only [hf, Fin.lastCases_last, Fin.lastCases_castSucc] at hxy
          exact absurd hxy (Fin.succAbove_ne p _)
        | cast y' =>
          simp only [hf, Fin.lastCases_castSucc] at hxy
          have := (w2⁻¹).injective (Fin.succAbove_right_injective hxy)
          rw [this]
    set σ : Equiv.Perm (Fin (m + 1)) :=
      Equiv.ofBijective f (Finite.injective_iff_bijective.mp hfinj) with hσ
    set w : Equiv.Perm (Fin (m + 1)) := σ.symm with hw
    have hwinv : ∀ i, w⁻¹ i = f i := by intro i; simp [hw, hσ, Equiv.Perm.inv_def]
    have hw_last : w p = (Fin.last m) := by
      have : w (f (Fin.last m)) = (Fin.last m) := by simp [hw, hσ]
      simpa [hf] using this
    have hw_succ : ∀ a', w (p.succAbove a') = Fin.castSucc (w2 a') := by
      intro a'
      have : w (f (Fin.castSucc (w2 a'))) = Fin.castSucc (w2 a') := by simp [hw, hσ]
      simpa [hf] using this
    -- the unipotent factor
    set V1 : Matrix (Fin (m + 1)) (Fin (m + 1)) K := Matrix.of fun a b =>
      Fin.insertNth (α := fun _ => K) p ((G (Fin.last m) p)⁻¹ * G (Fin.last m) b)
        (fun a' => Fin.insertNth (α := fun _ => K) p 0 (V2 a') b) a with hV1
    have hV1p : ∀ b, V1 p b = (G (Fin.last m) p)⁻¹ * G (Fin.last m) b := by intro b; simp [hV1]
    have hV1s : ∀ a' b, V1 (p.succAbove a') b = Fin.insertNth (α := fun _ => K) p 0 (V2 a') b := by
      intro a' b; simp [hV1]
    refine ⟨(1 + X) * U0, UU_mul hT hU0mem, H1, ⟨Fin.lastCases (motive := fun _ => K) (G (Fin.last m) p) d2,
      w, V1, ?_, ?_, ?_, ?_⟩, ?_⟩
    · intro i
      induction i using Fin.lastCases with
      | last => simpa using hp0
      | cast i' => simpa using hd2 i'
    · refine ⟨fun a => ?_, fun a b hba => ?_⟩
      · obtain rfl | ⟨a', rfl⟩ := Fin.eq_self_or_eq_succAbove p a
        · rw [hV1p, inv_mul_cancel₀ hp0]
        · rw [hV1s]; simpa using hV2.1 a'
      · obtain rfl | ⟨a', rfl⟩ := Fin.eq_self_or_eq_succAbove p a
        · rw [hV1p, hpmin b hba, mul_zero]
        · rw [hV1s]
          obtain rfl | ⟨b', rfl⟩ := Fin.eq_self_or_eq_succAbove p b
          · simp
          · simp only [Fin.insertNth_apply_succAbove]
            exact hV2.2 _ _ ((Fin.strictMono_succAbove p).lt_iff_lt.mp hba)
    · intro a b hab hw'
      obtain rfl | ⟨a', rfl⟩ := Fin.eq_self_or_eq_succAbove p a
      · rw [hw_last] at hw'
        exact absurd hw' (not_lt.mpr (Fin.le_last _))
      · rw [hV1s]
        obtain rfl | ⟨b', rfl⟩ := Fin.eq_self_or_eq_succAbove p b
        · simp
        · simp only [Fin.insertNth_apply_succAbove]
          rw [hw_succ, hw_succ] at hw'
          exact hV2s _ _ ((Fin.strictMono_succAbove p).lt_iff_lt.mp hab)
            (by simpa using hw')
    · intro i j
      rw [hwinv]
      induction i using Fin.lastCases with
      | last =>
        simp only [hH1, of_apply, Fin.lastCases_last, hf]
        rw [hV1p, mul_inv_cancel_left₀ hp0, hG1_last]
      | cast i' =>
        simp only [hH1, of_apply, Fin.lastCases_castSucc, hf]
        rw [hV1s]
        obtain rfl | ⟨j', rfl⟩ := Fin.eq_self_or_eq_succAbove p j
        · simp
        · simp only [Fin.insertNth_apply_succAbove]
          rw [hH2 i' j']
    · rw [hGeq, hG1eq, Matrix.mul_assoc]

/-- Transfer of the elimination from `Fin (card n)` to a general finite linear order. -/
theorem exists_echelon {n : Type*} [Fintype n] [LinearOrder n] (G : Matrix n n K)
    (hG : RowInd G) :
    ∃ U ∈ (UU : Set (Matrix n n K)), ∃ H, Echelon H ∧ G = U * H := by
  classical
  let e : n ≃o Fin (Fintype.card n) := (Fintype.orderIsoFinOfCardEq n rfl).symm
  let e0 : n ≃ Fin (Fintype.card n) := e.toEquiv
  have hind : RowInd (G.submatrix e.symm e.symm) := by
    intro x hx
    have : (fun i => x (e i)) = 0 := by
      apply hG
      funext j
      have := congrFun hx (e j)
      simp only [Matrix.vecMul, dotProduct, Matrix.submatrix_apply, Pi.zero_apply] at this ⊢
      rw [← this]
      exact Fintype.sum_equiv e0 _ _ (fun i => by simp [e0])
    funext i
    have := congrFun this (e.symm i)
    simpa using this
  obtain ⟨U', hU', H', ⟨d', w', V', hd', hV', hV's, hH'⟩, hGH⟩ := core _ _ hind
  refine ⟨U'.submatrix e e, ⟨fun i => hU'.1 _, fun i j h => hU'.2 _ _ (e.lt_iff_lt.mpr h)⟩,
    H'.submatrix e e, ⟨fun i => d' (e i), e0.trans (w'.trans e0.symm), V'.submatrix e e,
      fun i => hd' _, ⟨fun i => hV'.1 _, fun i j h => hV'.2 _ _ (e.lt_iff_lt.mpr h)⟩, ?_, ?_⟩, ?_⟩
  · intro a b hab hw
    simp only [Matrix.submatrix_apply]
    apply hV's _ _ (e.lt_iff_lt.mpr hab)
    simpa [e0] using hw
  · intro i j
    simp only [Matrix.submatrix_apply]
    rw [hH']
    have hwinv : (e0.trans (w'.trans e0.symm))⁻¹ i = e0.symm (w'⁻¹ (e0 i)) := by
      simp [Equiv.Perm.inv_def, Equiv.symm_trans_apply]
    rw [hwinv]
    have : e (e0.symm (w'⁻¹ (e0 i))) = w'⁻¹ (e i) := by simp [e0]
    rw [this]
  · have : G = (G.submatrix e.symm e.symm).submatrix e e := by ext i j; simp
    rw [this, hGH]
    exact (Matrix.submatrix_mul_equiv U' H' e0 e0 e0).symm

/-- **Strict Bruhat normal form, existence** (over a finite linear order, division ring). -/
theorem bruhat_exists {n : Type*} [Fintype n] [DecidableEq n] [LinearOrder n]
    (G : Matrix n n K) (hG : IsUnit G) :
    ∃ (U D : Matrix n n K) (w : Equiv.Perm n) (V : Matrix n n K),
      U ∈ (UU : Set (Matrix n n K)) ∧ D ∈ (DD : Set (Matrix n n K)) ∧
      V ∈ (VV w : Set (Matrix n n K)) ∧ G = U * D * paperPerm w * V := by
  obtain ⟨u, rfl⟩ := hG
  have hind : RowInd (u : Matrix n n K) := by
    intro x hx
    have h1 : x = x ᵥ* ((u : Matrix n n K) * (↑u⁻¹ : Matrix n n K)) := by
      rw [Units.mul_inv, Matrix.vecMul_one]
    rw [← Matrix.vecMul_vecMul, hx, Matrix.zero_vecMul] at h1
    exact h1
  obtain ⟨U, hU, H, ⟨d, w, V, hd, hV, hVs, hH⟩, hGH⟩ := exists_echelon _ hind
  refine ⟨U, Matrix.diagonal d, w, V, hU, ⟨fun i j hij => Matrix.diagonal_apply_ne _ hij,
    fun i => by simpa using (isUnit_iff_ne_zero.mpr (hd i))⟩,
    (mem_VV_iff w V).mpr ⟨hV, hVs⟩, ?_⟩
  rw [hGH, Matrix.mul_assoc, Matrix.mul_assoc]
  congr 1
  ext i j
  rw [hH, Matrix.diagonal_mul, paperPerm_mul_apply]

end Core

/-! ### Uniqueness, over any ring -/

section Unique

variable {K : Type*} [Ring K]

/-- Facts about an echelon matrix `H i j = d i * V (σ i) j` that drive uniqueness. -/
structure EchData {n : Type*} [Fintype n] [LinearOrder n] (H : Matrix n n K) (d : n → K)
    (σ : Equiv.Perm n) : Prop where
  ne : ∀ i, IsUnit (d i)
  lt : ∀ i j, j < σ i → H i j = 0
  diag : ∀ i, H i (σ i) = d i
  low : ∀ i k, i < k → H i (σ k) = 0

lemma echData_of {n : Type*} [Fintype n] [LinearOrder n] {H : Matrix n n K} {d : n → K}
    {w : Equiv.Perm n} {V : Matrix n n K} (hd : ∀ i, IsUnit (d i)) (hV : V ∈ (UU : Set (Matrix n n K)))
    (hVs : ∀ a b, a < b → w a < w b → V a b = 0) (hH : ∀ i j, H i j = d i * V (w⁻¹ i) j) :
    EchData H d w⁻¹ where
  ne := hd
  lt i j h := by rw [hH, hV.2 _ _ h, mul_zero]
  diag i := by rw [hH, hV.1, mul_one]
  low i k hik := by
    rw [hH]
    rcases lt_trichotomy (w⁻¹ i) (w⁻¹ k) with h | h | h
    · rw [hVs _ _ h (by simpa using hik), mul_zero]
    · exact absurd ((w⁻¹).injective h) hik.ne
    · rw [hV.2 _ _ h, mul_zero]

lemma mul_apply_UU {n : Type*} [Fintype n] [LinearOrder n] {U : Matrix n n K}
    (hU : U ∈ (UU : Set (Matrix n n K))) (H : Matrix n n K) (i j : n) :
    (U * H) i j = H i j + ∑ k, if i < k then U i k * H k j else 0 := by
  rw [Matrix.mul_apply, ← Finset.sum_erase_add _ _ (Finset.mem_univ i), add_comm, hU.1, one_mul]
  congr 1
  rw [← Finset.sum_erase_add _ _ (Finset.mem_univ i)] 
  simp only [lt_irrefl, if_false, add_zero]
  apply Finset.sum_congr rfl
  intro k hk
  have hki : k ≠ i := Finset.ne_of_mem_erase hk
  rcases lt_or_gt_of_ne hki with h | h
  · rw [hU.2 _ _ h, zero_mul, if_neg (not_lt.mpr h.le)]
  · rw [if_pos h]

theorem echelon_unique [Nontrivial K] {n : Type*} [Fintype n] [LinearOrder n] {U U' H H' : Matrix n n K}
    {d d' : n → K} {σ σ' : Equiv.Perm n}
    (hU : U ∈ (UU : Set (Matrix n n K))) (hU' : U' ∈ (UU : Set (Matrix n n K)))
    (hE : EchData H d σ) (hE' : EchData H' d' σ') (h : U * H = U' * H') :
    U = U' ∧ H = H' ∧ σ = σ' ∧ d = d' := by
  classical
  have main : ∀ i, (∀ k, i < k → U i k = U' i k) ∧ (∀ j, H i j = H' i j) ∧ σ i = σ' i := by
    intro i
    induction i using WellFoundedGT.induction with
    | _ i ih =>
      have hrow : ∀ j, H' i j - H i j = ∑ k, if i < k then (U i k - U' i k) * H k j else 0 := by
        intro j
        have := congrFun (congrFun h i) j
        rw [mul_apply_UU hU, mul_apply_UU hU'] at this
        have hs : ∑ k, (if i < k then U' i k * H' k j else 0) =
            ∑ k, (if i < k then U' i k * H k j else 0) := by
          apply Finset.sum_congr rfl
          intro k _
          split_ifs with hk
          · rw [(ih k hk).2.1 j]
          · rfl
        rw [hs] at this
        have : H' i j - H i j = (∑ k, if i < k then U i k * H k j else 0) -
            ∑ k, (if i < k then U' i k * H k j else 0) := by
          rw [sub_eq_sub_iff_add_eq_add, add_comm (∑ k, if i < k then U i k * H k j else 0)]
          exact this.symm
        rw [this, ← Finset.sum_sub_distrib]
        apply Finset.sum_congr rfl
        intro k _
        split_ifs
        · rw [sub_mul]
        · simp
      have hu : ∀ k, i < k → U i k = U' i k := by
        by_contra hne
        push_neg at hne
        obtain ⟨k₁, hk₁, hk₁ne⟩ := hne
        let S := Finset.univ.filter (fun k => i < k ∧ U i k ≠ U' i k)
        have hS : S.Nonempty := ⟨k₁, by simp [S, hk₁, hk₁ne]⟩
        set k₀ := S.max' hS with hk₀
        have hk₀S : k₀ ∈ S := S.max'_mem hS
        simp only [S, Finset.mem_filter, Finset.mem_univ, true_and] at hk₀S
        have hmax : ∀ k, i < k → k₀ < k → U i k = U' i k := by
          intro k hk hk0
          by_contra hne
          have : k ∈ S := by simp [S, hk, hne]
          exact absurd (S.le_max' k this) (not_le.mpr hk0)
        have e := hrow (σ k₀)
        have hL : H' i (σ k₀) - H i (σ k₀) = 0 := by
          rw [hE.low i k₀ hk₀S.1, (ih k₀ hk₀S.1).2.2, hE'.low i k₀ hk₀S.1]
          · simp
        rw [hL] at e
        have hR : (∑ k, if i < k then (U i k - U' i k) * H k (σ k₀) else 0) =
            (U i k₀ - U' i k₀) * d k₀ := by
          rw [Finset.sum_eq_single k₀]
          · rw [if_pos hk₀S.1, hE.diag]
          · intro k _ hk
            by_cases hik : i < k
            · rw [if_pos hik]
              rcases lt_or_gt_of_ne hk with hlt | hgt
              · rw [hE.low k k₀ hlt, mul_zero]
              · rw [hmax k hik hgt, sub_self, zero_mul]
            · rw [if_neg hik]
          · simp
        rw [hR] at e
        exact hk₀S.2 (sub_eq_zero.mp ((hE.ne _).mul_left_eq_zero.1 e.symm))
      have hH : ∀ j, H i j = H' i j := by
        intro j
        have := hrow j
        rw [Finset.sum_eq_zero] at this
        · exact (sub_eq_zero.mp this).symm
        · intro k _
          split_ifs with hk
          · rw [hu k hk, sub_self, zero_mul]
          · rfl
      refine ⟨hu, hH, ?_⟩
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have := hE'.lt i (σ i) hlt
        rw [← hH, hE.diag] at this
        exact (hE.ne _).ne_zero this
      · have := hE.lt i (σ' i) hgt
        rw [hH, hE'.diag] at this
        exact (hE'.ne _).ne_zero this
  have hσ : σ = σ' := Equiv.ext fun i => (main i).2.2
  have hH : H = H' := by ext i j; exact (main i).2.1 j
  refine ⟨?_, hH, hσ, ?_⟩
  · ext i k
    rcases lt_trichotomy i k with hik | rfl | hik
    · exact (main i).1 k hik
    · rw [hU.1, hU'.1]
    · rw [hU.2 _ _ hik, hU'.2 _ _ hik]
  · funext i
    rw [← hE.diag, ← hE'.diag, hH, hσ]

lemma DPV_apply {n : Type*} [Fintype n] [DecidableEq n] [LinearOrder n] {D V : Matrix n n K}
    (hD : D ∈ (DD : Set (Matrix n n K))) (w : Equiv.Perm n) (i j : n) :
    (D * (paperPerm w : Matrix n n K) * V) i j = D i i * V (w⁻¹ i) j := by
  rw [Matrix.mul_assoc, Matrix.mul_apply, Finset.sum_eq_single i]
  · rw [paperPerm_mul_apply]
  · intro k _ hk; rw [hD.1 i k (Ne.symm hk), zero_mul]
  · simp

/-- **Strict Bruhat normal form, uniqueness**, over a finite linear order and every nontrivial
ring: the entries of `D` are units, and no other division is used. -/
theorem bruhat_unique [Nontrivial K] {n : Type*} [Fintype n] [DecidableEq n] [LinearOrder n]
    {U D V U' D' V' : Matrix n n K} {w w' : Equiv.Perm n}
    (hU : U ∈ (UU : Set (Matrix n n K))) (hD : D ∈ (DD : Set (Matrix n n K)))
    (hV : V ∈ (VV w : Set (Matrix n n K)))
    (hU' : U' ∈ (UU : Set (Matrix n n K))) (hD' : D' ∈ (DD : Set (Matrix n n K)))
    (hV' : V' ∈ (VV w' : Set (Matrix n n K)))
    (h : U * D * paperPerm w * V = U' * D' * paperPerm w' * V') :
    U = U' ∧ D = D' ∧ w = w' ∧ V = V' := by
  rw [mem_VV_iff] at hV hV'
  have hE : EchData (D * paperPerm w * V) (fun i => D i i) w⁻¹ :=
    echData_of hD.2 hV.1 hV.2 (fun i j => DPV_apply hD w i j)
  have hE' : EchData (D' * paperPerm w' * V') (fun i => D' i i) w'⁻¹ :=
    echData_of hD'.2 hV'.1 hV'.2 (fun i j => DPV_apply hD' w' i j)
  obtain ⟨rfl, hH, hσ, hd⟩ := echelon_unique hU hU' hE hE'
    (by simpa only [Matrix.mul_assoc] using h)
  have hw : w = w' := inv_injective hσ
  subst hw
  have hDD : D = D' := by
    ext i j
    by_cases hij : i = j
    · subst hij; exact congrFun hd i
    · rw [hD.1 i j hij, hD'.1 i j hij]
  subst hDD
  refine ⟨rfl, rfl, rfl, ?_⟩
  ext a j
  have := congrFun (congrFun hH (w a)) j
  rw [DPV_apply hD, DPV_apply hD] at this
  simp only [Equiv.Perm.inv_def, Equiv.symm_apply_apply] at this
  exact (hD.2 _).mul_left_cancel this

/-- **Existence needs a division ring.** If every invertible `2 × 2` matrix over a ring has a
strict Bruhat normal form, then every nonzero element is a unit: apply it to the matrix with
rows `(1, 0)` and `(a, 1)`. So `bruhat_exists` holds in its natural generality. -/
theorem isUnit_of_bruhat_exists
    (h : ∀ G : Matrix (Fin 2) (Fin 2) K, IsUnit G →
      ∃ (U D : Matrix (Fin 2) (Fin 2) K) (w : Equiv.Perm (Fin 2)) (V : Matrix (Fin 2) (Fin 2) K),
        U ∈ (UU : Set (Matrix (Fin 2) (Fin 2) K)) ∧ D ∈ (DD : Set (Matrix (Fin 2) (Fin 2) K)) ∧
        V ∈ (VV w : Set (Matrix (Fin 2) (Fin 2) K)) ∧ G = U * D * paperPerm w * V)
    {a : K} (ha : a ≠ 0) : IsUnit a := by
  have hG : IsUnit (!![1, 0; a, 1] : Matrix (Fin 2) (Fin 2) K) :=
    ⟨⟨!![1, 0; a, 1], !![1, 0; -a, 1], by ext i j; fin_cases i <;> fin_cases j <;> simp,
      by ext i j; fin_cases i <;> fin_cases j <;> simp⟩, rfl⟩
  obtain ⟨U, D, w, V, hU, hD, hV, hGe⟩ := h _ hG
  have e := congrFun (congrFun hGe 1) 0
  rw [Matrix.mul_assoc, Matrix.mul_assoc, ← Matrix.mul_assoc D, Matrix.mul_apply,
    Fin.sum_univ_two, hU.2 1 0 (by decide), hU.1, zero_mul, zero_add, one_mul, DPV_apply hD] at e
  have e0 : a = D 1 1 * V (w⁻¹ 1) 0 := by simpa using e
  have hVU := ((mem_VV_iff w V).1 hV).1
  rcases (by omega : (w⁻¹ 1 : Fin 2) = 0 ∨ (w⁻¹ 1 : Fin 2) = 1) with h1 | h1
  · rw [h1, hVU.1, mul_one] at e0
    exact e0 ▸ hD.2 1
  · rw [h1, hVU.2 1 0 (by decide), mul_zero] at e0
    exact absurd e0 ha

end Unique

end FothLeitner2003
