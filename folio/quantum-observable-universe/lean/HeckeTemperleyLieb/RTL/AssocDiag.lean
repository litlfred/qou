import HeckeTemperleyLieb.RTL.Planar

/-!
# R-TL associativity, layer L4: the diagram part

For `d₁ : n → m`, `d₂ : m → k`, `d₃ : k → l`, lay out `d₁.w ++ d₂.w ++ d₃.w` on one line with two
middle bands. A strand of this three-layer picture (`Ends3`) can be followed either by first
contracting the band between `d₁` and `d₂` (that is the line model of `(d₁ ∘ d₂) ∘ d₃`) or by first
contracting the band between `d₂` and `d₃` (the line model of `d₁ ∘ (d₂ ∘ d₃)`). Strand endpoints
are unique, so both composites have the same boundary map, hence the same diagram (`assoc_fst`).
Loop counts are not treated here.
-/

namespace RTL
namespace Assoc

/-- Strands of a line with two adjacent bands `[n, n + 2m)` (centre `n + m`) and
`[n + 2m, n + 2m + 2k)` (centre `n + 2m + k`). -/
def In3 (n m k p : ℕ) : Prop := Line.InB (n + m) m p ∨ Line.InB (n + 2 * m + k) k p

def X3 (n m k p : ℕ) : ℕ := if p < n + 2 * m then Line.R (n + m) p else Line.R (n + 2 * m + k) p

inductive Ends3 (M : ℕ → ℕ) (n m k : ℕ) : ℕ → ℕ → Prop
  | out {y : ℕ} : ¬In3 n m k y → Ends3 M n m k y y
  | step {y z : ℕ} : In3 n m k y → Ends3 M n m k (M (X3 n m k y)) z → Ends3 M n m k y z

theorem Ends3.det {M : ℕ → ℕ} {n m k y z z' : ℕ} (h : Ends3 M n m k y z)
    (h' : Ends3 M n m k y z') : z = z' := by
  induction h generalizing z' with
  | out hy => cases h' with
    | out _ => rfl
    | step hy' _ => exact absurd hy' hy
  | step hy _ ih => cases h' with
    | out hy' => exact absurd hy hy'
    | step _ h2 => exact ih h2

section Three

variable {n m k l : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (d3 : TLDiagram k l)

/-- The matching of `d₁.w ++ d₂.w ++ d₃.w`. -/
def M3 (p : ℕ) : ℕ :=
  if p < n + m + (m + k) then Mcat d1 d2 p
  else n + m + (m + k) + partner d3.w (p - (n + m + (m + k)))

theorem M3_left {p : ℕ} (hp : p < n + m + (m + k)) : M3 d1 d2 d3 p = Mcat d1 d2 p := by
  unfold M3; rw [if_pos hp]

theorem M3_shift {s : ℕ} : M3 d1 d2 d3 (n + m + s) = n + m + Mcat d2 d3 s := by
  unfold M3 Mcat
  by_cases h : s < m + k
  · rw [if_pos (by omega), if_neg (by omega), if_pos h, Nat.add_sub_cancel_left]
  · rw [if_neg (by omega), if_neg h, show n + m + s - (n + m + (m + k)) = s - (m + k) by omega]
    omega

local notation "E3" => Ends3 (M3 d1 d2 d3) n m k

/-! #### Contracting the first band first: `(d₁ ∘ d₂) ∘ d₃` -/

/-- A strand segment inside the first band of the three-layer picture. -/
theorem pre12 {y w z : ℕ} (h : Line.Ends (Mcat d1 d2) (n + m) m y w)
    (hy : y < n + m + (m + k)) (h2 : E3 w z) : E3 y z := by
  induction h with
  | out _ => exact h2
  | @step y w hB _ ih =>
    have hR : Line.R (n + m) y < n + m + (m + k) := by
      unfold Line.InB at hB; unfold Line.R; omega
    refine Ends3.step (Or.inl hB) ?_
    have hX : X3 n m k y = Line.R (n + m) y := by
      unfold Line.InB at hB; unfold X3; rw [if_pos (by omega)]
    rw [hX, M3_left d1 d2 d3 hR]
    exact ih ((Mcat_invol d1 d2 _ hR).1) h2

/-- The left composite `e₁₂ ∘ d₃`, seen in the three-layer picture. -/
theorem hopL (e12 : TLDiagram n k) (he : ∀ q < n + k, partner e12.w q = compPartner d1 d2 q)
    {q z : ℕ} (hq : q < n + k + (k + l)) (h : E3 (lin n m (Mcat e12 d3 q)) z) :
    E3 (M3 d1 d2 d3 (lin n m q)) z := by
  by_cases g : q < n + k
  · have hl : lin n m q < n + m + (m + k) := by unfold lin; split_ifs <;> omega
    rw [M3_left d1 d2 d3 hl]
    have hM : Mcat e12 d3 q = compPartner d1 d2 q := by unfold Mcat; rw [if_pos g, he q g]
    rw [hM] at h
    exact pre12 d1 d2 d3 (ends_compPartner d1 d2 g) ((Mcat_invol d1 d2 _ hl).1) h
  · have i3 := (partner_invol d3.w d3.bal (p := q - (n + k)) (by rw [d3.len]; omega)).2.2
    rw [d3.len] at i3
    have e : M3 d1 d2 d3 (lin n m q) = lin n m (Mcat e12 d3 q) := by
      unfold M3 Mcat lin
      rw [if_neg (by omega : ¬q < n), if_neg (by omega), if_neg g, if_neg (by omega),
        show q + 2 * m - (n + m + (m + k)) = q - (n + k) by omega]
      omega
    rw [e]; exact h

theorem liftL (e12 : TLDiagram n k) (he : ∀ q < n + k, partner e12.w q = compPartner d1 d2 q)
    {y z : ℕ} (h : Line.Ends (Mcat e12 d3) (n + k) k y z) (hy : y < n + k + (k + l)) :
    E3 (lin n m y) (lin n m z) := by
  induction h with
  | @out y hB =>
    refine Ends3.out fun h' => hB ?_
    unfold In3 Line.InB lin at h'; unfold Line.InB
    split_ifs at h' <;> omega
  | @step y z hB _ ih =>
    unfold Line.InB at hB
    have hR : Line.R (n + k) y < n + k + (k + l) := by unfold Line.R; omega
    refine Ends3.step (Or.inr (by unfold Line.InB lin; rw [if_neg (by omega)]; omega)) ?_
    have hX : X3 n m k (lin n m y) = lin n m (Line.R (n + k) y) := by
      have h1 : lin n m y = y + 2 * m := by unfold lin; rw [if_neg (by omega)]
      have h2 : lin n m (Line.R (n + k) y) = Line.R (n + k) y + 2 * m := by
        unfold lin Line.R; rw [if_neg (by omega)]
      rw [h1, h2]; unfold X3 Line.R; rw [if_neg (by omega)]; omega
    rw [hX]
    exact hopL d1 d2 d3 e12 he hR (ih ((Mcat_invol e12 d3 _ hR).1))

/-! #### Contracting the second band first: `d₁ ∘ (d₂ ∘ d₃)` -/

theorem pre23 {s w z : ℕ} (h : Line.Ends (Mcat d2 d3) (m + k) k s w)
    (hs : s < m + k + (k + l)) (h2 : E3 (n + m + w) z) : E3 (n + m + s) z := by
  induction h with
  | out _ => exact h2
  | @step s w hB _ ih =>
    unfold Line.InB at hB
    have hR : Line.R (m + k) s < m + k + (k + l) := by unfold Line.R; omega
    refine Ends3.step (Or.inr (by unfold Line.InB; omega)) ?_
    have hX : X3 n m k (n + m + s) = n + m + Line.R (m + k) s := by
      unfold X3 Line.R; rw [if_neg (by omega)]; omega
    rw [hX, M3_shift]
    exact ih ((Mcat_invol d2 d3 _ hR).1) h2

theorem lin_shift (t : ℕ) : lin (n + 2 * m) k (n + m + t) = n + m + lin m k t := by
  unfold lin; split_ifs <;> omega

theorem hopR (e23 : TLDiagram m l) (he : ∀ r < m + l, partner e23.w r = compPartner d2 d3 r)
    {q z : ℕ} (hq : q < n + m + (m + l)) (h : E3 (lin (n + 2 * m) k (Mcat d1 e23 q)) z) :
    E3 (M3 d1 d2 d3 (lin (n + 2 * m) k q)) z := by
  by_cases g : q < n + m
  · have i3 := (partner_invol d1.w d1.bal (p := q) (by rw [d1.len]; omega)).2.2
    rw [d1.len] at i3
    have e : M3 d1 d2 d3 (lin (n + 2 * m) k q) = lin (n + 2 * m) k (Mcat d1 e23 q) := by
      unfold M3 Mcat lin
      rw [if_pos (by omega : q < n + 2 * m), if_pos (by omega), if_pos g, if_pos g,
        if_pos (by omega)]
    rw [e]; exact h
  · obtain ⟨r, rfl⟩ : ∃ r, q = n + m + r := ⟨q - (n + m), by omega⟩
    have hr : r < m + l := by omega
    have hM : Mcat d1 e23 (n + m + r) = n + m + compPartner d2 d3 r := by
      unfold Mcat; rw [if_neg g, Nat.add_sub_cancel_left, he r hr]
    rw [hM, lin_shift] at h
    rw [lin_shift, M3_shift]
    have hl : lin m k r < m + k + (k + l) := by unfold lin; split_ifs <;> omega
    exact pre23 d1 d2 d3 (ends_compPartner d2 d3 hr) ((Mcat_invol d2 d3 _ hl).1) h

theorem liftR (e23 : TLDiagram m l) (he : ∀ r < m + l, partner e23.w r = compPartner d2 d3 r)
    {y z : ℕ} (h : Line.Ends (Mcat d1 e23) (n + m) m y z) (hy : y < n + m + (m + l)) :
    E3 (lin (n + 2 * m) k y) (lin (n + 2 * m) k z) := by
  induction h with
  | @out y hB =>
    refine Ends3.out fun h' => hB ?_
    unfold In3 Line.InB lin at h'; unfold Line.InB
    split_ifs at h' <;> omega
  | @step y z hB _ ih =>
    unfold Line.InB at hB
    have hR : Line.R (n + m) y < n + m + (m + l) := by unfold Line.R; omega
    refine Ends3.step (Or.inl (by unfold Line.InB lin; rw [if_pos (by omega)]; omega)) ?_
    have hX : X3 n m k (lin (n + 2 * m) k y) = lin (n + 2 * m) k (Line.R (n + m) y) := by
      have h1 : lin (n + 2 * m) k y = y := by unfold lin; rw [if_pos (by omega)]
      have h2 : lin (n + 2 * m) k (Line.R (n + m) y) = Line.R (n + m) y := by
        unfold lin Line.R; rw [if_pos (by omega)]
      rw [h1, h2]; unfold X3; rw [if_pos (by omega)]
    rw [hX]
    exact hopR d1 d2 d3 e23 he hR (ih ((Mcat_invol d1 e23 _ hR).1))

/-- **L4, boundary maps.** The two bracketings have the same boundary map. -/
theorem compPartner_assoc (e12 : TLDiagram n k)
    (he12 : ∀ q < n + k, partner e12.w q = compPartner d1 d2 q) (e23 : TLDiagram m l)
    (he23 : ∀ r < m + l, partner e23.w r = compPartner d2 d3 r) :
    ∀ p < n + l, compPartner e12 d3 p = compPartner d1 e23 p := by
  intro p hp
  have hL := hopL d1 d2 d3 e12 he12 ((lin_outer (m := k) hp).1)
    (liftL d1 d2 d3 e12 he12 (ends_compPartner e12 d3 hp) ((Mcat_invol e12 d3 _
      (lin_outer (m := k) hp).1).1))
  have hR := hopR d1 d2 d3 e23 he23 ((lin_outer (m := m) hp).1)
    (liftR d1 d2 d3 e23 he23 (ends_compPartner d1 e23 hp) ((Mcat_invol d1 e23 _
      (lin_outer (m := m) hp).1).1))
  have hs : lin n m (lin n k p) = lin (n + 2 * m) k (lin n m p) := by
    unfold lin; split_ifs <;> omega
  rw [hs] at hL
  have := hL.det hR
  unfold lin at this
  split_ifs at this <;> omega

end Three

/-- **L4, diagrams.** Both bracketings of a triple composite give the same diagram. -/
theorem assoc_fst {n m k l : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k) (d3 : TLDiagram k l) :
    ∃ e L L', leftAssoc d1 d2 d3 = some (e, L) ∧ rightAssoc d1 d2 d3 = some (e, L') := by
  obtain ⟨e12, L12, h12, p12⟩ := comp_planar d1 d2
  obtain ⟨e23, L23, h23, p23⟩ := comp_planar d2 d3
  obtain ⟨eL, LL, hL, pL⟩ := comp_planar e12 d3
  obtain ⟨eR, LR, hR, pR⟩ := comp_planar d1 e23
  have hc := compPartner_assoc d1 d2 d3 e12 p12 e23 p23
  have hw : eL.w = eR.w := by
    rw [← wordOf_partner eL.w eL.bal, ← wordOf_partner eR.w eR.bal, eL.len, eR.len]
    simp only [wordOf]
    refine List.map_congr_left fun p hp => ?_
    have hp' := List.mem_range.mp hp
    rw [pL p hp', pR p hp', hc p hp']
  refine ⟨eL, L12 + LL, L23 + LR, ?_, ?_⟩
  · simp [leftAssoc, h12, hL]
  · rw [TLDiagram.ext' hw]; simp [rightAssoc, h23, hR]

end Assoc
end RTL
