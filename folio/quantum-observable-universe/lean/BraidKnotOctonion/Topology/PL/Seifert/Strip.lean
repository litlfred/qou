/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Module.Defs
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Paths whose shadow grows and then shrinks have no double point

A path in a module runs along a direction `e`. Its shadow, the image along `e`, has the vertices `ρ r • q r`. In the first part `U` of the
path the radii `ρ` grow by a large factor at each step, in the second part `D` they shrink in the same way, and the one edge between the two
parts has a point as its shadow. The two parts are at different heights.

* `Strip` : the combinatorics of such a path,
* `Strip.inj` : **the half-open edges are disjoint,**
* `Strip.off_axis` : **the edges do not meet the axis.**

The heights inside each part are free. So a path of this kind can be sheared along `e` without a double point.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] {V : Type*} [AddCommGroup V] [Module 𝕜 V] {I : Type*}

/-- The combinatorics of a path that first grows, on `U`, and then shrinks, on `D`. -/
structure Strip (nx : I → I) (U D : I → Prop) (E : I → ℕ) (q : I → V) (e : V) (f : I → V →ₗ[𝕜] 𝕜) : Prop where
  up : ∀ {r}, U r → (U (nx r) ∧ E r < E (nx r)) ∨ (D (nx r) ∧ E (nx r) = E r ∧ ∃ c : 𝕜, q (nx r) = q r + c • e)
  uinj : ∀ {r s}, U r → U s → E r = E s → r = s
  uord : ∀ {r s}, U r → U s → E s < E r → nx s = r ∨ E (nx s) < E r
  dinj : ∀ {r s}, D r → D s → E r = E s → r = s
  dn : ∀ {r}, D r → E (nx r) < E r
  dord : ∀ {r s}, D r → D s → E s < E r → s = nx r ∨ E s < E (nx r)
  last : ∀ {r s}, U r → D (nx r) → D s → s = nx r ∨ E s < E r
  pos : ∀ {r}, U r ∨ D r → f r e = 0 ∧ 0 < f r (q r) ∧ 0 < f r (q (nx r))

namespace Strip

variable {nx : I → I} {U D : I → Prop} {E : I → ℕ} {q : I → V} {e : V} {f : I → V →ₗ[𝕜] 𝕜}

/-- The number `R` is large for the path. -/
def Large (nx : I → I) (q : I → V) (f : I → V →ₗ[𝕜] 𝕜) (S : I → Prop) (R : 𝕜) : Prop :=
  1 ≤ R ∧ ∀ r, S r → ∀ s, f r (q s) < R * f r (q r) ∧ f r (q s) < R * f r (q (nx r))

/-- A large number exists over an Archimedean ring. Without this assumption `f r (q r)` can be infinitesimal and have no large multiple. -/
theorem exists_large [Finite I] [Archimedean 𝕜] (nx : I → I) (q : I → V) (f : I → V →ₗ[𝕜] 𝕜) (S : I → Prop)
    (h : ∀ r, S r → 0 < f r (q r) ∧ 0 < f r (q (nx r))) : ∃ R, Large nx q f S R := by
  have key : ∀ x : I × I, ∃ n : ℕ, S x.1 → f x.1 (q x.2) < n * f x.1 (q x.1) ∧ f x.1 (q x.2) < n * f x.1 (q (nx x.1)) := by
    rintro ⟨r, s⟩
    by_cases hr : S r
    · obtain ⟨h1, h2⟩ := h r hr
      obtain ⟨a, ha⟩ := Archimedean.arch (f r (q s)) h1
      obtain ⟨b, hb⟩ := Archimedean.arch (f r (q s)) h2
      rw [nsmul_eq_mul] at ha hb
      refine ⟨a + b + 1, fun _ => ⟨?_, ?_⟩⟩ <;> push_cast
      · nlinarith [mul_nonneg (Nat.cast_nonneg (α := 𝕜) b) h1.le]
      · nlinarith [mul_nonneg (Nat.cast_nonneg (α := 𝕜) a) h2.le]
    · exact ⟨0, fun h => (hr h).elim⟩
  choose n hn using key
  obtain ⟨N, hN⟩ := (Set.finite_range n).bddAbove
  have le : ∀ x, (n x : 𝕜) ≤ (N : 𝕜) + 1 := fun x => by
    have : (n x : 𝕜) ≤ N := by exact_mod_cast hN ⟨x, rfl⟩
    linarith
  refine ⟨N + 1, by linarith [Nat.cast_nonneg (α := 𝕜) N], fun r hr s => ?_⟩
  obtain ⟨h1, h2⟩ := h r hr
  obtain ⟨h3, h4⟩ := hn (r, s) hr
  exact ⟨h3.trans_le (mul_le_mul_of_nonneg_right (le _) h1.le), h4.trans_le (mul_le_mul_of_nonneg_right (le _) h2.le)⟩

/-- A smaller exponent gives a smaller value. -/
lemma small {R δ x y : 𝕜} (hδ : 0 < δ) (hR : 1 ≤ R) (hy : 0 < y) (h : x < R * y) {i j : ℕ} (hij : i < j) :
    δ * R ^ i * x < δ * R ^ j * y := by
  have hi : 0 < R ^ i := pow_pos (one_pos.trans_le hR) i
  calc δ * R ^ i * x < δ * R ^ i * (R * y) := mul_lt_mul_of_pos_left h (mul_pos hδ hi)
    _ = δ * R ^ (i + 1) * y := by ring
    _ ≤ δ * R ^ j * y := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hR hij) hδ.le) hy.le

section average

variable {a b c u : 𝕜} (h0 : 0 ≤ u) (h1 : u < 1)
include h0 h1

lemma avg_lt (ha : a < c) (hb : b ≤ c) : (1 - u) * a + u * b < c := by
  nlinarith [mul_pos (sub_pos.2 h1) (sub_pos.2 ha), mul_nonneg h0 (sub_nonneg.2 hb)]

lemma avg_le (ha : a ≤ c) (hb : b ≤ c) : (1 - u) * a + u * b ≤ c := by
  nlinarith [mul_nonneg (sub_pos.2 h1).le (sub_nonneg.2 ha), mul_nonneg h0 (sub_nonneg.2 hb)]

lemma lt_avg (ha : c < a) (hb : c ≤ b) : c < (1 - u) * a + u * b := by
  nlinarith [mul_pos (sub_pos.2 h1) (sub_pos.2 ha), mul_nonneg h0 (sub_nonneg.2 hb)]

lemma le_avg (ha : c ≤ a) (hb : c ≤ b) : c ≤ (1 - u) * a + u * b := by
  nlinarith [mul_nonneg (sub_pos.2 h1).le (sub_nonneg.2 ha), mul_nonneg h0 (sub_nonneg.2 hb)]

end average

variable (h : Strip nx U D E q e f) {R δ : 𝕜} (hR : Large nx q f (fun r => U r ∨ D r) R) (hδ : 0 < δ) {z : I → V} {o : V}
  (hz : ∀ r, U r ∨ D r → ∀ φ : V →ₗ[𝕜] 𝕜, φ e = 0 →
    φ (z r) = φ o + δ * R ^ E r * φ (q r) ∧ φ (z (nx r)) = φ o + δ * R ^ E (nx r) * φ (q (nx r)))
include h hR hδ hz

/-- **The edges do not meet the axis.** -/
theorem off_axis {r : I} (hr : U r ∨ D r) {u : 𝕜} (h0 : 0 ≤ u) (h1 : u < 1) (c : 𝕜) : (1 - u) • z r + u • z (nx r) ≠ o + c • e := by
  intro he
  obtain ⟨p0, p1, p2⟩ := h.pos hr
  obtain ⟨z1, z2⟩ := hz r hr _ p0
  have hp := fun i => mul_pos hδ (pow_pos (one_pos.trans_le hR.1) i)
  have := congrArg (f r) he
  simp only [map_add, map_smul, smul_eq_mul, z1, z2, p0] at this
  nlinarith [mul_pos (sub_pos.2 h1) (mul_pos (hp (E r)) p1), mul_nonneg h0 (mul_pos (hp (E (nx r))) p2).le]

/-- **The half-open edges are disjoint.** The heights of the two parts are separated by `l = θ`. -/
theorem inj {l : V →ₗ[𝕜] 𝕜} {θ : 𝕜} (hU : ∀ r, U r → l (z r) < θ) (hD : ∀ r, D r → θ < l (z r) ∧ θ < l (z (nx r))) {r s : I}
    (hr : U r ∨ D r) (hs : U s ∨ D s) {u v : 𝕜} (u0 : 0 ≤ u) (u1 : u < 1) (v0 : 0 ≤ v) (v1 : v < 1)
    (he : (1 - u) • z r + u • z (nx r) = (1 - v) • z s + v • z (nx s)) : r = s ∧ u = v := by
  have val : ∀ {r}, U r ∨ D r → ∀ {φ : V →ₗ[𝕜] 𝕜}, φ e = 0 → ∀ u : 𝕜, φ ((1 - u) • z r + u • z (nx r)) =
      φ o + ((1 - u) * (δ * R ^ E r * φ (q r)) + u * (δ * R ^ E (nx r) * φ (q (nx r)))) := by
    intro r hr φ hφ u
    obtain ⟨z1, z2⟩ := hz r hr φ hφ
    simp only [map_add, map_smul, smul_eq_mul, z1, z2]; ring
  -- two edges of the growing part
  have uu : ∀ {r s : I} {u v : 𝕜}, 0 ≤ u → u < 1 → 0 ≤ v → v < 1 → U r → U s → E s < E r →
      (1 - u) • z r + u • z (nx r) ≠ (1 - v) • z s + v • z (nx s) := by
    intro r s u v u0 u1 v0 v1 hr hs hE he
    obtain ⟨p0, p1, p2⟩ := h.pos (.inl hr)
    have h1 := congrArg (f r) he
    rw [val (.inl hr) p0, val (.inl hs) p0] at h1
    have a1 : δ * R ^ E r * f r (q r) ≤ δ * R ^ E (nx r) * f r (q (nx r)) := by
      rcases h.up hr with ⟨-, h2⟩ | ⟨-, h2, c, h3⟩
      · exact (small hδ hR.1 p2 (hR.2 r (.inl hr) r).2 h2).le
      · rw [h2, h3, map_add, map_smul, p0]; simp
    have a2 : δ * R ^ E s * f r (q s) < δ * R ^ E r * f r (q r) := small hδ hR.1 p1 (hR.2 r (.inl hr) s).1 hE
    have a3 : δ * R ^ E (nx s) * f r (q (nx s)) ≤ δ * R ^ E r * f r (q r) := by
      rcases h.uord hr hs hE with h5 | h5
      · rw [h5]
      · exact (small hδ hR.1 p1 (hR.2 r (.inl hr) _).1 h5).le
    exact absurd (add_left_cancel h1) ((avg_lt v0 v1 a2 a3).trans_le (le_avg u0 u1 le_rfl a1)).ne'
  -- two edges of the shrinking part
  have dd : ∀ {r s : I} {u v : 𝕜}, 0 ≤ u → u < 1 → 0 ≤ v → v < 1 → D r → D s → E s < E r →
      (1 - u) • z r + u • z (nx r) ≠ (1 - v) • z s + v • z (nx s) := by
    intro r s u v u0 u1 v0 v1 hr hs hE he
    obtain ⟨p0, p1, p2⟩ := h.pos (.inr hr)
    have h1 := congrArg (f r) he
    rw [val (.inr hr) p0, val (.inr hs) p0] at h1
    have a1 : δ * R ^ E (nx r) * f r (q (nx r)) < δ * R ^ E r * f r (q r) := small hδ hR.1 p1 (hR.2 r (.inr hr) _).1 (h.dn hr)
    have a2 : δ * R ^ E s * f r (q s) ≤ δ * R ^ E (nx r) * f r (q (nx r)) := by
      rcases h.dord hr hs hE with h5 | h5
      · rw [h5]
      · exact (small hδ hR.1 p2 (hR.2 r (.inr hr) _).2 h5).le
    have a3 : δ * R ^ E (nx s) * f r (q (nx s)) ≤ δ * R ^ E (nx r) * f r (q (nx r)) := by
      refine (small hδ hR.1 p2 (hR.2 r (.inr hr) _).2 ((h.dn hs).trans_le ?_)).le
      rcases h.dord hr hs hE with h5 | h5
      exacts [h5 ▸ le_rfl, h5.le]
    exact absurd (add_left_cancel h1) ((avg_le v0 v1 a2 a3).trans_lt (lt_avg u0 u1 a1 le_rfl)).ne'
  -- one edge in each part
  have ud : ∀ {r s : I} {u v : 𝕜}, 0 ≤ u → u < 1 → 0 ≤ v → v < 1 → U r → D s →
      (1 - u) • z r + u • z (nx r) ≠ (1 - v) • z s + v • z (nx s) := by
    intro r s u v u0 u1 v0 v1 hr hs he
    have h2 := hD s hs
    rcases h.up hr with ⟨h3, -⟩ | ⟨h3, h4, c, h5⟩
    · have h1 := congrArg l he
      simp only [map_add, map_smul, smul_eq_mul] at h1
      exact absurd h1 ((avg_lt u0 u1 (hU r hr) (hU _ h3).le).trans (lt_avg v0 v1 h2.1 h2.2.le)).ne
    · obtain ⟨p0, p1, p2⟩ := h.pos (.inl hr)
      have h1 := congrArg (f r) he
      have e1 : f r (q (nx r)) = f r (q r) := by rw [h5, map_add, map_smul, p0]; simp
      rw [val (.inl hr) p0, val (.inr hs) p0, h4, e1, ← add_mul, sub_add_cancel, one_mul] at h1
      replace h1 := add_left_cancel h1
      have a2 : δ * R ^ E (nx s) * f r (q (nx s)) < δ * R ^ E r * f r (q r) := by
        refine small hδ hR.1 p1 (hR.2 r (.inl hr) _).1 ((h.dn hs).trans_le ?_)
        rcases h.last hr h3 hs with h6 | h6
        exacts [by rw [h6, h4], h6.le]
      rcases h.last hr h3 hs with h6 | h6
      · subst h6
        have hv : v = 0 := by
          by_contra hne
          rw [h4, e1] at h1
          have := mul_lt_mul_of_pos_left a2 (lt_of_le_of_ne v0 (Ne.symm hne))
          linarith
        subst hv
        have h7 := congrArg l he
        simp only [map_add, map_smul, smul_eq_mul] at h7
        have h8 := mul_pos (sub_pos.2 u1) (sub_pos.2 ((hU r hr).trans h2.1))
        linarith
      · have a3 := small hδ hR.1 p1 (hR.2 r (.inl hr) s).1 h6
        exact absurd h1 (avg_lt v0 v1 a3 a2.le).ne'
  -- the same edge
  have same : ∀ {r : I} {u v : 𝕜}, U r ∨ D r → (1 - u) • z r + u • z (nx r) = (1 - v) • z r + v • z (nx r) → u = v := by
    intro r u v hr he
    have key : ∀ φ : V →ₗ[𝕜] 𝕜, (u - v) * (φ (z (nx r)) - φ (z r)) = 0 := fun φ => by
      have := congrArg φ he
      simp only [map_add, map_smul, smul_eq_mul] at this
      linear_combination this
    have fin : ∀ φ : V →ₗ[𝕜] 𝕜, φ (z (nx r)) ≠ φ (z r) → u = v := fun φ hφ =>
      sub_eq_zero.1 ((mul_eq_zero.1 (key φ)).resolve_right (sub_ne_zero.2 hφ))
    obtain ⟨p0, p1, p2⟩ := h.pos hr
    obtain ⟨z1, z2⟩ := hz r hr _ p0
    rcases hr with hr | hr
    · rcases h.up hr with ⟨-, h3⟩ | ⟨h3, -⟩
      · refine fin (f r) ?_
        rw [z1, z2]
        have := small hδ hR.1 p2 (hR.2 r (.inl hr) r).2 h3
        intro h; linarith
      · exact fin l ((hU r hr).trans (hD _ h3).1).ne'
    · refine fin (f r) ?_
      rw [z1, z2]
      have := small hδ hR.1 p1 (hR.2 r (.inr hr) (nx r)).1 (h.dn hr)
      intro h; linarith
  by_cases hrs : r = s
  · subst hrs; exact ⟨rfl, same hr he⟩
  exfalso
  rcases hr with hr | hr <;> rcases hs with hs | hs
  · rcases lt_trichotomy (E r) (E s) with h1 | h1 | h1
    exacts [uu v0 v1 u0 u1 hs hr h1 he.symm, hrs (h.uinj hr hs h1), uu u0 u1 v0 v1 hr hs h1 he]
  · exact ud u0 u1 v0 v1 hr hs he
  · exact ud v0 v1 u0 u1 hs hr he.symm
  · rcases lt_trichotomy (E r) (E s) with h1 | h1 | h1
    exacts [dd v0 v1 u0 u1 hs hr h1 he.symm, hrs (h.dinj hr hs h1), dd u0 u1 v0 v1 hr hs h1 he]

end Strip

end QOU.MathlibExt.PL
