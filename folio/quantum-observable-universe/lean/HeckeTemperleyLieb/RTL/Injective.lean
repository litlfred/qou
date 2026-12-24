/-
R-TL step (3), glue (C): **TL_n → End((𝕜²)^{⊗n}) is injective for every n, every commutative ring
and every unit q.**

Owner (2026-12-01): *"prove R-TL as a theorem"*. Front coordinated by F20; diagrams by F18
(`HeckeTemperleyLieb.RTL.Diagrams`), ρ by F20 (`HeckeTemperleyLieb.RTL.Rho`), triangular core by F16
(`HeckeTemperleyLieb.RTL.Triangular`). Pre-registration:
`computations/probes/mtower/f16u_tl_alln_glue_preregistration.md`.

**Main theorem `RTL.Inj.rho_linearIndependent`.** For every n and every unit q of any commutative
ring 𝕜 (zero divisors allowed), the matrices `rho q d`, with d ranging over `TLDiagram n n`, are
linearly independent. No genericity, and no basis/dimension citation (TL_n is the diagram algebra).
The diagonal entries of the triangular system are products of units, so no domain is needed.

Proof, sorry-free with standard axioms:
* The general `pairsGo` facts and `recover` (a diagram is determined by its cup first ends and
  cap second ends) live in `HeckeTemperleyLieb.RTL.Diagrams`, namespace `RTL.Pairs`.
* The pick x_d = 0 at cup right ends and y_d = 0 at cap right ends. The diagonal is a unit
  (`rho_diag`); off the diagonal the key (#cups + #caps)·K + Σ cup first ends − Σ cap second ends
  strictly drops (`rho_tri`). Both use B1/B2, the ℕ-position form of the Triangular lemmas.
* `linearIndependent_of_triangular'`: `F16tTL.linearIndependent_of_triangular` generalised to any
  linearly ordered key.
-/
import HeckeTemperleyLieb.RTL.Rho
import HeckeTemperleyLieb.RTL.Triangular
import Mathlib.Tactic

namespace RTL

namespace Inj

open Pairs

/-! ## (A) triangular ⇒ independent (F16t, for any linearly ordered key) -/

theorem linearIndependent_of_triangular' {ι P 𝕜 β : Type*} [Fintype ι] [CommRing 𝕜]
    [LinearOrder β]
    (v : ι → P → 𝕜) (p : ι → P) (κ : ι → β) (hdiag : ∀ d, IsUnit (v d (p d)))
    (htri : ∀ d d', v d' (p d) ≠ 0 → d' = d ∨ κ d' < κ d) : LinearIndependent 𝕜 v := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro g hg
  by_contra hne
  push_neg at hne
  have hS : (Finset.univ.filter fun d => g d ≠ 0).Nonempty := by
    obtain ⟨d, hd⟩ := hne; exact ⟨d, by simpa using hd⟩
  obtain ⟨d, hdS, hmin⟩ := (Finset.univ.filter fun d => g d ≠ 0).exists_min_image κ hS
  have hgd : g d ≠ 0 := by simpa using hdS
  have hval := congrFun hg (p d)
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at hval
  rw [Finset.sum_eq_single d] at hval
  · exact hgd ((hdiag d).mul_left_eq_zero.mp hval)
  · intro d' _ hd'
    by_cases hg' : g d' = 0
    · simp [hg']
    · by_cases hv : v d' (p d) = 0
      · simp [hv]
      · rcases htri d d' hv with h | h
        · exact absurd h hd'
        · exact absurd h (not_lt.mpr (hmin d' (by simpa using hg')))
  · intro h; exact absurd (Finset.mem_univ d) h

/-! ## (B) cups/caps against a zero set (ℕ positions) -/

section B

open Finset

def zeroEnd (Z : Finset ℕ) (c : ℕ × ℕ) : ℕ := if c.1 ∈ Z then c.1 else c.2

def Disj (C : Finset (ℕ × ℕ)) : Prop :=
  ∀ c ∈ C, ∀ c' ∈ C, c ≠ c' → c.1 ≠ c'.1 ∧ c.1 ≠ c'.2 ∧ c.2 ≠ c'.1 ∧ c.2 ≠ c'.2

def OneZero (Z : Finset ℕ) (C : Finset (ℕ × ℕ)) : Prop := ∀ c ∈ C, (c.1 ∈ Z ↔ c.2 ∉ Z)

theorem zeroEnd_mem {Z C} (h : OneZero Z C) {c} (hc : c ∈ C) : zeroEnd Z c ∈ Z := by
  unfold zeroEnd; split_ifs with h1
  · exact h1
  · by_contra h2; exact h1 ((h c hc).mpr h2)

theorem zeroEnd_injOn {Z C} (hd : Disj C) : Set.InjOn (zeroEnd Z) C := by
  intro c hc c' hc' heq
  by_contra hne
  obtain ⟨a, b, e, f⟩ := hd c hc c' hc' hne
  unfold zeroEnd at heq
  split_ifs at heq <;> simp_all

theorem B1 {Z C} (hd : Disj C) (h : OneZero Z C) : C.card ≤ Z.card :=
  card_le_card_of_injOn (zeroEnd Z) (fun c hc => zeroEnd_mem h hc) (zeroEnd_injOn hd)

theorem image_zeroEnd {Z C} (hd : Disj C) (h : OneZero Z C) (hcard : C.card = Z.card) :
    C.image (zeroEnd Z) = Z :=
  eq_of_subset_of_card_le (fun z hz => by
    obtain ⟨c, hc, rfl⟩ := mem_image.mp hz; exact zeroEnd_mem h hc)
    (by rw [card_image_of_injOn (zeroEnd_injOn hd), hcard])

theorem sum_zeroEnd {Z C} (hd : Disj C) (h : OneZero Z C) (hcard : C.card = Z.card) :
    ∑ c ∈ C, zeroEnd Z c = ∑ z ∈ Z, z := by
  conv_rhs => rw [← image_zeroEnd hd h hcard]
  rw [sum_image (zeroEnd_injOn hd)]

/-- **B2 (first ends).** Σ first ends ≤ Σ Z; equality forces the first-end set to be Z. -/
theorem B2fst {Z C} (hd : Disj C) (h : OneZero Z C) (hlt : ∀ c ∈ C, c.1 < c.2)
    (hcard : C.card = Z.card) :
    ∑ c ∈ C, c.1 ≤ ∑ z ∈ Z, z ∧ (∑ c ∈ C, c.1 = ∑ z ∈ Z, z → C.image Prod.fst = Z) := by
  have hle : ∀ c ∈ C, c.1 ≤ zeroEnd Z c := by
    intro c hc; unfold zeroEnd; split_ifs
    · exact le_rfl
    · exact (hlt c hc).le
  rw [← sum_zeroEnd hd h hcard]
  refine ⟨sum_le_sum hle, fun heq => ?_⟩
  have := (sum_eq_sum_iff_of_le hle).mp heq
  rw [← image_zeroEnd hd h hcard]
  exact image_congr (fun c hc => this c hc)

/-- **B2 (second ends).** Σ Z ≤ Σ second ends; equality forces the second-end set to be Z. -/
theorem B2snd {Z C} (hd : Disj C) (h : OneZero Z C) (hlt : ∀ c ∈ C, c.1 < c.2)
    (hcard : C.card = Z.card) :
    ∑ z ∈ Z, z ≤ ∑ c ∈ C, c.2 ∧ (∑ c ∈ C, c.2 = ∑ z ∈ Z, z → C.image Prod.snd = Z) := by
  have hle : ∀ c ∈ C, zeroEnd Z c ≤ c.2 := by
    intro c hc; unfold zeroEnd; split_ifs
    · exact (hlt c hc).le
    · exact le_rfl
  rw [← sum_zeroEnd hd h hcard]
  refine ⟨sum_le_sum hle, fun heq => ?_⟩
  have := (sum_eq_sum_iff_of_le hle).mp heq.symm
  rw [← image_zeroEnd hd h hcard]
  exact image_congr (fun c hc => (this c hc).symm)

end B

/-! ## Disjointness of a diagram's cups/caps (uses `Disj` from (B)) -/

section DisjSub

open Pairs

variable {n : ℕ}

theorem disj_sub (d : TLDiagram n n) (C : Finset (ℕ × ℕ)) (hC : ∀ e ∈ C, e ∈ pairs d.w) :
    Disj C := fun e he e' he' hne => dpair_disj d (hC e he) (hC e' he') hne

end DisjSub

/-! ## The pick on F20's ρ -/

section Rho

open Finset

variable {𝕜 : Type*} [CommRing 𝕜] {n : ℕ}

theorem cupX_ne_zero [Nontrivial 𝕜] (q : 𝕜) (hq : IsUnit q) (u v : Fin 2) : cupX q u v ≠ 0 ↔ u ≠ v := by
  have h0 : q ≠ 0 := hq.ne_zero
  fin_cases u <;> fin_cases v <;> simp [cupX, h0]

theorem inverse_ne_zero_of_isUnit [Nontrivial 𝕜] (q : 𝕜) (hq : IsUnit q) : Ring.inverse q ≠ 0 := by
  intro h
  have h1 := Ring.mul_inverse_cancel q hq
  rw [h, mul_zero] at h1
  exact zero_ne_one h1

theorem capE_ne_zero [Nontrivial 𝕜] (q : 𝕜) (hq : IsUnit q) (u v : Fin 2) : capE q u v ≠ 0 ↔ u ≠ v := by
  have h0 := inverse_ne_zero_of_isUnit q hq
  fin_cases u <;> fin_cases v <;> simp [capE, h0]

theorem isUnit_cupX (q : 𝕜) (hq : IsUnit q) {u v : Fin 2} (h : u ≠ v) : IsUnit (cupX q u v) := by
  fin_cases u <;> fin_cases v <;> simp_all [cupX]

theorem isUnit_capE (q : 𝕜) (hq : IsUnit q) {u v : Fin 2} (h : u ≠ v) : IsUnit (capE q u v) := by
  fin_cases u <;> fin_cases v <;> simp_all [capE]

theorem isUnit_list_prod {l : List 𝕜} (h : ∀ a ∈ l, IsUnit a) : IsUnit l.prod := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.prod_cons]
    exact (h a (by simp)).mul (ih fun b hb => h b (by simp [hb]))

/-- The pick: 0 at cup right ends (top word), 0 at cap right ends (bottom word). -/
def xP (d : TLDiagram n n) : Fin n → Fin 2 := fun j => if n + n - 1 - j.val ∈ topZ d then 0 else 1
def yP (d : TLDiagram n n) : Fin n → Fin 2 := fun i => if i.val ∈ botZ d then 0 else 1

theorem wordAt_xP (d : TLDiagram n n) (k : ℕ) (hk : k < n) :
    wordAt (xP d) k = if n + n - 1 - k ∈ topZ d then 0 else 1 := by simp [wordAt, hk, xP]

theorem wordAt_yP (d : TLDiagram n n) (k : ℕ) (hk : k < n) :
    wordAt (yP d) k = if k ∈ botZ d then 0 else 1 := by simp [wordAt, hk, yP]

/-- A pair's arc weight, unfolded. -/
theorem arcVal_pair (q : 𝕜) (x y : Fin n → Fin 2) (a b : ℕ) :
    arcVal q x y (if b < n then (ArcType.cap, a, b)
      else if n ≤ a then (ArcType.cup, n + n - 1 - b, n + n - 1 - a)
      else (ArcType.through, a, n + n - 1 - b)) =
    if b < n then capE q (wordAt y a) (wordAt y b) else if n ≤ a then
      cupX q (wordAt x (n + n - 1 - b)) (wordAt x (n + n - 1 - a))
      else if wordAt y a = wordAt x (n + n - 1 - b) then 1 else 0 := by
  split_ifs <;> simp [arcVal, *]

theorem rho_arc_ne_zero (q : 𝕜) (d : TLDiagram n n) (x y : Fin n → Fin 2) (h : rho q d x y ≠ 0)
    (e : ℕ × ℕ) (he : e ∈ pairs d.w) :
    (if e.2 < n then capE q (wordAt y e.1) (wordAt y e.2) else if n ≤ e.1 then
      cupX q (wordAt x (n + n - 1 - e.2)) (wordAt x (n + n - 1 - e.1))
      else if wordAt y e.1 = wordAt x (n + n - 1 - e.2) then 1 else 0) ≠ 0 := by
  intro h0
  apply h
  rw [rho_apply]
  apply List.prod_eq_zero
  simp only [TLDiagram.arcs, List.map_map, List.mem_map, Function.comp]
  refine ⟨e, he, ?_⟩
  obtain ⟨a, b⟩ := e
  rw [← h0, ← arcVal_pair]

theorem rho_diag (q : 𝕜) (hq : IsUnit q) (d : TLDiagram n n) : IsUnit (rho q d (xP d) (yP d)) := by
  rw [rho_apply]
  refine isUnit_list_prod fun z hz => ?_
  simp only [TLDiagram.arcs, List.map_map, List.mem_map, Function.comp] at hz
  obtain ⟨⟨a, b⟩, he, rfl⟩ := hz
  rw [arcVal_pair]
  obtain ⟨hab, hbN, hba, hbb⟩ := dsound d (a, b) he
  simp only at hab hbN hba hbb
  have ha_top : n ≤ a → a ∈ topZ d := fun h => (mem_topZ d a).mpr ⟨h, by omega, hba⟩
  have hb_ntop : b ∉ topZ d := fun h => by have := ((mem_topZ d b).mp h).2.2; simp_all
  have ha_nbot : a ∉ botZ d := fun h => by have := ((mem_botZ d a).mp h).2; simp_all
  have hb_bot : b < n → b ∈ botZ d := fun h => (mem_botZ d b).mpr ⟨h, hbb⟩
  have e1 : n + n - 1 - (n + n - 1 - b) = b := by omega
  have e2 : n + n - 1 - (n + n - 1 - a) = a := by omega
  split_ifs with h1 h2 h3
  · rw [wordAt_yP d a (by omega), wordAt_yP d b h1]
    exact isUnit_capE q hq (by simp [ha_nbot, hb_bot h1])
  · rw [wordAt_xP d _ (by omega), wordAt_xP d _ (by omega), e1, e2]
    exact isUnit_cupX q hq (by simp [hb_ntop, ha_top h2])
  · exact isUnit_one
  · rw [wordAt_yP d a (by omega), wordAt_xP d _ (by omega), e1] at h3
    exact absurd (by simp [hb_ntop, ha_nbot]) h3

/-- The key: (#cups + #caps)·K + Σ cup first ends − Σ cap second ends. -/
def key (d : TLDiagram n n) : ℤ :=
  ((cups d).card + (caps d).card : ℤ) * (2 * ((n + n) * (n + n)) + 1)
    + (∑ c ∈ cups d, c.1 : ℕ) - (∑ c ∈ caps d, c.2 : ℕ)

theorem rho_tri [Nontrivial 𝕜] (q : 𝕜) (hq : IsUnit q) (d d' : TLDiagram n n)
    (h : rho q d' (xP d) (yP d) ≠ 0) : d' = d ∨ key d' < key d := by
  have hcup : OneZero (topZ d) (cups d') := by
    intro e he
    obtain ⟨hep, hn⟩ := (mem_cups d' e).mp he
    have s := dsound d' e hep
    have hf := rho_arc_ne_zero q d' (xP d) (yP d) h e hep
    rw [if_neg (by omega), if_pos hn, cupX_ne_zero q hq,
      wordAt_xP d _ (by omega), wordAt_xP d _ (by omega)] at hf
    have e1 : n + n - 1 - (n + n - 1 - e.2) = e.2 := by omega
    have e2 : n + n - 1 - (n + n - 1 - e.1) = e.1 := by omega
    rw [e1, e2] at hf
    by_cases h1 : e.1 ∈ topZ d <;> by_cases h2 : e.2 ∈ topZ d <;> simp_all
  have hcap : OneZero (botZ d) (caps d') := by
    intro e he
    obtain ⟨hep, hn⟩ := (mem_caps d' e).mp he
    have s := dsound d' e hep
    have hf := rho_arc_ne_zero q d' (xP d) (yP d) h e hep
    rw [if_pos hn, capE_ne_zero q hq, wordAt_yP d _ (by omega), wordAt_yP d _ hn] at hf
    by_cases h1 : e.1 ∈ botZ d <;> by_cases h2 : e.2 ∈ botZ d <;> simp_all
  have dc' := disj_sub d' (cups d') fun e he => ((mem_cups d' e).mp he).1
  have dk' := disj_sub d' (caps d') fun e he => ((mem_caps d' e).mp he).1
  have ltc' : ∀ c ∈ cups d', c.1 < c.2 := fun c hc => (dsound d' c ((mem_cups d' c).mp hc).1).1
  have ltk' : ∀ c ∈ caps d', c.1 < c.2 := fun c hc => (dsound d' c ((mem_caps d' c).mp hc).1).1
  have b1 := B1 dc' hcup
  have b1' := B1 dk' hcap
  rw [card_topZ] at b1
  rw [card_botZ] at b1'
  have bt := sum_fst_le d (cups d) fun e he => ((mem_cups d e).mp he).1
  have bt' := sum_fst_le d' (cups d') fun e he => ((mem_cups d' e).mp he).1
  have bk := sum_snd_le d (caps d) fun e he => ((mem_caps d e).mp he).1
  have bk' := sum_snd_le d' (caps d') fun e he => ((mem_caps d' e).mp he).1
  by_cases hlt : (cups d').card + (caps d').card < (cups d).card + (caps d).card
  · right
    unfold key
    have hK : ((cups d').card + (caps d').card : ℤ) + 1 ≤ (cups d).card + (caps d).card := by
      exact_mod_cast hlt
    have c1 : ((∑ c ∈ cups d', c.1 : ℕ) : ℤ) ≤ (n + n) * (n + n) := by exact_mod_cast bt'
    have c2 : ((∑ c ∈ caps d, c.2 : ℕ) : ℤ) ≤ (n + n) * (n + n) := by exact_mod_cast bk
    have c3 : (0 : ℤ) ≤ (∑ c ∈ cups d, c.1 : ℕ) := by positivity
    have c4 : (0 : ℤ) ≤ (∑ c ∈ caps d', c.2 : ℕ) := by positivity
    have hKpos : (0 : ℤ) ≤ 2 * ((n + n) * (n + n)) + 1 := by positivity
    have hprod := mul_nonneg (sub_nonneg.mpr hK) hKpos
    nlinarith
  · have hc : (cups d').card = (topZ d).card := by rw [card_topZ]; omega
    have hk : (caps d').card = (botZ d).card := by rw [card_botZ]; omega
    obtain ⟨st, steq⟩ := B2fst dc' hcup ltc' hc
    obtain ⟨sk, skeq⟩ := B2snd dk' hcap ltk' hk
    rw [sum_topZ] at st steq
    rw [sum_botZ] at sk skeq
    by_cases heq : ∑ c ∈ cups d', c.1 = ∑ c ∈ cups d, c.1 ∧ ∑ c ∈ caps d', c.2 = ∑ c ∈ caps d, c.2
    · left
      exact recover d' d (steq heq.1) (skeq heq.2)
    · right
      unfold key
      have hcc : (cups d').card = (cups d).card := by rw [card_topZ] at hc; exact hc
      have hkk : (caps d').card = (caps d).card := by rw [card_botZ] at hk; exact hk
      rw [hcc, hkk]
      have : (∑ c ∈ cups d', c.1 : ℕ) < ∑ c ∈ cups d, c.1 ∨
          (∑ c ∈ caps d, c.2 : ℕ) < ∑ c ∈ caps d', c.2 := by
        by_contra hh; push_neg at hh; exact heq ⟨by omega, by omega⟩
      rcases this with h1 | h1
      · have : ((∑ c ∈ cups d', c.1 : ℕ) : ℤ) < (∑ c ∈ cups d, c.1 : ℕ) := by exact_mod_cast h1
        have : ((∑ c ∈ caps d, c.2 : ℕ) : ℤ) ≤ (∑ c ∈ caps d', c.2 : ℕ) := by exact_mod_cast sk
        linarith
      · have : ((∑ c ∈ cups d', c.1 : ℕ) : ℤ) ≤ (∑ c ∈ cups d, c.1 : ℕ) := by exact_mod_cast st
        have : ((∑ c ∈ caps d, c.2 : ℕ) : ℤ) < (∑ c ∈ caps d', c.2 : ℕ) := by exact_mod_cast h1
        linarith

/-- **R-TL injectivity (all n).** The matrices ρ(d), d over the TL_n diagrams, are linearly
independent over the commutative ring 𝕜 for every unit q. -/
theorem rho_linearIndependent (q : 𝕜) (hq : IsUnit q) (n : ℕ) :
    LinearIndependent 𝕜 (fun d : TLDiagram n n => rho q d) := by
  rcases subsingleton_or_nontrivial 𝕜 with h𝕜 | h𝕜
  · rw [Fintype.linearIndependent_iff]
    exact fun g _ i => Subsingleton.elim _ _
  have hu : LinearIndependent 𝕜 (fun (d : TLDiagram n n) (p : (Fin n → Fin 2) × (Fin n → Fin 2)) =>
      rho q d p.1 p.2) :=
    linearIndependent_of_triangular' _ (fun d => (xP d, yP d)) key
      (fun d => rho_diag q hq d) (fun d d' h => rho_tri q hq d d' h)
  rw [Fintype.linearIndependent_iff] at hu ⊢
  intro g hg
  apply hu g
  funext p
  have := congrFun (congrFun hg p.1) p.2
  simpa [Finset.sum_apply, Matrix.sum_apply] using this

end Rho

end Inj

end RTL
