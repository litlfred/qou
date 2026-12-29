import HeckeTemperleyLieb.TLRectAddStrand
import HeckeTemperleyLieb.TLRectBridge
import HeckeTemperleyLieb.RTL.Generator
import HeckeTemperleyLieb.RTL.Injective
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Category.ModuleCat.Basic
import Mathlib.CategoryTheory.Linear.LinearFunctor

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The fibre functor `ρ : TLCat K δ ⥤ ModuleCat K` (milestone M7)

The corpus weights `RTL.rho q d x y` of a rectangular Temperley–Lieb diagram (a
product of cap weights `capE q` and cup weights `cupX q`, one per arc) are the
coefficients, on the word basis, of a `K`-linear map `rhoL q d : (K²)^{⊗n} → (K²)^{⊗m}`
(`(K²)^{⊗n}` realised as the free module `(Fin n → Fin 2) → K`, `ofCoeff`/`coeff`).
These maps assemble into a `K`-linear functor from the diagram category `TLCat K δ`
to `K`-modules. Every statement is about linear maps and their composition; word
coefficients occur only inside proofs.

The single hypothesis tying the category to the linear maps is the loop value:
`hq : IsUnit q` and `hδ : δ = -(q + Ring.inverse q)`. It holds because a closed
loop evaluates to `Σ_{a,b} capE(a,b)·cupX(b,a) = -(q + q⁻¹)`, so every loop
removed by diagram composition is paid for by exactly the scalar `δ` that
`TLCat` charges.

The sign is Kauffman's. The vacuum loop value of the aether is `d = q + q⁻¹ = −δ`: it is the
loop closed by the sign-twisted cup `−X` (`loop_val_twisted`), and `Uᵢ ↦ −Uᵢ` carries the
relations at loop `δ` to the relations at loop `d` (`tl_sign_twist`).

## Main statements

* `rho_comp` — for `d1.comp d2 = some (e, L)`,
  `rhoL q d2 ∘ₗ rhoL q d1 = (-(q + Ring.inverse q)) ^ L • rhoL q e`, over any
  commutative ring with `q` a unit. Proof: generators first (a `U` on the
  left contracts two arcs or closes a loop; a `Cap` on the left inserts one
  arc), then square diagrams through the `toEnd` range, then rectangular ones
  by cancelling a `Cap` (right) or the loop scalar (left). The last step needs
  `δ` to be a non-zero-divisor, so it is done once over `ℤ[T, T⁻¹]` with
  `q = T` and transported to `K` by `LaurentPolynomial.eval₂`.
* `rhoF` — the functor; `rhoF_map_dg`, and instances `Additive`, `Linear K`.
* `rhoM_injective`, `rhoF_faithful` — faithful on every `Hom(n, m)`, over any
  commutative ring `K`: the square case is the corpus `RTL.Inj.rho_linearIndependent`;
  a rectangular hom is bent to a square one by a `Cap`/`Cup`, which is
  injective on the diagram basis (`capD_injective`, `cupD_injective`).
* `rho_addD`, `rhoM_addStrand` — `ρ(f ⊔ |) = ρ(f) ⊗ 1`, where `addR F` is `F ⊗ 1` on
  words: `F` on the first letters, the identity on the last one (`addR_apply`).

No R-matrix or vertex operator is assumed to commute with anything; only
Temperley–Lieb diagrams occur.

## Not proved here

* the monoidal structure of `rhoF` (only the one-strand `addStrand` case);
* fullness / the comodule (O_q(SU(2))-equivariance) statement of milestone M8;
* any statement of milestone M9.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLRectFibre

open CategoryTheory RTL RTL.Assoc QOU.HeckeTemperleyLieb.TLRect
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov

universe u

variable {K : Type u} [CommRing K]

/-! ## ρ as a product over boundary positions -/

/-- The weight of the arc `(a, b)`, `a < b`, of a diagram with `n` bottom points, when the
boundary positions carry the labels `σ`: the cap form `E` on two bottom points, the cup tensor
`X` on two top points (read in the order of the top indices, which is the reverse of the
position order), and the Kronecker delta on a through strand. -/
noncomputable def arcW (q : K) (n : ℕ) (σ : ℕ → Fin 2) (a b : ℕ) : K :=
  if b < n then capE q (σ a) (σ b) else if n ≤ a then cupX q (σ b) (σ a)
  else if σ a = σ b then 1 else 0

/-- The weight of a matching `π` of the positions `[0, T)`: the product of the arc weights, each
arc counted at its first end. -/
noncomputable def Wt (q : K) (T n : ℕ) (π : ℕ → ℕ) (σ : ℕ → Fin 2) : K :=
  ∏ p ∈ Finset.range T, if p < π p then arcW q n σ p (π p) else 1

/-- The labels of the boundary positions of a diagram `n → m` given a top word `x` and a bottom
word `y`: bottom point `p` at position `p`, top point `j` at position `n + m − 1 − j`. -/
def lab {n m : ℕ} (x : Fin m → Fin 2) (y : Fin n → Fin 2) (p : ℕ) : Fin 2 :=
  if p < n then wordAt y p else wordAt x (n + m - 1 - p)

theorem arcVal_eq_arcW (q : K) {n m : ℕ} (x : Fin m → Fin 2) (y : Fin n → Fin 2) (a b : ℕ)
    (hab : a < b) :
    arcVal q x y (if b < n then (ArcType.cap, a, b)
      else if n ≤ a then (ArcType.cup, n + m - 1 - b, n + m - 1 - a)
      else (ArcType.through, a, n + m - 1 - b)) = arcW q n (lab x y) a b := by
  unfold arcW lab
  by_cases h1 : b < n
  · simp only [if_pos h1, if_pos (show a < n by omega), arcVal]
  · by_cases h2 : n ≤ a
    · simp only [if_neg h1, if_pos h2, if_neg (show ¬ a < n by omega), arcVal]
    · simp only [if_neg h1, if_neg h2, if_pos (show a < n by omega), arcVal]

/-- **ρ is a product over boundary positions.** The corpus defines `ρ d x y` as a product over
the list of arcs of `d`; the arcs are the pairs `(p, partner p)` with `p < partner p`, each
listed once, so the list product is the product over those first ends. -/
theorem rho_eq_Wt (q : K) {n m : ℕ} (d : TLDiagram n m) (x : Fin m → Fin 2)
    (y : Fin n → Fin 2) : rho q d x y = Wt q (n + m) n (partner d.w) (lab x y) := by
  rw [rho_apply, TLDiagram.arcs, List.map_map]
  have hnd : (pairs d.w).Nodup := (wfst d.w).of_map _
  rw [← List.prod_toFinset _ hnd, Wt, ← Finset.prod_filter]
  refine Finset.prod_nbij' Prod.fst (fun p => (p, partner d.w p)) ?_ ?_ ?_ ?_ ?_
  · intro e he
    have he' := List.mem_toFinset.mp he
    have s := wsound d.w e he'
    rw [d.len] at s
    simp only [Finset.mem_filter, Finset.mem_range]
    rw [partner_fst d.w he']
    exact ⟨by omega, s.1⟩
  · intro p hp
    simp only [Finset.mem_filter, Finset.mem_range] at hp
    obtain ⟨e, he, hpe⟩ := covered d.w d.bal (p := p) (by rw [d.len]; exact hp.1)
    rcases hpe with h | h
    · rw [List.mem_toFinset]
      have : (p, partner d.w p) = e := by
        rw [← h, partner_fst d.w he]
      show (p, partner d.w p) ∈ pairs d.w
      rw [this]; exact he
    · exfalso
      have h1 := partner_snd d.w he
      rw [h] at h1
      have := (wsound d.w e he).1
      omega
  · intro e he
    have he' := List.mem_toFinset.mp he
    try simp only
    rw [partner_fst d.w he']
  · intro p _; rfl
  · intro e he
    have he' := List.mem_toFinset.mp he
    have s := wsound d.w e he'
    simp only [Function.comp]
    rw [partner_fst d.w he']
    obtain ⟨a, b⟩ := e
    exact arcVal_eq_arcW q x y a b s.1

/-- `Wt` reads `π` only on `[0, T)`. -/
theorem Wt_congr (q : K) {T n : ℕ} {π π' : ℕ → ℕ} (h : ∀ p < T, π p = π' p)
    (σ : ℕ → Fin 2) : Wt q T n π σ = Wt q T n π' σ := by
  unfold Wt
  refine Finset.prod_congr rfl fun p hp => ?_
  rw [h p (Finset.mem_range.mp hp)]

/-! ## Stacking a generator `Uᵢ` under a diagram, on weights -/

/-- The labels `σ` with the values at positions `i`, `i + 1` replaced by `a`, `b`. -/
def upd (σ : ℕ → Fin 2) (i : ℕ) (a b : Fin 2) (p : ℕ) : Fin 2 :=
  if p = i then a else if p = i + 1 then b else σ p

noncomputable def Gw (q : K) (n : ℕ) (σ : ℕ → Fin 2) (p r : ℕ) : K :=
  if p < r then arcW q n σ p r else arcW q n σ r p

/-- The factor of `Wt` at position `p`. -/
noncomputable def Fw (q : K) (n : ℕ) (π : ℕ → ℕ) (σ : ℕ → Fin 2) (p : ℕ) : K :=
  if p < π p then arcW q n σ p (π p) else 1

theorem Wt_eq (q : K) (T n : ℕ) (π : ℕ → ℕ) (σ : ℕ → Fin 2) :
    Wt q T n π σ = ∏ p ∈ Finset.range T, Fw q n π σ p := rfl

/-- An arc counted from both ends is its symmetric weight. -/
theorem Fw_pair (q : K) (n : ℕ) (π : ℕ → ℕ) (σ : ℕ → Fin 2) {p r : ℕ} (hpr : p ≠ r)
    (h1 : π p = r) (h2 : π r = p) : Fw q n π σ p * Fw q n π σ r = Gw q n σ p r := by
  unfold Fw Gw; rw [h1, h2]
  rcases Nat.lt_or_gt_of_ne hpr with h | h
  · rw [if_pos h, if_neg (by omega), if_pos h, mul_one]
  · rw [if_neg (by omega), if_pos h, if_neg (by omega), one_mul]

theorem prod_split4 {M : Type*} [CommMonoid M] {T i j a b : ℕ} (f : ℕ → M) (hi : i < T)
    (hj : j < T) (ha : a < T) (hb : b < T) (h1 : i ≠ j) (h2 : i ≠ a) (h3 : i ≠ b) (h4 : j ≠ a)
    (h5 : j ≠ b) (h6 : a ≠ b) :
    ∏ p ∈ Finset.range T, f p =
      f i * f j * f a * f b * ∏ p ∈ ((((Finset.range T).erase i).erase j).erase a).erase b, f p := by
  rw [← Finset.mul_prod_erase (Finset.range T) f (a := i) (by simp [*]),
    ← Finset.mul_prod_erase ((Finset.range T).erase i) f (a := j) (by simp [*, Ne.symm]),
    ← Finset.mul_prod_erase (((Finset.range T).erase i).erase j) f (a := a) (by simp [*, Ne.symm]),
    ← Finset.mul_prod_erase ((((Finset.range T).erase i).erase j).erase a) f (a := b)
      (by simp [*, Ne.symm])]
  simp only [mul_assoc]

theorem prod_split2 {M : Type*} [CommMonoid M] {T i j : ℕ} (f : ℕ → M) (hi : i < T)
    (hj : j < T) (h1 : i ≠ j) :
    ∏ p ∈ Finset.range T, f p = f i * f j * ∏ p ∈ ((Finset.range T).erase i).erase j, f p := by
  rw [← Finset.mul_prod_erase (Finset.range T) f (a := i) (by simp [*]),
    ← Finset.mul_prod_erase ((Finset.range T).erase i) f (a := j) (by simp [*, Ne.symm])]
  simp only [mul_assoc]

theorem arcW_upd (q : K) (n : ℕ) (σ : ℕ → Fin 2) (i : ℕ) (a b : Fin 2) {p r : ℕ}
    (hp : p ≠ i ∧ p ≠ i + 1) (hr : r ≠ i ∧ r ≠ i + 1) :
    arcW q n (upd σ i a b) p r = arcW q n σ p r := by
  unfold arcW upd; simp only [if_neg hp.1, if_neg hp.2, if_neg hr.1, if_neg hr.2]


set_option hygiene false in
/-- Close a polynomial identity in `q` and `q⁻¹ = Ring.inverse q`, given `hqq : q * q⁻¹ = 1`. -/
macro "tl_lc" : tactic => `(tactic| first
  | ring1
  | linear_combination hqq
  | linear_combination (1 - Ring.inverse q) * hqq
  | linear_combination (Ring.inverse q - 1) * hqq
  | linear_combination (Ring.inverse q) * hqq
  | linear_combination (-Ring.inverse q) * hqq
  | linear_combination (-1 : _) * hqq)

set_option linter.unusedSimpArgs false in
theorem contract (q : K) (hq : IsUnit q) {n i α β : ℕ} (σ : ℕ → Fin 2) (hin : i + 1 < n)
    (hα1 : α ≠ i) (hα2 : α ≠ i + 1) (hβ1 : β ≠ i) (hβ2 : β ≠ i + 1)
    (hP1 : α < i → β < α ∨ i + 1 < β) (hP2 : i + 1 < α → i + 1 < β ∧ β < α) :
    ∑ a, ∑ b, cupX q a b * (Gw q n (upd σ i a b) i α * Gw q n (upd σ i a b) (i + 1) β) =
      Gw q n σ α β := by
  have hqq : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  rcases Nat.lt_or_gt_of_ne hα1 with hα | hα
  · rcases hP1 hα with hβ | hβ
    · simp (disch := omega) only [Gw, arcW, upd, if_pos, if_neg, ↓reduceIte]
      generalize σ α = u; generalize σ β = v
      fin_cases u <;> fin_cases v <;> simp [Fin.sum_univ_two, capE, cupX] <;> tl_lc
    · by_cases hβn : β < n
      · simp (disch := omega) only [Gw, arcW, upd, if_pos, if_neg, ↓reduceIte]
        generalize σ α = u; generalize σ β = v
        fin_cases u <;> fin_cases v <;> simp [Fin.sum_univ_two, capE, cupX] <;> tl_lc
      · simp (disch := omega) only [Gw, arcW, upd, if_pos, if_neg, ↓reduceIte]
        generalize σ α = u; generalize σ β = v
        fin_cases u <;> fin_cases v <;> simp [Fin.sum_univ_two, capE, cupX] <;> tl_lc
  · obtain ⟨hβ, hβα⟩ := hP2 (by omega)
    by_cases hαn : α < n
    · simp (disch := omega) only [Gw, arcW, upd, if_pos, if_neg, ↓reduceIte]
      generalize σ α = u; generalize σ β = v
      fin_cases u <;> fin_cases v <;> simp [Fin.sum_univ_two, capE, cupX] <;> tl_lc
    · by_cases hβn : β < n
      · simp (disch := omega) only [Gw, arcW, upd, if_pos, if_neg, ↓reduceIte]
        generalize σ α = u; generalize σ β = v
        fin_cases u <;> fin_cases v <;> simp [Fin.sum_univ_two, capE, cupX] <;> tl_lc
      · simp (disch := omega) only [Gw, arcW, upd, if_pos, if_neg, ↓reduceIte]
        generalize σ α = u; generalize σ β = v
        fin_cases u <;> fin_cases v <;> simp [Fin.sum_univ_two, capE, cupX] <;> tl_lc


/-- **Stacking `Uᵢ` under a diagram whose bottom points `i, i+1` are not joined, on weights.** -/
theorem Wt_swap (q : K) (hq : IsUnit q) {T n i : ℕ} (π : ℕ → ℕ) (hI : IsInvol T π)
    (hX : NonCross T π) (hnT : n ≤ T) (hin : i + 1 < n) (hne : π i ≠ i + 1) (σ : ℕ → Fin 2) :
    capE q (σ i) (σ (i + 1)) * ∑ a, ∑ b, cupX q a b * Wt q T n π (upd σ i a b) =
      Wt q T n (swapF π i (i + 1)) σ := by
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
  have hrest : ∀ a b, ∏ p ∈ R, Fw q n π (upd σ i a b) p = ∏ p ∈ R, Fw q n (swapF π i (i + 1)) σ p := by
    intro a b
    refine Finset.prod_congr rfl fun p hp => ?_
    unfold Fw
    rw [hswR p hp, arcW_upd q n σ i a b ⟨(hRmem p hp).1, (hRmem p hp).2.1⟩ (hπR p hp)]
  simp only [Wt_eq]
  simp_rw [hsp]
  have e1 : ∀ a b, Fw q n π (upd σ i a b) i * Fw q n π (upd σ i a b) (i + 1) *
      Fw q n π (upd σ i a b) α * Fw q n π (upd σ i a b) β =
      Gw q n (upd σ i a b) i α * Gw q n (upd σ i a b) (i + 1) β := by
    intro a b
    rw [← Fw_pair q n π _ (Ne.symm hαi) rfl hαα, ← Fw_pair q n π _ (Ne.symm hβi) rfl hββ]
    ring
  simp_rw [e1, hrest]
  have e2 : Fw q n (swapF π i (i + 1)) σ i * Fw q n (swapF π i (i + 1)) σ (i + 1) *
      Fw q n (swapF π i (i + 1)) σ α * Fw q n (swapF π i (i + 1)) σ β =
      capE q (σ i) (σ (i + 1)) * Gw q n σ α β := by
    rw [mul_assoc (Fw q n (swapF π i (i + 1)) σ i * _),
      Fw_pair q n _ σ (by omega) (swapF_a π i (i + 1)) (swapF_b π (by omega)),
      Fw_pair q n _ σ hαβ ?_ ?_]
    · unfold Gw arcW; rw [if_pos (by omega), if_pos hin]
    · unfold swapF; rw [if_neg hαi, if_neg hne, if_pos rfl]
    · unfold swapF; rw [if_neg hβi', if_neg hβi, if_neg (Ne.symm hαβ), if_pos rfl]
  rw [e2, ← contract q hq σ hin hαi hne hβi' hβi hP1 hP2]
  simp only [Finset.mul_sum, Finset.sum_mul]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring

/-- `∑ X[a,b] E[a,b]` is the Kauffman loop value `−(q + q⁻¹)`; the vacuum loop `q + q⁻¹` is
the loop of the twisted cup `−X` (`loop_val_twisted`). -/
theorem loop_val (q : K) : ∑ a, ∑ b, cupX q a b * capE q a b = -(q + Ring.inverse q) := by
  simp [Fin.sum_univ_two, capE, cupX]; ring

/-- **The sign-twisted cup closes the vacuum loop `q + q⁻¹`.** Replacing the cup `X` by `−X`
(equivalently `Uᵢ` by `−Uᵢ`) turns the Kauffman loop value `−(q + q⁻¹)` of `loop_val` into the
vacuum loop value `d = q + q⁻¹` of the aether, the root sum of `t² − d t + 1`. The two
conventions describe the same Temperley–Lieb category (`tl_sign_twist`). -/
theorem loop_val_twisted (q : K) :
    ∑ a, ∑ b, (-cupX q a b) * capE q a b = q + Ring.inverse q := by
  simp only [neg_mul, Finset.sum_neg_distrib, loop_val, neg_neg]

/-- **Sign twist of the Temperley–Lieb relations.** In any ring, if `u, v` satisfy
`u² = δ u`, `u v u = u` and `v u v = v`, then `−u, −v` satisfy the same relations with loop
`−δ`. So the generators `Uᵢ` at loop `δ = −(q + q⁻¹)` and the twisted generators `−Uᵢ` at loop
`d = q + q⁻¹` present the same algebra, and `TLCat K δ` is the Kauffman-signed form of the
vacuum loop `d`. -/
theorem tl_sign_twist {A : Type*} [Ring A] {u v δ : A}
    (hu : u * u = δ * u) (huv : u * v * u = u) (hvu : v * u * v = v) :
    (-u) * (-u) = (-δ) * (-u) ∧ (-u) * (-v) * (-u) = -u ∧ (-v) * (-u) * (-v) = -v := by
  refine ⟨?_, ?_, ?_⟩
  · rw [neg_mul_neg, neg_mul_neg, hu]
  · rw [neg_mul_neg, mul_neg, huv]
  · rw [neg_mul_neg, mul_neg, hvu]

/-- **Stacking `Uᵢ` under a cap at `i, i+1`, on weights**: the cup of `Uᵢ` and the cap close
one loop, worth `∑ X[a,b] E[a,b] = −(q + q⁻¹)`, and every other arc is untouched. -/
theorem Wt_loop (q : K) {T n i : ℕ} (π : ℕ → ℕ) (hI : IsInvol T π) (hin : i + 1 < n)
    (hnT : n ≤ T) (hcap : π i = i + 1) (σ : ℕ → Fin 2) :
    capE q (σ i) (σ (i + 1)) * ∑ a, ∑ b, cupX q a b * Wt q T n π (upd σ i a b) =
      -(q + Ring.inverse q) * Wt q T n π σ := by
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
  have hrest : ∀ a b, ∏ p ∈ R, Fw q n π (upd σ i a b) p = ∏ p ∈ R, Fw q n π σ p := by
    intro a b
    refine Finset.prod_congr rfl fun p hp => ?_
    unfold Fw
    rw [arcW_upd q n σ i a b (hRmem p hp) (hπR p hp)]
  have hFi : ∀ σ' : ℕ → Fin 2, Fw q n π σ' i * Fw q n π σ' (i + 1) = capE q (σ' i) (σ' (i + 1)) := by
    intro σ'
    unfold Fw
    rw [hcap, hcap', if_pos (show i < i + 1 by omega), if_neg (show ¬ i + 1 < i by omega), mul_one]
    unfold arcW
    rw [if_pos hin]
  simp only [Wt_eq]
  simp_rw [hsp, hFi, hrest]
  have hu : ∀ a b : Fin 2, upd σ i a b i = a ∧ upd σ i a b (i + 1) = b := fun a b => by
    unfold upd; simp
  simp only [hu]
  rw [← loop_val q]
  simp only [Finset.mul_sum, Finset.sum_mul]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring

/-! ## Linear maps on the word basis

The tensor power `(K²)^{⊗n}` is modelled as `(Fin n → Fin 2) → K`, a free module whose basis
vectors are the words, `e_y = Pi.single y 1`. A `K`-linear map between two such modules is given
by its coefficients on the words: `ofCoeff c` sends `e_y` to `∑_x c x y e_x`, and `coeff F x y`
reads `F e_y` at `x`; the two are inverse (`coeff_ofCoeff`, `ofCoeff_coeff`), composition of
maps is the contraction of coefficients (`coeff_comp`), and two maps are equal once their
coefficients are (`ext_coeff`). Every statement below is about linear maps; coefficients appear
only inside proofs and in the corpus weights `rho q d x y`. -/

section Coeff

variable {α β γ : Type*} [Fintype β] [DecidableEq β]

/-- The `K`-linear map `(β → K) → (α → K)` with coefficient `c x y` on the basis words:
`e_y ↦ ∑_x c x y e_x`. -/
noncomputable def ofCoeff (c : α → β → K) : (β → K) →ₗ[K] (α → K) where
  toFun v x := ∑ y, c x y * v y
  map_add' v w := by funext x; simp [mul_add, Finset.sum_add_distrib]
  map_smul' r v := by funext x; simp [Finset.mul_sum, mul_left_comm]

/-- The coefficient of a linear map at the basis words: `F e_y` read at `x`. -/
def coeff (F : (β → K) →ₗ[K] (α → K)) (x : α) (y : β) : K := F (Pi.single y 1) x

omit [DecidableEq β] in
theorem ofCoeff_apply (c : α → β → K) (v : β → K) (x : α) :
    ofCoeff c v x = ∑ y, c x y * v y := rfl

@[simp] theorem coeff_ofCoeff (c : α → β → K) (x : α) (y : β) : coeff (ofCoeff c) x y = c x y := by
  simp [coeff, ofCoeff_apply, Pi.single_apply]

/-- A vector is the combination of the basis words with its own values as coefficients. -/
theorem vec_eq_sum (v : β → K) : v = ∑ y, v y • Pi.single y 1 := by
  funext x; simp [Finset.sum_apply, Pi.single_apply]

/-- Two linear maps with the same coefficients are equal. -/
theorem ext_coeff {F G : (β → K) →ₗ[K] (α → K)} (h : ∀ x y, coeff F x y = coeff G x y) : F = G :=
  LinearMap.pi_ext' fun y => LinearMap.ext_ring (funext fun x => h x y)

theorem apply_eq_sum (F : (β → K) →ₗ[K] (α → K)) (v : β → K) (x : α) :
    F v x = ∑ y, coeff F x y * v y := by
  conv_lhs => rw [vec_eq_sum v]
  simp [map_sum, map_smul, Finset.sum_apply, coeff, mul_comm]

@[simp] theorem ofCoeff_coeff (F : (β → K) →ₗ[K] (α → K)) : ofCoeff (coeff F) = F :=
  ext_coeff fun x y => coeff_ofCoeff _ x y

/-- **Composition is contraction of coefficients.** -/
theorem coeff_comp [Fintype γ] [DecidableEq γ] (F : (β → K) →ₗ[K] (α → K))
    (G : (γ → K) →ₗ[K] (β → K)) (x : α) (z : γ) :
    coeff (F ∘ₗ G) x z = ∑ y, coeff F x y * coeff G y z := by
  rw [coeff, LinearMap.comp_apply, apply_eq_sum]; rfl

omit [Fintype β] in
@[simp] theorem coeff_add (F G : (β → K) →ₗ[K] (α → K)) (x : α) (y : β) :
    coeff (F + G) x y = coeff F x y + coeff G x y := rfl

omit [Fintype β] in
@[simp] theorem coeff_sub (F G : (β → K) →ₗ[K] (α → K)) (x : α) (y : β) :
    coeff (F - G) x y = coeff F x y - coeff G x y := rfl

omit [Fintype β] in
@[simp] theorem coeff_smul (r : K) (F : (β → K) →ₗ[K] (α → K)) (x : α) (y : β) :
    coeff (r • F) x y = r * coeff F x y := rfl

omit [Fintype β] in
@[simp] theorem coeff_zero (x : α) (y : β) : coeff (0 : (β → K) →ₗ[K] (α → K)) x y = 0 := rfl

omit [Fintype β] in
@[simp] theorem coeff_sum {ι : Type*} (s : Finset ι) (F : ι → (β → K) →ₗ[K] (α → K)) (x : α)
    (y : β) : coeff (∑ i ∈ s, F i) x y = ∑ i ∈ s, coeff (F i) x y := by
  simp [coeff, LinearMap.sum_apply, Finset.sum_apply]

omit [Fintype β] in
@[simp] theorem coeff_id (x y : β) :
    coeff (LinearMap.id : (β → K) →ₗ[K] (β → K)) x y = if x = y then 1 else 0 := by
  simp [coeff, Pi.single_apply]

/-- In `Module.End`, multiplication is composition. -/
theorem coeff_mul (F G : Module.End K (β → K)) (x z : β) :
    coeff (F * G) x z = ∑ y, coeff F x y * coeff G y z := coeff_comp F G x z

omit [Fintype β] in
@[simp] theorem coeff_one (x y : β) :
    coeff (1 : Module.End K (β → K)) x y = if x = y then 1 else 0 := by
  simp [coeff, Pi.single_apply]

/-- A sum of linear maps, composed on the right. -/
theorem sum_comp {ι M N P : Type*} [AddCommMonoid M] [AddCommMonoid N] [AddCommMonoid P]
    [Module K M] [Module K N] [Module K P] (s : Finset ι) (F : ι → N →ₗ[K] P) (G : M →ₗ[K] N) :
    (∑ i ∈ s, F i) ∘ₗ G = ∑ i ∈ s, F i ∘ₗ G := by
  ext v; simp [LinearMap.sum_apply]

end Coeff

/-- **ρ of a diagram as a linear map** `(K²)^{⊗n} → (K²)^{⊗m}`: the map whose coefficient at the
words `(x, y)` is the corpus weight `rho q d x y` (a product of cap weights, cup weights and
Kronecker deltas, one per arc). -/
noncomputable def rhoL (q : K) {n m : ℕ} (d : TLDiagram n m) :
    ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K) :=
  ofCoeff (rho q d)

@[simp] theorem coeff_rhoL (q : K) {n m : ℕ} (d : TLDiagram n m) (x : Fin m → Fin 2)
    (y : Fin n → Fin 2) : coeff (rhoL q d) x y = rho q d x y :=
  coeff_ofCoeff _ x y

/-! ## ρ of the identity and of `Uᵢ`; stacking `Uᵢ` under a diagram -/

theorem wordAt_of_lt {m : ℕ} (x : Fin m → Fin 2) {p : ℕ} (hp : p < m) : wordAt x p = x ⟨p, hp⟩ := by
  simp [wordAt, hp]

theorem lab_of_lt {n m : ℕ} (x : Fin m → Fin 2) (y : Fin n → Fin 2) {p : ℕ} (hp : p < n) :
    lab x y p = wordAt y p := by simp [lab, hp]

theorem lab_of_ge {n m : ℕ} (x : Fin m → Fin 2) (y : Fin n → Fin 2) {p : ℕ} (hp : n ≤ p) :
    lab x y p = wordAt x (n + m - 1 - p) := by simp [lab, show ¬ p < n by omega]

/-- Two words agree iff they agree at every position. -/
theorem forall_wordAt_iff {n : ℕ} (x y : Fin n → Fin 2) :
    (∀ p ∈ Finset.range n, wordAt y p = wordAt x p) ↔ x = y := by
  constructor
  · intro h; funext j
    have := h j.val (Finset.mem_range.mpr j.isLt)
    rwa [wordAt_of_lt y j.isLt, wordAt_of_lt x j.isLt, eq_comm] at this
  · rintro rfl p _; rfl

/-- The weights of the identity diagram: every arc is a through strand from bottom `p` to top `p`,
whose weight is the Kronecker delta. -/
theorem rho_id_apply (q : K) (n : ℕ) (x y : Fin n → Fin 2) :
    rho q (TLDiagram.id n) x y = if x = y then 1 else 0 := by
  rw [rho_eq_Wt, Wt_congr q (π' := fun p => n + n - 1 - p) (fun p hp => partner_id hp)]
  unfold Wt
  rw [Finset.prod_range_add]
  rw [Finset.prod_eq_one (s := Finset.range n) (f := fun k => if n + k < n + n - 1 - (n + k) then
    arcW q n (lab x y) (n + k) (n + n - 1 - (n + k)) else 1) (fun k hk => if_neg (by
      have := Finset.mem_range.mp hk; omega)), mul_one]
  have hbot : ∀ p ∈ Finset.range n, (if p < n + n - 1 - p then
      arcW q n (lab x y) p (n + n - 1 - p) else 1) = if wordAt y p = wordAt x p then 1 else 0 := by
    intro p hp
    have hp' := Finset.mem_range.mp hp
    rw [if_pos (by omega)]
    unfold arcW
    rw [if_neg (by omega), if_neg (by omega), lab_of_lt x y hp', lab_of_ge x y (by omega),
      show n + n - 1 - (n + n - 1 - p) = p by omega]
  rw [Finset.prod_congr rfl hbot, Finset.prod_boole]
  simp only [forall_wordAt_iff]

/-- **ρ of the identity diagram is the identity map.** -/
theorem rho_id (q : K) (n : ℕ) : rhoL q (TLDiagram.id n) = LinearMap.id :=
  ext_coeff fun x y => by rw [coeff_rhoL, rho_id_apply, coeff_id]


/-- The bottom positions other than `i`, `i + 1`. -/
abbrev offI (N i : ℕ) : Finset ℕ := ((Finset.range N).erase i).erase (i + 1)

/-- **ρ of the generator `Uᵢ`**: the cap form on the bottom points `i, i+1`, the cup tensor on
the top points `i, i+1`, and the identity on every other strand. -/
theorem rho_Ugen (q : K) {N i : ℕ} (h : i + 1 < N) (x y : Fin N → Fin 2) :
    rho q (TLRect.U N i h) x y = capE q (wordAt y i) (wordAt y (i + 1)) *
      cupX q (wordAt x i) (wordAt x (i + 1)) *
      (if ∀ p ∈ offI N i, wordAt y p = wordAt x p then 1 else 0) := by
  rw [rho_eq_Wt, Wt_congr q (π' := sw4 (N + N) i (i + 1) (N + N - 2 - i + 1) (N + N - 2 - i) i
    (i + 1) i (i + 1)) (fun p hp => by unfold TLRect.U; exact partner_mkD hp)]
  unfold Wt
  rw [Finset.prod_range_add]
  have htop : ∏ k ∈ Finset.range N, (if N + k < sw4 (N + N) i (i + 1) (N + N - 2 - i + 1)
      (N + N - 2 - i) i (i + 1) i (i + 1) (N + k) then arcW q N (lab x y) (N + k)
      (sw4 (N + N) i (i + 1) (N + N - 2 - i + 1) (N + N - 2 - i) i (i + 1) i (i + 1) (N + k))
      else 1) = cupX q (wordAt x i) (wordAt x (i + 1)) := by
    rw [Finset.prod_eq_single (N - 2 - i) (fun k hk hne => if_neg (by
        have := Finset.mem_range.mp hk; unfold sw4; split_ifs <;> omega))
        (fun hk => absurd (Finset.mem_range.mpr (by omega)) hk)]
    have hd : sw4 (N + N) i (i + 1) (N + N - 2 - i + 1) (N + N - 2 - i) i (i + 1) i (i + 1)
        (N + (N - 2 - i)) = N + N - 2 - i + 1 := by unfold sw4; split_ifs <;> omega
    rw [hd, if_pos (by omega)]
    unfold arcW
    rw [if_neg (by omega), if_pos (by omega), lab_of_ge x y (by omega), lab_of_ge x y (by omega),
      show N + N - 1 - (N + N - 2 - i + 1) = i by omega,
      show N + N - 1 - (N + (N - 2 - i)) = i + 1 by omega]
  have hbot : ∏ p ∈ Finset.range N, (if p < sw4 (N + N) i (i + 1) (N + N - 2 - i + 1)
      (N + N - 2 - i) i (i + 1) i (i + 1) p then arcW q N (lab x y) p
      (sw4 (N + N) i (i + 1) (N + N - 2 - i + 1) (N + N - 2 - i) i (i + 1) i (i + 1) p)
      else 1) = capE q (wordAt y i) (wordAt y (i + 1)) *
        (if ∀ p ∈ offI N i, wordAt y p = wordAt x p then 1 else 0) := by
    rw [prod_split2 _ (show i < N by omega) h (by omega)]
    have ha : sw4 (N + N) i (i + 1) (N + N - 2 - i + 1) (N + N - 2 - i) i (i + 1) i (i + 1) i =
        i + 1 := by unfold sw4; split_ifs <;> omega
    have hb : sw4 (N + N) i (i + 1) (N + N - 2 - i + 1) (N + N - 2 - i) i (i + 1) i (i + 1)
        (i + 1) = i := by unfold sw4; split_ifs <;> omega
    rw [ha, hb, if_pos (by omega), if_neg (by omega), mul_one]
    have hcap : arcW q N (lab x y) i (i + 1) = capE q (wordAt y i) (wordAt y (i + 1)) := by
      unfold arcW; rw [if_pos h, lab_of_lt x y (by omega), lab_of_lt x y h]
    rw [hcap]
    congr 1
    have hrest : ∀ p ∈ offI N i, (if p < sw4 (N + N) i (i + 1) (N + N - 2 - i + 1) (N + N - 2 - i)
        i (i + 1) i (i + 1) p then arcW q N (lab x y) p (sw4 (N + N) i (i + 1) (N + N - 2 - i + 1)
        (N + N - 2 - i) i (i + 1) i (i + 1) p) else 1) =
          if wordAt y p = wordAt x p then 1 else 0 := by
      intro p hp
      simp only [offI, Finset.mem_erase, Finset.mem_range] at hp
      have hs : sw4 (N + N) i (i + 1) (N + N - 2 - i + 1) (N + N - 2 - i) i (i + 1) i (i + 1) p =
          N + N - 1 - p := by unfold sw4; split_ifs <;> omega
      rw [hs, if_pos (by omega)]
      unfold arcW
      rw [if_neg (by omega), if_neg (by omega), lab_of_lt x y hp.2.2, lab_of_ge x y (by omega),
        show N + N - 1 - (N + N - 1 - p) = p by omega]
    rw [Finset.prod_congr rfl hrest, Finset.prod_boole]
  rw [htop, hbot]
  ring

/-- The word `y` with the letters at `i`, `i + 1` replaced by `a`, `b`. -/
def xupd {N : ℕ} (y : Fin N → Fin 2) (i : ℕ) (a b : Fin 2) : Fin N → Fin 2 := fun j =>
  if j.val = i then a else if j.val = i + 1 then b else y j

theorem wordAt_xupd {N : ℕ} (y : Fin N → Fin 2) (i : ℕ) (a b : Fin 2) (hi : i + 1 < N) :
    wordAt (xupd y i a b) = upd (wordAt y) i a b := by
  funext p
  unfold upd
  by_cases hp : p < N
  · rw [wordAt_of_lt _ hp]; unfold xupd; simp only
    split_ifs <;> first | rfl | rw [wordAt_of_lt _ hp]
  · rw [if_neg (by omega), if_neg (by omega)]; simp [wordAt, hp]

/-- The sum over words agreeing with `y` off `i, i+1` is a sum over the two free letters. -/
theorem sum_agree {N i : ℕ} (hi : i + 1 < N) (y : Fin N → Fin 2) (g : (Fin N → Fin 2) → K) :
    ∑ x, (if ∀ p ∈ offI N i, wordAt y p = wordAt x p then g x else 0) =
      ∑ a, ∑ b, g (xupd y i a b) := by
  rw [← Finset.sum_filter, ← Fintype.sum_prod_type' (f := fun a b => g (xupd y i a b))]
  symm
  refine Finset.sum_nbij' (fun ab => xupd y i ab.1 ab.2) (fun x => (wordAt x i, wordAt x (i + 1)))
    ?_ ?_ ?_ ?_ ?_
  · intro ab _
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    intro p hp
    rw [wordAt_xupd y i _ _ hi]
    simp only [offI, Finset.mem_erase] at hp
    unfold upd; rw [if_neg hp.2.1, if_neg hp.1]
  · intro _ _; exact Finset.mem_univ _
  · intro ab _
    simp [wordAt_xupd y i _ _ hi, upd]
  · intro x hx
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx
    funext j
    show (if j.val = i then wordAt x i else if j.val = i + 1 then wordAt x (i + 1) else y j) = x j
    split_ifs with h1 h2
    · rw [wordAt_of_lt x (by omega)]; congr 1; exact Fin.ext h1.symm
    · rw [wordAt_of_lt x (by omega)]; congr 1; exact Fin.ext h2.symm
    · have := hx j.val (by simp [offI, h1, h2])
      rwa [wordAt_of_lt y j.isLt, wordAt_of_lt x j.isLt] at this
  · intro _ _; rfl

theorem lab_xupd {N m : ℕ} (z : Fin m → Fin 2) (y : Fin N → Fin 2) (i : ℕ) (a b : Fin 2)
    (hi : i + 1 < N) : lab z (xupd y i a b) = upd (lab z y) i a b := by
  funext p
  unfold lab
  rw [wordAt_xupd y i a b hi]
  unfold upd
  by_cases hp : p < N
  · simp only [hp, if_true]
  · simp only [hp, if_false, if_neg (show p ≠ i by omega), if_neg (show p ≠ i + 1 by omega)]

/-- **Stacking `Uᵢ` under a diagram.** `ρ(d) ∘ ρ(Uᵢ) = δ^L ρ(e)` when `Uᵢ` followed by
`d` is `e` with `L` loops, `δ = −(q + q⁻¹)`. Summing out the middle word leaves the two letters
under the cup of `Uᵢ` free (`sum_agree`); the weight identities `Wt_loop` (the cup meets a cap of
`d`: one loop) and `Wt_swap` (it does not: two arcs of `d` are joined by a zigzag) finish. -/
theorem rho_U_left (q : K) (hq : IsUnit q) {N m i : ℕ} (h : i + 1 < N) (d : TLDiagram N m)
    {e : TLDiagram N m} {L : ℕ} (he : (TLRect.U N i h).comp d = some (e, L)) :
    rhoL q d ∘ₗ rhoL q (TLRect.U N i h) = (-(q + Ring.inverse q)) ^ L • rhoL q e := by
  refine ext_coeff fun z y => ?_
  rw [coeff_comp, coeff_smul]
  simp only [coeff_rhoL]
  have hsum : ∑ x, rho q d z x * rho q (TLRect.U N i h) x y =
      capE q (lab z y i) (lab z y (i + 1)) *
        ∑ a, ∑ b, cupX q a b * Wt q (N + m) N (partner d.w) (upd (lab z y) i a b) := by
    simp_rw [rho_Ugen q h, mul_ite, mul_one, mul_zero]
    rw [sum_agree h y]
    rw [lab_of_lt z y (by omega), lab_of_lt z y h, Finset.mul_sum]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [rho_eq_Wt, lab_xupd z y i a b h, wordAt_xupd y i a b h]
    have h1 : upd (wordAt y) i a b i = a := by simp [upd]
    have h2 : upd (wordAt y) i a b (i + 1) = b := by simp [upd]
    rw [h1, h2]
    ring
  rw [hsum]
  by_cases hc : partner d.w i = i + 1
  · rw [comp_U_left_loop d h hc] at he
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Option.some.inj he)
    rw [Wt_loop q _ (isInvol_partner d) h (by omega) hc, rho_eq_Wt, pow_one]
  · obtain ⟨e', he', hp⟩ := comp_U_left d h hc
    rw [he'] at he
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Option.some.inj he)
    rw [Wt_swap q hq _ (isInvol_partner d) (nonCross_partner d) (by omega) h hc, rho_eq_Wt,
      pow_zero, one_mul]
    exact Wt_congr q (fun p hp' => (hp p hp').symm) _

/-! ## The cap: `d ⊔ ∩`, ρ of the cap, and stacking a diagram on the cap -/

/-- `d ⊔ ∩`: the diagram `D : N → k` with two new bottom points `N, N+1` joined by a cap. Its
matching is the one of `addD` (the new pair sits between the bottom and the top), read with
`N + 2` bottom points. -/
def capD {N k : ℕ} (D : TLDiagram N k) : TLDiagram (N + 2) k :=
  mkD (N + 2) k (addPi N (partner D.w))
    (by have := addPi_invol (isInvol_partner D); rwa [show N + 1 + (k + 1) = N + 2 + k by omega] at this)
    (by have := addPi_nonCross (nonCross_partner D)
        rwa [show N + 1 + (k + 1) = N + 2 + k by omega] at this)

theorem partner_capD {N k : ℕ} (D : TLDiagram N k) {p : ℕ} (hp : p < N + 2 + k) :
    partner (capD D).w p = addPi N (partner D.w) p := partner_mkD hp

/-- The cap `N + 2 → N` is the identity with a cap added. -/
theorem Cap_eq_capD (N : ℕ) : TLRect.Cap N = capD (TLDiagram.id N) := by
  refine ext_partner fun p hp => ?_
  rw [partner_capD _ hp]
  unfold TLRect.Cap
  rw [partner_mkD hp]
  unfold addPi
  by_cases h1 : p = N
  · subst h1; unfold sw4; simp
  by_cases h2 : p = N + 1
  · subst h2; unfold sw4; simp
  rw [if_neg h1, if_neg h2, partner_id (by unfold unsh; split_ifs <;> omega)]
  unfold sw4 sh unsh; split_ifs <;> omega

/-- Reindex a product over the positions of `N + 2 + k` points: the new pair, and the old
positions shifted past it. -/
theorem prod_range_sh {M : Type*} [CommMonoid M] (N k : ℕ) (f : ℕ → M) :
    ∏ p ∈ Finset.range (N + 2 + k), f p =
      f N * f (N + 1) * ∏ r ∈ Finset.range (N + k), f (sh N r) := by
  rw [show N + 2 + k = N + (k + 1 + 1) by omega, Finset.prod_range_add, Finset.prod_range_succ',
    Finset.prod_range_succ', Finset.prod_range_add]
  have h1 : ∏ r ∈ Finset.range N, f (sh N r) = ∏ r ∈ Finset.range N, f r :=
    Finset.prod_congr rfl fun r hr => by rw [sh_of_lt (Finset.mem_range.mp hr)]
  have h2 : ∏ t ∈ Finset.range k, f (sh N (N + t)) = ∏ t ∈ Finset.range k, f (N + (t + 1 + 1)) :=
    Finset.prod_congr rfl fun t _ => by rw [sh_of_ge (by omega)]; ring_nf
  rw [h1, h2]
  simp only [add_zero, zero_add]
  ac_rfl

/-- The first `N` letters of a word on `N + 2` letters. -/
def restr {N : ℕ} (y : Fin (N + 2) → Fin 2) : Fin N → Fin 2 := fun j => y ⟨j.val, by omega⟩

theorem lab_sh {N k : ℕ} (z : Fin k → Fin 2) (y : Fin (N + 2) → Fin 2) (r : ℕ) :
    lab z y (sh N r) = lab z (restr y) r := by
  unfold lab sh
  by_cases hr : r < N
  · simp only [hr, if_true, show r < N + 2 by omega]
    rw [wordAt_of_lt _ (by omega), wordAt_of_lt _ hr]; rfl
  · simp only [hr, if_false, show ¬ r + 2 < N + 2 by omega]
    congr 1; omega

/-- **ρ of `d ⊔ ∩`**: the cap form on the two new points times ρ of `d` on the old ones. The
matching is `d`'s, conjugated by the shift past the new pair, so the weights match factor by
factor. -/
theorem rho_capD (q : K) {N k : ℕ} (D : TLDiagram N k) (z : Fin k → Fin 2)
    (y : Fin (N + 2) → Fin 2) :
    rho q (capD D) z y = rho q D z (restr y) * capE q (wordAt y N) (wordAt y (N + 1)) := by
  rw [rho_eq_Wt, rho_eq_Wt, Wt_congr q (π' := addPi N (partner D.w)) (fun p hp => partner_capD D hp)]
  unfold Wt
  rw [prod_range_sh, addPi_n, addPi_n1, if_pos (by omega), if_neg (by omega), mul_one]
  have hN : arcW q (N + 2) (lab z y) N (N + 1) = capE q (wordAt y N) (wordAt y (N + 1)) := by
    unfold arcW; rw [if_pos (by omega), lab_of_lt z y (by omega), lab_of_lt z y (by omega)]
  rw [hN, mul_comm]
  congr 1
  refine Finset.prod_congr rfl fun r _ => ?_
  rw [addPi_sh]
  simp only [sh_lt_sh]
  split_ifs with hlt
  · unfold arcW
    rw [lab_sh, lab_sh]
    have e1 : sh N (partner D.w r) < N + 2 ↔ partner D.w r < N := by unfold sh; split_ifs <;> omega
    have e2 : N + 2 ≤ sh N r ↔ N ≤ r := by unfold sh; split_ifs <;> omega
    simp only [e1, e2]
  · rfl

/-- **ρ of the cap** `N + 2 → N`: the cap form on the last two bottom points, the identity on the
others. -/
theorem rho_Cap (q : K) (N : ℕ) (x : Fin N → Fin 2) (y : Fin (N + 2) → Fin 2) :
    rho q (TLRect.Cap N) x y =
      (if x = restr y then 1 else 0) * capE q (wordAt y N) (wordAt y (N + 1)) := by
  rw [Cap_eq_capD, rho_capD, rho_id_apply]

/-- **Stacking a diagram on the cap**: `ρ(D) ∘ ρ(∩) = ρ(D ⊔ ∩)`. -/
theorem rho_mul_Cap (q : K) {N k : ℕ} (D : TLDiagram N k) :
    rhoL q D ∘ₗ rhoL q (TLRect.Cap N) = rhoL q (capD D) := by
  refine ext_coeff fun z y => ?_
  rw [coeff_comp]
  simp only [coeff_rhoL]
  rw [rho_capD]
  simp_rw [rho_Cap, ← mul_assoc, mul_ite, mul_one, mul_zero, ite_mul, zero_mul]
  rw [Finset.sum_ite_eq' Finset.univ (restr y), if_pos (Finset.mem_univ _)]


/-- The cap as the lower diagram, entered from the bottom. -/
theorem Cap_P1_bot (N : ℕ) {i : ℕ} (hi : i < N) : P1 (N + 2) N (TLRect.Cap N).w (.bot i) = .mid i := by
  simp only [TLRect.Cap]; rw [P1_bot]
  simp (disch := omega) only [partner_mkD, sw4_r, if_neg, Pt.mid.injEq]
  omega

theorem Cap_P1_botN (N : ℕ) : P1 (N + 2) N (TLRect.Cap N).w (.bot N) = .bot (N + 1) := by
  simp only [TLRect.Cap]; rw [P1_bot]
  simp (disch := omega) only [partner_mkD, sw4_a, if_pos]

theorem Cap_P1_botN1 (N : ℕ) : P1 (N + 2) N (TLRect.Cap N).w (.bot (N + 1)) = .bot N := by
  simp only [TLRect.Cap]; rw [P1_bot]
  simp (disch := omega) only [partner_mkD, sw4_b, if_pos]

/-- The cap as the lower diagram, entered from the middle: straight down. -/
theorem Cap_P1_mid (N : ℕ) {j : ℕ} (hj : j < N) : P1 (N + 2) N (TLRect.Cap N).w (.mid j) = .bot j := by
  simp only [TLRect.Cap]; rw [P1_mid]
  simp (disch := omega) only [partner_mkD, sw4_r, if_pos, Pt.bot.injEq]
  omega

set_option maxHeartbeats 1600000 in
/-- **The cap under a diagram** (walk level): stacking `D : N → k` on the cap `N + 2 → N` gives
`D ⊔ ∩`, with no loop. Every middle point goes straight down through the cap to a bottom point,
so each walk has at most two steps and no middle point is left on a closed loop. -/
theorem Cap_comp (N : ℕ) {k : ℕ} (D : TLDiagram N k) :
    (TLRect.Cap N).comp D = some (capD D, 0) := by
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) (loops_zero _ _ fun x hx =>
    mem_pathMids_bot _ _ (i := x) (by omega) (Cap_P1_bot N hx))
  rw [compPartner_def, partner_capD D hp]
  by_cases hpN : p < N
  · rw [ptOf_lt (by omega)]
    simp only [endOf]
    rw [Cap_P1_bot N hpN]
    dsimp only
    rw [walk_false_pos _ _ (by omega), P2_mid_at]
    obtain ⟨-, -, hlt⟩ := pinv D (p := p) (by omega)
    have ha : addPi N (partner D.w) p = sh N (partner D.w p) := by
      unfold addPi; rw [if_neg (by omega), if_neg (by omega), show unsh N p = p by unfold unsh; simp [hpN]]
    rw [ha]
    by_cases hq : partner D.w p < N
    · simp only [at2, if_pos hq]
      rw [walk_true_pos _ _ (by omega), Cap_P1_mid N hq]
      simp only [posOf, sh, if_pos hq]
    · simp only [at2, if_neg hq, posOf, sh]
      omega
  by_cases hN : p = N
  · rw [hN]
    rw [ptOf_lt (by omega)]
    simp only [endOf]
    rw [Cap_P1_botN N, addPi_n]
    rfl
  by_cases hN1 : p = N + 1
  · rw [hN1]
    rw [ptOf_lt (by omega)]
    simp only [endOf]
    rw [Cap_P1_botN1 N, addPi_n1]
    rfl
  · rw [ptOf_ge (by omega)]
    simp only [endOf]
    rw [show N + 2 + k - 1 - p = N + k - 1 - (p - 2) by omega, P2_top_at D.w (by omega)]
    obtain ⟨-, -, hlt⟩ := pinv D (p := p - 2) (by omega)
    have ha : addPi N (partner D.w) p = sh N (partner D.w (p - 2)) := by
      unfold addPi; rw [if_neg hN, if_neg hN1, show unsh N p = p - 2 by unfold unsh; simp; omega]
    rw [ha]
    by_cases hq : partner D.w (p - 2) < N
    · simp only [at2, if_pos hq]
      rw [walk_true_pos _ _ (by omega), Cap_P1_mid N hq]
      simp only [posOf, sh, if_pos hq]
    · simp only [at2, if_neg hq, posOf, sh]
      omega

/-! ## ρ on morphisms, and the functoriality induction -/

section Morphisms
variable (q : K) {δ : K}

/-- ρ extended linearly to the morphisms of `TLCat K δ`: the linear map
`∑_d f(d) ρ(d) : (K²)^{⊗X.n} → (K²)^{⊗Y.n}`. -/
noncomputable def rhoM {X Y : TLCat K δ} (f : X ⟶ Y) :
    ((Fin X.n → Fin 2) → K) →ₗ[K] ((Fin Y.n → Fin 2) → K) :=
  ∑ d : TLDiagram X.n Y.n, f d • rhoL q d

theorem coeff_rhoM {X Y : TLCat K δ} (f : X ⟶ Y) (x : Fin Y.n → Fin 2) (y : Fin X.n → Fin 2) :
    coeff (rhoM q f) x y = ∑ d, f d * rho q d x y := by
  simp [rhoM]

theorem rhoM_dg {n m : ℕ} (d : TLDiagram n m) : rhoM q (dg (δ := δ) d) = rhoL q d := by
  unfold rhoM
  simp_rw [dg_apply, ite_smul, one_smul, zero_smul]
  rw [Finset.sum_ite_eq' Finset.univ d, if_pos (Finset.mem_univ _)]

theorem rhoM_add {X Y : TLCat K δ} (f g : X ⟶ Y) : rhoM q (f + g) = rhoM q f + rhoM q g := by
  unfold rhoM
  simp_rw [hom_add_apply, add_smul]
  exact Finset.sum_add_distrib

theorem rhoM_smul {X Y : TLCat K δ} (r : K) (f : X ⟶ Y) : rhoM q (r • f) = r • rhoM q f := by
  unfold rhoM
  simp_rw [hom_smul_apply, mul_smul]
  rw [Finset.smul_sum]

theorem rhoM_zero {X Y : TLCat K δ} : rhoM q (0 : X ⟶ Y) = 0 := by
  have := rhoM_smul q (0 : K) (0 : X ⟶ Y)
  rwa [zero_smul, zero_smul] at this

theorem rhoM_sum {X Y : TLCat K δ} {ι : Type*} [DecidableEq ι] (s : Finset ι) (f : ι → (X ⟶ Y)) :
    rhoM q (∑ j ∈ s, f j) = ∑ j ∈ s, rhoM q (f j) := by
  induction s using Finset.induction_on with
  | empty => simp [rhoM_zero]
  | insert a s ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, rhoM_add, ih]

theorem rhoM_id (n : ℕ) : rhoM q (𝟙 (obj δ n)) = LinearMap.id := by
  rw [id_eq_dg, rhoM_dg, rho_id]

/-- `f` is **good** if ρ is multiplicative on every composite starting with `f`. -/
def Good {X Y : TLCat K δ} (f : X ⟶ Y) : Prop :=
  ∀ (Z : TLCat K δ) (g : Y ⟶ Z), rhoM q (f ≫ g) = rhoM q g ∘ₗ rhoM q f

variable {q}

theorem good_add {X Y : TLCat K δ} {f f' : X ⟶ Y} (hf : Good q f) (hf' : Good q f') :
    Good q (f + f') := fun Z g => by
  rw [Preadditive.add_comp, rhoM_add, rhoM_add, hf, hf', LinearMap.comp_add]

theorem good_smul {X Y : TLCat K δ} (r : K) {f : X ⟶ Y} (hf : Good q f) : Good q (r • f) :=
  fun Z g => by rw [Linear.smul_comp, rhoM_smul, rhoM_smul, hf, LinearMap.comp_smul]

theorem good_zero {X Y : TLCat K δ} : Good q (0 : X ⟶ Y) := fun Z g => by
  rw [Limits.zero_comp, rhoM_zero, rhoM_zero, LinearMap.comp_zero]

theorem good_sum {X Y : TLCat K δ} {ι : Type*} [DecidableEq ι] (s : Finset ι) (f : ι → (X ⟶ Y))
    (hf : ∀ j ∈ s, Good q (f j)) : Good q (∑ j ∈ s, f j) := by
  induction s using Finset.induction_on with
  | empty => rw [Finset.sum_empty]; exact good_zero
  | insert a s ha ih =>
    rw [Finset.sum_insert ha]
    exact good_add (hf a (Finset.mem_insert_self a s))
      (ih fun j hj => hf j (Finset.mem_insert_of_mem hj))

theorem good_comp {X Y Z : TLCat K δ} {f : X ⟶ Y} {f' : Y ⟶ Z} (hf : Good q f) (hf' : Good q f') :
    Good q (f ≫ f') := fun W g => by
  rw [Category.assoc, hf, hf', hf, LinearMap.comp_assoc]

theorem good_id (n : ℕ) : Good q (𝟙 (obj δ n)) := fun Z g => by
  rw [Category.id_comp, rhoM_id, LinearMap.comp_id]

/-- Goodness is linear: it suffices to check the diagrams. -/
theorem good_of_dg {n m : ℕ} (h : ∀ d : TLDiagram n m, Good q (dg (δ := δ) d))
    (f : obj δ n ⟶ obj δ m) : Good q f := by
  rw [eq_sum_dg δ f]
  exact good_sum _ _ fun d _ => good_smul _ (h d)

/-- A diagram is good as soon as ρ is multiplicative on its stackings with diagrams. -/
theorem good_dg_of {n m : ℕ} (d1 : TLDiagram n m)
    (h : ∀ (k : ℕ) (d2 : TLDiagram m k) (e : TLDiagram n k) (L : ℕ), d1.comp d2 = some (e, L) →
      rhoL q d2 ∘ₗ rhoL q d1 = δ ^ L • rhoL q e) : Good q (dg (δ := δ) d1) := by
  intro Z g
  change obj δ m ⟶ obj δ Z.n at g
  rw [eq_sum_dg δ g, Preadditive.comp_sum, rhoM_sum, rhoM_sum, sum_comp]
  refine Finset.sum_congr rfl fun d2 _ => ?_
  rw [Linear.comp_smul, rhoM_smul, rhoM_smul, LinearMap.smul_comp]
  congr 1
  obtain ⟨e, L, he, -⟩ := comp_planar d1 d2
  rw [dg_comp he, rhoM_smul, rhoM_dg, rhoM_dg, rhoM_dg, h _ d2 e L he]

end Morphisms


/-! ## The generators are good; the induction -/

/-- Contracting coefficients `A` with the weights of the cap: only `restr y` survives. -/
theorem sum_mul_rhoCap (q : K) {α : Type*} {N : ℕ} (A : α → (Fin N → Fin 2) → K)
    (z : α) (y : Fin (N + 2) → Fin 2) :
    ∑ x, A z x * rho q (TLRect.Cap N) x y = A z (restr y) * capE q (wordAt y N) (wordAt y (N + 1)) := by
  simp_rw [rho_Cap, ← mul_assoc, mul_ite, mul_one, mul_zero, ite_mul, zero_mul]
  rw [Finset.sum_ite_eq' Finset.univ (restr y), if_pos (Finset.mem_univ _)]

/-- A word on `N` letters followed by `0, 1`. -/
def extW {N : ℕ} (x : Fin N → Fin 2) : Fin (N + 2) → Fin 2 := fun j =>
  if h : j.val < N then x ⟨j.val, h⟩ else if j.val = N then 0 else 1

/-- **ρ(∩) cancels on the right**: it is surjective (it sends the word `x 0 1` to `x`, as
`E[0, 1] = 1`). -/
theorem mul_Cap_cancel (q : K) {c N : ℕ}
    {A B : ((Fin N → Fin 2) → K) →ₗ[K] ((Fin c → Fin 2) → K)}
    (h : A ∘ₗ rhoL q (TLRect.Cap N) = B ∘ₗ rhoL q (TLRect.Cap N)) : A = B := by
  refine ext_coeff fun z x => ?_
  have := congrArg (fun F => coeff F z (extW x)) h
  simp only [coeff_comp, coeff_rhoL] at this
  rw [sum_mul_rhoCap q (coeff A), sum_mul_rhoCap q (coeff B)] at this
  have hr : restr (extW x) = x := by funext j; simp [restr, extW, j.isLt]
  have h0 : wordAt (extW x) N = 0 := by rw [wordAt_of_lt _ (by omega)]; simp [extW]
  have h1 : wordAt (extW x) (N + 1) = 1 := by rw [wordAt_of_lt _ (by omega)]; simp [extW]
  rw [hr, h0, h1] at this
  simpa [capE] using this

/-- Morphisms between strand counts of different parity are zero: there is no diagram. -/
theorem hom_eq_zero_of_odd {δ : K} {n m : ℕ} (h : (n + m) % 2 = 1) (f : obj δ n ⟶ obj δ m) :
    f = 0 := by
  funext d
  have : Fintype.card (TLDiagram n m) = 0 := by rw [card_general, if_neg (by omega)]
  exact ((Fintype.card_eq_zero_iff.mp this).false d).elim

section Generators
variable {q δ : K} (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q))
include hq hδ

theorem good_U (N i : ℕ) (h : i + 1 < N) : Good q (dg (δ := δ) (TLRect.U N i h)) :=
  good_dg_of _ fun _ d2 _ _ he => by rw [hδ]; exact rho_U_left q hq h d2 he

omit hq hδ in
theorem good_Cap (N : ℕ) : Good q (dg (δ := δ) (TLRect.Cap N)) :=
  good_dg_of _ fun _ d2 e L he => by
    rw [Cap_comp] at he
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Option.some.inj he)
    rw [rho_mul_Cap, pow_zero, one_smul]

theorem good_toEnd (n : ℕ) (x : TLFin K δ n) : Good q (toEnd δ n x).asHom := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    rw [toEnd_e]
    exact good_U hq hδ (n + 1) i.val _
  | algebraMap r =>
    rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one]
    exact good_smul r (good_id (n + 1))
  | add x y _ _ hx hy => rw [map_add, toEnd_add_asHom]; exact good_add hx hy
  | mul x y _ _ hx hy => rw [toEnd_mul]; exact good_comp hy hx

/-- **Square diagrams are good**: each is a loop-free product of generators (`dg_mem_range`). -/
theorem good_square (N : ℕ) (d : TLDiagram N N) : Good q (dg (δ := δ) d) := by
  cases N with
  | zero =>
    have : d = TLDiagram.id 0 := TLDiagram.ext' (by
      have h1 := d.len; have h2 := (TLDiagram.id 0).len
      rw [List.length_eq_zero_iff.mp h1, List.length_eq_zero_iff.mp h2])
    rw [this, ← id_eq_dg]; exact good_id 0
  | succ n =>
    obtain ⟨x, hx⟩ := dg_mem_range δ n d
    rw [show dg (δ := δ) d = (toEnd δ n x).asHom from (congrArg End.asHom hx).symm]; exact good_toEnd hq hδ n x

/-- **The cup is good**: `∩ ≫ ∪ = U_N`, both `∩` and `U_N` are good, and `ρ(∩)` cancels on the
right. -/
theorem good_Cup (N : ℕ) : Good q (dg (δ := δ) (TLRect.Cup N)) := by
  intro Z g
  apply mul_Cap_cancel q (N := N)
  have h2 : dg (δ := δ) (TLRect.Cap N) ≫ dg (TLRect.Cup N) = dg (TLRect.U (N + 2) N (by omega)) :=
    dg_comp0 δ Cap_comp_Cup
  rw [← rhoM_dg q (δ := δ) (TLRect.Cap N), ← good_Cap N _ (dg (TLRect.Cup N) ≫ g),
    ← Category.assoc, h2, good_U hq hδ _ _ _ _ g, ← h2, good_Cap N _ (dg (TLRect.Cup N)),
    LinearMap.comp_assoc]

/-- **Diagrams `n → m` with `n ≤ m` are good.** Induction on `m − n`: precompose with the cap
`n + 2 → n`, which is good and whose ρ cancels on the right. -/
theorem good_le : ∀ (k n m : ℕ), m - n = k → n ≤ m → ∀ f : obj δ n ⟶ obj δ m, Good q f := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro n m hk hnm f
    by_cases hpar : (n + m) % 2 = 1
    · rw [hom_eq_zero_of_odd hpar f]; exact good_zero
    by_cases heq : n = m
    · subst heq; exact good_of_dg (good_square hq hδ n) f
    have hC := ih (m - (n + 2)) (by omega) (n + 2) m rfl (by omega) (dg (TLRect.Cap n) ≫ f)
    intro Z g
    apply mul_Cap_cancel q (N := n)
    rw [← rhoM_dg q (δ := δ) (TLRect.Cap n), ← good_Cap n _ (f ≫ g), ← Category.assoc, hC,
      good_Cap n _ f, LinearMap.comp_assoc]

/-- **Diagrams `n → m` with `m ≤ n` are good**, when `δ` is not a zero divisor. Induction on
`n − m`: `δ • f = (f ≫ ∪) ≫ ∩` is good, and `δ` cancels. -/
theorem good_ge (hnzd : ∀ a : K, δ * a = 0 → a = 0) :
    ∀ (k n m : ℕ), n - m = k → m ≤ n → ∀ f : obj δ n ⟶ obj δ m, Good q f := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro n m hk hnm f
    by_cases hpar : (n + m) % 2 = 1
    · rw [hom_eq_zero_of_odd hpar f]; exact good_zero
    by_cases heq : n = m
    · subst heq; exact good_of_dg (good_square hq hδ n) f
    have hU := ih (n - (m + 2)) (by omega) n (m + 2) rfl (by omega) (f ≫ dg (TLRect.Cup m))
    have hδf : Good q (δ • f) := by
      have e : δ • f = (f ≫ dg (TLRect.Cup m)) ≫ dg (TLRect.Cap m) := by
        rw [Category.assoc, cupH_capH, Linear.comp_smul, Category.comp_id]
      rw [e]; exact good_comp hU (good_Cap m)
    intro Z g
    have h := hδf Z g
    rw [Linear.smul_comp, rhoM_smul, rhoM_smul, LinearMap.comp_smul] at h
    refine ext_coeff fun a b => ?_
    have := congrArg (fun F => coeff F a b) h
    simp only [coeff_smul] at this
    exact sub_eq_zero.mp (hnzd _ (by rw [mul_sub, this, sub_self]))

/-- **Every morphism is good** (with `δ` not a zero divisor). -/
theorem good_all (hnzd : ∀ a : K, δ * a = 0 → a = 0) {n m : ℕ} (f : obj δ n ⟶ obj δ m) :
    Good q f := by
  rcases le_total n m with h | h
  · exact good_le hq hδ _ n m rfl h f
  · exact good_ge hq hδ hnzd _ n m rfl h f

end Generators

/-- **Functoriality of ρ, when `δ = −(q + q⁻¹)` is not a zero divisor.** -/
theorem rho_comp_of_nzd (q : K) (hq : IsUnit q)
    (hnzd : ∀ a : K, -(q + Ring.inverse q) * a = 0 → a = 0) {n m k : ℕ} {d1 : TLDiagram n m}
    {d2 : TLDiagram m k} {e : TLDiagram n k} {L : ℕ} (he : d1.comp d2 = some (e, L)) :
    rhoL q d2 ∘ₗ rhoL q d1 = (-(q + Ring.inverse q)) ^ L • rhoL q e := by
  have h := good_all (δ := -(q + Ring.inverse q)) hq rfl hnzd (dg d1) (obj _ k) (dg d2)
  rw [dg_comp he, rhoM_smul, rhoM_dg, rhoM_dg, rhoM_dg] at h
  exact h.symm

/-! ## Removing the hypothesis on `δ`: the generic case -/

theorem map_ringInverse {A B : Type*} [CommRing A] [CommRing B] (φ : A →+* B) {q : A}
    (hq : IsUnit q) : φ (Ring.inverse q) = Ring.inverse (φ q) := by
  obtain ⟨v, rfl⟩ := hq
  rw [Ring.inverse_unit]
  change φ ↑v⁻¹ = Ring.inverse ((Units.map (φ : A →* B) v : Bˣ) : B)
  rw [Ring.inverse_unit, Units.coe_map_inv]
  rfl

theorem map_rho {A B : Type*} [CommRing A] [CommRing B] (φ : A →+* B) {q : A} (hq : IsUnit q)
    {n m : ℕ} (d : TLDiagram n m) (x : Fin m → Fin 2) (y : Fin n → Fin 2) :
    φ (rho q d x y) = rho (φ q) d x y := by
  rw [rho_apply, rho_apply, map_list_prod, List.map_map]
  congr 1
  refine List.map_congr_left fun a _ => ?_
  obtain ⟨t, i, j⟩ := a
  have hinv := map_ringInverse φ hq
  cases t <;> simp only [Function.comp, arcVal]
  · generalize wordAt y i = a; generalize wordAt y j = b
    fin_cases a <;> fin_cases b <;> simp [capE, hinv]
  · generalize wordAt x i = a; generalize wordAt x j = b
    fin_cases a <;> fin_cases b <;> simp [cupX]
  · split_ifs <;> simp

/-- The generic ring: Laurent polynomials over `ℤ`, with `q = T`. -/
abbrev Kgen := LaurentPolynomial ℤ

theorem nzd_gen (a : Kgen) (h : -(LaurentPolynomial.T 1 + Ring.inverse (LaurentPolynomial.T 1)) * a = 0) :
    a = 0 := by
  rcases mul_eq_zero.mp h with h0 | h0
  · exfalso
    have hu : IsUnit (LaurentPolynomial.T 1 : Kgen) := LaurentPolynomial.isUnit_T 1
    let ψ : Kgen →+* ℤ := LaurentPolynomial.eval₂ (Int.castRingHom ℤ) 1
    have h1 : ψ (LaurentPolynomial.T 1) = 1 := by
      simp [ψ, LaurentPolynomial.eval₂_T]
    have := congrArg ψ h0
    rw [map_neg, map_add, map_ringInverse ψ hu, h1, Ring.inverse_one, map_zero] at this
    omega
  · exact h0

/-- **Functoriality of ρ for every pair of composable diagrams** (M7). Over any commutative
ring, with `q` a unit and `δ = −(q + q⁻¹)`: if stacking `d₂` on `d₁` gives `e` with `L` closed
loops, then `ρ(d₂) ρ(d₁) = δ^L ρ(e)`. The identity has integer-Laurent-polynomial entries in
`q`, so it suffices to prove it for `q = T` in `ℤ[T, T⁻¹]` (then map `T ↦ q`); there `δ` is not a
zero divisor, which is what the induction `good_all` needs. -/
theorem rho_comp (q : K) (hq : IsUnit q) {n m k : ℕ} {d1 : TLDiagram n m}
    {d2 : TLDiagram m k} {e : TLDiagram n k} {L : ℕ} (he : d1.comp d2 = some (e, L)) :
    rhoL q d2 ∘ₗ rhoL q d1 = (-(q + Ring.inverse q)) ^ L • rhoL q e := by
  have hu : IsUnit (LaurentPolynomial.T 1 : Kgen) := LaurentPolynomial.isUnit_T 1
  have h0 := rho_comp_of_nzd (LaurentPolynomial.T 1 : Kgen) hu nzd_gen he
  let φ : Kgen →+* K := LaurentPolynomial.eval₂ (Int.castRingHom K) hq.unit
  have hφ : φ (LaurentPolynomial.T 1) = q := by
    simp [φ, LaurentPolynomial.eval₂_T]
  refine ext_coeff fun z y => ?_
  have := congrArg (fun F => φ (coeff F z y)) h0
  simp only [coeff_comp, coeff_smul, coeff_rhoL, map_sum, map_mul, map_pow,
    map_neg, map_add, map_rho φ hu, map_ringInverse φ hu, hφ] at this
  simpa [coeff_comp] using this

/-! ## The functor -/

section Functor
variable {q δ : K} (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q))
include hq hδ

/-- Every morphism of `TLCat K δ` is good, for `δ = −(q + q⁻¹)` and `q` a unit. -/
theorem good (X Y : TLCat K δ) (f : X ⟶ Y) : Good q f :=
  good_of_dg (n := X.n) (m := Y.n) (fun d => good_dg_of d fun _ _ _ _ he => by
    have h := rho_comp q hq he; rwa [← hδ] at h) f

/-- `ρ` of a composite of morphisms is the product of the `ρ`s. -/
theorem rhoM_comp {X Y Z : TLCat K δ} (f : X ⟶ Y) (g : Y ⟶ Z) :
    rhoM q (f ≫ g) = rhoM q g ∘ₗ rhoM q f := good hq hδ X Y f Z g

omit hq hδ in
theorem rhoM_id' (X : TLCat K δ) : rhoM q (𝟙 X) = LinearMap.id := rhoM_id q X.n

/-- **M7: the fibre functor** `ρ : TLCat K δ ⥤ ModuleCat K`, for `q` a unit of `K` and
`δ = −(q + q⁻¹)`. The object with `n` strands goes to `(K²)^{⊗n}`, modelled as the functions on
words `Fin n → Fin 2` (the corpus model of `RTL.rho`), and a morphism `f` to the linear map
`rhoM q f`. Functoriality is `rho_comp`. -/
noncomputable def rhoF : TLCat K δ ⥤ ModuleCat.{u} K where
  obj X := ModuleCat.of K ((Fin X.n → Fin 2) → K)
  map f := ModuleCat.ofHom (rhoM q f)
  map_id X := by
    rw [rhoM_id']; rfl
  map_comp f g := by
    rw [rhoM_comp hq hδ]; rfl

theorem rhoF_obj (X : TLCat K δ) : (rhoF hq hδ).obj X = ModuleCat.of K ((Fin X.n → Fin 2) → K) :=
  rfl

theorem rhoF_map {X Y : TLCat K δ} (f : X ⟶ Y) :
    (rhoF hq hδ).map f = ModuleCat.ofHom (rhoM q f) := rfl

/-- On a basis diagram the functor is `ρ q d`, the linear map with the corpus weights. -/
theorem rhoF_map_dg {n m : ℕ} (d : TLDiagram n m) :
    (rhoF hq hδ).map (dg (δ := δ) d) = ModuleCat.ofHom (rhoL q d) := by
  rw [rhoF_map, rhoM_dg]

instance : (rhoF hq hδ).Additive where
  map_add {X Y f g} := by
    rw [rhoF_map, rhoF_map, rhoF_map, rhoM_add]; rfl

instance : (rhoF hq hδ).Linear K where
  map_smul {X Y} f r := by
    rw [rhoF_map, rhoF_map, rhoM_smul]; rfl

end Functor

/-! ## Faithfulness on every `Hom(n, m)` -/

/-- `d ⊔ ∪`: the diagram `D : n → m` with two new top points `m, m+1` joined by a cup (the
matching of `addD`, read with `m + 2` top points). -/
def cupD {n m : ℕ} (D : TLDiagram n m) : TLDiagram n (m + 2) :=
  mkD n (m + 2) (addPi n (partner D.w))
    (by have := addPi_invol (isInvol_partner D); rwa [show n + 1 + (m + 1) = n + (m + 2) by omega] at this)
    (by have := addPi_nonCross (nonCross_partner D)
        rwa [show n + 1 + (m + 1) = n + (m + 2) by omega] at this)

theorem partner_cupD {n m : ℕ} (D : TLDiagram n m) {p : ℕ} (hp : p < n + (m + 2)) :
    partner (cupD D).w p = addPi n (partner D.w) p := partner_mkD hp

theorem Cup_P2_mid (m : ℕ) {j : ℕ} (hj : j < m) : P2 m (m + 2) (TLRect.Cup m).w (.mid j) = .top j := by
  simp only [TLRect.Cup]; rw [P2_mid]
  simp (disch := omega) only [partner_mkD, sw4_r, if_neg, Pt.top.injEq]
  omega

theorem Cup_P2_top (m : ℕ) {l : ℕ} (hl : l < m) : P2 m (m + 2) (TLRect.Cup m).w (.top l) = .mid l := by
  simp only [TLRect.Cup]; rw [P2_top]
  simp (disch := omega) only [partner_mkD, sw4_r, if_pos, Pt.mid.injEq]
  omega

theorem Cup_P2_topm (m : ℕ) : P2 m (m + 2) (TLRect.Cup m).w (.top m) = .top (m + 1) := by
  simp only [TLRect.Cup]; rw [P2_top]
  simp (disch := omega) only [partner_mkD, sw4_b, if_neg, Pt.top.injEq]
  omega

theorem Cup_P2_topm1 (m : ℕ) : P2 m (m + 2) (TLRect.Cup m).w (.top (m + 1)) = .top m := by
  simp only [TLRect.Cup]; rw [P2_top]
  simp (disch := omega) only [partner_mkD, sw4_a, if_neg, Pt.top.injEq]
  omega

set_option maxHeartbeats 1600000 in
/-- **A diagram under the cup** (walk level): `D : n → m` followed by the cup `m → m + 2` is
`D ⊔ ∪`, with no loop: every middle point goes straight up through the cup. -/
theorem comp_Cup {n m : ℕ} (D : TLDiagram n m) : D.comp (TLRect.Cup m) = some (cupD D, 0) := by
  refine comp_eq_some _ _ _ _ (fun p hp => ?_) (loops_zero _ _ fun x hx =>
    mem_pathMids_top _ _ (l := x) (by omega) (Cup_P2_top m hx))
  rw [compPartner_def, partner_cupD D hp]
  by_cases hpn : p < n
  · rw [ptOf_lt hpn]
    simp only [endOf]
    rw [P1_bot']
    obtain ⟨-, -, hlt⟩ := pinv D (p := p) (by omega)
    have ha : addPi n (partner D.w) p = sh n (partner D.w p) := by
      unfold addPi; rw [if_neg (by omega), if_neg (by omega), show unsh n p = p by unfold unsh; simp [hpn]]
    rw [ha]
    by_cases hq : partner D.w p < n
    · simp only [at1, if_pos hq, posOf, sh]
    · simp only [at1, if_neg hq]
      rw [walk_false_pos _ _ (by omega), Cup_P2_mid m (by omega)]
      simp only [posOf, sh, if_neg hq]
      omega
  by_cases hN : p = n
  · rw [hN, ptOf_ge (by omega), show n + (m + 2) - 1 - n = m + 1 by omega]
    simp only [endOf]
    rw [Cup_P2_topm1 m, addPi_n]
    simp only [posOf]; omega
  by_cases hN1 : p = n + 1
  · rw [hN1, ptOf_ge (by omega), show n + (m + 2) - 1 - (n + 1) = m by omega]
    simp only [endOf]
    rw [Cup_P2_topm m, addPi_n1]
    simp only [posOf]; omega
  · rw [ptOf_ge (by omega)]
    simp only [endOf]
    rw [Cup_P2_top m (by omega)]
    dsimp only
    rw [walk_true_pos _ _ (by omega), P1_mid_at,
      show n + m - 1 - (n + (m + 2) - 1 - p) = p - 2 by omega]
    obtain ⟨-, -, hlt⟩ := pinv D (p := p - 2) (by omega)
    have ha : addPi n (partner D.w) p = sh n (partner D.w (p - 2)) := by
      unfold addPi; rw [if_neg hN, if_neg hN1, show unsh n p = p - 2 by unfold unsh; simp; omega]
    rw [ha]
    by_cases hq : partner D.w (p - 2) < n
    · simp only [at1, if_pos hq, posOf, sh]
    · simp only [at1, if_neg hq]
      rw [walk_false_pos _ _ (by omega), Cup_P2_mid m (by omega)]
      simp only [posOf, sh, if_neg hq]
      omega

/-- Inserting the pair `n, n+1` is injective on matchings. -/
theorem addPi_inj {n T : ℕ} {π π' : ℕ → ℕ} (h : ∀ p < T + 2, addPi n π p = addPi n π' p) :
    ∀ r < T, π r = π' r := by
  intro r hr
  have := h (sh n r) (by unfold sh; split_ifs <;> omega)
  rw [addPi_sh, addPi_sh] at this
  have := congrArg (unsh n) this
  rwa [unsh_sh, unsh_sh] at this

theorem capD_injective {N k : ℕ} : Function.Injective (capD (N := N) (k := k)) := by
  intro D D' h
  refine ext_partner fun p hp => ?_
  refine addPi_inj (n := N) (T := N + k) (fun r hr => ?_) p hp
  rw [← partner_capD D (by omega), ← partner_capD D' (by omega), h]

theorem cupD_injective {n m : ℕ} : Function.Injective (cupD (n := n) (m := m)) := by
  intro D D' h
  refine ext_partner fun p hp => ?_
  refine addPi_inj (n := n) (T := n + m) (fun r hr => ?_) p hp
  rw [← partner_cupD D (by omega), ← partner_cupD D' (by omega), h]

theorem hom_ext_dg {δ : K} {n m : ℕ} {f g : obj δ n ⟶ obj δ m} (h : ∀ d, f d = g d) : f = g :=
  funext h

/-- Precomposing with the cap is injective on morphisms: it sends the basis diagram `d` to the
basis diagram `d ⊔ ∩`, injectively. -/
theorem cap_comp_coeff {δ : K} {N k : ℕ} (f : obj δ N ⟶ obj δ k) (D : TLDiagram N k) :
    (dg (δ := δ) (TLRect.Cap N) ≫ f) (capD D) = f D := by
  conv_lhs => rw [eq_sum_dg δ f]
  rw [Preadditive.comp_sum, hom_sum_apply]
  simp_rw [Linear.comp_smul, dg_comp0 δ (Cap_comp N _), hom_smul_apply, dg_apply,
    capD_injective.eq_iff, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_ite_eq Finset.univ D, if_pos (Finset.mem_univ _)]

theorem comp_cup_coeff {δ : K} {n m : ℕ} (f : obj δ n ⟶ obj δ m) (D : TLDiagram n m) :
    (f ≫ dg (δ := δ) (TLRect.Cup m)) (cupD D) = f D := by
  conv_lhs => rw [eq_sum_dg δ f]
  rw [Preadditive.sum_comp, hom_sum_apply]
  simp_rw [Linear.smul_comp, dg_comp0 δ (comp_Cup _), hom_smul_apply, dg_apply,
    cupD_injective.eq_iff, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_ite_eq Finset.univ D, if_pos (Finset.mem_univ _)]

section Faithful
variable {q δ : K} (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q))
include hq hδ

omit hδ in
/-- **Faithful on `Hom(n, n)`**: the corpus theorem `RTL.Inj.rho_linearIndependent` (the
weight families `ρ q d`, `d : n → n`, are linearly independent over any commutative ring), read on the
coefficients of `rhoM`. -/
theorem rhoM_injective_square (n : ℕ) {f g : obj δ n ⟶ obj δ n} (h : rhoM q f = rhoM q g) :
    f = g := by
  have hli := RTL.Inj.rho_linearIndependent q hq n
  rw [Fintype.linearIndependent_iff] at hli
  have h0 : ∑ d, (f d - g d) • rho q d = 0 := by
    funext x y
    have := congrArg (fun F => coeff F x y) h
    dsimp only at this
    rw [coeff_rhoM, coeff_rhoM] at this
    erw [Finset.sum_apply, Finset.sum_apply]
    show ∑ d, (f d - g d) * rho q d x y = 0
    simp only [sub_mul, Finset.sum_sub_distrib, this, sub_self]
  exact funext fun d => sub_eq_zero.mp (hli _ h0 d)

/-- **M7: ρ is faithful on every `Hom(n, m)`.** Bend to the square case: for `n < m` precompose
with the cap (`ρ(∩ ≫ f) = ρ(f) ρ(∩)`, and `∩ ≫ −` is injective on morphisms), for `n > m` follow
with the cup. Morphisms between strand counts of different parity are zero. -/
theorem rhoM_injective_aux : ∀ (k n m : ℕ), (m - n) + (n - m) = k → ∀ {f g : obj δ n ⟶ obj δ m},
    rhoM q f = rhoM q g → f = g := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro n m hk f g h
    by_cases hpar : (n + m) % 2 = 1
    · rw [hom_eq_zero_of_odd hpar f, hom_eq_zero_of_odd hpar g]
    rcases lt_trichotomy n m with hnm | rfl | hnm
    · -- `n < m`: compare `∩ ≫ f` and `∩ ≫ g` on `n + 2 → m`, closer to square
      have h' : rhoM q (dg (δ := δ) (TLRect.Cap n) ≫ f) = rhoM q (dg (TLRect.Cap n) ≫ g) := by
        rw [rhoM_comp hq hδ, rhoM_comp hq hδ, h]
      have hc := ih _ (by omega) (n + 2) m rfl h'
      exact hom_ext_dg fun D => by rw [← cap_comp_coeff f D, ← cap_comp_coeff g D, hc]
    · exact rhoM_injective_square hq n h
    · -- `n > m`: compare `f ≫ ∪` and `g ≫ ∪` on `n → m + 2`
      have h' : rhoM q (f ≫ dg (δ := δ) (TLRect.Cup m)) = rhoM q (g ≫ dg (TLRect.Cup m)) := by
        rw [rhoM_comp hq hδ, rhoM_comp hq hδ, h]
      have hc := ih _ (by omega) n (m + 2) rfl h'
      exact hom_ext_dg fun D => by rw [← comp_cup_coeff f D, ← comp_cup_coeff g D, hc]

/-- **M7: ρ is injective on every `Hom(n, m)`** (`K` any commutative ring, `q` a unit). -/
theorem rhoM_injective (n m : ℕ) :
    Function.Injective (fun f : obj δ n ⟶ obj δ m => rhoM q f) :=
  fun _ _ h => rhoM_injective_aux hq hδ _ n m rfl h

/-- **M7: the fibre functor is faithful.** -/
instance rhoF_faithful : (rhoF hq hδ).Faithful where
  map_injective {X Y} f g h := by
    have h' : rhoM q f = rhoM q g := congrArg ModuleCat.Hom.hom h
    exact rhoM_injective hq hδ X.n Y.n h'

end Faithful

/-! ## Adding a strand: `ρ(f ⊔ |) = ρ(f) ⊗ 1` -/

theorem lab_sh_add {n m : ℕ} (x : Fin (m + 1) → Fin 2) (y : Fin (n + 1) → Fin 2) {r : ℕ}
    (hr : r < n + m) : lab x y (sh n r) = lab (Fin.init x) (Fin.init y) r := by
  unfold lab sh
  by_cases h : r < n
  · simp only [h, if_true, show r < n + 1 by omega]
    rw [wordAt_of_lt _ (by omega), wordAt_of_lt _ h]; rfl
  · simp only [h, if_false, show ¬ r + 2 < n + 1 by omega]
    rw [show n + 1 + (m + 1) - 1 - (r + 2) = n + m - 1 - r by omega,
      wordAt_of_lt _ (by omega), wordAt_of_lt _ (by omega)]
    rfl

/-- **ρ of `d ⊔ |`**: ρ of `d` on all letters but the last, times the Kronecker delta of the new
strand. The matching of `d ⊔ |` is `d`'s, shifted past the new pair, plus the new through strand
`n ↔ n + 1`. -/
theorem rho_addD (q : K) {n m : ℕ} (d : TLDiagram n m) (x : Fin (m + 1) → Fin 2)
    (y : Fin (n + 1) → Fin 2) :
    rho q (addD d) x y = rho q d (Fin.init x) (Fin.init y) *
      (if y (Fin.last n) = x (Fin.last m) then 1 else 0) := by
  rw [rho_eq_Wt, rho_eq_Wt, Wt_congr q (π' := addPi n (partner d.w)) (fun p hp => partner_addD d hp)]
  unfold Wt
  rw [show n + 1 + (m + 1) = n + 2 + m by omega, prod_range_sh, addPi_n, addPi_n1, if_pos (by omega),
    if_neg (by omega), mul_one]
  have hN : arcW q (n + 1) (lab x y) n (n + 1) = if y (Fin.last n) = x (Fin.last m) then 1 else 0 := by
    unfold arcW
    rw [if_neg (by omega), if_neg (by omega), lab_of_lt x y (by omega), lab_of_ge x y (by omega),
      show n + 1 + (m + 1) - 1 - (n + 1) = m by omega, wordAt_of_lt _ (by omega),
      wordAt_of_lt _ (by omega)]
    rfl
  rw [hN, mul_comm]
  congr 1
  refine Finset.prod_congr rfl fun r hr => ?_
  have hr' := Finset.mem_range.mp hr
  obtain ⟨-, -, hlt⟩ := pinv d (p := r) hr'
  rw [addPi_sh]
  simp only [sh_lt_sh]
  split_ifs with hlt'
  · unfold arcW
    rw [lab_sh_add x y hr', lab_sh_add x y hlt]
    have e1 : sh n (partner d.w r) < n + 1 ↔ partner d.w r < n := by unfold sh; split_ifs <;> omega
    have e2 : n + 1 ≤ sh n r ↔ n ≤ r := by unfold sh; split_ifs <;> omega
    simp only [e1, e2]
  · rfl

/-- Split a word on `n + 1` letters into its first `n` letters and its last letter. -/
def splitW (n : ℕ) : (Fin (n + 1) → Fin 2) ≃ (Fin n → Fin 2) × Fin 2 where
  toFun x := (Fin.init x, x (Fin.last n))
  invFun p := Fin.snoc p.1 p.2
  left_inv x := Fin.snoc_init_self x
  right_inv p := by simp [Fin.init_snoc, Fin.snoc_last]

/-- **`F ⊗ 1`: a through strand added on the right**, as a map on words: `F` acts on the first
letters and the last letter is kept, `e_y ↦ ∑_x F(x, init y) δ(x_last, y_last) e_x`. -/
noncomputable def addR {n m : ℕ} (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)) :
    ((Fin (n + 1) → Fin 2) → K) →ₗ[K] ((Fin (m + 1) → Fin 2) → K) :=
  ofCoeff fun x y => coeff F (Fin.init x) (Fin.init y) *
    if y (Fin.last n) = x (Fin.last m) then 1 else 0

theorem coeff_addR {n m : ℕ} (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (x : Fin (m + 1) → Fin 2) (y : Fin (n + 1) → Fin 2) :
    coeff (addR F) x y = coeff F (Fin.init x) (Fin.init y) *
      if y (Fin.last n) = x (Fin.last m) then 1 else 0 :=
  coeff_ofCoeff _ x y

/-- `addR F` is `F ⊗ 1` on the slices: at a word `x` it applies `F` to the slice of `v` with the
last letter `x_last`, and reads the result at the first letters of `x`. -/
theorem addR_apply {n m : ℕ} (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (v : (Fin (n + 1) → Fin 2) → K) (x : Fin (m + 1) → Fin 2) :
    addR F v x = F (fun u => v (Fin.snoc u (x (Fin.last m)))) (Fin.init x) := by
  rw [addR, ofCoeff_apply, apply_eq_sum, ← (splitW n).symm.sum_comp, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun u _ => ?_
  simp [splitW, Fin.init_snoc, Fin.snoc_last, mul_ite, ite_mul, Finset.sum_ite_eq']

/-- **Compatibility with adding a strand**: `ρ(f ⊔ |) = ρ(f) ⊗ 1`, the map `addR` on words. -/
theorem rhoM_addStrand (q : K) {δ : K} {n m : ℕ} (f : obj δ n ⟶ obj δ m) :
    rhoM q ((addStrand K δ).map f) = addR (rhoM q f) := by
  refine ext_coeff fun x y => ?_
  rw [addStrand_map, coeff_addR, addMap_apply, rhoM_sum]
  simp only [rhoM_smul, rhoM_dg, coeff_sum, coeff_smul, coeff_rhoL, rho_addD]
  rw [coeff_rhoM, Finset.sum_mul]
  simp only [mul_assoc]

/-- **Compatibility with adding a strand**, on coefficients. -/
theorem coeff_rhoM_addMap (q : K) {δ : K} {n m : ℕ} (f : obj δ n ⟶ obj δ m)
    (x : Fin (m + 1) → Fin 2) (y : Fin (n + 1) → Fin 2) :
    coeff (rhoM q (addMap δ f)) x y = coeff (rhoM q f) (Fin.init x) (Fin.init y) *
      (if y (Fin.last n) = x (Fin.last m) then 1 else 0) := by
  rw [← coeff_addR, ← rhoM_addStrand q f, addStrand_map]

/-! ## Non-vacuity -/

/-- The hypotheses are satisfiable: over `ℚ` at `q = 2`, `δ = −(2 + 1/2)`, the fibre functor
exists and is faithful. -/
example : (rhoF (K := ℚ) (q := 2) (δ := -(2 + Ring.inverse 2)) (by norm_num) rfl).Faithful :=
  inferInstance

/-- A concrete instance of functoriality with a loop: the cup `0 → 2` then the cap `2 → 0` is
`δ` times the identity of `(K²)^{⊗0} = K`, here at `q = 2` over `ℚ`. -/
example : rhoL (2 : ℚ) (TLRect.Cap 0) ∘ₗ rhoL (2 : ℚ) (TLRect.Cup 0) =
    (-((2 : ℚ) + Ring.inverse 2)) • LinearMap.id := by
  rw [rho_comp (2 : ℚ) (by norm_num) Cup_comp_Cap, pow_one, rho_id]

end QOU.HeckeTemperleyLieb.TLRectFibre
