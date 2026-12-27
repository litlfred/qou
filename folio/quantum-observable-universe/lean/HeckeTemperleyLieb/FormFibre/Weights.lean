/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import HeckeTemperleyLieb.TLRectFibreFunctor

/-!
# The weight of a planar diagram for a bilinear form

Let `E X : ι → ι → K` be a form and a coform on a finite set of letters over a commutative ring, with the two snake identities
`∑ a, E u a * X a b = δ_{ub}` and `∑ b, X a b * E b w = δ_{aw}`. A planar diagram gets a weight for each labelling of its boundary:
the product of `E` over the caps, of `X` over the cups, and of the Kronecker delta over the through strands. Stacking a generator
under a diagram contracts the weights (`Wt_swap`), and a closed loop gives `∑ a b, X a b * E a b` (`Wt_loop`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.HeckeTemperleyLieb.FormFibre

open RTL RTL.Assoc TLRect TLRectFibre

universe u

variable {K : Type u} [CommRing K] {ι : Type} [Fintype ι] [DecidableEq ι] [Inhabited ι] (E X : ι → ι → K)

/-- The weight of the arc `(a, b)`, `a < b`, of a diagram with `n` bottom points, when the
boundary positions carry the labels `σ`: the cap form `E` on two bottom points, the cup tensor
`X` on two top points (read in the order of the top indices, which is the reverse of the
position order), and the Kronecker delta on a through strand. -/
noncomputable def arcW (n : ℕ) (σ : ℕ → ι) (a b : ℕ) : K :=
  if b < n then E (σ a) (σ b) else if n ≤ a then X (σ b) (σ a)
  else if σ a = σ b then 1 else 0

/-- The weight of a matching `π` of the positions `[0, T)`: the product of the arc weights, each
arc counted at its first end. -/
noncomputable def Wt (T n : ℕ) (π : ℕ → ℕ) (σ : ℕ → ι) : K :=
  ∏ p ∈ Finset.range T, if p < π p then arcW E X n σ p (π p) else 1


/-- The letter at position `k` of a word. -/
def wordAt {m : ℕ} (x : Fin m → ι) (k : ℕ) : ι := if h : k < m then x ⟨k, h⟩ else default

/-- The labels of the boundary positions of a diagram `n → m` given a top word `x` and a bottom
word `y`: bottom point `p` at position `p`, top point `j` at position `n + m − 1 − j`. -/
def lab {n m : ℕ} (x : Fin m → ι) (y : Fin n → ι) (p : ℕ) : ι :=
  if p < n then wordAt y p else wordAt x (n + m - 1 - p)

/-- The weight of a diagram at a top word `x` and a bottom word `y`. -/
noncomputable def wt {n m : ℕ} (d : TLDiagram n m) (x : Fin m → ι) (y : Fin n → ι) : K := Wt E X (n + m) n (partner d.w) (lab x y)

theorem rho_eq_Wt {n m : ℕ} (d : TLDiagram n m) (x : Fin m → ι) (y : Fin n → ι) :
    wt E X d x y = Wt E X (n + m) n (partner d.w) (lab x y) := rfl

/-- `Wt` reads `π` only on `[0, T)`. -/
theorem Wt_congr {T n : ℕ} {π π' : ℕ → ℕ} (h : ∀ p < T, π p = π' p)
    (σ : ℕ → ι) : Wt E X T n π σ = Wt E X T n π' σ := by
  unfold Wt
  refine Finset.prod_congr rfl fun p hp => ?_
  rw [h p (Finset.mem_range.mp hp)]

/-! ## Stacking a generator `Uᵢ` under a diagram, on weights -/

/-- The labels `σ` with the values at positions `i`, `i + 1` replaced by `a`, `b`. -/
def upd (σ : ℕ → ι) (i : ℕ) (a b : ι) (p : ℕ) : ι :=
  if p = i then a else if p = i + 1 then b else σ p

noncomputable def Gw (n : ℕ) (σ : ℕ → ι) (p r : ℕ) : K :=
  if p < r then arcW E X n σ p r else arcW E X n σ r p

/-- The factor of `Wt` at position `p`. -/
noncomputable def Fw (n : ℕ) (π : ℕ → ℕ) (σ : ℕ → ι) (p : ℕ) : K :=
  if p < π p then arcW E X n σ p (π p) else 1

theorem Wt_eq (T n : ℕ) (π : ℕ → ℕ) (σ : ℕ → ι) :
    Wt E X T n π σ = ∏ p ∈ Finset.range T, Fw E X n π σ p := rfl

/-- An arc counted from both ends is its symmetric weight. -/
theorem Fw_pair (n : ℕ) (π : ℕ → ℕ) (σ : ℕ → ι) {p r : ℕ} (hpr : p ≠ r)
    (h1 : π p = r) (h2 : π r = p) : Fw E X n π σ p * Fw E X n π σ r = Gw E X n σ p r := by
  unfold Fw Gw; rw [h1, h2]
  rcases Nat.lt_or_gt_of_ne hpr with h | h
  · rw [if_pos h, if_neg (by omega), if_pos h, mul_one]
  · rw [if_neg (by omega), if_pos h, if_neg (by omega), one_mul]

theorem arcW_upd (n : ℕ) (σ : ℕ → ι) (i : ℕ) (a b : ι) {p r : ℕ}
    (hp : p ≠ i ∧ p ≠ i + 1) (hr : r ≠ i ∧ r ≠ i + 1) :
    arcW E X n (upd σ i a b) p r = arcW E X n σ p r := by
  unfold arcW upd; simp only [if_neg hp.1, if_neg hp.2, if_neg hr.1, if_neg hr.2]


theorem contract (h1 : ∀ u b, ∑ a, E u a * X a b = if u = b then 1 else 0) (h2 : ∀ a w, ∑ b, X a b * E b w = if a = w then 1 else 0)
    {n i α β : ℕ} (σ : ℕ → ι) (hin : i + 1 < n)
    (hα1 : α ≠ i) (hα2 : α ≠ i + 1) (hβ1 : β ≠ i) (hβ2 : β ≠ i + 1)
    (hP1 : α < i → β < α ∨ i + 1 < β) (hP2 : i + 1 < α → i + 1 < β ∧ β < α) :
    ∑ a, ∑ b, X a b * (Gw E X n (upd σ i a b) i α * Gw E X n (upd σ i a b) (i + 1) β) = Gw E X n σ α β := by
  have k1 : ∀ (u : ι) (g : ι → K), ∑ a, ∑ b, X a b * (E u a * g b) = g u := fun u g => by
    rw [Finset.sum_comm]
    calc ∑ b, ∑ a, X a b * (E u a * g b) = ∑ b, (∑ a, E u a * X a b) * g b :=
          Finset.sum_congr rfl fun b _ => by rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun a _ => by ring
      _ = g u := by simp [h1]
  have k2 : ∀ (w : ι) (g : ι → K), ∑ a, ∑ b, X a b * (g a * E b w) = g w := fun w g => by
    calc ∑ a, ∑ b, X a b * (g a * E b w) = ∑ a, (∑ b, X a b * E b w) * g a :=
          Finset.sum_congr rfl fun a _ => by rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun b _ => by ring
      _ = g w := by simp [h2]
  rcases Nat.lt_or_gt_of_ne hα1 with hα | hα
  · rcases hP1 hα with hβ | hβ
    · simp (disch := omega) only [Gw, arcW, upd, if_pos, if_neg, ↓reduceIte]
      exact k1 _ _
    · by_cases hβn : β < n
      · simp (disch := omega) only [Gw, arcW, upd, if_pos, if_neg, ↓reduceIte]
        exact k1 _ _
      · simp (disch := omega) only [Gw, arcW, upd, if_pos, if_neg, ↓reduceIte]
        exact k1 _ fun b => if b = σ β then 1 else 0
  · obtain ⟨hβ, hβα⟩ := hP2 (by omega)
    by_cases hαn : α < n
    · simp (disch := omega) only [Gw, arcW, upd, if_pos, if_neg, ↓reduceIte]
      exact k2 _ fun a => E a (σ α)
    · by_cases hβn : β < n
      · simp (disch := omega) only [Gw, arcW, upd, if_pos, if_neg, ↓reduceIte]
        exact k2 _ fun a => if a = σ α then 1 else 0
      · simp (disch := omega) only [Gw, arcW, upd, if_pos, if_neg, ↓reduceIte]
        simp

/-- **Stacking `Uᵢ` under a diagram whose bottom points `i, i+1` are not joined, on weights.** -/
theorem Wt_swap (h1 : ∀ u b, ∑ a, E u a * X a b = if u = b then 1 else 0)
    (h2 : ∀ a w, ∑ b, X a b * E b w = if a = w then 1 else 0) {T n i : ℕ} (π : ℕ → ℕ) (hI : IsInvol T π)
    (hX : NonCross T π) (hnT : n ≤ T) (hin : i + 1 < n) (hne : π i ≠ i + 1) (σ : ℕ → ι) :
    E (σ i) (σ (i + 1)) * ∑ a, ∑ b, X a b * Wt E X T n π (upd σ i a b) =
      Wt E X T n (swapF π i (i + 1)) σ := by
  obtain ⟨hαT, hαi, hαα⟩ := hI i (by omega)
  obtain ⟨hβT, hβi, hββ⟩ := hI (i + 1) (by omega)
  set α := π i with hαdef
  set β := π (i + 1) with hβdef
  have hβi' : β ≠ i := fun h => hne (by rw [← hββ, h])
  have hαβ : α ≠ β := fun h => by
    have : π α = π β := by rw [h]
    rw [hαα, hββ] at this; omega
  have hP1 : α < i → β < α ∨ i + 1 < β := by
    intro h
    by_contra hc
    push_neg at hc
    have hβlt : α < β ∧ β < i := ⟨by omega, by omega⟩
    exact hX α hαT β hβT (by rw [hαα]; omega) (by rw [hββ]; omega)
      ⟨hβlt.1, by rw [hαα]; exact hβlt.2, by rw [hαα, hββ]; omega⟩
  have hP2 : i + 1 < α → i + 1 < β ∧ β < α := by
    intro h
    rcases Nat.lt_or_gt_of_ne hβi' with h1 | h1
    · exact absurd ⟨h1, by rw [hββ]; omega, by rw [hββ]; omega⟩
        (hX β hβT i (by omega) (by rw [hββ]; omega) (by omega))
    · refine ⟨by omega, ?_⟩
      rcases Nat.lt_or_gt_of_ne hαβ with h2 | h2
      · exact absurd ⟨by omega, by omega, h2⟩ (hX i (by omega) (i + 1) (by omega) (by omega)
          (by omega))
      · exact h2
  -- the four special positions
  have hsp := fun (f : ℕ → K) => prod_split4 (T := T) f (show i < T by omega)
    (show i + 1 < T by omega) hαT hβT (by omega) (Ne.symm hαi) (Ne.symm hβi') (Ne.symm hne)
    (Ne.symm hβi) hαβ
  set R := ((((Finset.range T).erase i).erase (i + 1)).erase α).erase β with hR
  have hRmem : ∀ p ∈ R, p ≠ i ∧ p ≠ i + 1 ∧ p ≠ α ∧ p ≠ β := by
    intro p hp; simp only [hR, Finset.mem_erase] at hp; exact ⟨hp.2.2.2.1, hp.2.2.1, hp.2.1, hp.1⟩
  have hπR : ∀ p ∈ R, π p ≠ i ∧ π p ≠ i + 1 := by
    intro p hp
    obtain ⟨-, -, h3, h4⟩ := hRmem p hp
    have hpT : p < T := by simp only [hR, Finset.mem_erase, Finset.mem_range] at hp; exact hp.2.2.2.2
    obtain ⟨-, -, hpp⟩ := hI p hpT
    exact ⟨fun h => h3 (by rw [← hpp, h]), fun h => h4 (by rw [← hpp, h])⟩
  have hswR : ∀ p ∈ R, swapF π i (i + 1) p = π p := fun p hp =>
    swapF_else π (hRmem p hp).1 (hRmem p hp).2.1 (hπR p hp).1 (hπR p hp).2 hαα hββ
  have hrest : ∀ a b, ∏ p ∈ R, Fw E X n π (upd σ i a b) p = ∏ p ∈ R, Fw E X n (swapF π i (i + 1)) σ p := by
    intro a b
    refine Finset.prod_congr rfl fun p hp => ?_
    unfold Fw
    rw [hswR p hp, arcW_upd E X n σ i a b ⟨(hRmem p hp).1, (hRmem p hp).2.1⟩ (hπR p hp)]
  simp only [Wt_eq]
  simp_rw [hsp]
  have e1 : ∀ a b, Fw E X n π (upd σ i a b) i * Fw E X n π (upd σ i a b) (i + 1) *
      Fw E X n π (upd σ i a b) α * Fw E X n π (upd σ i a b) β =
      Gw E X n (upd σ i a b) i α * Gw E X n (upd σ i a b) (i + 1) β := by
    intro a b
    rw [← Fw_pair E X n π _ (Ne.symm hαi) rfl hαα, ← Fw_pair E X n π _ (Ne.symm hβi) rfl hββ]
    ring
  simp_rw [e1, hrest]
  have e2 : Fw E X n (swapF π i (i + 1)) σ i * Fw E X n (swapF π i (i + 1)) σ (i + 1) *
      Fw E X n (swapF π i (i + 1)) σ α * Fw E X n (swapF π i (i + 1)) σ β =
      E (σ i) (σ (i + 1)) * Gw E X n σ α β := by
    rw [mul_assoc (Fw E X n (swapF π i (i + 1)) σ i * _),
      Fw_pair E X n _ σ (by omega) (swapF_a π i (i + 1)) (swapF_b π (by omega)),
      Fw_pair E X n _ σ hαβ ?_ ?_]
    · unfold Gw arcW; rw [if_pos (by omega), if_pos hin]
    · unfold swapF; rw [if_neg hαi, if_neg hne, if_pos rfl]
    · unfold swapF; rw [if_neg hβi', if_neg hβi, if_neg (Ne.symm hαβ), if_pos rfl]
  rw [e2, ← contract E X h1 h2 σ hin hαi hne hβi' hβi hP1 hP2]
  simp only [Finset.mul_sum, Finset.sum_mul]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring

/-- **Stacking `Uᵢ` under a cap at `i, i+1`, on weights**: the cup of `Uᵢ` and the cap close
one loop, worth `∑ X[a,b] E[a,b] = −(q + q⁻¹)`, and every other arc is untouched. -/
theorem Wt_loop {δ : K} (hδ : ∑ a, ∑ b, X a b * E a b = δ) {T n i : ℕ} (π : ℕ → ℕ) (hI : IsInvol T π) (hin : i + 1 < n)
    (hnT : n ≤ T) (hcap : π i = i + 1) (σ : ℕ → ι) :
    E (σ i) (σ (i + 1)) * ∑ a, ∑ b, X a b * Wt E X T n π (upd σ i a b) =
      δ * Wt E X T n π σ := by
  have hcap' : π (i + 1) = i := by rw [← hcap]; exact (hI i (by omega)).2.2
  have hsp := fun (f : ℕ → K) => prod_split2 (T := T) f (show i < T by omega)
    (show i + 1 < T by omega) (by omega)
  set R := ((Finset.range T).erase i).erase (i + 1) with hR
  have hRmem : ∀ p ∈ R, p ≠ i ∧ p ≠ i + 1 := by
    intro p hp; simp only [hR, Finset.mem_erase] at hp; exact ⟨hp.2.1, hp.1⟩
  have hπR : ∀ p ∈ R, π p ≠ i ∧ π p ≠ i + 1 := by
    intro p hp
    have hpT : p < T := by simp only [hR, Finset.mem_erase, Finset.mem_range] at hp; exact hp.2.2
    obtain ⟨-, -, hpp⟩ := hI p hpT
    exact ⟨fun h => (hRmem p hp).2 (by rw [← hpp, h, hcap]),
      fun h => (hRmem p hp).1 (by rw [← hpp, h, hcap'])⟩
  have hrest : ∀ a b, ∏ p ∈ R, Fw E X n π (upd σ i a b) p = ∏ p ∈ R, Fw E X n π σ p := by
    intro a b
    refine Finset.prod_congr rfl fun p hp => ?_
    unfold Fw
    rw [arcW_upd E X n σ i a b (hRmem p hp) (hπR p hp)]
  have hFi : ∀ σ' : ℕ → ι, Fw E X n π σ' i * Fw E X n π σ' (i + 1) = E (σ' i) (σ' (i + 1)) := by
    intro σ'
    unfold Fw
    rw [hcap, hcap', if_pos (show i < i + 1 by omega), if_neg (show ¬ i + 1 < i by omega), mul_one]
    unfold arcW
    rw [if_pos hin]
  simp only [Wt_eq]
  simp_rw [hsp, hFi, hrest]
  have hu : ∀ a b : ι, upd σ i a b i = a ∧ upd σ i a b (i + 1) = b := fun a b => by
    unfold upd; simp
  simp only [hu]
  rw [← hδ]
  simp only [Finset.mul_sum, Finset.sum_mul]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring

end QOU.HeckeTemperleyLieb.FormFibre
