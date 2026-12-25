import QOU.StandardModel.ColourPlaquetteWeightBridge

set_option autoImplicit false

/-!
# The cheapest closed plaquette surface has six faces (S6, epic `qou-f2xg`)

`ColourVacuumBubbleOrder` shows that vacuum bubbles do not touch `⟨W⟩` below order `m + b`, where
`b` is the order of the cheapest closed coloured surface. This file proves that on the cubic lattice
`ℤ³` **every nonempty closed plaquette surface has at least six faces** (`six_le_card`). So
`b ≥ 6 · m₀`, where `m₀` is the least order of a single plaquette weight (`8` for the twist, `2` for the dimension degree):
`bubble_order_bound`. The unit cube attains six. The statement is for `ℤ³`; for `ℤ^d`, `d ≥ 4`,
the same cap argument gives only a weaker count, and the sharp bound is left open.

"Closed" is used only in the weak form **every edge of a face lies in at least two faces**
(`Closed`). That covers every coefficient ring: a face with a nonzero coefficient alone on an edge
cannot be cancelled there. In particular it covers `ℤ/3` colour flux, where three sheets may meet
on an edge (so the usual even-degree argument is not available). Two faces per edge is all the proof
needs.

## Proof

For each axis `k` in which some face extends, take a face that reaches highest in `x_k`. Its top
edge must lie in a second face, and the only candidates are faces lying flat in the plane at that
height ("caps", perpendicular to `e_k`). The same at the lowest level gives a second cap, at a
different height (`caps`). A single face extends in two axes. Its caps extend in the third axis, so
all three axes carry two caps each. Caps of different axes are different faces, which gives six.
-/

namespace QOU.StandardModel.CubicalClosedSurfaceSix

/-- A point of `ℤ³`. -/
abbrev Pt := Fin 3 → ℤ

/-- A plaquette of `ℤ³`: the unit square at base `v` perpendicular to axis `k` (spanning the other
two axes). -/
structure Plaq3 where
  k : Fin 3
  v : Pt
  deriving DecidableEq

/-- The third axis, for two distinct axes. -/
def third (a b : Fin 3) : Fin 3 := ⟨(3 - a.val - b.val) % 3, Nat.mod_lt _ (by norm_num)⟩

theorem third_third (a b : Fin 3) (h : a ≠ b) : third a (third a b) = b := by
  revert a b; decide

theorem third_ne_left (a b : Fin 3) (h : a ≠ b) : third a b ≠ a := by
  revert a b; decide

theorem third_ne_right (a b : Fin 3) (h : a ≠ b) : third a b ≠ b := by
  revert a b; decide

theorem eq_third (a b c : Fin 3) (hab : a ≠ b) (hca : c ≠ a) (hcb : c ≠ b) : c = third a b := by
  revert a b c; decide

theorem ne_succ : ∀ x : Fin 3, x ≠ x + 1 := by decide

/-- The edge in direction `j` at base `w` is an edge of `p`. -/
def OnEdge (p : Plaq3) (j : Fin 3) (w : Pt) : Prop :=
  j ≠ p.k ∧ (w = p.v ∨ w = p.v + Pi.single (third p.k j) 1)

/-- **Closed** (weak form): every edge of a face lies in a second face. -/
def Closed (S : Finset Plaq3) : Prop :=
  ∀ p ∈ S, ∀ j w, OnEdge p j w → ∃ p' ∈ S, p' ≠ p ∧ OnEdge p' j w

theorem single_ne_apply {a b : Fin 3} (h : a ≠ b) : (Pi.single a (1 : ℤ) : Pt) b = 0 :=
  Pi.single_eq_of_ne h.symm 1

/-- **Two caps.** If some face extends in axis `k`, there are two different faces perpendicular to
`e_k`. -/
theorem caps (S : Finset Plaq3) (hS : Closed S) (k : Fin 3) (hext : ∃ p ∈ S, p.k ≠ k) :
    ∃ c ∈ S, c.k = k ∧ ∃ c' ∈ S, c'.k = k ∧ c ≠ c' := by
  classical
  set E := S.filter (fun p => p.k ≠ k) with hE
  have hEne : E.Nonempty := by
    obtain ⟨p, hp, hpk⟩ := hext; exact ⟨p, Finset.mem_filter.mpr ⟨hp, hpk⟩⟩
  -- top
  obtain ⟨p, hpE, hpmax⟩ := E.exists_max_image (fun p => p.v k) hEne
  obtain ⟨hpS, hpk⟩ := Finset.mem_filter.mp hpE
  set j := third p.k k with hj
  have hjk : j ≠ k := third_ne_right _ _ hpk
  have hjp : j ≠ p.k := third_ne_left _ _ hpk
  have htj : third p.k j = k := third_third _ _ hpk
  obtain ⟨c, hcS, hcp, hcj, hcw⟩ :=
    hS p hpS j (p.v + Pi.single k 1) ⟨hjp, Or.inr (by rw [htj])⟩
  -- bottom
  obtain ⟨r, hrE, hrmin⟩ := E.exists_min_image (fun p => p.v k) hEne
  obtain ⟨hrS, hrk⟩ := Finset.mem_filter.mp hrE
  set i := third r.k k with hi
  have hik : i ≠ k := third_ne_right _ _ hrk
  have hir : i ≠ r.k := third_ne_left _ _ hrk
  have hti : third r.k i = k := third_third _ _ hrk
  obtain ⟨c', hc'S, hc'r, hc'i, hc'w⟩ := hS r hrS i r.v ⟨hir, Or.inl rfl⟩
  -- the top candidate is a cap at height `max + 1`
  have hck : c.k = k := by
    by_contra hck
    have hcpk : c.k = p.k :=
      (eq_third j k c.k hjk (Ne.symm hcj) hck).trans (eq_third j k p.k hjk (Ne.symm hjp) hpk).symm
    have htc : third c.k j = k := by rw [hcpk, htj]
    rcases hcw with h | h
    · have hcE : c ∈ E := Finset.mem_filter.mpr ⟨hcS, hck⟩
      have := hpmax c hcE
      have hv : c.v k = p.v k + 1 := by
        rw [← h]; simp
      omega
    · rw [htc] at h
      have hv : c.v = p.v := by
        have := congrArg (fun x => x - Pi.single k (1 : ℤ)) h
        simpa using this.symm
      exact hcp (by cases c; cases p; simp_all)
  have hctop : c.v k = p.v k + 1 := by
    rcases hcw with h | h
    · have := congrFun h k; simp at this; omega
    · have := congrFun h k
      rw [Pi.add_apply, Pi.add_apply, Pi.single_eq_same, single_ne_apply
        (by rw [hck]; exact third_ne_left _ _ (by rw [hck] at hcj; exact Ne.symm hcj))] at this
      omega
  -- the bottom candidate is a cap at height `min`
  have hc'k : c'.k = k := by
    by_contra hc'k
    have hc'rk : c'.k = r.k :=
      (eq_third i k c'.k hik (Ne.symm hc'i) hc'k).trans (eq_third i k r.k hik (Ne.symm hir) hrk).symm
    have htc' : third c'.k i = k := by rw [hc'rk, hti]
    rcases hc'w with h | h
    · exact hc'r (by cases c'; cases r; simp_all)
    · rw [htc'] at h
      have hc'E : c' ∈ E := Finset.mem_filter.mpr ⟨hc'S, hc'k⟩
      have := hrmin c' hc'E
      have hv := congrFun h k
      simp at hv
      omega
  have hc'bot : c'.v k = r.v k := by
    rcases hc'w with h | h
    · have := congrFun h k; simp at this; omega
    · have := congrFun h k
      rw [Pi.add_apply, Pi.single_eq_of_ne] at this
      · omega
      · rw [hc'k]; exact (third_ne_left _ _ (by rw [hc'k] at hc'i; exact Ne.symm hc'i)).symm
  refine ⟨c, hcS, hck, c', hc'S, hc'k, fun h => ?_⟩
  have := hrmin p hpE
  rw [h] at hctop
  omega

/-- **Six faces.** A nonempty closed plaquette surface in `ℤ³` has at least six faces. -/
theorem six_le_card (S : Finset Plaq3) (hS : Closed S) (hne : S.Nonempty) : 6 ≤ S.card := by
  classical
  obtain ⟨p0, hp0⟩ := hne
  have hall : ∀ x : Fin 3, ∃ p ∈ S, p.k ≠ x := by
    intro x
    by_cases hx : p0.k = x
    · obtain ⟨c, hcS, hck, -⟩ := caps S hS (x + 1) ⟨p0, hp0, by rw [hx]; exact ne_succ x⟩
      exact ⟨c, hcS, by rw [hck]; exact (ne_succ x).symm⟩
    · exact ⟨p0, hp0, hx⟩
  have htwo : ∀ x : Fin 3, 2 ≤ (S.filter (fun p => p.k = x)).card := by
    intro x
    obtain ⟨c, hcS, hck, c', hc'S, hc'k, hne⟩ := caps S hS x (hall x)
    exact Finset.one_lt_card.mpr ⟨c, Finset.mem_filter.mpr ⟨hcS, hck⟩, c',
      Finset.mem_filter.mpr ⟨hc'S, hc'k⟩, hne⟩
  rw [Finset.card_eq_sum_card_fiberwise (f := fun p => p.k) (t := Finset.univ)
    (fun _ _ => Finset.mem_univ _)]
  rw [Fin.sum_univ_three]
  have h0 := htwo 0; have h1 := htwo 1; have h2 := htwo 2
  omega

open QOU.StandardModel.ColourPlaquetteWeightBridge in
/-- **Order of the cheapest bubble.** A nonempty closed coloured surface with non-singlet channels,
for a channel exponent `κ ≥ m₀` off the singlet, has exponent at least `6 m₀`. With the twist
(`m₀ = 8`) this is `48`. -/
theorem bubble_order_bound (κ : ℕ × ℕ → ℕ) (m₀ : ℕ) (hκ : ∀ c, c ≠ (0, 0) → m₀ ≤ κ c)
    (S : Finset Plaq3) (hS : Closed S) (hne : S.Nonempty) (col : Plaq3 → ℕ × ℕ)
    (hns : ∀ p ∈ S, col p ≠ (0, 0)) : 6 * m₀ ≤ expOf κ S col := by
  have h1 := mul_card_le_expOf κ m₀ hκ S col hns
  have h2 := six_le_card S hS hne
  calc 6 * m₀ ≤ m₀ * S.card := by rw [mul_comm]; exact Nat.mul_le_mul_left m₀ h2
    _ ≤ _ := h1

end QOU.StandardModel.CubicalClosedSurfaceSix
