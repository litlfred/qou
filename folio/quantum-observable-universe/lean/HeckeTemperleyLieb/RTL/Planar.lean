import HeckeTemperleyLieb.RTL.Assoc

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# R-TL associativity, layer L3: planarity of the composite

The glued picture of two diagrams is laid out on a line: the word of `d₁` followed by the word of
`d₂`. The concatenated matching `M` is a non-crossing involution; the middle points sit in a band
`[c - m, c + m)` around `c = n + m`, and the rainbow `R p = 2c - 1 - p` joins the two copies of each
middle point. A strand leaves an outer point by `M`, and at each band point crosses by `R` and
continues by `M`.

`line_main` shows, by induction on `m` (removing the innermost rainbow arc `(c - 1, c)` and joining
the two `M`-arcs that end there), that the endpoint map is a non-crossing fixed-point-free involution
of the outer points. `compPartner_nonCross` transfers this to `compPartner`, which gives L3.
-/

namespace RTL
namespace Assoc
namespace Line

/-- The band of middle points. -/
def InB (c m p : ℕ) : Prop := c - m ≤ p ∧ p < c + m

/-- The rainbow: the two copies of a middle point. -/
def R (c p : ℕ) : ℕ := 2 * c - 1 - p

/-- `Ends M c m y z`: the strand entering position `y` leaves the band at the outer position `z`. -/
inductive Ends (M : ℕ → ℕ) (c m : ℕ) : ℕ → ℕ → Prop
  | out {y : ℕ} : ¬InB c m y → Ends M c m y y
  | step {y z : ℕ} : InB c m y → Ends M c m (M (R c y)) z → Ends M c m y z

theorem Ends.det {M : ℕ → ℕ} {c m y z z' : ℕ} (h : Ends M c m y z) (h' : Ends M c m y z') :
    z = z' := by
  induction h generalizing z' with
  | out hy => cases h' with
    | out _ => rfl
    | step hy' _ => exact absurd hy' hy
  | step hy _ ih => cases h' with
    | out hy' => exact absurd hy hy'
    | step _ h2 => exact ih h2

/-- Arcs of a non-crossing involution do not cross: `w` is strictly inside the arc `(P, M P)` iff
its partner is. -/
theorem inside_iff {N : ℕ} {M : ℕ → ℕ} (hI : IsInvol N M) (hX : NonCross N M) {P w : ℕ}
    (hP : P < N) (hw : w < N) (hPM : P < M P) (hw1 : w ≠ P) (hw2 : w ≠ M P) :
    (P < w ∧ w < M P) ↔ (P < M w ∧ M w < M P) := by
  obtain ⟨hwN, hwne, hww⟩ := hI w hw
  obtain ⟨hPN, hPne, hPP⟩ := hI P hP
  have hX1 := hX P hP w hw hPM
  have hX2 := hX w hw P hP
  have hX3 := hX P hP (M w) hwN hPM
  have hX4 := hX (M w) hwN P hP
  rw [hww] at hX3 hX4
  have h5 : M w ≠ P := fun h => hw2 (by rw [← h, hww])
  have h6 : M w ≠ M P := fun h => hw1 (by rw [← hww, h, hPP])
  rcases Nat.lt_or_gt_of_ne hwne with h | h
  · have := hX3 h; have := hX4 h hPM; omega
  · have := hX1 h; have := hX2 h hPM; omega

/-! ### Contraction of the innermost rainbow arc -/

/-- New position ↦ old position (skips `c - 1`, `c`). -/
def sg (c p : ℕ) : ℕ := if p < c - 1 then p else p + 2

/-- Old position ↦ new position. -/
def tu (c p : ℕ) : ℕ := if p < c - 1 then p else p - 2

/-- The joined matching on the old positions: the arcs ending at `c - 1` and `c` become one. -/
def J (M : ℕ → ℕ) (c x : ℕ) : ℕ :=
  if M x = c - 1 then M c else if M x = c then M (c - 1) else M x

/-- The contracted matching on the new positions. -/
def M' (M : ℕ → ℕ) (c p : ℕ) : ℕ := tu c (J M c (sg c p))

theorem tu_sg (c p : ℕ) : tu c (sg c p) = p := by unfold sg tu; split_ifs <;> omega

theorem sg_tu {c x : ℕ} (hc : 1 ≤ c) (h1 : x ≠ c - 1) (h2 : x ≠ c) : sg c (tu c x) = x := by
  unfold sg tu; split_ifs <;> omega

theorem sg_ne1 (c p : ℕ) (hc : 1 ≤ c) : sg c p ≠ c - 1 := by unfold sg; split_ifs <;> omega

theorem sg_ne2 (c p : ℕ) (hc : 1 ≤ c) : sg c p ≠ c := by unfold sg; split_ifs <;> omega

theorem sg_lt_iff (c p q : ℕ) : sg c p < sg c q ↔ p < q := by unfold sg; split_ifs <;> omega

theorem tu_lt {c x y : ℕ} (hc : 1 ≤ c) (hx1 : x ≠ c - 1) (hx2 : x ≠ c) (hy1 : y ≠ c - 1)
    (hy2 : y ≠ c) (h : x < y) : tu c x < tu c y := by
  unfold tu; split_ifs <;> omega

theorem sg_bound {c p N : ℕ} (hp : p < N - 2) (hN : 2 ≤ N) : sg c p < N := by
  unfold sg; split_ifs <;> omega

theorem tu_bound {c x N : ℕ} (hc : 1 ≤ c) (hcN : c + 1 ≤ N) (hx : x < N) (hx1 : x ≠ c - 1) (hx2 : x ≠ c) :
    tu c x < N - 2 := by
  unfold tu; split_ifs <;> omega

theorem inB_sg {c m p : ℕ} (hm : m + 1 ≤ c) : InB c (m + 1) (sg c p) ↔ InB (c - 1) m p := by
  unfold InB sg; split_ifs <;> omega

theorem R_sg {c m p : ℕ} (hm : m + 1 ≤ c) (hp : InB (c - 1) m p) :
    sg c (R (c - 1) p) = R c (sg c p) := by
  unfold InB at hp; unfold sg R; split_ifs <;> omega

section Step

variable {N c m : ℕ} {M : ℕ → ℕ} (hm : m + 1 ≤ c) (hN : c + m + 1 ≤ N) (hI : IsInvol N M)
include hm hN hI

/-- `J` is a fixed-point-free involution of the old positions other than `c - 1`, `c`. -/
theorem J_spec {x : ℕ} (hx : x < N) (h1 : x ≠ c - 1) (h2 : x ≠ c) :
    J M c x < N ∧ J M c x ≠ c - 1 ∧ J M c x ≠ c ∧ J M c x ≠ x ∧ J M c (J M c x) = x := by
  obtain ⟨hxN, hxne, hxx⟩ := hI x hx
  obtain ⟨hcN, hcne, hcc⟩ := hI c (by omega)
  obtain ⟨hdN, hdne, hdd⟩ := hI (c - 1) (by omega)
  unfold J
  by_cases g1 : M x = c - 1
  · have e1 : M (c - 1) = x := by rw [← g1, hxx]
    have a1 : M c ≠ c - 1 := fun h => h2 (by rw [← e1, ← h, hcc])
    have a2 : M c ≠ x := fun h => by rw [← h, hcc] at g1; omega
    rw [if_pos g1, if_neg (by rw [hcc]; omega), if_pos hcc]
    exact ⟨hcN, a1, hcne, a2, e1⟩
  · by_cases g2 : M x = c
    · have e1 : M c = x := by rw [← g2, hxx]
      have a1 : M (c - 1) ≠ c := fun h => h1 (by rw [← e1, ← hdd, h])
      have a2 : M (c - 1) ≠ x := fun h => by rw [← h, hdd] at g2; omega
      rw [if_neg g1, if_pos g2, if_pos hdd]
      exact ⟨hdN, hdne, a1, a2, e1⟩
    · rw [if_neg g1, if_neg g2, hxx, if_neg h1, if_neg h2]
      exact ⟨hxN, g1, g2, hxne, rfl⟩

theorem sg_M' {p : ℕ} (hp : p < N - 2) : sg c (M' M c p) = J M c (sg c p) := by
  have hs := sg_bound (c := c) hp (by omega)
  obtain ⟨-, a, b, -⟩ := J_spec hm hN hI hs (sg_ne1 c p (by omega)) (sg_ne2 c p (by omega))
  exact sg_tu (by omega) a b

theorem M'_invol : IsInvol (N - 2) (M' M c) := by
  intro p hp
  have hs := sg_bound (c := c) hp (by omega)
  obtain ⟨hJN, a, b, hne, hJJ⟩ :=
    J_spec hm hN hI hs (sg_ne1 c p (by omega)) (sg_ne2 c p (by omega))
  have hlt : M' M c p < N - 2 := tu_bound (by omega) (by omega) hJN a b
  refine ⟨hlt, fun h => hne ?_, ?_⟩
  · rw [← sg_M' hm hN hI hp, h]
  · show tu c (J M c (sg c (M' M c p))) = p
    rw [sg_M' hm hN hI hp, hJJ, tu_sg]

/-- The joined matching is non-crossing. -/
theorem M'_nonCross (hX : NonCross N M) : NonCross (N - 2) (M' M c) := by
  intro a ha b hb hab hbb ⟨h1, h2, h3⟩
  have hc : 1 ≤ c := by omega
  -- old positions
  have sa := sg_bound (c := c) ha (by omega)
  have sb := sg_bound (c := c) hb (by omega)
  have ea := sg_M' hm hN hI ha
  have eb := sg_M' hm hN hI hb
  have o1 := (sg_lt_iff c a b).mpr h1
  have o2 := (sg_lt_iff c b _).mpr h2
  have o3 := (sg_lt_iff c _ _).mpr h3
  have o0 := (sg_lt_iff c a _).mpr hab
  have o4 := (sg_lt_iff c b _).mpr hbb
  rw [ea] at o2 o3 o0; rw [eb] at o3 o4
  have nA1 := sg_ne1 c a hc; have nA2 := sg_ne2 c a hc
  have nB1 := sg_ne1 c b hc; have nB2 := sg_ne2 c b hc
  obtain ⟨hcN, hcne, hcc⟩ := hI c (by omega)
  obtain ⟨hdN, hdne, hdd⟩ := hI (c - 1) (by omega)
  -- the two kinds of arcs of `J`
  have kind : ∀ X, X < N → X ≠ c - 1 → X ≠ c →
      (M X ≠ c - 1 ∧ M X ≠ c ∧ J M c X = M X) ∨ (X = M (c - 1) ∧ J M c X = M c) ∨
      (X = M c ∧ J M c X = M (c - 1)) := by
    intro X hX h1 h2
    have hXX := (hI X hX).2.2
    unfold J
    by_cases g1 : M X = c - 1
    · exact Or.inr (Or.inl ⟨by rw [← g1, hXX], if_pos g1⟩)
    · by_cases g2 : M X = c
      · exact Or.inr (Or.inr ⟨by rw [← g2, hXX], by rw [if_neg g1, if_pos g2]⟩)
      · exact Or.inl ⟨g1, g2, by rw [if_neg g1, if_neg g2]⟩
  -- for an `M`-arc, `M (c - 1)` and `M c` lie on the same side of it
  have side : ∀ P, P < N → P ≠ c - 1 → P ≠ c → M P ≠ c - 1 → M P ≠ c → P < M P →
      ((P < M (c - 1) ∧ M (c - 1) < M P) ↔ (P < M c ∧ M c < M P)) := by
    intro P hP p1 p2 p3 p4 hPM
    have i1 := inside_iff hI hX hP (show c - 1 < N by omega) hPM (Ne.symm p1) (Ne.symm p3)
    have i2 := inside_iff hI hX hP (show c < N by omega) hPM (Ne.symm p2) (Ne.symm p4)
    rw [← i1, ← i2]; omega
  rcases kind _ sa nA1 nA2 with ⟨gA1, gA2, eA⟩ | ⟨eA, eJA⟩ | ⟨eA, eJA⟩ <;>
    rcases kind _ sb nB1 nB2 with ⟨gB1, gB2, eB⟩ | ⟨eB, eJB⟩ | ⟨eB, eJB⟩
  · rw [eA] at o0 o2 o3; rw [eB] at o3 o4
    exact hX _ sa _ sb o0 o4 ⟨o1, o2, o3⟩
  · rw [eA] at o0 o2 o3; rw [eJB] at o3 o4
    have s := side _ sa nA1 nA2 gA1 gA2 o0
    exact absurd (s.mp ⟨by omega, by omega⟩).2 (by omega)
  · rw [eA] at o0 o2 o3; rw [eJB] at o3 o4
    have s := side _ sa nA1 nA2 gA1 gA2 o0
    exact absurd (s.mpr ⟨by omega, by omega⟩).2 (by omega)
  · rw [eJA] at o0 o2 o3; rw [eB] at o3 o4
    have s := side _ sb nB1 nB2 gB1 gB2 o4
    exact absurd (s.mpr ⟨by omega, by omega⟩).1 (by omega)
  · omega
  · rw [eJA] at o0 o2 o3; rw [eJB] at o3 o4; omega
  · rw [eJA] at o0 o2 o3; rw [eB] at o3 o4
    have s := side _ sb nB1 nB2 gB1 gB2 o4
    exact absurd (s.mp ⟨by omega, by omega⟩).1 (by omega)
  · rw [eJA] at o0 o2 o3; rw [eJB] at o3 o4; omega
  · omega

/-- One step through the removed arc: entering the joined arc is entering the old arc and crossing
`(c - 1, c)`. -/
theorem hop {y z : ℕ} (hy : y < N - 2) (h : Ends M c (m + 1) (sg c (M' M c y)) z) :
    Ends M c (m + 1) (M (sg c y)) z := by
  rw [sg_M' hm hN hI hy] at h
  unfold J at h
  by_cases g1 : M (sg c y) = c - 1
  · rw [if_pos g1] at h
    rw [g1]
    refine Ends.step (by unfold InB; omega) ?_
    have : R c (c - 1) = c := by unfold R; omega
    rwa [this]
  · by_cases g2 : M (sg c y) = c
    · rw [if_neg g1, if_pos g2] at h
      rw [g2]
      refine Ends.step (by unfold InB; omega) ?_
      have : R c c = c - 1 := by unfold R; omega
      rwa [this]
    · rwa [if_neg g1, if_neg g2] at h

/-- A strand of the contracted picture lifts to a strand of the original picture. -/
theorem lift {y z : ℕ} (h : Ends (M' M c) (c - 1) m y z) (hy : y < N - 2) :
    Ends M c (m + 1) (sg c y) (sg c z) := by
  induction h with
  | out h => exact Ends.out (by rwa [inB_sg hm])
  | @step y z hB _ ih =>
    have hR : R (c - 1) y < N - 2 := by unfold InB at hB; unfold R; omega
    have h1 := hop hm hN hI hR (ih ((M'_invol hm hN hI _ hR).1))
    rw [R_sg hm hB] at h1
    exact Ends.step ((inB_sg hm).mpr hB) h1

end Step

/-- L3 on the line: the endpoint map of the strands is a non-crossing fixed-point-free involution of
the outer positions. -/
theorem line_main (m : ℕ) : ∀ (N c : ℕ) (M : ℕ → ℕ), m ≤ c → c + m ≤ N → IsInvol N M →
    NonCross N M → ∃ E : ℕ → ℕ,
      (∀ x < N, ¬InB c m x →
        Ends M c m (M x) (E x) ∧ E x < N ∧ ¬InB c m (E x) ∧ E (E x) = x ∧ E x ≠ x) ∧
      (∀ a < N, ∀ b < N, ¬InB c m a → ¬InB c m b → a < E a → b < E b →
        ¬(a < b ∧ b < E a ∧ E a < E b)) := by
  induction m with
  | zero =>
    intro N c M _ _ hI hX
    refine ⟨M, fun x hx _ => ?_, fun a ha b hb _ _ => hX a ha b hb⟩
    obtain ⟨h1, h2, h3⟩ := hI x hx
    exact ⟨Ends.out (by unfold InB; omega), h1, by unfold InB; omega, h3, h2⟩
  | succ m ih =>
    intro N c M hm hN hI hX
    obtain ⟨E', hE', hX'⟩ := ih (N - 2) (c - 1) (M' M c) (by omega) (by omega)
      (M'_invol hm hN hI) (M'_nonCross hm hN hI hX)
    have hc : 1 ≤ c := by omega
    -- an outer old position is not `c - 1`, `c`, and its new image is outer
    have outer : ∀ x < N, ¬InB c (m + 1) x →
        x ≠ c - 1 ∧ x ≠ c ∧ tu c x < N - 2 ∧ ¬InB (c - 1) m (tu c x) ∧ sg c (tu c x) = x := by
      intro x hx hB
      have h1 : x ≠ c - 1 := fun h => hB (by unfold InB; omega)
      have h2 : x ≠ c := fun h => hB (by unfold InB; omega)
      have hs := sg_tu hc h1 h2
      refine ⟨h1, h2, tu_bound hc (by omega) hx h1 h2, fun h => hB ?_, hs⟩
      rw [← hs]; exact (inB_sg hm).mpr h
    refine ⟨fun x => sg c (E' (tu c x)), fun x hx hB => ?_, fun a ha b hb hBa hBb hae hbe ⟨h1, h2, h3⟩ => ?_⟩
    · obtain ⟨-, -, ht, htB, hst⟩ := outer x hx hB
      obtain ⟨hEnd, hlt, hout, hinv, hne⟩ := hE' _ ht htB
      refine ⟨?_, sg_bound hlt (by omega), fun h => hout ((inB_sg hm).mp h), ?_, fun h => hne ?_⟩
      · have := hop hm hN hI ht (lift hm hN hI hEnd ((M'_invol hm hN hI _ ht).1))
        rwa [hst] at this
      · simp only [tu_sg, hinv, hst]
      · have := congrArg (tu c) h; rwa [tu_sg] at this
    · obtain ⟨a1, a2, at', aB, as⟩ := outer a ha hBa
      obtain ⟨b1, b2, bt, bB, bs⟩ := outer b hb hBb
      obtain ⟨-, eal, eaB, -, -⟩ := hE' _ at' aB
      obtain ⟨-, ebl, ebB, -, -⟩ := hE' _ bt bB
      have ne : ∀ p, sg c p ≠ c - 1 ∧ sg c p ≠ c := fun p => ⟨sg_ne1 c p hc, sg_ne2 c p hc⟩
      have mono : ∀ x y, x ≠ c - 1 → x ≠ c → y ≠ c - 1 → y ≠ c → x < y → tu c x < tu c y :=
        fun x y => tu_lt hc
      have k1 := mono _ _ a1 a2 b1 b2 h1
      have k2 := mono _ _ b1 b2 (ne _).1 (ne _).2 h2
      have k3 := mono _ _ (ne _).1 (ne _).2 (ne _).1 (ne _).2 h3
      have k4 := mono _ _ a1 a2 (ne _).1 (ne _).2 hae
      have k5 := mono _ _ b1 b2 (ne _).1 (ne _).2 hbe
      simp only [tu_sg] at k1 k2 k3 k4 k5
      exact hX' _ at' _ bt aB bB k4 k5 ⟨k1, k2, k3⟩

end Line

/-! ### From the glued picture to the line -/

section Connect

theorem arc_of (w : List Bool) (hb : balanced w = true) {p : ℕ} (hp : p < w.length)
    (h : p < partner w p) : (p, partner w p) ∈ pairs w := by
  obtain ⟨e, he, h'⟩ := covered w hb hp
  have s := wsound w e he
  rcases h' with rfl | rfl
  · rw [partner_fst w he]; exact he
  · rw [partner_snd w he] at h; omega

/-- L1b in the `NonCross` form. -/
theorem partner_nonCross (w : List Bool) (hb : balanced w = true) :
    NonCross w.length (partner w) := by
  intro a ha b hb' hab hbb hc
  exact noncross w (arc_of w hb ha hab) (arc_of w hb hb' hbb) hc

variable {n m k : ℕ} (d1 : TLDiagram n m) (d2 : TLDiagram m k)

/-- The matching of the concatenated word `d₁.w ++ d₂.w`. -/
def Mcat (p : ℕ) : ℕ := if p < n + m then partner d1.w p else n + m + partner d2.w (p - (n + m))

theorem Mcat_invol : IsInvol (n + m + (m + k)) (Mcat d1 d2) := by
  intro p hp
  unfold Mcat
  by_cases h : p < n + m
  · obtain ⟨i1, i2, i3⟩ := partner_invol d1.w d1.bal (p := p) (by rw [d1.len]; exact h)
    rw [d1.len] at i3
    rw [if_pos h, if_pos i3, i1]
    exact ⟨by omega, i2, rfl⟩
  · obtain ⟨i1, i2, i3⟩ := partner_invol d2.w d2.bal (p := p - (n + m)) (by rw [d2.len]; omega)
    rw [d2.len] at i3
    rw [if_neg h, if_neg (by omega), Nat.add_sub_cancel_left, i1]
    exact ⟨by omega, by omega, by omega⟩

theorem Mcat_nonCross : NonCross (n + m + (m + k)) (Mcat d1 d2) := by
  intro a ha b hb hab hbb ⟨h1, h2, h3⟩
  unfold Mcat at hab hbb h2 h3
  have X1 := partner_nonCross d1.w d1.bal
  have X2 := partner_nonCross d2.w d2.bal
  rw [d1.len] at X1; rw [d2.len] at X2
  by_cases ga : a < n + m
  · have hpa := (partner_invol d1.w d1.bal (p := a) (by rw [d1.len]; exact ga)).2.2
    rw [d1.len] at hpa
    rw [if_pos ga] at hab h2 h3
    rw [if_pos (by omega : b < n + m)] at hbb h3
    exact X1 a ga b (by omega) hab hbb ⟨h1, h2, h3⟩
  · rw [if_neg ga] at hab h2 h3
    rw [if_neg (by omega : ¬b < n + m)] at hbb h3
    exact X2 (a - (n + m)) (by omega) (b - (n + m)) (by omega) (by omega) (by omega)
      ⟨by omega, by omega, by omega⟩

variable (n m k) in
/-- Line position of a point, read in `d₁` (`b = true`) or in `d₂` (`b = false`). -/
def lpos (b : Bool) (x : Pt) : ℕ := if b then pos1 n m x else n + m + pos2 m k x

variable (n m) in
/-- Line position of a boundary position of the composite. -/
def lin (p : ℕ) : ℕ := if p < n then p else p + 2 * m

theorem Mcat_lpos {b : Bool} {x : Pt} (hx : DG n m k b x) :
    Mcat d1 d2 (lpos n m k b x) = lpos n m k b (F (P1 n m d1.w) (P2 m k d2.w) b x) := by
  cases b
  · have hx' : V2 m k x := hx
    have hp := pos2_lt m k x hx'
    have i3 := (partner_invol d2.w d2.bal (p := pos2 m k x) (by rw [d2.len]; exact hp)).2.2
    rw [d2.len] at i3
    simp only [lpos, Mcat, F, Bool.false_eq_true, if_false]
    rw [if_neg (by omega), Nat.add_sub_cancel_left, P2_eq m k d2.w x hx', pos2_pt2 m k i3]
  · have hx' : V1 n m x := hx
    have hp := pos1_lt n m x hx'
    have i3 := (partner_invol d1.w d1.bal (p := pos1 n m x) (by rw [d1.len]; exact hp)).2.2
    rw [d1.len] at i3
    simp only [lpos, Mcat, F, if_true]
    rw [if_pos hp, P1_eq n m d1.w x hx', pos1_pt1 n m i3]

omit d1 d2 in
theorem R_lpos {b : Bool} {j : ℕ} (hj : j < m) :
    Line.R (n + m) (lpos n m k b (.mid j)) = lpos n m k (!b) (.mid j) := by
  cases b <;> simp [lpos, pos1, pos2, Line.R] <;> omega

omit d1 d2 in
theorem inB_lpos {b : Bool} {x : Pt} (hx : DG n m k b x) :
    Line.InB (n + m) m (lpos n m k b x) ↔ IsMid m x := by
  cases b <;> cases x <;> simp_all [DG, V1, V2, lpos, pos1, pos2, Line.InB, IsMid] <;> omega

omit d1 d2 in
theorem lpos_ptOf {p : ℕ} (hp : p < n + k) :
    lpos n m k (bOf (ptOf n k p)) (ptOf n k p) = lin n m p := by
  unfold ptOf lin; split_ifs with h
  · simp [bOf, lpos, pos1]
  · simp only [bOf, lpos, pos2, Bool.false_eq_true, if_false]; omega

omit d1 d2 in
theorem lpos_outer {b : Bool} {y : Pt} (hy : DG n m k b y) (hout : ∀ j, y ≠ .mid j) :
    lpos n m k b y = lin n m (posOf n k y) := by
  cases b <;> cases y <;> simp_all [DG, V1, V2, lpos, pos1, pos2, lin, posOf] <;>
    (try split_ifs) <;> omega

omit d1 d2 in
theorem lin_lt {a b : ℕ} (h : a < b) : lin n m a < lin n m b := by
  unfold lin; split_ifs <;> omega

omit d1 d2 in
theorem lin_outer {p : ℕ} (hp : p < n + k) :
    lin n m p < n + m + (m + k) ∧ ¬Line.InB (n + m) m (lin n m p) := by
  unfold lin Line.InB; split_ifs <;> omega

/-- The strand of the line model from the boundary position `p` ends at `compPartner p`. -/
theorem ends_compPartner {p : ℕ} (hp : p < n + k) :
    Line.Ends (Mcat d1 d2) (n + m) m (Mcat d1 d2 (lin n m p)) (lin n m (compPartner d1 d2 p)) := by
  have H := walkHyp d1 d2
  obtain ⟨hD, hout⟩ := outer_ptOf n m k hp
  have hnm : ¬IsMid m (ptOf n k p) := fun h => by
    obtain ⟨j, hj, -⟩ := h.eq; exact hout j hj
  obtain ⟨T, hT, hTm⟩ := exists_end H hD hnm (H.fix _ _ hD hout)
  have hE := endOf_eq H hD hout hT hTm
  set x0 := ptOf n k p with hx0
  set b0 := bOf x0
  set Z := lpos n m k (bAt b0 (T - 1)) (alt (P1 n m d1.w) (P2 m k d2.w) b0 x0 T)
  have hZ : Z = lin n m (compPartner d1 d2 p) := by
    simp only [Z, compPartner, ← hx0, hE]
    exact lpos_outer (end_dom H hD hT) (end_not_mid H hD hT)
  have claim : ∀ d t, t + 1 + d = T →
      Line.Ends (Mcat d1 d2) (n + m) m
        (lpos n m k (bAt b0 t) (alt (P1 n m d1.w) (P2 m k d2.w) b0 x0 (t + 1))) Z := by
    intro d
    induction d with
    | zero =>
      intro t ht
      have ht' : T = t + 1 := by omega
      have hdom := end_dom H hD hT
      have hnot := hT.2.1
      rw [ht'] at hdom hnot
      simp only [Nat.add_sub_cancel] at hdom
      have e : Z = lpos n m k (bAt b0 t) (alt (P1 n m d1.w) (P2 m k d2.w) b0 x0 (t + 1)) := by
        simp only [Z, ht', Nat.add_sub_cancel]
      rw [e]
      exact Line.Ends.out fun h => hnot ((inB_lpos hdom).mp h)
    | succ d ih =>
      intro t ht
      have hmid := hT.2.2 (t + 1) (by omega) (by omega)
      obtain ⟨j, hj, hjm⟩ := hmid.eq
      refine Line.Ends.step ((inB_lpos (H.mid _ _ hmid)).mpr hmid) ?_
      rw [hj, R_lpos hjm, ← bAt_succ, ← hj, Mcat_lpos d1 d2 (H.mid _ _ hmid), ← alt_succ]
      exact ih (t + 1) (by omega)
  have h0 := claim (T - 1) 0 (by have := hT.1; omega)
  rw [← lpos_ptOf (m := m) hp, ← hx0, Mcat_lpos d1 d2 hD, ← hZ]
  simpa [bAt, alt] using h0

/-- L3: the composite boundary map is non-crossing. -/
theorem compPartner_nonCross : NonCross (n + k) (compPartner d1 d2) := by
  obtain ⟨E, hE1, hE2⟩ := Line.line_main m (n + m + (m + k)) (n + m) (Mcat d1 d2) (by omega)
    (by omega) (Mcat_invol d1 d2) (Mcat_nonCross d1 d2)
  have hEq : ∀ p < n + k, E (lin n m p) = lin n m (compPartner d1 d2 p) := fun p hp => by
    obtain ⟨hl, hB⟩ := lin_outer (k := k) (m := m) hp
    exact (hE1 _ hl hB).1.det (ends_compPartner d1 d2 hp)
  intro a ha b hb hab hbb ⟨h1, h2, h3⟩
  obtain ⟨al, aB⟩ := lin_outer (k := k) (m := m) ha
  obtain ⟨bl, bB⟩ := lin_outer (k := k) (m := m) hb
  have := hE2 _ al _ bl aB bB
  rw [hEq a ha, hEq b hb] at this
  exact this (lin_lt hab) (lin_lt hbb) ⟨lin_lt h1, lin_lt h2, lin_lt h3⟩

/-- **L3 (G-planar).** Stacking two diagrams gives a diagram, whose matching is the composite
boundary map. -/
theorem comp_planar : ∃ e L, d1.comp d2 = some (e, L) ∧
    ∀ p < n + k, partner e.w p = compPartner d1 d2 p :=
  comp_isSome_of_nonCross d1 d2 (compPartner_nonCross d1 d2)

end Connect

end Assoc
end RTL
