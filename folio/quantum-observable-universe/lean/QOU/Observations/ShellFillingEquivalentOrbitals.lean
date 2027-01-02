import QOU.Observations.ShellFillingNecessity

/-!
# Shell filling with equivalent orbitals: one sign per shell

`ShellFillingNecessity` shows that Hund's rule is equivalent to the pairing gap and that aufbau is
equivalent to cost separation. Both hypotheses compare every pair of sites. This file shows how
little is left of them when the orbitals of one shell are equivalent.

* **Pairing gap.** Suppose a symmetry carries each valence orbital to each other one and keeps the
  site costs. Then the pairing gap is one inequality: in one chosen valence orbital, the second
  electron costs more than the first (`pairingGap_iff_one_orbital`).
* **Cost separation.** Suppose the cost of a site depends only on the shell `i` and on the slot:
  `ε i` for the first electron and `ε i + U i` for the second, with `0 ≤ U i`. Then the costs
  separate the shells exactly when `ε i + U i < ε nval` for every occupied inner shell `i`
  (`costSeparation_iff_levels`), and the pairing gap is `0 < U nval` (`pairingGap_iff_levels`).

So with equivalent orbitals Hund's rule holds exactly when the repulsion in the valence shell is
positive, and aufbau holds exactly when the repulsion in each inner shell is smaller than its
distance to the valence level. Neither inequality is proved here for the site costs of the paper.

An ordered commutative ring is enough. No division is used.
-/

set_option autoImplicit false

namespace QOU.Molecular.ShellFillingExchange

section Symmetry

variable {O G R : Type*} [LinearOrder R]

/-- **The pairing gap is one inequality.** Let maps `act g` of the orbitals keep the cost of every
site, and let them carry one valence orbital `o₀` to every valence orbital. Then the pairing gap
holds exactly when the second electron in `o₀` costs more than the first. -/
theorem pairingGap_iff_one_orbital (c : O × Fin 2 → R) (valence : O → Prop) (act : G → O → O)
    (hinv : ∀ g o i, c (act g o, i) = c (o, i)) {o₀ : O} (h₀ : valence o₀)
    (htrans : ∀ o, valence o → ∃ g, act g o₀ = o) :
    PairingGap c valence ↔ c (o₀, 0) < c (o₀, 1) := by
  refine ⟨fun h => h o₀ o₀ h₀ h₀, fun h o o' ho ho' => ?_⟩
  obtain ⟨g, rfl⟩ := htrans o ho
  obtain ⟨g', rfl⟩ := htrans o' ho'
  rwa [hinv, hinv]

end Symmetry

section Levels

variable {O ι R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The site costs of a level `ε` with a repulsion `U`: the first electron in an orbital of shell
`i` costs `ε i`, the second costs `ε i + U i`. -/
def levelCost (shell : O → ι) (ε U : ι → R) : O × Fin 2 → R :=
  fun s => ε (shell s.1) + if s.2 = 1 then U (shell s.1) else 0

/-- **Hund's hypothesis for levels**: the pairing gap in a nonempty valence shell holds exactly
when the repulsion there is positive. -/
theorem pairingGap_iff_levels (shell : O → ι) (ε U : ι → R) {nval : ι} {o₀ : O}
    (h₀ : shell o₀ = nval) :
    PairingGap (levelCost shell ε U) (fun o => shell o = nval) ↔ 0 < U nval := by
  refine ⟨fun h => ?_, fun h o o' ho ho' => ?_⟩
  · have := h o₀ o₀ h₀ h₀
    simpa [levelCost, h₀] using this
  · simpa [levelCost, ho, ho'] using h

/-- **Aufbau's hypothesis for levels**: with a repulsion that is not negative, the costs separate
the shells exactly when the second electron of each inner shell costs less than the first electron
of the valence shell. -/
theorem costSeparation_iff_levels [Preorder ι] (shell : O → ι) (ε U : ι → R) {nval : ι} {o₀ : O}
    (h₀ : shell o₀ = nval) (hU : ∀ i, 0 ≤ U i) :
    CostSeparation (levelCost shell ε U) (fun s : O × Fin 2 => shell s.1) nval ↔
      ∀ o, shell o < nval → ε (shell o) + U (shell o) < ε nval := by
  refine ⟨fun h o ho => ?_, fun h s t hs ht => ?_⟩
  · have := h (o, 1) (o₀, 0) ho h₀
    simpa [levelCost, h₀] using this
  · have h1 : levelCost shell ε U s ≤ ε (shell s.1) + U (shell s.1) := by
      unfold levelCost; split_ifs <;> linarith [hU (shell s.1)]
    have h2 : ε nval ≤ levelCost shell ε U t := by
      simp only at ht
      unfold levelCost; rw [ht]; split_ifs <;> linarith [hU nval]
    exact lt_of_le_of_lt h1 (lt_of_lt_of_le (h s.1 hs) h2)

end Levels

/-- **Hund's rule for equivalent orbitals.** With levels `ε` and repulsions `U`, the rule "no
valence orbital is paired while another is not singly occupied" holds at every optimal filling
exactly when the repulsion in the valence shell is positive. -/
theorem hund_iff_repulsion_pos {O ι R : Type*} [Fintype O] [DecidableEq O] [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] (shell : O → ι) (ε U : ι → R) {nval : ι} {o₀ : O}
    (h₀ : shell o₀ = nval) :
    (∀ (Z : R) (x : O × Fin 2 → R), IsOptimal (levelCost shell ε U) Z x →
      ∀ o, shell o = nval → 0 < x (o, 1) → ∀ o', shell o' = nval → x (o', 0) = 1) ↔
      0 < U nval :=
  (singles_before_pairs_iff_pairingGap (levelCost shell ε U) fun o => shell o = nval).trans
    (pairingGap_iff_levels shell ε U h₀)

/-- **Aufbau for equivalent orbitals.** With levels `ε` and repulsions `U ≥ 0`, every inner shell
is full at every optimal filling that reaches the valence shell exactly when each inner repulsion
is smaller than the distance to the valence level. -/
theorem aufbau_iff_levels {O ι R : Type*} [Fintype O] [DecidableEq O] [Preorder ι] [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] (shell : O → ι) (ε U : ι → R) {nval : ι} {o₀ : O}
    (h₀ : shell o₀ = nval) (hU : ∀ i, 0 ≤ U i) :
    (∀ (Z : R) (x : O × Fin 2 → R), IsOptimal (levelCost shell ε U) Z x →
      ∀ t : O × Fin 2, shell t.1 = nval → 0 < x t →
        ∀ s : O × Fin 2, shell s.1 < nval → x s = 1) ↔
      ∀ o, shell o < nval → ε (shell o) + U (shell o) < ε nval :=
  (inner_full_iff_costSeparation (levelCost shell ε U) (fun s : O × Fin 2 => shell s.1) nval).trans
    (costSeparation_iff_levels shell ε U h₀ hU)

/-- **`prop:shell-filling-equivalent-orbitals`**: both rules together, for levels `ε` and repulsions
`U ≥ 0`, with a valence shell that has an orbital. -/
theorem equivalent_orbitals {O ι R : Type*} [Fintype O] [DecidableEq O] [Preorder ι] [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] (shell : O → ι) (ε U : ι → R) {nval : ι} {o₀ : O}
    (h₀ : shell o₀ = nval) (hU : ∀ i, 0 ≤ U i) :
    ((∀ (Z : R) (x : O × Fin 2 → R), IsOptimal (levelCost shell ε U) Z x →
      ∀ o, shell o = nval → 0 < x (o, 1) → ∀ o', shell o' = nval → x (o', 0) = 1) ↔
      0 < U nval) ∧
    ((∀ (Z : R) (x : O × Fin 2 → R), IsOptimal (levelCost shell ε U) Z x →
      ∀ t : O × Fin 2, shell t.1 = nval → 0 < x t →
        ∀ s : O × Fin 2, shell s.1 < nval → x s = 1) ↔
      ∀ o, shell o < nval → ε (shell o) + U (shell o) < ε nval) :=
  ⟨hund_iff_repulsion_pos shell ε U h₀, aufbau_iff_levels shell ε U h₀ hU⟩

end QOU.Molecular.ShellFillingExchange
