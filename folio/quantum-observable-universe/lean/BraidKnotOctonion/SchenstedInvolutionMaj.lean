import BraidKnotOctonion.SchenstedInvolutionDiagonal
import BraidKnotOctonion.SumSYTEqInvolution
import BraidKnotOctonion.MajFormula
import BraidKnotOctonion.MajSYTBridge

/-!
# QOU.Mathlib.SchenstedInvolutionMaj — involutions are standard tableaux, with `maj` kept

Stage 3, step 2 of bean `qou-anpu`. This is the combinatorial core of
`prop:binding-period-involution-statistic` (Stanley, *EC2* Cor. 7.13.2 with Lemma 7.23.1):

**`sum_involutions_eq_sum_SYTe`**: for every `F`,

    ∑_{σ ∈ S_n, σ² = 1} F(λ(σ), maj σ) = ∑_{|μ| = n} ∑_{S ∈ SYT(μ)} F(μ, maj S),

where `λ(σ)` is the RSK shape of `σ` and `maj σ = Σ_{σ(k+1) < σ(k)} (k + 1)`.

The proof:

* `σ ↦ Q(σ)` is injective on involutions, because `P(σ) = Q(σ)` there (`rskPair_diag`) and RSK is
  injective (`rskPair_injective`). Both sides have `I(n)` elements (`sum_numSYT_eq_card_involutions`),
  so it is a bijection onto the standard tableaux with `n` cells (`involutionSYTEquiv`).
* `maj σ = maj Q(σ)` (`majPerm_eq_maj`), because RSK preserves descents (`qRow_lt_iff`) and the
  `SYTe` presentation reads rows straight off `Q` (`qRowOf_rowN`).

Taking `F(μ, m) = X^m` gives `∑_{σ² = 1, λ(σ) = μ} X^{maj σ} = fmaj μ`, the maj generating function
whose closed form `X^{n(μ)} [n]_X! / ∏_c [h(c)]_X` is `MajFormula.fmaj_mul_hook`.

## Base ring (§7c)

Pure combinatorics on `ℕ`; the sum is in any additive commutative monoid. Nothing archimedean.

## References

- [stanley1999] Enumerative Combinatorics 2, Cor. 7.13.2, Lemma 7.23.1, Cor. 7.21.5.
-/

namespace Schensted
open _root_.QOU.Mathlib YoungDiagram Finset MajStandardization
open _root_.QOU.Mathlib.MajFormula _root_.QOU.Mathlib.MajSYTBridge

/-! ## Involutions and standard tableaux -/

/-- An involution's RSK shape (with its size) and recording tableau. -/
noncomputable def involutionToSYT (n : ℕ) :
    {σ : Equiv.Perm (Fin n) // σ * σ = 1} →
      Σ μ : {μ : YoungDiagram // μ.cells.card = n}, StandardYoungTableau μ.1 :=
  fun σ => ⟨⟨(rskPair σ.1).1, rskPair_card σ.1⟩, (rskPair σ.1).2.2⟩

/-- A pair with equal components is determined by its shape and second component. -/
theorem sigma_pair_eq_of_diag {X Y : Σ μ : YoungDiagram, StandardYoungTableau μ × StandardYoungTableau μ}
    (hX : X.2.1 = X.2.2) (hY : Y.2.1 = Y.2.2)
    (h : (⟨X.1, X.2.2⟩ : Σ μ : YoungDiagram, StandardYoungTableau μ) = ⟨Y.1, Y.2.2⟩) : X = Y := by
  obtain ⟨μ, A, B⟩ := X
  obtain ⟨ν, C, D⟩ := Y
  simp only at hX hY h
  subst hX hY
  rw [Sigma.mk.inj_iff] at h
  obtain ⟨rfl, h2⟩ := h
  rw [eq_of_heq h2]

theorem involutionToSYT_injective (n : ℕ) : Function.Injective (involutionToSYT n) := by
  intro σ τ h
  apply Subtype.ext
  apply rskPair_injective
  refine sigma_pair_eq_of_diag (rskPair_diag σ.2) (rskPair_diag τ.2) ?_
  exact congrArg (fun Y : Σ μ : {μ : YoungDiagram // μ.cells.card = n}, StandardYoungTableau μ.1 =>
    (⟨Y.1.1, Y.2⟩ : Σ μ : YoungDiagram, StandardYoungTableau μ)) h

theorem involutionToSYT_bijective (n : ℕ) : Function.Bijective (involutionToSYT n) := by
  refine (involutionToSYT_injective n).bijective_of_nat_card_le (le_of_eq ?_)
  rw [Nat.card_sigma, Nat.card_eq_fintype_card, ← QOU.Mass.sum_numSYT_eq_card_involutions]
  refine Finset.sum_congr rfl (fun μ _ => ?_)
  rw [numStandardYoungTableaux_eq_natCard]

/-- **Involutions are standard Young tableaux** (Stanley, *EC2* Cor. 7.13.2): `σ ↦ (λ(σ), Q(σ))`,
with the tableau presented as an ordering of the cells. -/
noncomputable def involutionSYTEquiv (n : ℕ) :
    {σ : Equiv.Perm (Fin n) // σ * σ = 1} ≃
      Σ μ : {μ : YoungDiagram // μ.cells.card = n}, SYTe μ.1 :=
  (Equiv.ofBijective _ (involutionToSYT_bijective n)).trans
    (Equiv.sigmaCongrRight (fun μ => (sytEquiv μ.1).symm))

theorem involutionSYTEquiv_apply (n : ℕ) (σ : {σ : Equiv.Perm (Fin n) // σ * σ = 1}) :
    involutionSYTEquiv n σ =
      ⟨⟨(rskPair σ.1).1, rskPair_card σ.1⟩, ofSYT (rskPair σ.1).2.2⟩ := rfl

/-! ## `maj` -/

/-- The major index of a permutation: `Σ (k + 1)` over the descents `σ(k + 1) < σ(k)`. -/
def majPerm {n : ℕ} (σ : Equiv.Perm (Fin n)) : ℕ :=
  ∑ k ∈ (range n).filter
    (fun k => k + 1 < n ∧ (permWord σ).getD (k + 1) 0 < (permWord σ).getD k 0), (k + 1)

theorem mem_of_getD_eq {l : List ℕ} {j a : ℕ} (h : l.getD j 0 = a) (ha : a ≠ 0) : a ∈ l := by
  rw [List.getD_eq_getElem?_getD] at h
  by_cases hj : j < l.length
  · rw [List.getElem?_eq_getElem hj, Option.getD_some] at h
    exact h ▸ List.getElem_mem hj
  · rw [List.getElem?_eq_none (not_lt.mp hj), Option.getD_none] at h
    exact absurd h.symm ha

/-- **The `SYTe` row of entry `k` is the row of `Q` holding `k`.** -/
theorem qRowOf_rowN {n : ℕ} (σ : Equiv.Perm (Fin n)) {k : ℕ}
    (hk : k < (rskPair σ).1.cells.card) :
    qRowOf (insertWordRec (permWord σ)).2 k = some ((ofSYT (rskPair σ).2.2).rowN k) := by
  set Q := (insertWordRec (permWord σ)).2 with hQ
  set T := (rskPair σ).2.2 with hT
  have hcQ : (content Q).Nodup := by
    rw [hQ, insertWordRec_snd_content, Multiset.coe_nodup]; exact List.nodup_range
  rw [SYTe.rowN_of_lt _ hk]
  set c := (ofSYT T).e.symm ⟨k, hk⟩ with hc
  have hec : (ofSYT T).e c = ⟨k, hk⟩ := by rw [hc, Equiv.apply_symm_apply]
  have hentry : T.entry c.1.1 c.1.2 = k + 1 := by
    have h1 : (eFun T c : ℕ) = k := congrArg Fin.val hec
    have := entry_pos T c
    simp only [eFun] at h1
    omega
  have hTe : T.entry c.1.1 c.1.2 =
      ((shiftT (insertWordRec (wordOfPerm σ)).2).getD c.1.1 []).getD c.1.2 0 := by
    rw [hT]; simp only [rskPair, rskPairWord, entry_cast]; rfl
  rw [hTe, wordOfPerm_eq_map, insertWordRec_snd_map_succ, ← hQ] at hentry
  have hmem : k + 1 ∈ rowAt (shiftT Q) c.1.1 := mem_of_getD_eq hentry (by omega)
  rw [shiftT, rowAt_map _ (by simp), List.mem_map] at hmem
  obtain ⟨a, ha, hak⟩ := hmem
  have : a = k := by omega
  rw [this] at ha
  exact (qRowOf_eq_some_iff Q hcQ k c.1.1).mpr ha

/-- **`maj σ = maj Q(σ)`**: RSK preserves the major index. -/
theorem majPerm_eq_maj {n : ℕ} (σ : Equiv.Perm (Fin n)) :
    majPerm σ = (ofSYT (rskPair σ).2.2).maj := by
  have hcard : (rskPair σ).1.cells.card = n := rskPair_card σ
  unfold majPerm SYTe.maj
  rw [hcard]
  refine Finset.sum_congr (Finset.filter_congr (fun k hk => ?_)) (fun _ _ => rfl)
  rw [Finset.mem_range] at hk
  unfold SYTe.IsDes
  rw [hcard]
  constructor
  · rintro ⟨hk1, hd⟩
    refine ⟨hk1, ?_⟩
    have hlen : k + 1 < (permWord σ).length := by rw [length_permWord]; exact hk1
    obtain ⟨a, b, ha, hb, hab⟩ := qRow_lt_iff (permWord σ) k hlen
    rw [qRowOf_rowN σ (by omega)] at ha
    rw [qRowOf_rowN σ (by omega)] at hb
    simp only [Option.some.injEq] at ha hb
    rw [ha, hb]; exact hab.mpr hd
  · rintro ⟨hk1, hd⟩
    refine ⟨hk1, ?_⟩
    have hlen : k + 1 < (permWord σ).length := by rw [length_permWord]; exact hk1
    obtain ⟨a, b, ha, hb, hab⟩ := qRow_lt_iff (permWord σ) k hlen
    rw [qRowOf_rowN σ (by omega)] at ha
    rw [qRowOf_rowN σ (by omega)] at hb
    simp only [Option.some.injEq] at ha hb
    rw [ha, hb] at hd; exact hab.mp hd

/-! ## The sum -/

/-- **Involutions counted by shape and `maj` are standard tableaux counted by shape and `maj`.** -/
theorem sum_involutions_eq_sum_SYTe {M : Type*} [AddCommMonoid M] (n : ℕ)
    (F : YoungDiagram → ℕ → M) :
    ∑ σ : {σ : Equiv.Perm (Fin n) // σ * σ = 1}, F (rskPair σ.1).1 (majPerm σ.1) =
      ∑ μ : {μ : YoungDiagram // μ.cells.card = n}, ∑ S : SYTe μ.1, F μ.1 S.maj := by
  rw [← Fintype.sum_sigma (fun Y : Σ μ : {μ : YoungDiagram // μ.cells.card = n}, SYTe μ.1 =>
    F Y.1.1 Y.2.maj)]
  refine Fintype.sum_equiv (involutionSYTEquiv n) _ _ (fun σ => ?_)
  rw [involutionSYTEquiv_apply, majPerm_eq_maj]

/-- **The `maj` generating function over involutions, by shape**: `fmaj μ` summed over the shapes. -/
theorem sum_involutions_X_pow_maj (n : ℕ) (G : YoungDiagram → Polynomial ℤ) :
    ∑ σ : {σ : Equiv.Perm (Fin n) // σ * σ = 1}, G (rskPair σ.1).1 * Polynomial.X ^ majPerm σ.1 =
      ∑ μ : {μ : YoungDiagram // μ.cells.card = n}, G μ.1 * fmaj μ.1 := by
  rw [sum_involutions_eq_sum_SYTe n (fun μ m => G μ * Polynomial.X ^ m)]
  refine Finset.sum_congr rfl (fun μ _ => ?_)
  rw [fmaj, Finset.mul_sum]

end Schensted
