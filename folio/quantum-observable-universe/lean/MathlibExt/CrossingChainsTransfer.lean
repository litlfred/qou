import MathlibExt.CrossingChainsSum

/-!
# Two colourings with the same picture have the same volume chain

Let `G` act on `X` and `G'` on `X'`, and let both map to a set `Q` with an action of a group `H`. If two
colourings of the strands of a braid word, in `X` and in `X'`, have the same image in `Q` and in `H`,
then so have their volume chains (`push_vol_eq`). This is used to compute with an explicit colouring,
for example by vectors, although the vectors return only up to sign when the braid is closed.

`cells` lists the simplices of the volume chain, so that a pairing with a function on 4-tuples is a
finite sum (`pairing_vol`).
-/

set_option autoImplicit false

namespace MathlibExt.CrossingChains

open Finsupp MathlibExt.OrbitChains Colours

section Transfer

variable {R : Type} [CommRing R] {G G' H X X' Q : Type} [Group G] [Group G'] [Group H]
  [MulAction G X] [MulAction G' X'] [MulAction H Q] [Colours G X] [Colours G' X']
  {ρ : G →* H} {ρ' : G' →* H} {f : X → Q} {f' : X' → Q} {V : X' → Prop}

variable (ρ ρ' f f' V) in
/-- Two colours with the same image; `V` is the set of colours in `X'` that are allowed. -/
def Same (x : X) (x' : X') : Prop := f x = f' x' ∧ ρ (μ x) = ρ' (μ x') ∧ V x'

theorem Same.smul (hf : ∀ g x, f (g • x) = ρ g • f x) (hf' : ∀ g x, V x → V (g • x) ∧ f' (g • x) = ρ' g • f' x)
    {g : G} {g' : G'} (hg : ρ g = ρ' g') {x : X} {x' : X'} (h : Same ρ ρ' f f' V x x') :
    Same ρ ρ' f f' V (g • x) (g' • x') :=
  ⟨by rw [hf, (hf' _ _ h.2.2).2, hg, h.1], by simp only [μ_smul, map_mul, map_inv, hg, h.2.1],
    (hf' _ _ h.2.2).1⟩

theorem Same.act (hf : ∀ g x, f (g • x) = ρ g • f x) (hf' : ∀ g x, V x → V (g • x) ∧ f' (g • x) = ρ' g • f' x)
    {c : ℕ → X} {c' : ℕ → X'} (h : ∀ k, Same ρ ρ' f f' V (c k) (c' k)) (l : ℕ × Bool) (k : ℕ) :
    Same ρ ρ' f f' V (CrossingChains.act G l c k) (CrossingChains.act G' l c' k) := by
  simp only [CrossingChains.act]
  split_ifs
  · exact h _
  · exact Same.smul hf hf' (h _).2.1 (h _)
  · exact Same.smul hf hf' (by rw [map_inv, map_inv, (h _).2.1]) (h _)
  · exact h _
  · exact h _

omit [MulAction H Q] in
theorem Same.map_P {c : ℕ → X} {c' : ℕ → X'} (h : ∀ k, Same ρ ρ' f f' V (c k) (c' k)) (k : ℕ) :
    ρ (P G c k) = ρ' (P G' c' k) := by
  induction k with
  | zero => simp [P]
  | succ k ih => rw [P, P, map_mul, map_mul, ih, (h k).2.1]

/-- **The volume chains of two colourings with the same image have the same image.** -/
theorem push_vol_eq (hf : ∀ g x, f (g • x) = ρ g • f x) (hf' : ∀ g x, V x → V (g • x) ∧ f' (g • x) = ρ' g • f' x)
    {p r : X} {p' r' : X'} (hp : f p = f' p') (hr : f r = f' r') (hr' : V r') (w : Word) {c : ℕ → X}
    {c' : ℕ → X'} (h : ∀ k, Same ρ ρ' f f' V (c k) (c' k)) :
    push R f 4 (vol R G p r c w) = push R f' 4 (vol R G' p' r' c' w) := by
  have hU : ∀ {g g'}, ρ g = ρ' g' →
      f ∘ front (G := G) p r g = f' ∘ front (G := G') p' r' g' := by
    intro g g' hg
    funext j
    fin_cases j
    · exact hp
    · simp only [front]
      show f (g⁻¹ • r) = f' (g'⁻¹ • r')
      rw [hf, (hf' _ _ hr').2, map_inv, map_inv, hg, hr]
  have hK : ∀ {g g'} {a b : X} {a' b' : X'}, ρ g = ρ' g' → Same ρ ρ' f f' V a a' →
      Same ρ ρ' f f' V b b' → push R f 4 (K R (front (G := G) p r) g a b)
        = push R f' 4 (K R (front (G := G') p' r') g' a' b') := by
    intro g g' a b a' b' hg ha hb
    have hb' : ρ (μ b)⁻¹ = ρ' (μ b')⁻¹ := by rw [map_inv, map_inv, hb.2.1]
    simp only [K, map_add, map_sub, push_cell]
    rw [hU hg, hU (show ρ (g * μ a) = ρ' (g' * μ a') by rw [map_mul, map_mul, hg, ha.2.1]),
      hU (show ρ (g * μ b) = ρ' (g' * μ b') by rw [map_mul, map_mul, hg, hb.2.1]),
      hU (show ρ (g * μ a * μ b) = ρ' (g' * μ a' * μ b') by
        simp only [map_mul, hg, ha.2.1, hb.2.1]), ha.1, hb.1, (Same.smul hf hf' hb' ha).1]
  rw [vol, vol]
  induction w generalizing c c' with
  | nil => simp [Z]
  | cons l w ih =>
    rw [Z, Z, map_add, map_add, ih (Same.act hf hf' h l)]
    congr 1
    rw [Kl, Kl]
    split_ifs
    · exact hK (Same.map_P h _) (h _) (h _)
    · rw [map_neg, map_neg, hK (Same.map_P h _) (Same.smul hf hf' (h _).2.1 (h _)) (h _)]

end Transfer

/-! ### The list of simplices -/

section Cells

variable {G X : Type} [Group G] [MulAction G X] [Colours G X]

variable (G) in
/-- The four simplices of a positive crossing with colours `a, b`, with their signs. -/
def cellsK (m : ℤ) (p r : X) (g : G) (a b : X) : List (ℤ × X × X × X × X) :=
  [(m, p, g⁻¹ • r, a, b), (-m, p, (g * μ a)⁻¹ • r, a, b),
    (-m, p, (g * μ b)⁻¹ • r, (μ b : G)⁻¹ • a, b),
    (m, p, (g * μ a * μ b)⁻¹ • r, (μ b : G)⁻¹ • a, b)]

variable (G) in
/-- The simplices of the volume chain of a coloured word, with their signs. -/
def cells (p r : X) : (ℕ → X) → Word → List (ℤ × X × X × X × X)
  | _, [] => []
  | c, l :: w =>
    (if l.2 then cellsK G 1 p r (P G c l.1) (c l.1) (c (l.1 + 1))
      else cellsK G (-1) p r (P G c l.1) ((μ (c l.1) : G) • c (l.1 + 1)) (c l.1))
      ++ cells p r (act G l c) w

/-- **A pairing with the volume chain is a finite sum over the crossings.** -/
theorem pairing_vol {R : Type} [CommRing R] (F : (Fin 4 → X) → R) (p r : X) (w : Word) (c : ℕ → X) :
    Finsupp.linearCombination R F (vol R G p r c w)
      = ((cells G p r c w).map fun t => (t.1 : R) * F ![t.2.1, t.2.2.1, t.2.2.2.1, t.2.2.2.2]).sum := by
  have hc : ∀ (g : G) (a b : X), Finsupp.linearCombination R F (cell R (front p r g) a b)
      = F ![p, g⁻¹ • r, a, b] := by
    intro g a b
    have : sn (sn (front p r g) a) b = ![p, g⁻¹ • r, a, b] := by
      funext j; fin_cases j <;> rfl
    rw [cell, this]; simp
  rw [vol]
  induction w generalizing c with
  | nil => simp [Z, cells]
  | cons l w ih =>
    rw [Z, cells, map_add, ih, List.map_append, List.sum_append]
    congr 1
    rw [Kl]
    split_ifs
    · simp only [K, map_add, map_sub, hc, cellsK, List.map_cons, List.map_nil, List.sum_cons,
        List.sum_nil]
      push_cast; ring
    · simp only [K, map_neg, map_add, map_sub, hc, cellsK, List.map_cons, List.map_nil,
        List.sum_cons, List.sum_nil]
      push_cast; ring

end Cells

end MathlibExt.CrossingChains
