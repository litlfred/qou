import MathlibExt.QCommutationWord
import MathlibExt.PairPatternWords
import MathlibExt.TruncatedEdgeProduct

/-!
# The value of a functional on a word of pair pattern

Letters `x (i, ε)` commute up to factors `C ε' ε i j`, and the functional `φ` factors over words with
increasing labels. On a word of pair pattern `V` its value is the product of one factor per pair of
pairs and one covariance per pair (`map_word_pair`).

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2, eqs. (28)–(30) (arXiv:1205.4003v1)
-/

namespace PairPatternWords

open InjectionPairs PairPartitionWeight

/-- The inversion factors of a word of pair pattern `V` multiply to one factor per edge of the pairs
of `V`. The coefficients satisfy `C ⋆ ⋆ = μ`, `C ⋆ 1 = t μ`, `C 1 1 = μ⁻¹` and `C 1 ⋆ = (t μ)⁻¹` below
the diagonal. -/
theorem inversion_prod_eq_edgeProd {k : Type*} [CommRing k] {C : Bool → Bool → ℕ → ℕ → k} {t : k}
    {μ : ℕ → ℕ → k} (r1 : ∀ i j, i < j → C true true i j = μ i j)
    (r2 : ∀ i j, i < j → C true false i j = t * μ i j)
    (r3 : ∀ i j, i < j → C true true i j * C false false i j = 1)
    (r4 : ∀ i j, i < j → C true false i j * C false true i j = 1)
    {m : ℕ} (ε : Fin m → Bool) {V : Equiv.Perm (Fin m)} (hV : IsPairPartition V)
    (g : Opener V ↪ ℕ) (hgood : ∀ w, w < V w → ε w = false ∧ ε (V w) = true) :
    (∏ k, ∏ l, if k < l ∧ g (openerOf hV l) < g (openerOf hV k) then
        C (ε l) (ε k) (g (openerOf hV l)) (g (openerOf hV k)) else 1)
      = edgeProd (edgeFactor V t) g
          (fun e => μ (min (g e.1.1) (g e.1.2)) (max (g e.1.1) (g e.1.2))) := by
  have hpat (l l' : Fin m) : g (openerOf hV l') = g (openerOf hV l) ↔ l' = l ∨ l' = V l := by
    rw [g.injective.eq_iff]; exact openerOf_eq_iff hV l l'
  refine (inversion_prod_eq C r3 r4 hV (fun l => g (openerOf hV l)) ε hpat hgood).trans ?_
  rw [prod_openers_eq_prod_edge V fun w w' => weight C (V w) w' (V w') (g (openerOf hV w))
    (g (openerOf hV w')), edgeProd]
  refine Finset.prod_congr rfl fun e _ => ?_
  rw [openerOf_opener, openerOf_opener]
  have hne : g e.1.1 ≠ g e.1.2 := fun h => e.2.ne (g.injective h)
  unfold weight edgeFactor
  by_cases a1 : V e.1.1.1 < e.1.2.1
  · rw [if_pos a1, if_pos a1]
  rw [if_neg a1, if_neg a1]
  by_cases a2 : V e.1.1.1 < V e.1.2.1
  · rw [if_pos a2, if_pos a2]
    exact r2 _ _ (min_lt_max.2 hne)
  rw [if_neg a2, if_neg a2]
  by_cases a3 : g e.1.1 < g e.1.2
  · rw [if_pos a3, if_pos (by simpa using a3), min_eq_left a3.le, max_eq_right a3.le, r1 _ _ a3,
      r2 _ _ a3]
  · have a4 : g e.1.2 < g e.1.1 := lt_of_le_of_ne (not_lt.1 a3) hne.symm
    rw [if_neg a3, if_neg (by simpa using a3), r2 _ _ a4, mul_left_comm, mul_comm (C _ _ _ _),
      ← r1 _ _ a4, r3 _ _ a4, mul_one]

/-- The value of `φ` on a word of pair pattern `V`: one factor per edge of the pairs of `V`, times one
covariance per pair. The coefficients satisfy `C ⋆ ⋆ = μ`, `C ⋆ 1 = t μ`, `C 1 1 = μ⁻¹` and
`C 1 ⋆ = (t μ)⁻¹` below the diagonal. -/
theorem map_word_pair {k A : Type*} [CommRing k] [Ring A] [Algebra k A] {φ : A →ₗ[k] k}
    {x : ℕ × Bool → A} {C : Bool → Bool → ℕ → ℕ → k} {t : k} {μ : ℕ → ℕ → k}
    (hc : ∀ a p : ℕ × Bool, p.1 < a.1 → x a * x p = C p.2 a.2 p.1 a.1 • (x p * x a)) (h1 : φ 1 = 1)
    (hf : QCommutationWord.Factors φ x)
    (hcov : ∀ i ε ε', φ (x (i, ε) * x (i, ε')) = φ (x (0, ε) * x (0, ε')))
    (h0 : ∀ ε ε', ¬ (ε = false ∧ ε' = true) → φ (x (0, ε) * x (0, ε')) = 0)
    (r1 : ∀ i j, i < j → C true true i j = μ i j)
    (r2 : ∀ i j, i < j → C true false i j = t * μ i j)
    (r3 : ∀ i j, i < j → C true true i j * C false false i j = 1)
    (r4 : ∀ i j, i < j → C true false i j * C false true i j = 1)
    {m : ℕ} (ε : Fin m → Bool) {V : Equiv.Perm (Fin m)} (hV : IsPairPartition V)
    (g : Opener V ↪ ℕ) :
    φ (List.ofFn fun l => x (g (openerOf hV l), ε l)).prod
      = edgeProd (edgeFactor V t) g
          (fun e => μ (min (g e.1.1) (g e.1.2)) (max (g e.1.1) (g e.1.2)))
        * ∏ w ∈ (Finset.univ : Finset (Fin m)).filter (fun w => w < V w),
            φ (x (0, ε w) * x (0, ε (V w))) := by
  have hpat (l l' : Fin m) : g (openerOf hV l') = g (openerOf hV l) ↔ l' = l ∨ l' = V l := by
    rw [g.injective.eq_iff]; exact openerOf_eq_iff hV l l'
  rw [QCommutationWord.map_ofFn_pair hc h1 hf (fun l => (g (openerOf hV l), ε l)) V hV hpat]
  have hK : ∏ w ∈ (Finset.univ : Finset (Fin m)).filter (fun w => w < V w),
      φ (x (g (openerOf hV w), ε w) * x (g (openerOf hV (V w)), ε (V w)))
      = ∏ w ∈ (Finset.univ : Finset (Fin m)).filter (fun w => w < V w),
        φ (x (0, ε w) * x (0, ε (V w))) := by
    refine Finset.prod_congr rfl fun w _ => ?_
    rw [openerOf_partner hV]
    exact hcov _ _ _
  rw [hK]
  by_cases hgood : ∀ w, w < V w → ε w = false ∧ ε (V w) = true
  · rw [inversion_prod_eq_edgeProd r1 r2 r3 r4 ε hV g hgood]
  · push_neg at hgood
    obtain ⟨w, hw, hne⟩ := hgood
    rw [Finset.prod_eq_zero (Finset.mem_filter.2 ⟨Finset.mem_univ w, hw⟩)
      (h0 _ _ fun h => hne h.1 h.2), mul_zero, mul_zero]

end PairPatternWords
