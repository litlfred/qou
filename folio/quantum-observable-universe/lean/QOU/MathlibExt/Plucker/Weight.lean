import QOU.MathlibExt.Plucker.Places
import QOU.MathlibExt.Plucker.Wronskian
import QOU.MathlibExt.FunctionFieldGenus.Weierstrass
import QOU.MathlibExt.CurveZeta.RiemannRochGeneral

/-!
# The weight of a place is the order of the Wronskian

Let `k` be algebraically closed of characteristic `0`, `F / k(x)` a function field of genus `g`,
`W` a canonical divisor (`ℓ(W) = g`, Riemann–Roch), `D` the derivation `d/dx`, and `b` a basis of
`L(W)`. At every place `p`, with `π` a uniformizer,

`weight(p) = ord_p W_D(b) - (g choose 2) ord_p (dπ/dx) + g W(p)`  (`weight_eq`).

* `mem_L_sub_pointDiv`: `L(W - s p)` is the part of `L(W)` of order `≥ s - W(p)` at `p`.
* `gap_iff_exists`: `n ≥ 1` is a gap at `p` exactly when `L(W)` has an element of order
  `n - 1 - W(p)` at `p` (Riemann–Roch).
* `sum_gaps_eq`: for a basis of `L(W)` adapted to `p` (pairwise different orders), the gaps are
  the numbers `ord_p f_j + W(p) + 1`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain Finset

namespace RiemannRoch

theorem card_mul_succ_le_two_mul_sum : ∀ (T : Finset ℕ), 0 ∉ T →
    T.card * (T.card + 1) ≤ 2 * ∑ n ∈ T, n := by
  intro T
  induction T using Finset.induction_on_max with
  | empty => simp
  | insert a s hlt ih =>
    intro h0
    have ha : a ∉ s := fun h => lt_irrefl a (hlt a h)
    have h0s : 0 ∉ s := fun h => h0 (mem_insert_of_mem h)
    have ha0 : a ≠ 0 := fun h => h0 (h ▸ mem_insert_self a s)
    have hcard : s.card + 1 ≤ a := by
      have : s ⊆ (Finset.Icc 1 (a - 1)) := fun x hx => by
        have := hlt x hx
        have : x ≠ 0 := fun h => h0s (h ▸ hx)
        rw [Finset.mem_Icc]; omega
      have := Finset.card_le_card this
      rw [Nat.card_Icc] at this
      omega
    rw [card_insert_of_notMem ha, sum_insert ha]
    have := ih h0s
    nlinarith

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

theorem Plucker.dcoeff_sub (D D' : Divisor (chart₁ k F) (chart₂ k F)) (q : Place (chart₁ k F) (chart₂ k F)) :
    dcoeff (D - D') q = dcoeff D q - dcoeff D' q := by
  rcases q with v | v <;> rfl

theorem dcoeff_pointDiv (p q : Place (chart₁ k F) (chart₂ k F)) (n : ℤ) :
    dcoeff (pointDiv k F p n) q = Finsupp.single p n q := dcoeff_divEquiv _ q

theorem mem_L_sub_pointDiv (W : Divisor (chart₁ k F) (chart₂ k F))
    (p : Place (chart₁ k F) (chart₂ k F)) (s : ℕ) {f : F} (hf : f ≠ 0) :
    f ∈ L k F (W - pointDiv k F p s) ↔ f ∈ L k F W ∧ (s : ℤ) - dcoeff W p ≤ pord p f := by
  rw [mem_L_iff_pord hf, mem_L_iff_pord hf]
  simp only [Plucker.dcoeff_sub, dcoeff_pointDiv]
  constructor
  · intro h
    refine ⟨fun q => ?_, ?_⟩
    · have := h q
      by_cases hq : q = p
      · subst hq; rw [Finsupp.single_eq_same] at this; omega
      · rw [Finsupp.single_eq_of_ne hq] at this; omega
    · have := h p
      rw [Finsupp.single_eq_same] at this; omega
  · rintro ⟨h1, h2⟩ q
    by_cases hq : q = p
    · subst hq; rw [Finsupp.single_eq_same]; omega
    · rw [Finsupp.single_eq_of_ne hq]; have := h1 q; omega

theorem sub_pointDiv_le (W : Divisor (chart₁ k F) (chart₂ k F))
    (p : Place (chart₁ k F) (chart₂ k F)) (m : ℕ) :
    L k F (W - pointDiv k F p ((m + 1 : ℕ) : ℤ)) ≤ L k F (W - pointDiv k F p (m : ℤ)) := by
  refine L_mono ?_
  have h := pointDiv_mono (k := k) (F := F) p (show (m : ℤ) ≤ ((m + 1 : ℕ) : ℤ) by push_cast; omega)
  exact ⟨sub_le_sub_left h.1 W.1, sub_le_sub_left h.2 W.2⟩

/-- **A step of `L(W - m p)` is an order attained in `L(W)`.** -/
theorem finrank_ne_iff (W : Divisor (chart₁ k F) (chart₂ k F))
    (p : Place (chart₁ k F) (chart₂ k F)) (m : ℕ) :
    Module.finrank k (L k F (W - pointDiv k F p (m : ℤ))) ≠
        Module.finrank k (L k F (W - pointDiv k F p ((m + 1 : ℕ) : ℤ))) ↔
      ∃ f ∈ L k F W, f ≠ 0 ∧ pord p f = m - dcoeff W p := by
  have hle := sub_pointDiv_le W p m
  haveI : FiniteDimensional k (L k F (W - pointDiv k F p (m : ℤ))) := (riemann k F _).1
  constructor
  · intro hne
    by_contra hno
    push_neg at hno
    apply hne
    have heq : L k F (W - pointDiv k F p (m : ℤ)) = L k F (W - pointDiv k F p ((m + 1 : ℕ) : ℤ)) := by
      refine le_antisymm (fun f hf => ?_) hle
      by_cases hf0 : f = 0
      · rw [hf0]; exact Submodule.zero_mem _
      rw [mem_L_sub_pointDiv W p m hf0] at hf
      rw [mem_L_sub_pointDiv W p (m + 1) hf0]
      refine ⟨hf.1, ?_⟩
      have := hno f hf.1 hf0
      push_cast
      omega
    rw [heq]
  · rintro ⟨f, hfW, hf0, hford⟩
    have hlt : L k F (W - pointDiv k F p ((m + 1 : ℕ) : ℤ)) < L k F (W - pointDiv k F p (m : ℤ)) := by
      refine lt_of_le_of_ne hle fun heq => ?_
      have h1 : f ∈ L k F (W - pointDiv k F p (m : ℤ)) :=
        (mem_L_sub_pointDiv W p m hf0).2 ⟨hfW, by omega⟩
      rw [← heq, mem_L_sub_pointDiv W p (m + 1) hf0] at h1
      have := h1.2
      push_cast at this
      omega
    exact (Submodule.finrank_lt_finrank_of_lt hlt).ne'

variable (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F))
  {W : Divisor (chart₁ k F) (chart₂ k F)}
  (hRR : ∀ D : Divisor (chart₁ k F) (chart₂ k F),
    (Module.finrank k (L k F D) : ℤ) - Module.finrank k (L k F (W - D)) = deg k D + 1 - genus k F)
  {p : Place (chart₁ k F) (chart₂ k F)} (hp : placeDeg k (chart₁ k F) (chart₂ k F) p = 1)

include hk hRR hp in
/-- **The gaps are the orders of `L(W)`, shifted.** -/
theorem gap_iff_exists (m : ℕ) :
    Module.finrank k (L k F (pointDiv k F p ((m + 1 : ℕ) : ℤ))) =
        Module.finrank k (L k F (pointDiv k F p (((m + 1 - 1 : ℕ)) : ℤ))) ↔
      ∃ f ∈ L k F W, f ≠ 0 ∧ pord p f = m - dcoeff W p := by
  rw [← finrank_ne_iff W p m, Nat.add_sub_cancel]
  have h1 := hRR (pointDiv k F p ((m + 1 : ℕ) : ℤ))
  have h2 := hRR (pointDiv k F p (m : ℤ))
  rw [deg_pointDiv, hp] at h1 h2
  have h3 := finrank_L_pointDiv_le_succ (k := k) (F := F) (p := p) (m : ℤ)
  haveI : FiniteDimensional k (L k F (W - pointDiv k F p (m : ℤ))) := (riemann k F _).1
  have h4 := Submodule.finrank_mono (sub_pointDiv_le W p m)
  have h3' : Module.finrank k (L k F (pointDiv k F p (m : ℤ))) ≤
      Module.finrank k (L k F (pointDiv k F p ((m + 1 : ℕ) : ℤ))) := by
    push_cast; exact h3
  push_cast at h1 h2 h4 ⊢
  omega

include hk hRR hp in
/-- **The weight from an adapted basis.** If `f` is a basis of `L(W)` of pairwise different
orders at `p` exhausting the orders of `L(W)`, then
`weight(p) = Σ ord_p f_j - (g choose 2) + g W(p)`. -/
theorem weight_eq_sum (hW : deg k W = 2 * genus k F - 2)
    (f : Fin (genus k F) → F) (hfW : ∀ j, f j ∈ L k F W) (hf0 : ∀ j, f j ≠ 0)
    (hd : ∀ i j, i ≠ j → pord p (f i) ≠ pord p (f j))
    (hcov : ∀ v ∈ L k F W, v ≠ 0 → ∃ j, pord p v = pord p (f j)) :
    (weierstrassWeight k F p : ℤ) =
      ∑ j, pord p (f j) - (genus k F).choose 2 + genus k F * dcoeff W p := by
  set gap : ℕ → Prop := fun n => Module.finrank k (L k F (pointDiv k F p n)) =
    Module.finrank k (L k F (pointDiv k F p ((n - 1 : ℕ) : ℤ)))
  set G := (Finset.Icc 1 (2 * (genus k F) - 1)).filter gap with hG
  have hlow : ∀ j, 0 ≤ pord p (f j) + dcoeff W p := fun j => by
    have := (mem_L_iff_pord (hf0 j)).1 (hfW j) p; omega
  have hup : ∀ j, pord p (f j) + dcoeff W p ≤ 2 * (genus k F) - 2 := by
    intro j
    by_contra hlt
    push_neg at hlt
    set s := (pord p (f j) + dcoeff W p).toNat
    have hs : (s : ℤ) = pord p (f j) + dcoeff W p := Int.toNat_of_nonneg (hlow j)
    have hmem : f j ∈ L k F (W - pointDiv k F p s) :=
      (mem_L_sub_pointDiv W p s (hf0 j)).2 ⟨hfW j, by omega⟩
    have hbot : L k F (W - pointDiv k F p s) = ⊥ := by
      refine L_eq_bot_of_deg_neg _ (riemann k F) ?_
      rw [sub_eq_add_neg, deg_add, deg_neg, deg_pointDiv, hp, hW]
      push_cast; omega
    rw [hbot, Submodule.mem_bot] at hmem
    exact hf0 j hmem
  have hsum : (∑ n ∈ G, (n : ℤ)) = ∑ j, (pord p (f j) + dcoeff W p + 1) := by
    symm
    refine Finset.sum_bij (fun j _ => (pord p (f j) + dcoeff W p + 1).toNat) ?_ ?_ ?_ ?_
    · intro j _
      show (pord p (f j) + dcoeff W p + 1).toNat ∈ G
      have h1 := hlow j
      have h2 := hup j
      obtain ⟨m, hm⟩ : ∃ m : ℕ, (pord p (f j) + dcoeff W p + 1).toNat = m + 1 :=
        ⟨(pord p (f j) + dcoeff W p).toNat, by omega⟩
      rw [hm, hG, Finset.mem_filter, Finset.mem_Icc]
      refine ⟨⟨by omega, by omega⟩, ?_⟩
      simp only [gap]
      refine (gap_iff_exists hk hRR hp m).2 ⟨f j, hfW j, hf0 j, ?_⟩
      omega
    · intro i _ j _ hij
      beta_reduce at hij
      by_contra hne
      have := hd i j hne
      have h1 := hlow i
      have h2 := hlow j
      omega
    · intro n hn
      rw [hG, Finset.mem_filter, Finset.mem_Icc] at hn
      obtain ⟨m, rfl⟩ : ∃ m : ℕ, n = m + 1 := ⟨n - 1, by omega⟩
      obtain ⟨v, hvW, hv0, hv⟩ := (gap_iff_exists hk hRR hp m).1 hn.2
      obtain ⟨j, hj⟩ := hcov v hvW hv0
      exact ⟨j, Finset.mem_univ _, by beta_reduce; omega⟩
    · intro j _
      beta_reduce
      have := hlow j
      omega
  have hcardG : G.card = (genus k F) := card_gaps hk hp
  have h0G : 0 ∉ G := fun h => by
    rw [hG, Finset.mem_filter, Finset.mem_Icc] at h; omega
  have hbound := card_mul_succ_le_two_mul_sum G h0G
  rw [hcardG] at hbound
  have hfilter : (∑ n ∈ Finset.Icc 1 (2 * (genus k F) - 1), if gap n then n else 0) = ∑ n ∈ G, n := by
    rw [hG, Finset.sum_filter]
  have hw : weierstrassWeight k F p = (∑ n ∈ G, n) - (genus k F) * ((genus k F) + 1) / 2 := by
    rw [← hfilter]; rfl
  have hc : (genus k F) * ((genus k F) + 1) / 2 = (genus k F).choose 2 + genus k F := by
    have e1 : ((genus k F) + 1).choose 2 = (genus k F).choose 2 + genus k F := by
      rw [Nat.choose_succ_succ, Nat.choose_one_right, add_comm]
    rw [← e1, Nat.choose_two_right, Nat.add_sub_cancel, mul_comm]
  have hle : (genus k F) * ((genus k F) + 1) / 2 ≤ ∑ n ∈ G, n := by omega
  rw [hw, Nat.cast_sub hle, hc]
  push_cast
  rw [hsum, Finset.sum_add_distrib, Finset.sum_add_distrib]
  simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one]
  ring

include hk hRR hp in
/-- **The weight of a place is the order of the Wronskian**, corrected by the order of `dπ/dx`
and by `W`: for a basis `b` of `L(W)` and a uniformizer `π` at `p`,
`weight(p) = ord_p W_D(b) - (g choose 2) ord_p (dπ/dx) + g W(p)`. -/
theorem weight_eq [IsAlgClosed k] [CharZero k] {D : Derivation k F F} (hD : IsDx D)
    (hW : deg k W = 2 * genus k F - 2) (hWg : Module.finrank k (L k F W) = genus k F)
    (B : Module.Basis (Fin (genus k F)) k (L k F W)) {π : F} (hπ : pord p π = 1) :
    wronskian D (fun j => (B j : F)) ≠ 0 ∧
      (weierstrassWeight k F p : ℤ) = pord p (wronskian D (fun j => (B j : F))) -
        (genus k F).choose 2 * pord p (D π) + genus k F * dcoeff W p := by
  have h := isNormVal_pord p
  haveI : FiniteDimensional k (L k F W) := (riemann k F W).1
  obtain ⟨f, -, hfW, hf0, hd, hcov⟩ := h.exists_adapted (trivialOn_pord p) (residueIs_pord p)
    (genus k F) (L k F W) inferInstance hWg
    ⟨-dcoeff W p, fun v hv hv0 => (mem_L_iff_pord hv0).1 hv p⟩
  have hDπ : D π ≠ 0 := hD.deriv_unif_ne_zero p hπ
  set E : Derivation k F F := (D π)⁻¹ • D
  have hE : ∀ t : F, t ≠ 0 → pord p t ≠ 0 → E t ≠ 0 ∧ pord p (E t) = pord p t - 1 := by
    intro t ht hne
    obtain ⟨h1, h2⟩ := hD.ord_deriv p hπ ht hne
    have e : E t = (D π)⁻¹ * D t := by simp only [E, Derivation.smul_apply, smul_eq_mul]
    refine ⟨by rw [e]; exact mul_ne_zero (inv_ne_zero hDπ) h1, ?_⟩
    rw [e, h.mul _ _ (inv_ne_zero hDπ) h1, h.inv hDπ, h2]; ring
  obtain ⟨hWf0, hWf⟩ := ord_wronskian h E hE (genus k F) f hf0 hd
  have hDE : D = (D π) • E := by
    ext y; simp only [E, Derivation.smul_apply, smul_eq_mul, ← mul_assoc, mul_inv_cancel₀ hDπ,
      one_mul]
  have h1 : wronskian D f = (D π) ^ (genus k F).choose 2 * wronskian E f := by
    conv_lhs => rw [hDE]
    exact wronskian_smul E (D π) f
  set M : Fin (genus k F) → Fin (genus k F) → k := fun j l => B.repr ⟨f j, hfW j⟩ l
  set d := (Pi.basisFun k (Fin (genus k F))).det M
  have hfM : f = fun j => ∑ l, M j l • (B l : F) := by
    funext j
    have := B.sum_repr ⟨f j, hfW j⟩
    have := congrArg (fun v : L k F W => (v : F)) this
    simp only [Submodule.coe_sum, Submodule.coe_smul] at this
    exact this.symm
  have h2 : wronskian D f = wronskian D (fun j => (B j : F)) * algebraMap k F d := by
    rw [hfM, wronskian_linearCombination]
  have hWD : wronskian D f ≠ 0 := by rw [h1]; exact mul_ne_zero (pow_ne_zero _ hDπ) hWf0
  have hb0 : wronskian D (fun j => (B j : F)) ≠ 0 := fun h0 => hWD (by rw [h2, h0, zero_mul])
  have hdet : algebraMap k F d ≠ 0 := fun h0 => hWD (by rw [h2, h0, mul_zero])
  have hdet' : d ≠ 0 := fun h0 => hdet (by rw [h0, map_zero])
  refine ⟨hb0, ?_⟩
  have h3 := congrArg (pord p) h2
  rw [h.mul _ _ hb0 hdet, trivialOn_pord p _ hdet', add_zero, h1,
    h.mul _ _ (pow_ne_zero _ hDπ) hWf0, h.pow hDπ, hWf] at h3
  rw [weight_eq_sum hk hRR hp hW f hfW hf0 hd hcov]
  linarith

end RiemannRoch
