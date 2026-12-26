/-
R-TL step (2b), parts B1/B2: the TL generator diagram Uᵢ on N = i + 2 + r strands, its arcs, and
ρ(Uᵢ) = `RTL.Bridge.Uform` (the closed form). With `RTL.Bridge.temperleyLiebOp_eq_Uform` (B3) this
identifies the library ρ on generators with the corpus Kauffman `temperleyLiebOp` at A² = q.

Dyck word of Uᵢ (bottom 0..N−1, then top N−1..0, counter-clockwise):
  trueⁱ ++ [true, false] ++ trueʳ ++ falseʳ ++ [true, false] ++ falseⁱ.
Sorry-free; standard axioms.
-/
import HeckeTemperleyLieb.RTL.Bridge

namespace RTL.Gen

open RTL

variable {𝕜 : Type*} [CommRing 𝕜]

/-! ### Balance and pairing on runs -/

theorem balGo_trues (k : ℕ) : ∀ (c : ℕ) (w : List Bool),
    balGo c (List.replicate k true ++ w) = balGo (c + k) w := by
  induction k with
  | zero => intro c w; simp
  | succ k ih => intro c w; simp only [List.replicate_succ, List.cons_append, balGo]; rw [ih]; congr 1; omega

theorem balGo_falses (k : ℕ) : ∀ (c : ℕ) (w : List Bool),
    balGo (c + k) (List.replicate k false ++ w) = balGo c w := by
  induction k with
  | zero => intro c w; simp
  | succ k ih =>
    intro c w
    simp only [List.replicate_succ, List.cons_append, show c + (k + 1) = (c + k) + 1 by omega, balGo]
    exact ih c w

theorem pairsGo_trues (k : ℕ) : ∀ (i : ℕ) (st : List ℕ) (acc : List (ℕ × ℕ)) (w : List Bool),
    pairsGo (List.replicate k true ++ w) i st acc =
      pairsGo w (i + k) ((List.range' i k).reverse ++ st) acc := by
  induction k with
  | zero => intro i st acc w; simp
  | succ k ih =>
    intro i st acc w
    simp only [List.replicate_succ, List.cons_append, pairsGo]
    rw [ih, List.range'_succ, List.reverse_cons, List.append_assoc]
    congr 1; omega

/-- The accumulator produced by popping the stack `s` at positions `i, i+1, …`. -/
def popAcc : List ℕ → ℕ → List (ℕ × ℕ) → List (ℕ × ℕ)
  | [], _, acc => acc
  | s :: ss, i, acc => popAcc ss (i + 1) ((s, i) :: acc)

theorem pairsGo_falses : ∀ (s : List ℕ) (i : ℕ) (st : List ℕ) (acc : List (ℕ × ℕ)) (w : List Bool),
    pairsGo (List.replicate s.length false ++ w) i (s ++ st) acc =
      pairsGo w (i + s.length) st (popAcc s i acc)
  | [], i, st, acc, w => by simp [popAcc]
  | a :: s, i, st, acc, w => by
    simp only [List.length_cons, List.replicate_succ, List.cons_append, pairsGo, popAcc]
    rw [pairsGo_falses s (i + 1) st ((a, i) :: acc) w]
    congr 1; omega

/-! ### The generator diagram -/

/-- The Dyck word of Uᵢ on N = i + 2 + r strands. -/
def Uword (i r : ℕ) : List Bool :=
  List.replicate i true ++ (true :: false :: (List.replicate r true ++
    (List.replicate r false ++ (true :: false :: List.replicate i false))))

theorem Uword_balanced (i r : ℕ) : balanced (Uword i r) = true := by
  unfold balanced Uword
  rw [balGo_trues, zero_add]
  simp only [balGo]
  rw [balGo_trues]
  rw [show i + r = i + r from rfl, balGo_falses]
  simp only [balGo]
  have := balGo_falses i 0 []
  simp only [zero_add, List.append_nil] at this
  rw [this]; rfl

theorem Uword_length (i r : ℕ) : (Uword i r).length = (i + r + 2) + (i + r + 2) := by
  simp [Uword]; omega

/-- Uᵢ as a TL diagram on N = i + r + 2 strands. -/
def U (i r : ℕ) : TLDiagram (i + r + 2) (i + r + 2) :=
  ⟨Uword i r, Uword_length i r, Uword_balanced i r⟩

/-- **B1 (pairs).** The explicit pairing of Uᵢ's word. -/
theorem pairs_Uword (i r : ℕ) :
    pairs (Uword i r) =
      popAcc (List.range' 0 i).reverse ((i + 2 + r) + r + 2)
        (((i + 2 + r) + r, (i + 2 + r) + r + 1) ::
          popAcc (List.range' (i + 2) r).reverse (i + 2 + r) [(i, i + 1)]) := by
  unfold pairs Uword
  rw [pairsGo_trues]
  simp only [pairsGo, zero_add, List.append_nil]
  rw [pairsGo_trues]
  have h1 := pairsGo_falses (List.range' (i + 2) r).reverse (i + 1 + 1 + r)
    (List.range' 0 i).reverse [(i, i + 1)] (true :: false :: List.replicate i false)
  simp only [List.length_reverse, List.length_range'] at h1
  rw [h1]
  simp only [pairsGo]
  have h2 := pairsGo_falses (List.range' 0 i).reverse (i + 1 + 1 + r + r + 1 + 1) []
    ((i + 1 + 1 + r + r, i + 1 + 1 + r + r + 1) ::
      popAcc (List.range' (i + 2) r).reverse (i + 1 + 1 + r) [(i, i + 1)]) []
  simp only [List.length_reverse, List.length_range', List.append_nil] at h2
  rw [h2]
  simp only [pairsGo]

/-! ### Products -/

theorem prod_ind (l : List ℕ) (P : ℕ → Prop) [DecidablePred P] :
    (l.map fun s => if P s then (1 : 𝕜) else 0).prod = if ∀ s ∈ l, P s then 1 else 0 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons, List.prod_cons, ih, List.mem_cons, forall_eq_or_imp]
    by_cases ha : P a <;> by_cases hl : ∀ s ∈ l, P s <;> simp [ha, hl]

/-- Product over a popped run: each popped pair (s, j') has s + j' = c, and F (s, c − s) = G s. -/
theorem prod_popAcc (F : ℕ × ℕ → 𝕜) (G : ℕ → 𝕜) (c : ℕ) :
    ∀ (k a j : ℕ) (acc : List (ℕ × ℕ)), j + a + k = c + 1 →
      (∀ s, a ≤ s → s < a + k → F (s, c - s) = G s) →
      ((popAcc (List.range' a k).reverse j acc).map F).prod =
        (acc.map F).prod * ((List.range' a k).map G).prod := by
  intro k
  induction k with
  | zero => intro a j acc _ _; simp [popAcc]
  | succ k ih =>
    intro a j acc hj hFG
    rw [List.range'_concat, List.reverse_append, one_mul]
    simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.singleton_append, popAcc]
    rw [ih a (j + 1) _ (by omega) (fun s h1 h2 => hFG s h1 (by omega))]
    simp only [List.map_cons, List.prod_cons, List.map_append, List.prod_append, List.map_nil,
      List.prod_nil, mul_one]
    have : F (a + k, j) = G (a + k) := by
      have := hFG (a + k) (by omega) (by omega)
      rwa [show c - (a + k) = j by omega] at this
    rw [this]; ring

/-! ### B2: ρ(Uᵢ) is the closed form -/

/-- The arc weight of a pair in a diagram on N strands (the classification of `TLDiagram.arcs`). -/
noncomputable def pairVal (q : 𝕜) (N : ℕ) (x y : Fin N → Fin 2) (e : ℕ × ℕ) : 𝕜 :=
  arcVal q x y (if e.2 < N then (ArcType.cap, e.1, e.2)
    else if N ≤ e.1 then (ArcType.cup, N + N - 1 - e.2, N + N - 1 - e.1)
    else (ArcType.through, e.1, N + N - 1 - e.2))

theorem rho_eq_prod_pairs (q : 𝕜) {N : ℕ} (d : TLDiagram N N) (x y : Fin N → Fin 2) :
    rho q d x y = ((pairs d.w).map (pairVal q N x y)).prod := by
  rw [rho_apply, TLDiagram.arcs, List.map_map]
  rfl

/-- Through pairs (s, 2N−1−s) with s < N contribute the indicator [y s = x s]. -/
theorem pairVal_through (q : 𝕜) (N : ℕ) (x y : Fin N → Fin 2) (s : ℕ) (hs : s < N) :
    pairVal q N x y (s, (N + N - 1) - s) = if wordAt y s = wordAt x s then 1 else 0 := by
  unfold pairVal
  rw [if_neg (by omega), if_neg (by omega)]
  simp only [arcVal]
  rw [show N + N - 1 - (N + N - 1 - s) = s by omega]

/-- **B2.** ρ(Uᵢ) = cupX(xᵢ, xᵢ₊₁) · capE(yᵢ, yᵢ₊₁) · [y = x off {i, i+1}]. -/
theorem rho_U (q : 𝕜) (i r : ℕ) (x y : Fin (i + r + 2) → Fin 2) :
    rho q (U i r) x y =
      cupX q (wordAt x i) (wordAt x (i + 1)) * capE q (wordAt y i) (wordAt y (i + 1)) *
        (if ∀ s, s < i + r + 2 → s ≠ i → s ≠ i + 1 → wordAt y s = wordAt x s then 1 else 0) := by
  rw [rho_eq_prod_pairs]
  change ((pairs (Uword i r)).map (pairVal q (i + r + 2) x y)).prod = _
  rw [pairs_Uword]
  let G : ℕ → 𝕜 := fun s => if wordAt y s = wordAt x s then 1 else 0
  have hthr : ∀ s, s < i + r + 2 →
      pairVal q (i + r + 2) x y (s, (i + r + 2 + (i + r + 2) - 1) - s) = G s :=
    fun s hs => pairVal_through q (i + r + 2) x y s hs
  rw [prod_popAcc (pairVal q (i + r + 2) x y) G (i + r + 2 + (i + r + 2) - 1) i 0
    (i + 2 + r + r + 2) _ (by omega) (fun s _ hs => hthr s (by omega))]
  simp only [List.map_cons, List.prod_cons]
  rw [prod_popAcc (pairVal q (i + r + 2) x y) G (i + r + 2 + (i + r + 2) - 1) r (i + 2)
    (i + 2 + r) _ (by omega) (fun s _ hs => hthr s (by omega))]
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]
  have hcup : pairVal q (i + r + 2) x y (i + 2 + r + r, i + 2 + r + r + 1) =
      cupX q (wordAt x i) (wordAt x (i + 1)) := by
    unfold pairVal
    rw [if_neg (by omega), if_pos (by omega)]
    simp only [arcVal]
    rw [show i + r + 2 + (i + r + 2) - 1 - (i + 2 + r + r + 1) = i by omega,
      show i + r + 2 + (i + r + 2) - 1 - (i + 2 + r + r) = i + 1 by omega]
  have hcap : pairVal q (i + r + 2) x y (i, i + 1) = capE q (wordAt y i) (wordAt y (i + 1)) := by
    unfold pairVal
    rw [if_pos (by omega)]
    rfl
  rw [hcup, hcap]
  have hind : ((List.range' (i + 2) r).map G).prod * ((List.range' 0 i).map G).prod =
      if ∀ s, s < i + r + 2 → s ≠ i → s ≠ i + 1 → wordAt y s = wordAt x s then 1 else 0 := by
    rw [← List.prod_append, ← List.map_append, prod_ind]
    congr 1
    apply propext
    constructor
    · intro h s hs h1 h2
      apply h
      simp only [List.mem_append, List.mem_range'_1]
      omega
    · intro h s hs
      simp only [List.mem_append, List.mem_range'_1] at hs
      exact h s (by omega) (by omega) (by omega)
  rw [← hind]
  ring

/-- **B2 ⇒ bridge.** ρ(Uᵢ) is the matrix `Uform` of B3, on m + 2 = i + r + 2 strands. -/
theorem rho_U_eq_Uform (q : 𝕜) (i r : ℕ) (x y : Fin (i + r + 2) → Fin 2) :
    rho q (U i r) x y = RTL.Bridge.Uform q (m := i + r) ⟨i, by omega⟩ x y := by
  rw [rho_U]
  unfold RTL.Bridge.Uform
  have hw : ∀ (z : Fin (i + r + 2) → Fin 2) (s : ℕ) (hs : s < i + r + 2), wordAt z s = z ⟨s, hs⟩ :=
    fun z s hs => by simp [wordAt, hs]
  rw [hw x i (by omega), hw x (i + 1) (by omega), hw y i (by omega), hw y (i + 1) (by omega)]
  congr 2
  apply propext
  constructor
  · intro h k h1 h2
    have := h k.val k.isLt h1 h2
    rwa [hw y k.val k.isLt, hw x k.val k.isLt] at this
  · intro h s hs h1 h2
    rw [hw y s hs, hw x s hs]
    exact h ⟨s, hs⟩ h1 h2

/-- **Step (2b) on generators.** With A² = q, the corpus Kauffman generator `temperleyLiebOp` on
i + r + 2 strands is the linear map with matrix ρ(Uᵢ). -/
theorem temperleyLiebOp_eq_rho (A : 𝕜ˣ) (q : 𝕜) (hq : ((A : 𝕜)) ^ 2 = q) (i r : ℕ)
    (φ : (Fin (i + r + 2) → Fin 2) → 𝕜) (v : Fin (i + r + 2) → Fin 2) :
    HeckeTemperleyLieb.FramedTangleRT.temperleyLiebOp 𝕜 A (i + r) ⟨i, by omega⟩ φ v =
      ∑ u, rho q (U i r) v u * φ u := by
  rw [RTL.Bridge.temperleyLiebOp_eq_Uform A q hq]
  simp only [rho_U_eq_Uform]

end RTL.Gen
