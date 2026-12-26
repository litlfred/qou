import MathlibExt.CrossingChains

/-!
# Two closed braids joined by one crossing

`join N ε w w'` is the word `w` on the strands `0, …, N`, then one crossing of sign `ε` between the
strands `N` and `N + 1`, then `w'` on the strands `N + 1, …`. Its closure is the connected sum of
the closures of `w` and `w'`.

* `join_closed`: if the points are determined by their group elements, a colouring closes under
  `join N ε w w'` only if the strands `N` and `N + 1` have the same colour and both parts close.
* `vol_join`: then the volume chain is, up to `bd`, the sum of the volume chains of the parts. The
  joining crossing gives simplices with a repeated vertex, and the second chain does not depend on
  the colour of its leftmost region, which is where the first part enters.
* `push_vol`: the volume chain is natural.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CrossingChains

open Finsupp MathlibExt.OrbitChains Colours

variable {R : Type} [CommRing R] {G : Type} [Group G] {X : Type} [MulAction G X] [Colours G X]

/-! ### Concatenation, locality and shifts -/

theorem actW_append (w w' : Word) (c : ℕ → X) :
    actW G (w ++ w') c = actW G w' (actW G w c) := by
  induction w generalizing c with
  | nil => rfl
  | cons l w ih => exact ih _

theorem Z_append {k : ℕ} (U : G → Fin k → X) (w w' : Word) (c : ℕ → X) :
    Z R U c (w ++ w') = Z R U c w + Z R U (actW G w c) w' := by
  induction w generalizing c with
  | nil => simp [Z, actW]
  | cons l w ih => simp only [List.cons_append, Z, actW, ih, add_assoc]

theorem act_congr {N : ℕ} {l : ℕ × Bool} (hl : l.1 < N) {c c' : ℕ → X} (h : ∀ j ≤ N, c j = c' j) :
    ∀ j ≤ N, act G l c j = act G l c' j := by
  intro j hj
  simp only [act, h l.1 (by omega), h (l.1 + 1) (by omega), h j hj]

theorem actW_congr {N : ℕ} {w : Word} (hw : Valid N w) {c c' : ℕ → X} (h : ∀ j ≤ N, c j = c' j) :
    ∀ j ≤ N, actW G w c j = actW G w c' j := by
  induction w generalizing c c' with
  | nil => exact h
  | cons l w ih => exact ih (fun l h => hw l (by simp [h])) (act_congr (hw l (by simp)) h)

theorem Z_congr {k : ℕ} (U : G → Fin k → X) {N : ℕ} {w : Word} (hw : Valid N w) {c c' : ℕ → X}
    (h : ∀ j ≤ N, c j = c' j) : Z R U c w = Z R U c' w := by
  induction w generalizing c c' with
  | nil => rfl
  | cons l w ih =>
    have hl := hw l (by simp)
    rw [Z, Z, ih (fun l h => hw l (by simp [h])) (act_congr hl h), Kl, Kl,
      h l.1 (by omega), h (l.1 + 1) (by omega), P_congr fun j hj => h j (by omega)]

/-- The word `w` on the strands `n, n + 1, …`. -/
def shift (n : ℕ) (w : Word) : Word := w.map fun l => (n + l.1, l.2)

theorem act_shift (n : ℕ) (l : ℕ × Bool) (c : ℕ → X) (k : ℕ) :
    act G (n + l.1, l.2) c (n + k) = act G l (fun j => c (n + j)) k := by
  simp only [act, Nat.add_assoc, add_right_inj]

theorem actW_shift (n : ℕ) (w : Word) (c : ℕ → X) (k : ℕ) :
    actW G (shift n w) c (n + k) = actW G w (fun j => c (n + j)) k := by
  induction w generalizing c with
  | nil => rfl
  | cons l w ih =>
    show actW G (shift n w) (act G (n + l.1, l.2) c) (n + k) = _
    rw [ih, actW]
    congr 1
    funext j; exact act_shift n l c j

theorem actW_shift_lt (n : ℕ) (w : Word) (c : ℕ → X) {k : ℕ} (hk : k < n) :
    actW G (shift n w) c k = c k := by
  induction w generalizing c with
  | nil => rfl
  | cons l w ih =>
    show actW G (shift n w) (act G (n + l.1, l.2) c) k = _
    rw [ih, act_of_ne _ _ (by simp; omega) (by simp; omega)]

theorem Z_shift {k : ℕ} (U : G → Fin k → X) (n : ℕ) (w : Word) (c : ℕ → X) :
    Z R U c (shift n w) = Z R (fun g => U (P G c n * g)) (fun j => c (n + j)) w := by
  induction w generalizing c with
  | nil => rfl
  | cons l w ih =>
    show Kl R U c (n + l.1, l.2) + Z R U (act G (n + l.1, l.2) c) (shift n w) = _
    rw [ih, Z]
    congr 1
    · simp only [Kl, K, P_add, mul_assoc, Nat.add_assoc]
    · have h1 : P G (act G (n + l.1, l.2) c) n = P G c n :=
        P_congr fun j hj => act_of_ne _ _ (by simp; omega) (by simp; omega)
      have h2 : (fun j => act G (n + l.1, l.2) c (n + j)) = act G l fun j => c (n + j) :=
        funext fun j => act_shift n l c j
      rw [h1, h2]

/-! ### The joined word -/

/-- Two words joined by one crossing. -/
def join (N : ℕ) (ε : Bool) (w w' : Word) : Word := w ++ (N, ε) :: shift (N + 1) w'

theorem Valid.join {N N' : ℕ} {w w' : Word} (hw : Valid N w) (hw' : Valid N' w') (ε : Bool) :
    Valid (N + 1 + N') (join N ε w w') := by
  intro l hl
  simp only [CrossingChains.join, shift, List.mem_append, List.mem_cons, List.mem_map] at hl
  rcases hl with hl | rfl | ⟨l', hl', rfl⟩
  · have := hw l hl; omega
  · show N < _; omega
  · have := hw' l' hl'; show N + 1 + l'.1 < _; omega

theorem act_same (N : ℕ) (ε : Bool) {c : ℕ → X} (h : c (N + 1) = c N) : act G (N, ε) c = c := by
  have hf : (μ (c N) : G)⁻¹ • c N = c N := by rw [inv_smul_eq_iff, μ_fix]
  funext k
  by_cases h1 : k = N
  · subst h1; cases ε <;> simp [act, h, μ_fix]
  by_cases h2 : k = N + 1
  · subst h2; cases ε <;> simp [act, h, hf]
  exact act_of_ne _ _ h1 h2

theorem actW_eq_self {N : ℕ} {w : Word} (hw : Valid N w) {c : ℕ → X}
    (hc : ∀ j ≤ N, actW G w c j = c j) : actW G w c = c := by
  funext j
  rcases Nat.lt_or_ge N j with h | h
  · exact actW_of_lt hw c h
  · exact hc j h

/-- Two parts that close, with the same colour on the strands that are joined, close together. -/
theorem actW_join {N N' : ℕ} {ε : Bool} {w w' : Word} (hw : Valid N w) (hw' : Valid N' w')
    {c : ℕ → X} (h : c (N + 1) = c N) (h1 : ∀ j ≤ N, actW G w c j = c j)
    (h2 : ∀ j ≤ N', actW G w' (fun j => c (N + 1 + j)) j = c (N + 1 + j)) :
    actW G (join N ε w w') c = c := by
  rw [join, actW_append, actW_eq_self hw h1, actW, act_same N ε h]
  funext j
  rcases Nat.lt_or_ge j (N + 1) with hj | hj
  · exact actW_shift_lt _ _ _ hj
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hj
    rw [actW_shift, actW_eq_self hw' h2]

/-- **A joined colouring closes only if both parts close.** -/
theorem join_closed (hμ : Function.Injective (μ : X → G)) {N N' : ℕ} {ε : Bool} {w w' : Word}
    (hw : Valid N w) {c : ℕ → X}
    (hc : ∀ j ≤ N + 1 + N', actW G (join N ε w w') c j = c j) :
    c (N + 1) = c N ∧ (∀ j ≤ N, actW G w c j = c j) ∧
      ∀ j ≤ N', actW G w' (fun j => c (N + 1 + j)) j = c (N + 1 + j) := by
  set c' := actW G w c with hc'
  have hlow : ∀ j ≤ N, act G (N, ε) c' j = c j := by
    intro j hj
    rw [← hc j (by omega), join, actW_append, actW, actW_shift_lt _ _ _ (by omega)]
  have h1 : ∀ j < N, c' j = c j := fun j hj => by
    rw [← hlow j (by omega), act_of_ne _ _ (by simp; omega) (by simp; omega)]
  have h2 : c' N = c N := by
    have h3 := P_actW (G := G) hw c
    rw [P, P, ← hc', P_congr h1] at h3
    exact hμ (mul_left_cancel h3 : (μ (c' N) : G) = μ (c N))
  have h3 : ∀ j ≤ N, c' j = c j := fun j hj => by
    rcases Nat.lt_or_ge j N with h | h
    · exact h1 j h
    · obtain rfl : j = N := by omega
      exact h2
  have h4 : c' = c := actW_eq_self hw h3
  have h5 : c (N + 1) = c N := by
    have := hlow N le_rfl
    rw [h4] at this
    cases ε
    · simp only [act, Bool.false_eq_true, if_false, if_true] at this
      rw [smul_eq_iff_eq_inv_smul] at this
      rw [this, inv_smul_eq_iff]; exact (μ_fix (G := G) _).symm
    · simpa [act] using this
  refine ⟨h5, h3, fun j hj => ?_⟩
  have := hc (N + 1 + j) (by omega)
  rwa [join, actW_append, actW, ← hc', h4, act_same N ε h5, actW_shift] at this

omit [Colours G X] in
theorem cell_same_mem {k : ℕ} (s : Fin k → X) (a : X) : cell R s a a ∈ rel R G X (k + 2) := by
  refine single_mem_rel fun h => ?_
  have : Fin.last (k + 1) = Fin.castSucc (Fin.last k) := h (by simp [sn])
  exact absurd (congrArg Fin.val this) (by simp)

theorem K_same_mem {k : ℕ} (U : G → Fin k → X) (g : G) (a : X) :
    K R U g a a ∈ rel R G X (k + 2) := by
  have hf : (μ a : G)⁻¹ • a = a := by rw [inv_smul_eq_iff, μ_fix]
  rw [K, hf]
  exact Submodule.add_mem _ (Submodule.sub_mem _ (Submodule.sub_mem _ (cell_same_mem _ _)
    (cell_same_mem _ _)) (cell_same_mem _ _)) (cell_same_mem _ _)

/-- **The volume chain of a joined word is the sum of the volume chains of the parts.** -/
theorem vol_join {N N' : ℕ} {ε : Bool} {w w' : Word} (hw : Valid N w) (hw' : Valid N' w')
    {c : ℕ → X} (h : c (N + 1) = c N) (h1 : ∀ j ≤ N, actW G w c j = c j)
    (h2 : ∀ j ≤ N', actW G w' (fun j => c (N + 1 + j)) j = c (N + 1 + j)) (p r : X) :
    vol R G p r c (join N ε w w') -
      (vol R G p r c w + vol R G p r (fun j => c (N + 1 + j)) w') ∈ bd R G X 4 := by
  have hK : Kl R (front (G := G) p r) c (N, ε) ∈ bd R G X 4 := by
    refine rel_le_bd _ ?_
    cases ε
    · simp only [Kl, h, μ_fix, Bool.false_eq_true, if_false]
      exact Submodule.neg_mem _ (K_same_mem _ _ _)
    · simp only [Kl, h, if_true]
      exact K_same_mem _ _ _
  have e1 : (fun g => front (G := G) p r (P G c (N + 1) * g))
      = front p ((P G c (N + 1))⁻¹ • r) := by
    funext g; simp [front, mul_smul]
  have h3 := vol_region (R := R) hw' h2 p ((P G c (N + 1))⁻¹ • r) r
  rw [vol, join, Z_append, actW_eq_self hw h1, Z, act_same N ε h, Z_shift, e1]
  have := Submodule.add_mem _ hK h3
  convert this using 1
  simp only [vol]; abel

/-! ### Naturality -/

variable {G' : Type} [Group G'] {X' : Type} [MulAction G' X'] [Colours G' X']

theorem comp_act (f : X → X') (φ : G →* G') (hf : ∀ g x, f (g • x) = φ g • f x)
    (hμ : ∀ x, μ (f x) = φ (μ x)) (l : ℕ × Bool) (c : ℕ → X) :
    f ∘ act G l c = act G' l (f ∘ c) := by
  funext k
  simp only [Function.comp, act]
  split_ifs <;> simp [hf, hμ]

theorem comp_actW (f : X → X') (φ : G →* G') (hf : ∀ g x, f (g • x) = φ g • f x)
    (hμ : ∀ x, μ (f x) = φ (μ x)) (w : Word) (c : ℕ → X) :
    f ∘ actW G w c = actW G' w (f ∘ c) := by
  induction w generalizing c with
  | nil => rfl
  | cons l w ih => rw [actW, ih, comp_act f φ hf hμ, actW]

theorem map_P (f : X → X') (φ : G →* G') (hμ : ∀ x, μ (f x) = φ (μ x)) (c : ℕ → X) (k : ℕ) :
    φ (P G c k) = P G' (f ∘ c) k := by
  induction k with
  | zero => simp [P]
  | succ k ih => simp [P, ih, hμ]

theorem push_cell (f : X → X') {k : ℕ} (s : Fin k → X) (a b : X) :
    push R f (k + 2) (cell R s a b) = cell R (f ∘ s) (f a) (f b) := by
  rw [cell, push_single, cell]
  congr 1
  funext j
  refine Fin.lastCases ?_ (fun j => ?_) j
  · simp [sn]
  · refine Fin.lastCases ?_ (fun j => ?_) j <;> simp [sn]

theorem push_vol (f : X → X') (φ : G →* G') (hf : ∀ g x, f (g • x) = φ g • f x)
    (hμ : ∀ x, μ (f x) = φ (μ x)) (p r : X) (c : ℕ → X) (w : Word) :
    push R f 4 (vol R G p r c w) = vol R G' (f p) (f r) (f ∘ c) w := by
  have hU : ∀ g, f ∘ front (G := G) p r g = front (f p) (f r) (φ g) := by
    intro g; funext j; fin_cases j <;> simp [front, hf]
  have hK : ∀ g a b, push R f 4 (K R (front (G := G) p r) g a b)
      = K R (front (f p) (f r)) (φ g) (f a) (f b) := by
    intro g a b
    simp only [K, map_add, map_sub, push_cell, hU, map_mul, hμ, hf, map_inv]
  rw [vol, vol]
  induction w generalizing c with
  | nil => simp [Z]
  | cons l w ih =>
    rw [Z, Z, map_add, ih, comp_act f φ hf hμ]
    congr 1
    rw [Kl, Kl, ← map_P f φ hμ]
    split_ifs
    · exact hK _ _ _
    · rw [map_neg, hK]; simp [hf, hμ]

end MathlibExt.CrossingChains
