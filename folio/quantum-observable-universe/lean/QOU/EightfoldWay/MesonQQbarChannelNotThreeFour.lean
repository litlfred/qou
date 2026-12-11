import QOU.EightfoldWay.MesonFusionReadingNotSelected
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

/-!
# No spin channel of a quark–antiquark state has quantum dimension `[3]_q[4]_q`

`QOU.StandardModel.WeinbergAngleRgAndStrangeMesonChannel` (main, Dec 2026) shows that among the
isotypes `V_n ⊗ W_(a,b)` of `U_q(sl₂) × U_q(sl₃)` with `2 ≤ n` and `2 ≤ a + b`, the unique one of
minimal weighted degree is `V₂ ⊗ W_(0,2)`, with quantum dimension `[3]_q[4]_q`. Its premise class
`StrangePseudoscalarFusionChannelClass` (no instance) then identifies `m_K²/m_π²` with that
dimension.

This file records a check on that reading. `W_(0,2) = Sym²_q W₃*` is a two-antiquark channel.
A meson `q q̄` lies in `W₃ ⊗ W₃* = W_(1,1) ⊕ W_(0,0)` (octet plus singlet,
`qDimSl3U_splitBundle_decompositions`), so its flavour isotype is `W_(1,1)`, of quantum dimension
`[2]_q[4]_q`, or `W_(0,0)`, of quantum dimension `1`. We show that no spin factor `V_n` makes
either of these equal to `[3]_q[4]_q` as an identity in `t = q + q⁻¹`:

* `singlet_channel_ne_three_four`: `[n]_q = [3]_q[4]_q` fails for every `n`. At `t = 2`
  (`q = 1`) it forces `n = 12`, and at `t = 3` it reads `46368 = 168`.
* `octet_channel_ne_three_four`: `[n]_q [2]_q [4]_q = [3]_q[4]_q` fails for every `n`, since at
  `t = 2` it reads `8n = 12`.

So the `[3]_q[4]_q` channel is not a quark–antiquark channel: the sl₃ route needs the
two-antiquark content `Sym² W₃*`, which a meson does not carry, or a further premise. Scope (a);
no measured value enters.
-/

namespace QOU.EightfoldWay.MesonQQbarChannelNotThreeFour

open QOU.EightfoldWay.MesonFusionReadingNotSelected

/-- At `t = 2` (`q = 1`) the q-integers are the integers. -/
theorem qn_two (n : ℕ) : qn (2 : ℤ) n = n := by
  have key : ∀ n : ℕ, qn (2 : ℤ) n = n ∧ qn (2 : ℤ) (n + 1) = n + 1 := by
    intro n
    induction n with
    | zero => simp [qn]
    | succ k ih =>
        refine ⟨by exact_mod_cast ih.2, ?_⟩
        show (2 : ℤ) * qn 2 (k + 1) - qn 2 k = ((k + 1 + 1 : ℕ) : ℤ)
        rw [ih.1, ih.2]; push_cast; ring
  exact (key n).1

/-- **Singlet flavour channel:** `[n]_q = [3]_q[4]_q` is not an identity for any `n`. -/
theorem singlet_channel_ne_three_four (n : ℕ) :
    ¬ ∀ t : ℤ, qn t n = qn t 3 * qn t 4 := by
  intro h
  have h2 := h 2
  rw [qn_two, qn_two, qn_two] at h2
  have hn : n = 12 := by exact_mod_cast h2
  subst hn
  have h3 := h 3
  norm_num [qn] at h3

/-- **Octet flavour channel:** `[n]_q [2]_q [4]_q = [3]_q[4]_q` is not an identity for any `n`. -/
theorem octet_channel_ne_three_four (n : ℕ) :
    ¬ ∀ t : ℤ, qn t n * (qn t 2 * qn t 4) = qn t 3 * qn t 4 := by
  intro h
  have h2 := h 2
  rw [qn_two, qn_two, qn_two, qn_two] at h2
  push_cast at h2
  omega

end QOU.EightfoldWay.MesonQQbarChannelNotThreeFour
