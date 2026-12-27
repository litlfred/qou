import QOU.Core.CuspLinkLabel

/-!
# The label does not change around a point

Let `a` be a function on the sides of the link triangles that has opposite values on the two copies of a side and sum zero
around each vertex of the links. If crossings through tiles that contain a point `y` lead from a labelled tile back to the
same tile, the label is the same (`eq_of_labelRel`).

## Why

Take a corner of the tile whose weight at `y` is not zero. The crossings at `y` are through the two sides at this corner, so
they follow the turn around the corner, forward or backward. When the turn comes back to the tile, the sum of `a` is zero.

-- Ref: [thurston1978] Ch. 4 (the developing map of a cusp link)
-/

set_option autoImplicit false

namespace QOU.Core.CuspLinkLabel

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.CuspWalk QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.CuspLinkTriangle
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient QOU.Core.CuspLinkPoint QOU.Core.CuspLinkCuspGroup

variable {n : ℕ} {A : Type*} [AddCommGroup A] {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} {a : Side n → A}
  {c₀ : Fin n × Fin 4}

/-- The turn around a corner: the side of entry of the next segment is the side of exit, and it leaves through the other
side at the corner. -/
theorem rot_step (hwf : G.WellFormed) {d : Side n} (hd : d.2.1 ≠ d.2.2) :
    let d' := step G true d
    d'.1 = (G.partner d.1 (rotFace d.2.1 d.2.2)).1 ∧ d'.2.1 = G.perm d.1 (rotFace d.2.1 d.2.2) d.2.1 ∧
      d'.2.2 = (G.partner d.1 (rotFace d.2.1 d.2.2)).2 ∧
      rotFace d'.2.1 d'.2.2 = G.perm d.1 (rotFace d.2.1 d.2.2) d.2.2 ∧
      rotFace d'.2.1 (rotFace d'.2.1 d'.2.2) = G.perm d.1 (rotFace d.2.1 d.2.2) (rotFace d.2.1 (rotFace d.2.1 d.2.2)) := by
  obtain ⟨i, v, k⟩ := d
  have hr := (rotFace_ne v k hd).1
  have e1 := rotFace_perm hwf i (rotFace v k) v (rotFace v k) hr
  rw [rotFace_rotFace_rotFace] at e1
  refine ⟨rfl, rfl, hwf.2.2.1 _ _, e1, ?_⟩
  change rotFace (G.perm i (rotFace v k) v) (rotFace (G.perm i (rotFace v k) v) (G.perm i (rotFace v k) (rotFace v k))) = _
  rw [e1]
  exact rotFace_perm hwf i (rotFace v k) v k hd

theorem four_faces : ∀ v k f : Fin 4, k ≠ v → f ≠ v → f = k ∨ f = rotFace v k ∨ f = rotFace v (rotFace v k) := by decide

variable (W : Fin n × Fin 4 → ℂ × ℂ) (g₀ : SL2C)

/-- The weights of the centre of a link triangle. -/
theorem exists_weight_pos (m : Fin 4) : ∃ w : Fin 4 → ℝ, IsWeight m w ∧ ∀ k, k ≠ m → 0 < w k := by
  refine ⟨fun k => if k = m then 0 else 1 / 3, ⟨fun k => ?_, if_pos rfl, ?_⟩, fun k hk => ?_⟩
  · (try dsimp only); split_ifs <;> norm_num
  · rw [Fin.sum_univ_four]
    fin_cases m <;> norm_num [Fin.ext_iff]
  · dsimp only; rw [if_neg hk]; norm_num

/-- **Two tiles of the same corner with the same vertices are equal.** -/
theorem eq_of_linkVertex_eq (hwf : G.WellFormed) (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, x)) =
      d • W ((G.partner i k).1, G.perm i k x))
    (ho : ∀ j : LinkIdx G pair c₀, LinkOriented W g₀ j)
    (hinj : ∀ (z : ℂ) (j j' : LinkIdx G pair c₀), z ∈ linkTile W g₀ j → z ∈ linkTile W g₀ j' → linkRel W g₀ z j j')
    {j j' : LinkIdx G pair c₀} (hc : j'.1.1 = j.1.1)
    (h : ∀ k, k ≠ j.1.1.2 → linkVertex W g₀ j' k = linkVertex W g₀ j k) : j' = j := by
  obtain ⟨w, hw, hwp⟩ := exists_weight_pos j.1.1.2
  have hw' : IsWeight j'.1.1.2 w := by rw [hc]; exact hw
  have e2 : linkPoint W g₀ j' w = linkPoint W g₀ j w := Finset.sum_congr rfl fun k _ => by
    obtain rfl | hk := eq_or_ne k j.1.1.2
    · rw [hw.apex, Complex.ofReal_zero, zero_mul, zero_mul]
    · rw [h k hk]
  exact eq_of_linkRel_of_pos W g₀ hwf hpp hpv (ho _) hw hwp
    (hinj _ _ _ (linkPoint_mem W g₀ (ho _) hw) (e2 ▸ linkPoint_mem W g₀ (ho _) hw'))

/-- **The label does not change around a point.** -/
theorem eq_of_labelRel (hwf : G.WellFormed) (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (ha : ∀ d : Side n, d.2.1 ≠ d.2.2 → a (AngledGluing.cross G d) = -a d)
    (hv : ∀ (d : Side n) (p : ℕ), d.2.1 ≠ d.2.2 → (step G true)^[p] d = d →
      ∑ i ∈ Finset.range p, a (exitSide true ((step G true)^[i] d)) = 0)
    (hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (pair i k) (W (i, x)) =
      d • W ((G.partner i k).1, G.perm i k x))
    (ho : ∀ j : LinkIdx G pair c₀, LinkOriented W g₀ j)
    (hinj : ∀ (z : ℂ) (j j' : LinkIdx G pair c₀), z ∈ linkTile W g₀ j → z ∈ linkTile W g₀ j' → linkRel W g₀ z j j')
    (hsh : ∀ (j : LinkIdx G pair c₀) (t : SL2C) (ht : CuspReach G pair c₀ c₀ t), ∃ τ : ℂ,
      ∀ k, k ≠ j.1.1.2 → linkVertex W g₀ (linkIdxSMul ht j) k = linkVertex W g₀ j k + τ)
    {y : ℂ} {u u' : LabelIdx G pair a c₀} (hy : y ∈ linkTile W g₀ u.1.1) (r : labelRel W g₀ y u u')
    (h : u'.1.1 = u.1.1) : u' = u := by
  obtain ⟨w₀, hw₀, hyw⟩ := exists_weight W g₀ (ho u.1.1) hy
  -- a corner with a weight that is not zero
  obtain ⟨x, hx⟩ : ∃ x, 0 < w₀ x := by
    by_contra hc
    push_neg at hc
    have := Finset.sum_nonpos fun k (_ : k ∈ Finset.univ) => hc k
    rw [hw₀.sum] at this
    exact absurd this (by norm_num)
  have hxv : x ≠ u.1.1.1.1.2 := fun e => by rw [e, hw₀.apex] at hx; exact lt_irrefl _ hx
  -- the turn around this corner
  let d₀ : Side n := (u.1.1.1.1.1, u.1.1.1.1.2, rotFace u.1.1.1.1.2 x)
  have hd₀ : d₀.2.1 ≠ d₀.2.2 := (rotFace_ne _ _ hxv.symm).1
  let d : ℕ → Side n := fun i => (step G true)^[i] d₀
  have hds : ∀ i, d (i + 1) = step G true (d i) := fun i => Function.iterate_succ_apply' _ _ _
  have hdn : ∀ i, (d i).2.1 ≠ (d i).2.2 := fun i => by
    induction i with
    | zero => exact hd₀
    | succ i ih => rw [hds]; exact step_ne hwf _ ih
  let J : ∀ i, {j : LinkIdx G pair c₀ // j.1.1 = ((d i).1, (d i).2.1)} := fun i =>
    Nat.rec ⟨u.1.1, rfl⟩ (fun i j => ⟨linkCross j.1 (rotFace (d i).2.1 (d i).2.2) (by
      rw [j.2]; exact (rotFace_ne _ _ (hdn i)).1.symm), by
        change ((G.partner j.1.1.1.1 _).1, G.perm j.1.1.1.1 _ j.1.1.1.2) = _
        rw [j.2, hds]; rfl⟩) i
  have hJ : ∀ i, (J (i + 1)).1 = linkCross (J i).1 (rotFace (d i).2.1 (d i).2.2) (by
      rw [(J i).2]; exact (rotFace_ne _ _ (hdn i)).1.symm) := fun _ => rfl
  let L : ℕ → A := fun i => ∑ t ∈ Finset.range i, a (exitSide true (d t))
  have hL : ∀ i, L (i + 1) = L i + a ((d i).1, (d i).2.1, rotFace (d i).2.1 (d i).2.2) := fun i => Finset.sum_range_succ _ _
  let X : ℕ → Fin 4 := fun i => rotFace (d i).2.1 (rotFace (d i).2.1 (d i).2.2)
  have hX0 : X 0 = x := rotFace_rotFace_rotFace _ _
  have hXn : ∀ i, X i ≠ (d i).2.1 := fun i => (rotFace_ne _ _ (rotFace_ne _ _ (hdn i)).1).1.symm
  have hXe : ∀ i, X i ≠ rotFace (d i).2.1 (d i).2.2 := fun i => (rotFace_ne _ _ (rotFace_ne _ _ (hdn i)).1).2.symm
  have hXs : ∀ i, X (i + 1) = G.perm (d i).1 (rotFace (d i).2.1 (d i).2.2) (X i) := fun i => by
    simp only [X, hds]; exact (rot_step hwf (hdn i)).2.2.2.2
  -- the corner stays at the same point
  have hvx : ∀ i, linkVertex W g₀ (J i).1 (X i) = linkVertex W g₀ u.1.1 x := fun i => by
    induction i with
    | zero => rw [hX0]; rfl
    | succ i ih =>
      obtain ⟨e, he, hp⟩ := hpv (J i).1.1.1.1 (rotFace (d i).2.1 (d i).2.2) (X i) (hXe i)
      have h1 := linkVertex_cross W g₀ (J i).1 (rotFace (d i).2.1 (d i).2.2) (by
        rw [(J i).2]; exact (rotFace_ne _ _ (hdn i)).1.symm) (X i) he hp
      rw [← hJ, (J i).2, ← hXs, ih] at h1
      exact h1
  -- the turn comes back to the tile
  obtain ⟨p, hp0, hp⟩ : ∃ p, 0 < p ∧ d p = d₀ := by
    let S : Set (Side n) := {e | e.2.1 ≠ e.2.2}
    have hbij : Set.InjOn (step G true) S := fun e he e' he' h => by
      have h1 : exitSide true e = exitSide true e' := by
        rw [← AngledGluing.cross_cross hwf (exitSide true e), ← AngledGluing.cross_cross hwf (exitSide true e')]
        exact congrArg _ h
      have h2 : rot e = rot e' := h1
      rw [← rot_rot_rot e, h2, rot_rot_rot]
    have hne : ¬ Function.Injective d := not_injective_infinite_finite d
    simp only [Function.Injective, not_forall] at hne
    obtain ⟨i, k, h1, h2⟩ := hne
    wlog hik : i < k generalizing i k
    · exact this k i h1.symm (Ne.symm h2) (lt_of_le_of_ne (not_lt.1 hik) (Ne.symm h2))
    have back : ∀ i k, d i = d (i + k) → d 0 = d k := fun i k h => by
      induction i with
      | zero => rwa [Nat.zero_add] at h
      | succ i ih =>
        refine ih (hbij (hdn _) (hdn _) ?_)
        rw [← hds, ← hds, h]
        congr 1
        ring
    exact ⟨k - i, by omega, (back i (k - i) (by rw [h1]; congr 1; omega)).symm⟩
  have hJp : (J p).1 = u.1.1 := by
    have hcp : (J p).1.1.1 = u.1.1.1.1 := by rw [(J p).2, hp]
    have r1 := (J p).1.2
    rw [hcp] at r1
    have ht := CuspReach.closed_of_two hwf hpp u.1.1.2 r1
    have e1 : (J p).1 = linkIdxSMul ht u.1.1 := Subtype.ext (Prod.ext hcp (by simp [linkIdxSMul]))
    obtain ⟨τ, hτ⟩ := hsh u.1.1 _ ht
    have h1 := hτ x hxv
    have hXp : X p = x := by simp only [X, hp]; exact rotFace_rotFace_rotFace _ _
    rw [← e1, ← hXp, hvx p, hXp, left_eq_add] at h1
    rw [h1] at hτ
    exact e1.trans (eq_of_linkVertex_eq W g₀ hwf hpp hpv ho hinj (j := u.1.1) (j' := linkIdxSMul ht u.1.1) rfl
      fun k hk => by rw [hτ k hk, add_zero])
  have hLp : L p = 0 := hv d₀ p hd₀ hp
  -- all tiles that the crossings reach belong to the turn
  let Q : LabelIdx G pair a c₀ → Prop := fun q => ∃ i w, q.1.1 = (J i).1 ∧ q.1.2 = u.1.2 + L i ∧
    IsWeight (d i).2.1 w ∧ linkPoint W g₀ (J i).1 w = y ∧ 0 < w (X i)
  have hcr : ∀ (i : ℕ) (f : Fin 4) (hf : f ≠ (J i).1.1.1.2) (w : Fin 4 → ℝ), IsWeight (d i).2.1 w →
      linkPoint W g₀ (J i).1 w = y → y ∈ linkTile W g₀ (linkCross (J i).1 f hf) → w f = 0 := fun i f hf w hw he hm => by
    have hw' : IsWeight (J i).1.1.1.2 w := by rw [(J i).2]; exact hw
    by_contra h0
    exact linkPoint_notMem_cross W g₀ hwf hpv (ho _) hw' f hf ((hw.nonneg f).lt_of_ne (Ne.symm h0)) (he ▸ hm)
  have pull : ∀ (j : LinkIdx G pair c₀) (f : Fin 4) (hf : f ≠ j.1.1.2) (w : Fin 4 → ℝ), IsWeight j.1.1.2 w → w f = 0 →
      ∃ w', IsWeight (linkCross j f hf).1.1.2 w' ∧ linkPoint W g₀ (linkCross j f hf) w' = linkPoint W g₀ j w ∧
        ∀ k, w' (G.perm j.1.1.1 f k) = w k := fun j f hf w hw hwf0 => by
    let e := Equiv.ofBijective _ (Finite.injective_iff_bijective.1 (perm_injective hwf j.1.1.1 f))
    have hy : ∀ k, (w ∘ e.symm) (G.perm j.1.1.1 f k) = w k := fun k => congrArg w (e.symm_apply_apply k)
    exact ⟨w ∘ e.symm, ⟨fun k => hw.nonneg _, (hy _).trans hw.apex, (e.symm.sum_comp w).trans hw.sum⟩,
      linkPoint_cross W g₀ hwf hpv j f hf hwf0 hy, hy⟩
  have step1 : ∀ q q', labelStep W g₀ y q q' → Q q → Q q' := by
    rintro ⟨⟨j, b⟩, hq⟩ _ ⟨-, hy2, f, hf, rfl⟩ ⟨i, w, h1, h2, hw, he, hwx⟩
    dsimp only at h1 h2
    subst h1
    subst h2
    have hf0 := hcr i f hf w hw he hy2
    have hw' : IsWeight (J i).1.1.1.2 w := by rw [(J i).2]; exact hw
    have hf' : f ≠ (d i).2.1 := by have := hf; dsimp only at this; rwa [(J i).2] at this
    obtain ⟨w', hw1, hw2, hw3⟩ := pull _ f hf w hw' hf0
    obtain rfl | rfl | rfl := four_faces _ (d i).2.2 f (hdn i).symm hf'
    · -- backward
      obtain ⟨m, hm1, hm2, hm3⟩ : ∃ m, d (m + 1) = d i ∧ (J (m + 1)).1 = (J i).1 ∧ L (m + 1) = L i := by
        cases i with
        | zero => exact ⟨p - 1, by rw [Nat.sub_add_cancel hp0]; exact hp, by rw [Nat.sub_add_cancel hp0]; exact hJp,
            by rw [Nat.sub_add_cancel hp0, hLp]; rfl⟩
        | succ m => exact ⟨m, rfl, rfl, rfl⟩
      obtain ⟨s1, s2, s3, s4, s5⟩ := rot_step hwf (hdn m)
      rw [← hds, hm1] at s1 s2 s3 s4 s5
      have hk : rotFace (d m).2.1 (d m).2.2 ≠ (J m).1.1.1.2 := by
        rw [(J m).2]; exact (rotFace_ne _ _ (hdn m)).1.symm
      have hk' : (G.partner (J m).1.1.1.1 (rotFace (d m).2.1 (d m).2.2)).2 ≠
          (linkCross (J m).1 (rotFace (d m).2.1 (d m).2.2) hk).1.1.2 := by
        rw [← hwf.2.2.1]; exact fun e => hk (perm_injective hwf _ _ e)
      have hb := linkCross_back hwf hpp (J m).1 _ hk hk'
      have hb' : linkCross (J i).1 (d i).2.2 hf = (J m).1 := by
        rw [← hb]
        exact linkCross_congr' _ _ (by rw [← hm2, hJ]) (by rw [s3, (J m).2])
      have hdm : (linkCross (J i).1 (d i).2.2 hf).1.1.2 = (d m).2.1 := by rw [hb', (J m).2]
      refine ⟨m, w', hb', ?_, by rw [← hdm]; exact hw1, by rw [← hb', hw2, he], ?_⟩
      · change u.1.2 + L i + a ((J i).1.1.1.1, (J i).1.1.1.2, (d i).2.2) = _
        have e1 := ha ((d m).1, (d m).2.1, rotFace (d m).2.1 (d m).2.2) (rotFace_ne _ _ (hdn m)).1
        have e2 : AngledGluing.cross G ((d m).1, (d m).2.1, rotFace (d m).2.1 (d m).2.2) = d i := by
          rw [← hm1, hds]; rfl
        rw [(J i).2, ← hm3, hL, show ((d i).1, (d i).2.1, (d i).2.2) = d i from rfl, ← e2, e1]
        abel
      · have e1 : G.perm (J i).1.1.1.1 (d i).2.2 (X i) = X m := by
          rw [(J i).2]
          change G.perm (d i).1 (d i).2.2 (rotFace (d i).2.1 (rotFace (d i).2.1 (d i).2.2)) = _
          rw [s5, s1, s3]
          exact hwf.2.2.2.1 _ _ _
        rw [← e1, hw3]
        exact hwx
    · -- forward
      have hd2 : (linkCross (J i).1 _ hf).1.1.2 = (d (i + 1)).2.1 := by rw [← hJ i, (J (i + 1)).2]
      refine ⟨i + 1, w', rfl, ?_, by rw [← hd2]; exact hw1, hw2.trans he, ?_⟩
      · change u.1.2 + L i + a ((J i).1.1.1.1, (J i).1.1.1.2, _) = _
        rw [(J i).2, hL, add_assoc]
      · rw [hXs, ← show (J i).1.1.1.1 = (d i).1 by rw [(J i).2], hw3]
        exact hwx
    · exact absurd hf0 hwx.ne'
  have hQ : Q u' := by
    refine (eqvGen_iff_of_step (P := Q) (fun q q' hs => ⟨step1 q q' hs, step1 q' q (hs.symm W g₀ hwf hpp ha)⟩) r).1 ?_
    exact ⟨0, w₀, rfl, by simp [L], hw₀, hyw, by rw [hX0]; exact hx⟩
  obtain ⟨i, w, h1, h2, -, -, -⟩ := hQ
  -- back at the tile, the turn is closed
  have h3 : (J i).1 = u.1.1 := h1.symm.trans h
  have hc : (d i).1 = d₀.1 ∧ (d i).2.1 = d₀.2.1 := by
    have := congrArg (fun j : LinkIdx G pair c₀ => j.1.1) h3
    try dsimp only at this
    rw [(J i).2] at this
    exact Prod.ext_iff.1 this
  have h4 : X i = x := by
    have h5 := hvx i
    rw [h3] at h5
    have hXi : X i ≠ u.1.1.1.1.2 := fun e => hXn i (e.trans hc.2.symm)
    have wt : ∀ k, k ≠ u.1.1.1.1.2 → IsWeight u.1.1.1.1.2 (Pi.single k 1) ∧
        linkPoint W g₀ u.1.1 (Pi.single k 1) = linkVertex W g₀ u.1.1 k := fun k hk => by
      refine ⟨⟨fun a => ?_, Pi.single_eq_of_ne hk.symm _, by simp⟩, ?_⟩
      · obtain rfl | ha := eq_or_ne a k
        · rw [Pi.single_eq_same]; exact zero_le_one
        · rw [Pi.single_eq_of_ne ha]
      · rw [linkPoint, Finset.sum_eq_single k (fun a _ ha => by simp [Pi.single_eq_of_ne ha]) (by simp)]
        simp
    have h6 := linkPoint_injective W g₀ (ho u.1.1) (wt _ hXi).1 (wt _ hxv).1 (by rw [(wt _ hXi).2, (wt _ hxv).2, h5])
    by_contra hne
    have h7 := congrFun h6 x
    rw [Pi.single_eq_same, Pi.single_eq_of_ne (Ne.symm hne)] at h7
    exact zero_ne_one h7
  have h8 : d i = d₀ := by
    refine Prod.ext hc.1 (Prod.ext hc.2 ?_)
    have := congrArg (rotFace (d i).2.1) h4
    simp only [X, rotFace_rotFace_rotFace] at this
    rw [this, hc.2]
  have hLi : L i = 0 := hv d₀ i hd₀ h8
  exact Subtype.ext (Prod.ext h (by rw [h2, hLi, add_zero]))

end QOU.Core.CuspLinkLabel
