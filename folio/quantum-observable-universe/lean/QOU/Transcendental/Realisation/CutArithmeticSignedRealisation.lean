/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Core.CutArithmeticSigned
import QOU.Transcendental.Realisation.CutRealisation

/-!
# Realisation of signed cut arithmetic

The real point of `neg c`, `smul k c` and `invPos c` is `−x`, `k·x` and `1/x` for the real
point `x` of `c`:

* `realPoint_neg`, `realise_neg`;
* `realPoint_smul`, `realise_smul`;
* `realPoint_invPos`, `realise_invPos`.

Archimedean step: T2 exists_unique_real

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Realisation.CutArithmeticSignedRealisation

open QOU.Core.LawvereCut QOU.Core.CutArithmeticSigned
open QOU.Transcendental.Realisation.CutRealisation

theorem realPoint_neg {c : Cut ℚ} {x : ℝ} (hx : RealPoint c x) : RealPoint (Cut.neg c) (-x) := by
  constructor
  · intro a ha
    have := hx.2 (-a) ha
    push_cast at this; linarith
  · intro b hb
    have := hx.1 (-b) hb
    push_cast at this; linarith

theorem realise_neg (c : Cut ℚ) (hc : c.Located) :
    realise (Cut.neg c) (Cut.neg_located hc) = -realise c hc :=
  (exists_unique_real _ (Cut.neg_located hc)).unique (realise_spec _ _) (realPoint_neg (realise_spec c hc))

theorem realPoint_smul (k : ℚ) (hk : 0 ≤ k) {c : Cut ℚ} {x : ℝ} (hx : RealPoint c x) :
    RealPoint (Cut.smul k hk c) ((k : ℝ) * x) := by
  have hk' : (0 : ℝ) ≤ k := by exact_mod_cast hk
  constructor
  · rintro a ⟨a', ha', h⟩
    have h1 : (a' : ℝ) ≤ x := hx.1 a' ha'
    have h2 : (a : ℝ) ≤ k * a' := by exact_mod_cast h
    nlinarith
  · rintro b ⟨b', hb', h⟩
    have h1 : x ≤ (b' : ℝ) := hx.2 b' hb'
    have h2 : (k : ℝ) * b' ≤ b := by exact_mod_cast h
    nlinarith

theorem realise_smul (k : ℚ) (hk : 0 ≤ k) (c : Cut ℚ) (hc : c.Located) :
    realise (Cut.smul k hk c) (Cut.smul_located k hk hc) = (k : ℝ) * realise c hc :=
  (exists_unique_real _ (Cut.smul_located k hk hc)).unique (realise_spec _ _) (realPoint_smul k hk (realise_spec c hc))

theorem realPoint_invPos {c : Cut ℚ} {x : ℝ} (hx : RealPoint c x) (hx0 : 0 < x) :
    RealPoint (Cut.invPos c) (1 / x) := by
  constructor
  · rintro a ⟨b, hb, hb0, h⟩
    have h1 : x ≤ (b : ℝ) := hx.2 b hb
    have h2 : (1 : ℝ) / b ≤ 1 / x := one_div_le_one_div_of_le hx0 h1
    have h3 : (a : ℝ) ≤ 1 / b := by exact_mod_cast h
    linarith
  · rintro b ⟨a, ha, ha0, h⟩
    have h1 : (a : ℝ) ≤ x := hx.1 a ha
    have ha0' : (0 : ℝ) < a := by exact_mod_cast ha0
    have h2 : (1 : ℝ) / x ≤ 1 / a := one_div_le_one_div_of_le ha0' h1
    have h3 : (1 : ℝ) / a ≤ b := by exact_mod_cast h
    linarith

theorem realise_invPos (c : Cut ℚ) (hc : c.Located) (hp : QOU.Core.CutArithmetic.Cut.Pos c) :
    realise (Cut.invPos c) (Cut.invPos_located hc hp) = 1 / realise c hc := by
  have hx := realise_spec c hc
  have hx0 : 0 < realise c hc := by
    obtain ⟨p, hp', hp0⟩ := hp
    exact lt_of_lt_of_le (by exact_mod_cast hp0) (hx.1 p hp')
  exact (exists_unique_real _ (Cut.invPos_located hc hp)).unique (realise_spec _ _)
    (realPoint_invPos hx hx0)

end QOU.Transcendental.Realisation.CutArithmeticSignedRealisation
