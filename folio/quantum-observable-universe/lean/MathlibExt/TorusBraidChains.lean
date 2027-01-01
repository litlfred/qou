import MathlibExt.CyclicPrism

/-!
# The volume chain of a torus braid is torsion

Let `δ = σ₀ σ₁ ⋯ σₙ₋₁` on `n + 1` strands. The closure of `δᵏ` is the torus link `T(n + 1, k)`. For a
closed colouring, `(n + 1) k` times the volume chain of `δᵏ` is a boundary up to the relations
(`smul_vol_torus_mem`), with coefficients in any commutative ring.

**Why.** Under `δ` the first strand passes over the others, so the colours of the strands form one
sequence `y`, and the strands of the `j`-th copy of `δ` have the colours `y j, …, y (j + n)`. Let `W j`
be the product of the first `j` terms of `y`, and move each simplex by the element `W` at its place. In
the new coordinates the crossing of the strands `j` and `m` gives the second difference `quad` for the
points `P m = W m p`, `s j = W j r`, `t j = W j (y j)`. The sequence `t` has period `n + 1`, and all
three have the period `(n + 1) k`. The double sum over all `j` and `m` in one period is zero
(`sum_quad`). It is the sum of `(n + 1) k` volume chains of `δᵏ`, for different base points `p`, and
the class does not depend on the base points.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CrossingChains

open Finsupp MathlibExt.OrbitChains Colours

/-! ### Sums over a period -/

section Sums

variable {A : Type*} [AddCommMonoid A]

theorem sum_period {f : ℕ → A} {N : ℕ} (h : ∀ m, f (m + N) = f m) (a : ℕ) :
    ∑ m ∈ Finset.range N, f (m + a) = ∑ m ∈ Finset.range N, f m := by
  induction a with
  | zero => rfl
  | succ a ih =>
    rw [← ih]
    have h1 := Finset.sum_range_succ (fun m => f (m + a)) N
    have h2 := Finset.sum_range_succ' (fun m => f (m + a)) N
    have e : f (N + a) = f (0 + a) := by rw [add_comm N, h, zero_add]
    cases N with
    | zero => rfl
    | succ N =>
      rw [Finset.sum_range_succ, Finset.sum_range_succ' (fun m => f (m + a))]
      congr 1
      · exact Finset.sum_congr rfl fun m _ => by rw [show m + (a + 1) = m + 1 + a by ring]
      · rw [show N + (a + 1) = N + 1 + a by ring, e]

theorem sum_blocks (g : ℕ → A) (k L : ℕ) : ∑ m ∈ Finset.range (k * L), g m =
    ∑ b ∈ Finset.range k, ∑ i ∈ Finset.range L, g (b * L + i) := by
  induction k with
  | zero => simp
  | succ k ih => rw [Nat.succ_mul, Finset.sum_range_add, ih, Finset.sum_range_succ]

end Sums

variable {R : Type} [CommRing R] {G : Type} [Group G] {X : Type} [MulAction G X] [Colours G X]

/-- The word `σ₀ σ₁ ⋯ σₙ₋₁`. -/
def delta (n : ℕ) : Word := (List.range n).map fun i => (i, true)

/-- The word `δᵏ`. -/
def torusWord (n k : ℕ) : Word := (List.replicate k (delta n)).flatten

theorem delta_succ (n : ℕ) : delta (n + 1) = delta n ++ [(n, true)] := by
  simp [delta, List.range_succ]

theorem torusWord_succ (n k : ℕ) : torusWord n (k + 1) = torusWord n k ++ delta n := by
  simp [torusWord, List.replicate_succ']

theorem valid_delta (n : ℕ) : Valid n (delta n) := fun l hl => by
  obtain ⟨i, hi, rfl⟩ := List.mem_map.1 hl
  exact List.mem_range.1 hi

theorem valid_torusWord (n k : ℕ) : Valid n (torusWord n k) := fun l hl => by
  obtain ⟨w, hw, h⟩ := List.mem_flatten.1 hl
  rw [List.eq_of_mem_replicate hw] at h
  exact valid_delta n l h

/-- The first strand passes over the others. -/
theorem actW_delta (c : ℕ → X) (n k : ℕ) : actW G (delta n) c k =
    if k < n then c (k + 1) else if k = n then (P G (fun i => c (i + 1)) n)⁻¹ • c 0 else c k := by
  induction n generalizing k with
  | zero =>
    by_cases hk : k = 0
    · subst hk; simp [delta, actW, P]
    · simp [delta, actW, hk]
  | succ n ih =>
    rw [delta_succ, actW_append]
    show act G (n, true) (actW G (delta n) c) k = _
    simp only [act, if_true, ih]
    by_cases h1 : k = n
    · subst h1; simp
    · by_cases h2 : k = n + 1
      · subst h2
        simp [P, mul_smul]
      · by_cases h3 : k < n
        · simp [h1, h2, h3, Nat.lt_succ_of_lt h3]
        · simp [h1, h2, h3, show ¬ k < n + 1 by omega]

theorem Z_delta {q : ℕ} (U : G → Fin q → X) (c : ℕ → X) (n : ℕ) : Z R U c (delta n) =
    ∑ i ∈ Finset.range n, K R U (P G (fun i => c (i + 1)) i)
      ((P G (fun i => c (i + 1)) i)⁻¹ • c 0) (c (i + 1)) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [delta_succ, Z_append, ih, Finset.sum_range_succ]
    congr 1
    have hP : P G (actW G (delta n) c) n = P G (fun i => c (i + 1)) n :=
      P_congr fun j hj => by rw [actW_delta, if_pos hj]
    simp only [Z, Kl, if_true, add_zero, hP]
    rw [actW_delta, actW_delta, if_neg (lt_irrefl n), if_pos rfl, if_neg (by omega),
      if_neg (by omega)]

omit [Colours G X] in
/-- Classes do not change under the group. -/
theorem tet_smul (g : G) (a b c e : X) :
    tet R G (g • a) (g • b) (g • c) (g • e) = tet R G a b c e := by
  rw [tet, tet, ← sub_eq_zero, ← map_sub, q4_eq_zero]
  have h := smul_mem_rel (R := R) ![a, b, c, e] g
  have : g • ![a, b, c, e] = ![g • a, g • b, g • c, g • e] := by
    funext j; fin_cases j <;> rfl
  rw [this] at h
  exact rel_le_bd _ h

section Torus

variable (G) in
/-- The colours of the strands after `j` copies of `δ`. -/
def stage (n : ℕ) (c : ℕ → X) (j : ℕ) : ℕ → X := actW G (torusWord n j) c

variable (G) in
/-- The colour of the first strand after `j` copies of `δ`. -/
def first (n : ℕ) (c : ℕ → X) (j : ℕ) : X := stage G n c j 0

variable (G) in
/-- The product of the first `j` of these colours. -/
def W (n : ℕ) (c : ℕ → X) (j : ℕ) : G := P G (first G n c) j

variable (n : ℕ) (c : ℕ → X)

theorem stage_succ (j : ℕ) : stage G n c (j + 1) = actW G (delta n) (stage G n c j) := by
  rw [stage, torusWord_succ, actW_append]; rfl

theorem stage_eq {i : ℕ} (hi : i ≤ n) (j : ℕ) : stage G n c j i = first G n c (j + i) := by
  induction i generalizing j with
  | zero => rfl
  | succ i ih =>
    have := ih (by omega) (j + 1)
    rw [stage_succ, actW_delta, if_pos (by omega)] at this
    rw [this]; congr 1; ring

theorem W_succ (j : ℕ) : W G n c (j + 1) = W G n c j * μ (first G n c j) := rfl

theorem P_stage {i : ℕ} (hi : i ≤ n) (j : ℕ) :
    P G (fun l => stage G n c j (l + 1)) i = (W G n c (j + 1))⁻¹ * W G n c (j + 1 + i) := by
  rw [W, W, P_add _ (j + 1) i, inv_mul_cancel_left]
  refine P_congr fun l hl => ?_
  rw [stage_eq n c (by omega)]; congr 1; ring

variable (G) in
/-- The product of all colours. -/
def zet (n : ℕ) (c : ℕ → X) : G := P G c (n + 1)

theorem W_add_period (j : ℕ) : W G n c (j + (n + 1)) = W G n c j * zet G n c := by
  rw [W, P_add, zet, ← P_actW (valid_torusWord n j) c]
  congr 1
  exact P_congr fun l hl => (stage_eq n c (by omega) j).symm

theorem W_add_mul (j b : ℕ) : W G n c (j + b * (n + 1)) = W G n c j * zet G n c ^ b := by
  induction b with
  | zero => simp
  | succ b ih => rw [Nat.succ_mul, ← add_assoc, W_add_period, ih, pow_succ, mul_assoc]

/-- The points `t j`. -/
def tpt (n : ℕ) (c : ℕ → X) (j : ℕ) : X := W G n c j • first G n c j

theorem W_smul_first (j : ℕ) : W G n c (j + 1) • first G n c j = tpt (G := G) n c j := by
  rw [W_succ, mul_smul, μ_fix]; rfl

theorem tpt_period (j : ℕ) : tpt (G := G) n c (j + (n + 1)) = tpt (G := G) n c j := by
  have h1 : first G n c (j + (n + 1)) =
      ((W G n c (j + 1))⁻¹ * W G n c (j + 1 + n))⁻¹ • first G n c j := by
    have h := stage_eq (G := G) n c (le_refl n) (j + 1)
    rw [show j + (n + 1) = j + 1 + n by ring, ← h, stage_succ, actW_delta, if_neg (lt_irrefl n),
      if_pos rfl, P_stage n c le_rfl]; rfl
  rw [tpt, h1, ← W_smul_first, smul_smul]
  congr 1
  rw [show j + (n + 1) = j + 1 + n by ring]; group

theorem tpt_period_mul (j b : ℕ) : tpt (G := G) n c (j + b * (n + 1)) = tpt (G := G) n c j := by
  induction b with
  | zero => simp
  | succ b ih => rw [Nat.succ_mul, ← add_assoc, tpt_period, ih]

theorem first_period (j : ℕ) :
    first G n c (j + (n + 1)) = (zet G n c)⁻¹ • first G n c j := by
  have h := tpt_period (G := G) n c j
  rw [tpt, tpt, W_add_period, mul_smul, smul_left_cancel_iff] at h
  rw [← h, inv_smul_smul]

theorem first_period_mul (j b : ℕ) :
    first G n c (j + b * (n + 1)) = (zet G n c ^ b)⁻¹ • first G n c j := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [Nat.succ_mul, ← add_assoc, first_period, ih, smul_smul, ← mul_inv_rev, ← pow_succ]

variable (R) in
/-- The second difference at the crossing of the strands `j` and `m`. -/
def cross (p r : X) (j m : ℕ) : C R X 4 ⧸ bd R G X 4 :=
  quad R G (fun m => W G n c m • p) (fun j => W G n c j • r) (tpt (G := G) n c) j m

/-- One copy of `δ` gives the second differences of its first strand with the others. -/
theorem q4_Z_delta (p r : X) (j : ℕ) :
    q4 R G (Z R (front (G := G) p r) (stage G n c j) (delta n)) =
      ∑ i ∈ Finset.range n, cross (G := G) R n c p r j (j + 1 + i) := by
  rw [Z_delta, map_sum]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hi : i < n := Finset.mem_range.1 hi
  have e1 : stage G n c j (i + 1) = first G n c (j + 1 + i) := by
    rw [stage_eq n c (by omega)]; congr 1; ring
  rw [P_stage n c hi.le, e1, show stage G n c j 0 = first G n c j from rfl]
  set m := j + 1 + i
  set a := W G n c (j + 1)
  set y := first G n c j
  set b := first G n c m
  have hWm : W G n c (m + 1) = W G n c m * μ b := rfl
  have ha : a = W G n c j * μ y := rfl
  have hy : a • y = tpt (G := G) n c j := W_smul_first n c j
  have hb : W G n c m • b = tpt (G := G) n c m := rfl
  have hb' : W G n c (m + 1) • b = tpt (G := G) n c m := W_smul_first n c m
  have aux : ∀ u v : G, u * (v⁻¹ * u)⁻¹ = v := fun u v => by group
  rw [K, map_add, map_sub, map_sub]
  simp only [front, q4_cell]
  rw [cross, quad, ← hb, ← hy]
  congr 1
  · congr 1
    · congr 1
      · rw [← tet_smul (R := R) (W G n c m)]
        congr 1 <;> rw [smul_smul] <;> congr 1 <;> exact aux _ _
      · rw [← tet_smul (R := R) (W G n c m)]
        have : W G n c m * (a⁻¹ * W G n c m * μ ((a⁻¹ * W G n c m)⁻¹ • y))⁻¹ = W G n c j := by
          rw [μ_smul, ha]; group
        congr 1
        · rw [smul_smul, this]
        · rw [smul_smul]; congr 1; group
    · rw [← tet_smul (R := R) (W G n c (m + 1)), hb', ← hb]
      congr 1
      · rw [smul_smul]; congr 1; rw [hWm, mul_assoc a⁻¹]; exact aux _ _
      · rw [smul_smul, smul_smul]; congr 1; rw [hWm]; group
  · rw [← tet_smul (R := R) (W G n c (m + 1)), hb', ← hb]
    have : W G n c (m + 1) * (a⁻¹ * W G n c m * μ ((a⁻¹ * W G n c m)⁻¹ • y) * μ b)⁻¹ =
        W G n c j := by
      rw [μ_smul, ha, hWm]; group
    congr 1
    · rw [smul_smul, this]
    · rw [smul_smul, smul_smul]; congr 1; rw [hWm]; group

theorem q4_vol_torus (p r : X) (k : ℕ) : q4 R G (vol R G p r c (torusWord n k)) =
    ∑ j ∈ Finset.range k, ∑ i ∈ Finset.range n, cross (G := G) R n c p r j (j + 1 + i) := by
  induction k with
  | zero => exact map_zero _
  | succ k ih =>
    rw [vol, torusWord_succ, Z_append, map_add, Finset.sum_range_succ, ← q4_Z_delta, ← ih]; rfl

/-- The second difference at a strand and itself is zero. -/
theorem cross_self (p r : X) (j b : ℕ) :
    cross (G := G) R n c p r j (j + b * (n + 1)) = 0 := by
  have h : ∀ u v a : X, tet R G u v a a = 0 := fun u v a => by
    rw [tet, q4_eq_zero]
    refine rel_le_bd _ (single_mem_rel fun hi => ?_)
    exact absurd (hi (a₁ := 2) (a₂ := 3) rfl) (by decide)
  simp only [cross, quad, tpt_period_mul, h]
  abel

theorem cross_add_mul (p r : X) (j m b : ℕ) : cross (G := G) R n c p r j (m + b * (n + 1)) =
    cross (G := G) R n c (zet G n c ^ b • p) r j m := by
  have h1 : m + b * (n + 1) + 1 = m + 1 + b * (n + 1) := by ring
  simp only [cross, quad, h1, W_add_mul, tpt_period_mul, mul_smul]

variable {n c} {k : ℕ} (hc : ∀ j ≤ n, actW G (torusWord n k) c j = c j)

include hc in
theorem first_closed (j : ℕ) : first G n c (j + k) = first G n c j := by
  induction j using Nat.strong_induction_on with
  | _ j ih =>
    by_cases hj : j ≤ n
    · rw [add_comm, ← stage_eq n c hj]
      have h0 := stage_eq (G := G) n c hj 0
      rw [zero_add] at h0
      rw [← h0]
      exact hc j hj
    · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' (show n + 1 ≤ j by omega)
      rw [show i + (n + 1) + k = i + k + (n + 1) by ring, first_period, first_period,
        ih i (by omega)]

include hc in
theorem first_closed_mul (j b : ℕ) : first G n c (j + b * k) = first G n c j := by
  induction b with
  | zero => simp
  | succ b ih => rw [Nat.succ_mul, ← add_assoc, first_closed hc, ih]

include hc in
theorem W_closed (j : ℕ) : W G n c (j + k) = W G n c k * W G n c j := by
  rw [add_comm, W, P_add]
  congr 1
  exact P_congr fun l _ => by rw [add_comm, first_closed hc]

include hc in
theorem cross_closed (p r : X) (j m : ℕ) :
    cross (G := G) R n c p r (j + k) (m + k) = cross (G := G) R n c p r j m := by
  have h1 : ∀ i, i + k + 1 = i + 1 + k := fun i => by ring
  simp only [cross, quad, tpt, h1, W_closed hc, first_closed hc, mul_smul, tet_smul]

include hc in
/-- The central element `ζᵏ` fixes the first colour. -/
theorem zet_pow_smul : zet G n c ^ k • c 0 = c 0 := by
  have h := first_period_mul (G := G) n c 0 k
  rw [mul_comm k, first_closed_mul hc] at h
  exact (eq_inv_smul_iff.1 h)

include hc in
/-- **`(n + 1) k` times the volume chain of a closed `δᵏ` is a boundary.** -/
theorem smul_vol_torus_mem :
    ((n + 1) * k) • vol R G (c 0) (c 0) c (torusWord n k) ∈ bd R G X 4 := by
  rw [← q4_eq_zero, map_nsmul]
  set z := q4 R G (vol R G (c 0) (c 0) c (torusWord n k)) with hz
  let N := k * (n + 1)
  have hW : W G n c N = zet G n c ^ k := by
    have := W_add_mul (G := G) n c 0 k
    rwa [zero_add, show W G n c 0 = 1 from rfl, one_mul] at this
  have hN : W G n c N • c 0 = W G n c 0 • c 0 := by
    rw [hW, zet_pow_smul hc, show W G n c 0 = 1 from rfl, one_smul]
  have hsum := sum_quad R G (fun m => W G n c m • c 0) (fun j => W G n c j • c 0)
    (tpt (G := G) n c) hN hN
  -- the sum over one row
  let F : ℕ → C R X 4 ⧸ bd R G X 4 := fun j =>
    ∑ m ∈ Finset.range N, cross (G := G) R n c (c 0) (c 0) j m
  have hper : ∀ j m, cross (G := G) R n c (c 0) (c 0) j (m + N) =
      cross (G := G) R n c (c 0) (c 0) j m := fun j m => by
    rw [cross_add_mul, zet_pow_smul hc]
  have hFk : ∀ j, F (j + k) = F j := fun j => by
    show ∑ m ∈ Finset.range N, _ = ∑ m ∈ Finset.range N, _
    rw [← sum_period (hper (j + k)) k]
    exact Finset.sum_congr rfl fun m _ => cross_closed hc _ _ _ _
  have hrow : ∀ j, F j = ∑ b ∈ Finset.range k, ∑ i ∈ Finset.range n,
      cross (G := G) R n c (zet G n c ^ b • c 0) (c 0) j (j + 1 + i) := fun j => by
    show ∑ m ∈ Finset.range N, _ = _
    rw [← sum_period (hper j) j, sum_blocks]
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [Finset.sum_range_succ', add_zero, add_comm (b * (n + 1)) j, cross_self, add_zero]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← cross_add_mul]; congr 1; ring
  have hz' : ∀ b, ∑ j ∈ Finset.range k, ∑ i ∈ Finset.range n,
      cross (G := G) R n c (zet G n c ^ b • c 0) (c 0) j (j + 1 + i) = z := fun b => by
    rw [← q4_vol_torus, hz, ← sub_eq_zero, ← map_sub, q4_eq_zero]
    exact Z_base (valid_torusWord n k) hc _ _ _ _
  have hk : ∑ j ∈ Finset.range k, F j = k • z := by
    rw [Finset.sum_congr rfl fun j _ => hrow j, Finset.sum_comm,
      Finset.sum_congr rfl fun b _ => hz' b, Finset.sum_const, Finset.card_range]
  have hall : ∑ j ∈ Finset.range ((n + 1) * k), F j = (n + 1) • k • z := by
    have hFa : ∀ a j, F (a * k + j) = F j := fun a j => by
      induction a with
      | zero => simp
      | succ a ih => rw [show (a + 1) * k + j = a * k + j + k by ring, hFk, ih]
    rw [sum_blocks, Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun j _ => hFa a j,
      Finset.sum_congr rfl fun a _ => hk, Finset.sum_const, Finset.card_range]
  rw [mul_smul, ← hall, mul_comm (n + 1) k]
  exact hsum

end Torus

/-! ### The inverse word -/

/-- The word read backwards with all signs changed. -/
def invWord (w : Word) : Word := (w.map fun l => (l.1, !l.2)).reverse

theorem sameChain_invWord (w : Word) : SameChain R (invWord w ++ w) [] := by
  induction w with
  | nil => exact (sameCon R).refl 1
  | cons l w ih =>
    have h1 := same_append (R := R) ((sameCon R).refl (FreeMonoid.ofList (invWord w)))
      (same_append (same_cancel l.1 (!l.2)) ((sameCon R).refl (FreeMonoid.ofList w)))
    have h2 := (sameCon R).trans h1 ih
    convert h2 using 1
    simp only [invWord, List.map_cons, List.reverse_cons, List.append_assoc]
    have e : (l.1, !!l.2) = l := by rw [Bool.not_not]
    rw [e]
    rfl

theorem valid_invWord {N : ℕ} {w : Word} (hw : Valid N w) : Valid N (invWord w) := fun l hl => by
  obtain ⟨a, ha, rfl⟩ := List.mem_map.1 (List.mem_reverse.1 hl)
  exact hw a ha

/-- If a multiple of the volume chain of `w` is a boundary for all closed colourings, then so is the
same multiple of the volume chain of the inverse word. -/
theorem smul_vol_invWord_mem {N m : ℕ} {w : Word} (hw : Valid N w)
    (h : ∀ c : ℕ → X, (∀ j ≤ N, actW G w c j = c j) → m • vol R G (c 0) (c 0) c w ∈ bd R G X 4)
    {c : ℕ → X} (hc : ∀ j ≤ N, actW G (invWord w) c j = c j) :
    m • vol R G (c 0) (c 0) c (invWord w) ∈ bd R G X 4 := by
  have hc' : actW G (invWord w) c = c := by
    funext j
    by_cases hj : j ≤ N
    · exact hc j hj
    · exact actW_of_lt (valid_invWord hw) c (by omega)
  obtain ⟨h1, h2⟩ := sameChain_invWord (R := R) w G X c
  rw [actW_append, hc'] at h1
  have h3 := h2 (c 0) (c 0)
  rw [vol, Z_append, hc'] at h3
  have h4 := Submodule.sub_mem _ (Submodule.smul_of_tower_mem _ m h3)
    (h c fun j _ => congrFun h1 j)
  convert h4 using 1
  simp only [vol, Z, sub_zero, smul_add]
  abel

end MathlibExt.CrossingChains
