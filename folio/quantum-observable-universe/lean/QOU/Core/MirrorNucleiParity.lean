import QOU.Core.IsospinMirrorParity

/-!
# Mirror nuclei and the bar parity of the binding readout

Companion to `QOU.Core.IsospinMirrorParity` (the decay half of `conj:bar-parity-split`). The
bar involution swaps `u ↔ d`, so on nucleon elements it is an isospin reflection (named
hypothesis `IsospinMirrorNucleon`: `bar n = p`). On nuclei it should then send the nucleus
`(Z, N)` to its mirror `(N, Z)`. That is the named hypothesis `MirrorCovariantNuclei` below. It
is not asserted for any word: the ruled nucleon words already fail the nucleon-level version
through their gluon pair.

Under it, for a readout `T` intertwining bar:

* `even_eq_mirror_sum`, `odd_eq_mirror_diff`: the bar-even part of `T (D Z N)` is the mirror
  sum, and the bar-odd part is the mirror difference;
* `selfConjugate_bar_even`: for `Z = N` the readout is bar-even, so the binding half of the
  conjecture holds exactly on self-conjugate nuclei;
* `mirror_diff_anti`, `mirror_diff_add_nucleon_anti`: the mirror difference is bar-odd, and so
  is the mirror difference plus any integer multiple of the nucleon difference `T (n − p)`.
  The kinematic `Q` of a decay between mirror nuclei is built this way.

So the bar-even part of a binding readout is its mirror average, and the bar-odd part of
binding is the mirror-energy difference, the quantity that drives decay between mirrors. The
conjecture's "binding ↔ even, `Q_β` ↔ odd" is exact on `Z = N` and reads as "mirror average ↔
even, mirror difference ↔ odd" in general. Additive groups only; no analytic value enters.
-/

namespace QOU.Core.MirrorNucleiParity

variable {V W : Type*} [AddCommGroup V] [AddCommGroup W]

/-- **Named hypothesis**: bar sends the defect element of the nucleus `(Z, N)` to that of its
mirror `(N, Z)`. Not asserted for any word. -/
class MirrorCovariantNuclei (σA : V →+ V) (D : ℕ → ℕ → V) : Prop where
  mirror : ∀ Z N, σA (D Z N) = D N Z

variable (σA : V →+ V) (σR : W →+ W) (T : V →+ W) (hT : ∀ x, T (σA x) = σR (T x))
  (D : ℕ → ℕ → V) [h : MirrorCovariantNuclei σA D]
include hT h

/-- The bar-even part of the readout is the mirror sum. -/
theorem even_eq_mirror_sum (Z N : ℕ) :
    T (D Z N) + σR (T (D Z N)) = T (D Z N) + T (D N Z) := by
  rw [← hT, h.mirror]

/-- The bar-odd part of the readout is the mirror difference. -/
theorem odd_eq_mirror_diff (Z N : ℕ) :
    T (D Z N) - σR (T (D Z N)) = T (D Z N) - T (D N Z) := by
  rw [← hT, h.mirror]

/-- **Self-conjugate nuclei have a bar-even readout.** -/
theorem selfConjugate_bar_even (Z : ℕ) : σR (T (D Z Z)) = T (D Z Z) := by
  rw [← hT, h.mirror]

/-- **The mirror difference is bar-odd.** -/
theorem mirror_diff_anti (Z N : ℕ) :
    σR (T (D Z N) - T (D N Z)) = -(T (D Z N) - T (D N Z)) := by
  rw [map_sub, ← hT, ← hT, h.mirror, h.mirror, neg_sub]

omit h in
/-- **Mirror difference plus a nucleon term is bar-odd**, under `IsospinMirrorNucleon` too. -/
theorem mirror_diff_add_nucleon_anti [MirrorCovariantNuclei σA D] (n p : V)
    [QOU.Core.IsospinMirrorParity.IsospinMirrorNucleon σA T n p] (Z N : ℕ) (k : ℤ) :
    σR (T (D Z N) - T (D N Z) + k • T (n - p))
      = -(T (D Z N) - T (D N Z) + k • T (n - p)) := by
  rw [map_add, map_zsmul, mirror_diff_anti σA σR T hT D,
    QOU.Core.IsospinMirrorParity.readout_diff_anti σA σR T hT n p]
  rw [zsmul_neg]
  abel

end QOU.Core.MirrorNucleiParity
