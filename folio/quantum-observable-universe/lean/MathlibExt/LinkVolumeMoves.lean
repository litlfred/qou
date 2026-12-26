import MathlibExt.LinkVolumeClass
import MathlibExt.CrossingChainsMoves

/-!
# The volume class of a closed braid is unchanged by rotation and by the braid relations

`MathlibExt.LinkVolumeClass` attaches a volume class to the closure of each braid word. Here each
representative for a word gives one for the changed word, of norm at most as large:

* `exists_rep_same`: for words that are `SameChain`, so for words of the same braid;
* `exists_rep_rotate`: for `u v` and `v u`, so for conjugate braids;
* `exists_rep_zero`: a word with at most one crossing has the representative `0`.

Both changes can be undone, so the infimum of the norms does not change. The coefficients are in any
linearly ordered commutative ring; no completeness is used.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LinkVolumeClass

open Finsupp MathlibExt.OrbitChains MathlibExt.CrossingChains
open GromovNorm (l1)

variable {R : Type} [CommRing R]

/-- **Transport.** If the meridians of `w'` colour the closed word `w` with the volume chain of `w'`,
representatives for `w` give representatives for `w'`. -/
theorem exists_rep_of_colouring [LinearOrder R] [IsStrictOrderedRing R] {N N' : ℕ} {w w' : Word}
    (hw : Valid N w) {c : ℕ → (mer N' w').Pts} (hc : ∀ k ≤ N, actW (LinkGroup N' w') w c k = c k)
    (h : vol R (LinkGroup N' w') (c 0) (c 0) c w - volChain R N' w' ∈
      bd R (LinkGroup N' w') (mer N' w').Pts 4) {a : C R (mer N w).Pts 4} (ha : IsRep N w a) :
    ∃ b : C R (mer N' w').Pts 4, IsRep N' w' b ∧ l1 b ≤ l1 a := by
  obtain ⟨φ, f, hf, -, hv⟩ := exists_push (R := R) hw hc
  refine ⟨push R f 4 a, ?_, l1_push_le _ _⟩
  have h1 := push_bd f φ hf ha
  rw [map_sub, hv] at h1
  have := Submodule.add_mem _ h1 h
  rwa [sub_add_sub_cancel] at this

/-- Words that are the same have the same volume class. -/
theorem exists_rep_same [LinearOrder R] [IsStrictOrderedRing R] {N : ℕ} {w w' : Word}
    (hw : Valid N w) (h : SameChain R w w') {a : C R (mer N w).Pts 4} (ha : IsRep N w a) :
    ∃ b : C R (mer N w').Pts 4, IsRep N w' b ∧ l1 b ≤ l1 a := by
  obtain ⟨h1, h2⟩ := h (LinkGroup N w') (mer N w').Pts (col N w')
  exact exists_rep_of_colouring hw (c := col N w')
    (fun k hk => by rw [h1]; exact col_closed N w' k hk) (h2 _ _) ha

/-- Rotating a closed word does not change its volume class. -/
theorem exists_rep_rotate [LinearOrder R] [IsStrictOrderedRing R] {N : ℕ} {u v : Word}
    (hu : Valid N u) (hv : Valid N v) {a : C R (mer N (u ++ v)).Pts 4} (ha : IsRep N (u ++ v) a) :
    ∃ b : C R (mer N (v ++ u)).Pts 4, IsRep N (v ++ u) b ∧ l1 b ≤ l1 a := by
  have happ : ∀ {x y : Word}, Valid N x → Valid N y → Valid N (x ++ y) := fun hx hy l hl =>
    (List.mem_append.1 hl).elim (hx l) (hy l)
  set Γ := LinkGroup N (v ++ u)
  set c := col N (v ++ u)
  have h0 : ∀ k ≤ N, actW Γ u (actW Γ v c) k = c k := fun k hk => by
    rw [← actW_append]; exact col_closed N (v ++ u) k hk
  refine exists_rep_of_colouring (happ hu hv) (c := actW Γ v c) (fun k hk => ?_) ?_ ha
  · rw [actW_append]
    exact actW_congr hv h0 k hk
  · have h1 := Z_base (R := R) (happ hv hu) (col_closed N (v ++ u)) (actW Γ v c 0) (actW Γ v c 0)
      (c 0) (c 0)
    have e : ∀ x : C R (mer N (v ++ u)).Pts 4, volChain R N (v ++ u) = x →
        vol R Γ (c 0) (c 0) c (v ++ u) = x := fun x hx => hx
    rw [← e _ rfl]
    convert h1 using 1
    refine congrArg₂ _ ?_ rfl
    show Z R _ _ (u ++ v) = Z R _ c (v ++ u)
    rw [Z_append, Z_append, Z_congr _ hv h0]
    exact add_comm _ _

/-- A closed word with one crossing has the representative `0`: both strands at the crossing have the
same meridian. -/
theorem isRep_zero_of_single {N i : ℕ} (b : Bool) :
    IsRep (R := R) N [(i, b)] 0 ∨ N ≤ i := by
  by_cases hi : N ≤ i
  · exact Or.inr hi
  refine Or.inl ?_
  set c := col N [(i, b)]
  have hc : c i = c (i + 1) := by
    cases b
    · have := col_closed N [(i, false)] (i + 1) (by omega)
      simpa [actW, act] using this
    · have := col_closed N [(i, true)] i (by omega)
      simpa [actW, act] using this.symm
  have hK : ∀ (U : LinkGroup N [(i, b)] → Fin 2 → (mer N [(i, b)]).Pts) g x,
      K R U g x x ∈ rel R (LinkGroup N [(i, b)]) (mer N [(i, b)]).Pts 4 := by
    intro U g x
    have hx : (Colours.μ x : LinkGroup N [(i, b)])⁻¹ • x = x := by
      rw [inv_smul_eq_iff, Colours.μ_fix]
    have hcell : ∀ s : Fin 2 → (mer N [(i, b)]).Pts,
        cell R s x x ∈ rel R (LinkGroup N [(i, b)]) (mer N [(i, b)]).Pts 4 := fun s =>
      single_mem_rel fun h => absurd (h (a₁ := 2) (a₂ := 3) rfl) (by decide)
    rw [K, hx]
    exact Submodule.add_mem _ (Submodule.sub_mem _ (Submodule.sub_mem _ (hcell _) (hcell _))
      (hcell _)) (hcell _)
  have hv : volChain R N [(i, b)] ∈ rel R (LinkGroup N [(i, b)]) (mer N [(i, b)]).Pts 4 := by
    show vol R _ (c 0) (c 0) c [(i, b)] ∈ _
    cases b
    · simp only [vol, Z, Kl, ← hc, Colours.μ_fix, add_zero]
      exact Submodule.neg_mem _ (hK _ _ _)
    · simp only [vol, Z, Kl, ← hc, add_zero, if_true]
      exact hK _ _ _
  rw [IsRep, zero_sub]
  exact Submodule.neg_mem _ (rel_le_bd _ hv)

/-- The word without crossings has the representative `0`. -/
theorem isRep_zero_nil (N : ℕ) : IsRep (R := R) N [] 0 := by
  rw [IsRep, show volChain R N [] = 0 from rfl, sub_self]; exact Submodule.zero_mem _

end MathlibExt.LinkVolumeClass
