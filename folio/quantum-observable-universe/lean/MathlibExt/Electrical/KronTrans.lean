import MathlibExt.Electrical.Kron

/-!
# Kron reduction is transitive

* `connected_of_liouville`: for a finite network, the Liouville property implies connectedness
  (the indicator of a component is harmonic), so the two are equivalent
  (`liouville_of_connected`).
* `kron_connected`: the Kron reduction of a connected network is connected, so it can be reduced
  again.
* `kron_trans`: **reducing onto `S` and then onto `S' ⊆ S` is the same as reducing onto `S'`
  directly.** The harmonic extension from `S'` in the reduced network is the restriction of the
  harmonic extension from `S'` in the whole network.

This is what makes a tower of Kron reductions an inverse system of networks (not only of
effective resistances), and what lets a refinement step that inserts many new vertices be undone
one vertex at a time.
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

namespace Network

variable (N : Network V K)

private theorem exists_closed_component (x : V) :
    ∃ T : Finset V, x ∈ T ∧ (∀ z ∈ T, Relation.ReflTransGen N.Adj x z) ∧
      ∀ z ∈ T, ∀ w, N.Adj z w → w ∈ T := by
  suffices ∀ (n : ℕ) (S : Finset V), Fintype.card V - #S ≤ n → x ∈ S →
      (∀ z ∈ S, Relation.ReflTransGen N.Adj x z) →
      ∃ T : Finset V, x ∈ T ∧ (∀ z ∈ T, Relation.ReflTransGen N.Adj x z) ∧
        ∀ z ∈ T, ∀ w, N.Adj z w → w ∈ T by
    exact this (Fintype.card V) {x} (Nat.sub_le _ _) (mem_singleton_self x)
      (fun z hz => by rw [mem_singleton.mp hz])
  intro n
  induction n with
  | zero =>
    intro S h0 hx hreach
    have hcard : #S = Fintype.card V :=
      le_antisymm (card_le_univ S) (Nat.sub_eq_zero_iff_le.mp (Nat.le_zero.mp h0))
    have huniv : S = univ := eq_univ_of_card S hcard
    exact ⟨S, hx, hreach, fun _ _ w _ => huniv ▸ mem_univ w⟩
  | succ n ih =>
    intro S hn hx hreach
    let S' : Finset V := S ∪ univ.filter (fun w => ∃ z ∈ S, 0 < N.c z w)
    by_cases hsub : S' ⊆ S
    · refine ⟨S, hx, hreach, fun z hz w hzw => hsub (mem_union_right _ ?_)⟩
      exact mem_filter.mpr ⟨mem_univ w, z, hz, hzw⟩
    · have hlt : #S < #S' := card_lt_card ⟨subset_union_left, hsub⟩
      have hle : #S ≤ Fintype.card V := card_le_univ S
      refine ih S' (by omega) (mem_union_left _ hx) ?_
      intro w hw
      rcases mem_union.mp hw with hwS | hwF
      · exact hreach w hwS
      · obtain ⟨_, z, hz, hzw⟩ := mem_filter.mp hwF
        exact (hreach z hz).tail hzw

/-- **Liouville implies connected.** The indicator of the set reachable from `x` is harmonic. -/
theorem connected_of_liouville (hL : N.Liouville) : N.Connected := by
  intro x y
  obtain ⟨T, hxT, hreach, hclosed⟩ := N.exists_closed_component x
  set C : V → K := fun z => if z ∈ T then 1 else 0
  have hC : N.lap C = 0 := by
    funext z
    refine sum_eq_zero fun w _ => ?_
    rcases (N.nonneg z w).lt_or_eq with hpos | hzero
    · by_cases hz : z ∈ T
      · have hw : w ∈ T := hclosed z hz w hpos
        simp [C, hz, hw]
      · have hw : w ∉ T := fun hw =>
          hz (hclosed w hw z (show N.Adj w z by unfold Adj; rwa [N.symm]))
        simp [C, hz, hw]
    · rw [← hzero, zero_mul]
  have := hL C hC x y
  have hyT : y ∈ T := by
    by_contra hy
    simp [C, hxT, hy] at this
  exact hreach y hyT

variable (hL : N.Liouville) {S : Finset V} (hS : S.Nonempty) (hN : N.Connected)

theorem kron_connected : (N.kron hL hS hN).Connected :=
  connected_of_liouville _ (N.kron_liouville hL hS hN)

/-- Restriction to `S` of a function harmonic off `S` is undone by harmonic extension. -/
theorem hext_restrict {ψ : V → K} (hψ : N.HarmonicOff S ψ) :
    N.hext hL hS (fun x => if h : x ∈ S then (fun y : S => ψ y) ⟨x, h⟩ else 0) = ψ :=
  N.hext_unique hL hS (fun x hx => by simp [hx]) hψ

/-- The reduced Laplacian of a restriction is the Laplacian of the function. -/
theorem kron_lap_restrict {ψ : V → K} (hψ : N.HarmonicOff S ψ) (a : S) :
    (N.kron hL hS hN).lap (fun y : S => ψ y) a = N.lap ψ a := by
  rw [N.kron_lap hL hS hN, N.hext_restrict hL hS hψ]

/-- **Kron reduction is transitive.** -/
theorem kron_trans {S' : Finset S} (hS' : S'.Nonempty) (a b : S') :
    ((N.kron hL hS hN).kron (N.kron_liouville hL hS hN) hS' (N.kron_connected hL hS hN)).c a b
      = (N.kron hL (hS'.map (f := Function.Embedding.subtype _)) hN).c
          ⟨a.1.1, mem_map_of_mem _ a.2⟩ ⟨b.1.1, mem_map_of_mem _ b.2⟩ := by
  set M := N.kron hL hS hN
  set T : Finset V := S'.map (Function.Embedding.subtype _)
  have hT : T.Nonempty := hS'.map
  have memT : ∀ x : S, (x : V) ∈ T ↔ x ∈ S' := by
    intro x; simp [T]
  have hTS : ∀ y : V, y ∉ S → y ∉ T := by
    intro y hy hyT; obtain ⟨x, _, rfl⟩ := mem_map.1 hyT; exact hy x.2
  set b' : T := ⟨b.1.1, mem_map_of_mem _ b.2⟩
  set ψ : V → K := N.ebasis hL hT b'
  have hψ : N.HarmonicOff T ψ := N.hext_harm hL hT _
  have hψS : N.HarmonicOff S ψ := fun y hy => hψ y (hTS y hy)
  have hM : M.ebasis (N.kron_liouville hL hS hN) hS' b = fun y : S => ψ y := by
    refine M.hext_unique _ hS' (fun x hx => ?_) (fun x hx => ?_)
    · have hxT : (x : V) ∈ T := (memT x).2 hx
      simp only [ψ, ebasis]
      rw [N.hext_eq hL hT _ _ hxT]
      simp only [delta, b']
      by_cases h : x = b.1
      · subst h; simp
      · rw [if_neg h, if_neg]; intro h'; exact h (Subtype.ext h')
    · rw [N.kron_lap_restrict hL hS hN hψS]
      exact hψ x ((memT x).not.2 hx)
  change M.kronC _ hS' a b = N.kronC hL hT _ _
  unfold kronC
  by_cases hab : a = b
  · subst hab; simp [b']
  · have hab' : (⟨a.1.1, mem_map_of_mem _ a.2⟩ : T) ≠ b' := by
      intro h; apply hab
      have h1 := congrArg (fun t : T => (t : V)) h
      exact Subtype.ext (Subtype.ext h1)
    rw [if_neg hab, if_neg hab', hM, N.kron_lap_restrict hL hS hN hψS]

end Network

end MathlibExt.Electrical
