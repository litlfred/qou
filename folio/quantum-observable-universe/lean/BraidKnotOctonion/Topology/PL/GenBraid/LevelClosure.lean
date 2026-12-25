/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.EdgeSystem

set_option autoImplicit false

/-!
# Braids closed by arcs at chosen levels and heights

A braid with `K` pieces on `n` strands, given by its breakpoints `x` and the strand positions
`P p j ∈ ℝ × ℝ` (the `(y, z)` of strand `p` at breakpoint `j`), is closed by one arc for each
start position `r`: the rectangle `GeomBraid.closureRect` at level `lam r`, drawn in the plane
`z = ζ r`. The strand `p` starts at `(0, -lam p, ζ p)` and ends at the start of the arc of
`σ p`.

The levels need not be `GeomBraid.lvl`. Two arcs are apart when their levels differ (the
rectangles are nested) or their heights differ (the planes are parallel), so two arcs can pass
through each other when they are at different heights. Moving the levels of two arcs past each
other is what conjugation needs.

## What is a DEFINITION here

* `LevelClosure.lerpYZ`, `LevelClosure.Distinct` : the strand positions along a piece, and the
  condition that distinct strands never meet.
* `LevelClosure.ArcSep` : two arcs with the same level have different heights.
* `LevelClosure.lS`, `LevelClosure.lT` : the starts and ends of the edges of the closure.

## What is a THEOREM here

* `LevelClosure.edgeSystem` : **the braid closed by these arcs is an edge system.**
* `LevelClosure.edgeSet_relabel` : naming the strands by another permutation of the start
  positions does not change the edges.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace LevelClosure

open Set
open GeomBraid (closureRect closureRect_injective closureRect_not_strip closureRect_affine)

variable {n K : ℕ}

/-- The `(y, z)` at parameter `u` between breakpoints `j` and `j + 1` of strand `p`. -/
def lerpYZ (P : Fin n → Fin (K + 1) → ℝ × ℝ) (p : Fin n) (j : Fin K) (u : ℝ) : ℝ × ℝ :=
  ((1 - u) * (P p j.castSucc).1 + u * (P p j.succ).1,
    (1 - u) * (P p j.castSucc).2 + u * (P p j.succ).2)

/-- **Distinct strands never meet.** -/
def Distinct (P : Fin n → Fin (K + 1) → ℝ × ℝ) : Prop :=
  ∀ (j : Fin K) (u : ℝ), u ∈ Icc (0 : ℝ) 1 → ∀ p p' : Fin n,
    lerpYZ P p j u = lerpYZ P p' j u → p = p'

/-- **Two arcs at one level are at different heights.** -/
def ArcSep (lam ζ : Fin n → ℝ) : Prop := ∀ r r', lam r = lam r' → ζ r = ζ r' → r = r'

/-- The `x` at parameter `u` between breakpoints `j` and `j + 1`. -/
def xl (x : Fin (K + 1) → ℝ) (j : Fin K) (u : ℝ) : ℝ := (1 - u) * x j.castSucc + u * x j.succ

/-- Starts of the edges: the strand pieces, then the five sides of each arc. -/
noncomputable def lS (x : Fin (K + 1) → ℝ) (P : Fin n → Fin (K + 1) → ℝ × ℝ)
    (lam ζ : Fin n → ℝ) : (Fin n × Fin K) ⊕ (Fin n × Fin 5) → Fin 3 → ℝ :=
  Sum.elim (fun i => ![x i.2.castSucc, (P i.1 i.2.castSucc).1, (P i.1 i.2.castSucc).2])
    (fun i => ![(closureRect (x (Fin.last K)) (lam i.1) i.2 0).1,
      (closureRect (x (Fin.last K)) (lam i.1) i.2 0).2, ζ i.1])

/-- Ends of the edges. -/
noncomputable def lT (x : Fin (K + 1) → ℝ) (P : Fin n → Fin (K + 1) → ℝ × ℝ)
    (lam ζ : Fin n → ℝ) : (Fin n × Fin K) ⊕ (Fin n × Fin 5) → Fin 3 → ℝ :=
  Sum.elim (fun i => ![x i.2.succ, (P i.1 i.2.succ).1, (P i.1 i.2.succ).2])
    (fun i => ![(closureRect (x (Fin.last K)) (lam i.1) i.2 1).1,
      (closureRect (x (Fin.last K)) (lam i.1) i.2 1).2, ζ i.1])

variable {x : Fin (K + 1) → ℝ} {P : Fin n → Fin (K + 1) → ℝ × ℝ} {lam ζ : Fin n → ℝ}

lemma lerp_inl (i : Fin n × Fin K) (u : ℝ) :
    (1 - u) • lS x P lam ζ (Sum.inl i) + u • lT x P lam ζ (Sum.inl i) =
      ![xl x i.2 u, (lerpYZ P i.1 i.2 u).1, (lerpYZ P i.1 i.2 u).2] := by
  funext c; fin_cases c <;> simp [lS, lT, xl, lerpYZ]

lemma lerp_inr (i : Fin n × Fin 5) (u : ℝ) :
    (1 - u) • lS x P lam ζ (Sum.inr i) + u • lT x P lam ζ (Sum.inr i) =
      ![(closureRect (x (Fin.last K)) (lam i.1) i.2 u).1,
        (closureRect (x (Fin.last K)) (lam i.1) i.2 u).2, ζ i.1] := by
  rw [closureRect_affine _ _ _ u]
  funext c; fin_cases c <;> simp [lS, lT] <;> ring

section strip

variable (hx : StrictMono x)
include hx

lemma xl_mem (j : Fin K) {u : ℝ} (hu : u ∈ Ico (0 : ℝ) 1) :
    x j.castSucc ≤ xl x j u ∧ xl x j u < x j.succ := by
  obtain ⟨hu0, hu1⟩ := hu
  have h := hx (Fin.castSucc_lt_succ (i := j))
  unfold xl
  constructor <;> nlinarith

lemma xl_injective {j j' : Fin K} {u u' : ℝ} (hu : u ∈ Ico (0 : ℝ) 1)
    (hu' : u' ∈ Ico (0 : ℝ) 1) (h : xl x j u = xl x j' u') : j = j' ∧ u = u' := by
  have key : ∀ {a b : Fin K} {v v' : ℝ}, v ∈ Ico (0 : ℝ) 1 → v' ∈ Ico (0 : ℝ) 1 → a < b →
      xl x a v < xl x b v' := by
    intro a b v v' hv hv' hab
    have h1 : x a.succ ≤ x b.castSucc := hx.monotone (Fin.le_def.2 (by simp; omega))
    linarith [(xl_mem hx a hv).2, (xl_mem hx b hv').1]
  have hj : j = j' := by
    rcases lt_trichotomy j j' with hlt | heq | hgt
    · exact absurd h (key hu hu' hlt).ne
    · exact heq
    · exact absurd h (key hu' hu hgt).ne'
  subst hj
  refine ⟨rfl, ?_⟩
  have hd := hx (Fin.castSucc_lt_succ (i := j))
  unfold xl at h
  have : (u - u') * (x j.succ - x j.castSucc) = 0 := by linarith
  rcases mul_eq_zero.1 this with h0 | h0
  · linarith
  · linarith

end strip

/-- **The braid closed by arcs at the levels `lam` and heights `ζ` is an edge system.** -/
theorem edgeSystem (hK : 0 < K) (hx : StrictMono x) (hx0 : x 0 = 0) (σ : Equiv.Perm (Fin n))
    (h0 : ∀ p, P p 0 = (-lam p, ζ p)) (hl : ∀ p, P p (Fin.last K) = (-lam (σ p), ζ (σ p)))
    (hy : ∀ p j, (P p j).1 ≤ -1) (hlam : ∀ r, 0 < lam r) (hsep : ArcSep lam ζ)
    (hD : Distinct P) : EdgeSystem ℝ (lS x P lam ζ) (lT x P lam ζ) := by
  have hm : 0 ≤ x (Fin.last K) := by rw [← hx0]; exact hx.monotone (Fin.zero_le _)
  refine ⟨?_, ?_, ?_⟩
  · rintro (⟨p, k⟩ | ⟨r, j⟩) (⟨p', k'⟩ | ⟨r', j'⟩) u u' hu hu' h
    · rw [lerp_inl, lerp_inl] at h
      obtain ⟨rfl, rfl⟩ := xl_injective hx hu hu' (congrFun h 0)
      have e := hD k u (Ico_subset_Icc_self hu) p p'
        (Prod.ext (by simpa using congrFun h 1) (by simpa using congrFun h 2))
      subst e; exact ⟨rfl, rfl⟩
    · exfalso
      rw [lerp_inl, lerp_inr] at h
      have h0' := congrFun h 0
      have h1' := congrFun h 1
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons] at h0' h1'
      have hxm := xl_mem hx k hu
      have hxk : 0 ≤ x k.castSucc := by rw [← hx0]; exact hx.monotone (Fin.zero_le _)
      have hkl : x k.succ ≤ x (Fin.last K) := hx.monotone (Fin.le_last _)
      have hyl : (lerpYZ P p k u).1 ≤ -1 := by
        obtain ⟨hu0, hu1⟩ := hu
        have := hy p k.castSucc; have := hy p k.succ
        simp only [lerpYZ]; nlinarith
      exact closureRect_not_strip hm (hlam r') j'.isLt hu'
        ⟨by rw [← h0']; linarith, by rw [← h0']; linarith, by rw [← h1']; linarith⟩
    · exfalso
      rw [lerp_inr, lerp_inl] at h
      have h0' := congrFun h 0
      have h1' := congrFun h 1
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons] at h0' h1'
      have hxm := xl_mem hx k' hu'
      have hxk : 0 ≤ x k'.castSucc := by rw [← hx0]; exact hx.monotone (Fin.zero_le _)
      have hkl : x k'.succ ≤ x (Fin.last K) := hx.monotone (Fin.le_last _)
      have hyl : (lerpYZ P p' k' u').1 ≤ -1 := by
        obtain ⟨hu0, hu1⟩ := hu'
        have := hy p' k'.castSucc; have := hy p' k'.succ
        simp only [lerpYZ]; nlinarith
      exact closureRect_not_strip hm (hlam r) j.isLt hu
        ⟨by rw [h0']; linarith, by rw [h0']; linarith, by rw [h1']; linarith⟩
    · rw [lerp_inr, lerp_inr] at h
      obtain ⟨ha, hj, rfl⟩ := closureRect_injective hm (hlam r) (hlam r') j.isLt j'.isLt hu hu'
        (Prod.ext (by simpa using congrFun h 0) (by simpa using congrFun h 1))
      have e := hsep r r' ha (by simpa using congrFun h 2)
      subst e
      exact ⟨by rw [Fin.ext hj], rfl⟩
  · rintro (⟨p, k⟩ | ⟨r, j⟩)
    · by_cases hk : k.val + 1 < K
      · refine ⟨Sum.inl (p, ⟨k.val + 1, hk⟩), ?_⟩
        have e : (⟨k.val + 1, hk⟩ : Fin K).castSucc = k.succ := Fin.ext rfl
        simp [lS, lT, e]
      · refine ⟨Sum.inr (σ p, 0), ?_⟩
        have e : k.succ = Fin.last K := Fin.ext (by simp; omega)
        simp only [lS, lT, Sum.elim_inl, Sum.elim_inr, e, hl]
        funext c; fin_cases c <;> simp [closureRect]
    · by_cases hj : j.val + 1 < 5
      · refine ⟨Sum.inr (r, ⟨j.val + 1, hj⟩), ?_⟩
        simp only [lS, lT, Sum.elim_inr]
        have : j.val < 4 := by omega
        obtain ⟨jv, hjv⟩ := j
        simp only at this ⊢
        interval_cases jv <;> funext c <;> fin_cases c <;> simp [closureRect] <;> ring
      · refine ⟨Sum.inl (r, ⟨0, hK⟩), ?_⟩
        have e : (⟨0, hK⟩ : Fin K).castSucc = 0 := Fin.ext rfl
        have hj4 : (j : ℕ) = 4 := by omega
        simp only [lS, lT, Sum.elim_inl, Sum.elim_inr, e, h0, hx0, hj4]
        funext c; fin_cases c <;> simp [closureRect]
  · rintro (⟨p, k⟩ | ⟨r, j⟩)
    · by_cases hk : k.val = 0
      · refine ⟨Sum.inr (p, 4), ?_⟩
        have e : k.castSucc = 0 := Fin.ext (by simp [hk])
        simp only [lS, lT, Sum.elim_inl, Sum.elim_inr, e, h0, hx0]
        funext c; fin_cases c <;> simp [closureRect]
      · refine ⟨Sum.inl (p, ⟨k.val - 1, by omega⟩), ?_⟩
        have e : (⟨k.val - 1, by omega⟩ : Fin K).succ = k.castSucc := Fin.ext (by simp; omega)
        simp [lS, lT, e]
    · by_cases hj : j.val = 0
      · refine ⟨Sum.inl (σ.symm r, ⟨K - 1, by omega⟩), ?_⟩
        have e : (⟨K - 1, by omega⟩ : Fin K).succ = Fin.last K := Fin.ext (by simp; omega)
        have ej : j = 0 := Fin.ext hj
        simp only [lS, lT, Sum.elim_inl, Sum.elim_inr, e, hl, Equiv.apply_symm_apply, ej]
        funext c; fin_cases c <;> simp [closureRect]
      · refine ⟨Sum.inr (r, ⟨j.val - 1, by omega⟩), ?_⟩
        simp only [lS, lT, Sum.elim_inr]
        obtain ⟨jv, hjv⟩ := j
        simp only at hj ⊢
        have : 1 ≤ jv := by omega
        interval_cases jv <;> funext c <;> fin_cases c <;> simp [closureRect] <;> ring

/-- **Relabelling the strands does not change the edges.** -/
theorem edgeSet_relabel (τ : Equiv.Perm (Fin n)) :
    edgeSet (lS x (fun p => P (τ p)) (lam ∘ τ) (ζ ∘ τ)) (lT x (fun p => P (τ p)) (lam ∘ τ) (ζ ∘ τ)) =
      edgeSet (lS x P lam ζ) (lT x P lam ζ) := by
  let e : (Fin n × Fin K) ⊕ (Fin n × Fin 5) ≃ (Fin n × Fin K) ⊕ (Fin n × Fin 5) :=
    Equiv.sumCongr (Equiv.prodCongr τ (Equiv.refl _)) (Equiv.prodCongr τ (Equiv.refl _))
  have hs : ∀ i, (lS x (fun p => P (τ p)) (lam ∘ τ) (ζ ∘ τ) i, lT x (fun p => P (τ p))
      (lam ∘ τ) (ζ ∘ τ) i) = (lS x P lam ζ (e i), lT x P lam ζ (e i)) := by
    rintro (⟨p, k⟩ | ⟨r, j⟩) <;> rfl
  unfold edgeSet
  ext f
  simp only [mem_range]
  constructor
  · rintro ⟨i, rfl⟩; exact ⟨e i, (hs i).symm⟩
  · rintro ⟨i, rfl⟩; exact ⟨e.symm i, by rw [hs, Equiv.apply_symm_apply]⟩

/-! ## Straight-line families -/

/-- The positions at time `t` of the straight-line family from `P₀` to `P₁`. -/
def mixP (t : ℝ) (P₀ P₁ : Fin n → Fin (K + 1) → ℝ × ℝ) (p : Fin n) (j : Fin (K + 1)) : ℝ × ℝ :=
  ((1 - t) * (P₀ p j).1 + t * (P₁ p j).1, (1 - t) * (P₀ p j).2 + t * (P₁ p j).2)

/-- The levels or heights at time `t` of the straight-line family from `f₀` to `f₁`. -/
def mixF (t : ℝ) (f₀ f₁ : Fin n → ℝ) (r : Fin n) : ℝ := (1 - t) * f₀ r + t * f₁ r

@[simp] lemma mixP_zero (P₀ P₁ : Fin n → Fin (K + 1) → ℝ × ℝ) : mixP 0 P₀ P₁ = P₀ := by
  funext p j; simp [mixP]

@[simp] lemma mixP_one (P₀ P₁ : Fin n → Fin (K + 1) → ℝ × ℝ) : mixP 1 P₀ P₁ = P₁ := by
  funext p j; simp [mixP]

@[simp] lemma mixF_zero (f₀ f₁ : Fin n → ℝ) : mixF 0 f₀ f₁ = f₀ := by funext r; simp [mixF]

@[simp] lemma mixF_one (f₀ f₁ : Fin n → ℝ) : mixF 1 f₀ f₁ = f₁ := by funext r; simp [mixF]

/-- **The straight-line family is a closed braid at every time** when it is one at both ends,
its strands never meet and its arcs stay apart. -/
theorem edgeSystem_mix (hK : 0 < K) (hx : StrictMono x) (hx0 : x 0 = 0) (σ : Equiv.Perm (Fin n))
    {P₀ P₁ : Fin n → Fin (K + 1) → ℝ × ℝ} {lam₀ lam₁ ζ₀ ζ₁ : Fin n → ℝ}
    (h0₀ : ∀ p, P₀ p 0 = (-lam₀ p, ζ₀ p)) (h0₁ : ∀ p, P₁ p 0 = (-lam₁ p, ζ₁ p))
    (hl₀ : ∀ p, P₀ p (Fin.last K) = (-lam₀ (σ p), ζ₀ (σ p)))
    (hl₁ : ∀ p, P₁ p (Fin.last K) = (-lam₁ (σ p), ζ₁ (σ p)))
    (hy₀ : ∀ p j, (P₀ p j).1 ≤ -1) (hy₁ : ∀ p j, (P₁ p j).1 ≤ -1)
    (hlam₀ : ∀ r, 0 < lam₀ r) (hlam₁ : ∀ r, 0 < lam₁ r) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1)
    (hsep : ArcSep (mixF t lam₀ lam₁) (mixF t ζ₀ ζ₁)) (hD : Distinct (mixP t P₀ P₁)) :
    EdgeSystem ℝ (lS x (mixP t P₀ P₁) (mixF t lam₀ lam₁) (mixF t ζ₀ ζ₁))
      (lT x (mixP t P₀ P₁) (mixF t lam₀ lam₁) (mixF t ζ₀ ζ₁)) := by
  obtain ⟨ht0, ht1⟩ := ht
  refine edgeSystem hK hx hx0 σ (fun p => ?_) (fun p => ?_) (fun p j => ?_) (fun r => ?_) hsep hD
  · simp only [mixP, mixF, h0₀, h0₁]; ext <;> simp <;> ring
  · simp only [mixP, mixF, hl₀, hl₁]; ext <;> simp <;> ring
  · have := hy₀ p j; have := hy₁ p j
    simp only [mixP]; nlinarith
  · have := hlam₀ r; have := hlam₁ r
    simp only [mixF]
    rcases eq_or_lt_of_le ht0 with h | h
    · subst h; simpa using hlam₀ r
    · nlinarith

end LevelClosure

end QOU.MathlibExt.PL
