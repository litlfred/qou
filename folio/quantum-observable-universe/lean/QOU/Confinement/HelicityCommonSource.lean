/-
# Letter orientation vs. eigenline (chirality) labelling: two different involutions

Bean `qou-hlx6` (epic `qou-qs0e`). Formalize-first test of a coordinator's working
hypothesis — NOT a finding, NOT adopted:

  the letter orientation `σ ↦ σ⁻¹` (the net-flavour bit of stream 6a, #7827) is the
  same datum as the choice of which eigenline of that letter (`q` vs `−q⁻¹`) is called
  left-handed (the chirality pair of stream 6b, #7825).

## What this file proves

Fix one Hecke letter `s` in any `K`-algebra `A`: `s² = h s + 1`, `h = q − q⁻¹`, with
`q ≠ 0`, `q + q⁻¹ ≠ 0`. Its two eigenprojectors are
`P₊ = (s + q⁻¹)/(q + q⁻¹)` (eigenvalue `q`) and `P₋ = (q − s)/(q + q⁻¹)`
(eigenvalue `−q⁻¹`) — `eigen_plus`, `eigen_minus`, `Pp_add_Pm`, `Pp_mul_Pm`.

Two involutions act on the letter:

* **orientation flip** `s ↦ s⁻¹ = s − h` (`inv_letter`): a Hecke letter at parameter
  `q⁻¹` (`flip_hecke`), with the SAME two projectors (`flip_Pp`, `flip_Pm`) and the
  eigenvalues inverted on BOTH lines (`flip_eigen_plus`, `flip_eigen_minus`);
* **eigenline swap** `s ↦ −s⁻¹ = h − s`: a Hecke letter at the SAME parameter `q`
  (`swap_hecke`) whose projectors are exchanged (`swap_Pp`, `swap_Pm`).

`flip_ne_swap`: whenever `P₊ ≠ 0`, the two involutions do not induce the same labelled
eigenline pair. So the orientation bit is NOT the chirality bit (scope (b); the
invariant is the bar-invariance of the idempotents, `flip_Pp`).

`no_one_sided_letter`: no element acting by an inverted eigenvalue on `P₊` only
(`x P₊ = q⁻¹ P₊`, `x P₋ = −q⁻¹ P₋`) is a Hecke letter at ANY parameter `p`, unless
`q² = 1`. So a chirality-selective flavour flip is not a letter.

**The skein difference is a chirality projector** (bean `qou-hlx7`):
`q·s − q⁻¹·s⁻¹ = (q − q⁻¹)(q + q⁻¹)·P₊` (`skein_asym_eq`). It kills the `(−q⁻¹)`-line
(`skein_asym_mul_Pm`), vanishes at `h = 0` (`skein_asym_zero_of_h`), is bar-odd
(`skein_asym_bar_odd`), and the mirror weighting / the swapped letter give `P₋`
(`skein_mirror_eq`, `skein_asym_swap`). It is a multiple of an idempotent, not a letter.

On the NF algebra `H₃(q)` with formal `h` (6a's `netFlavour`):
`netFlavour` of `σ`, `σ⁻¹`, `−σ⁻¹` is `0`, `−1`, `+1` (`netFlavour_swapLetter`). The two
corpus flavours `σ`, `σ⁻¹` have the same projector pair (`corpus_flavours_same_lines`)
and different net flavour (`netFlavour_letter`, 6a): **net flavour is not a function of
the eigenline labelling.** The photon-level combinations are `pair_id_swap_netFlavour`,
`pair_swap_id_netFlavour`.

Base ring (§7c): the letter, flip, swap and projectors are defined over a generic
`[CommRing K]` with `q⁻¹ = Ring.inverse q` (generic `[Ring A] [Algebra K A]`); the ring
statements take `IsUnit q`, `IsUnit (q + q⁻¹)`, or `IsUnit q ∨ q = 0` where `q = 0` was
allowed. Each field statement is kept, under its name, as a corollary (section `Abstract`);
only `no_one_sided_letter` and `no_linear_*` need a field. The NF part is over `[Field K]`, the
formal-`h` part over generic `[CommRing R]`. No `ℝ`.

-- Ref: [kazhdan-lusztig1979] https://doi.org/10.1007/BF01390031
-/
import QOU.Confinement.PhotonPairNormalForm
import HeckeTemperleyLieb.HeckeH3AlgebraInstance
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Module
import Mathlib.Tactic.FieldSimp

namespace QOU.QuarkState.Helicity

/-! ## One Hecke letter in an abstract algebra -/

section AbstractRing

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

local notation "ri" => Ring.inverse

/-- The Hecke relation at parameter `q`: `x² = (q − q⁻¹) x + 1` (`q⁻¹ = Ring.inverse q`). -/
def IsLetter (q : K) (x : A) : Prop := x * x = (q - ri q) • x + 1

/-- The orientation flip `s ↦ s − h` (`= s⁻¹` on a letter). -/
noncomputable def flip (q : K) (s : A) : A := s - (q - ri q) • (1 : A)

/-- The eigenline swap `s ↦ h − s` (`= −s⁻¹` on a letter). -/
noncomputable def swap (q : K) (s : A) : A := (q - ri q) • (1 : A) - s

/-- Projector onto the eigenvalue-`q` line. -/
noncomputable def Pp (q : K) (s : A) : A := ri (q + ri q) • (s + ri q • (1 : A))

/-- Projector onto the eigenvalue-`(−q⁻¹)` line. -/
noncomputable def Pm (q : K) (s : A) : A := ri (q + ri q) • (q • (1 : A) - s)

/-- `(q⁻¹)⁻¹ = q` when `q` is a unit or zero (always, over a field). -/
theorem inverse_inverse_of {q : K} (hq : IsUnit q ∨ q = 0) : ri (ri q) = q := by
  rcases hq with ⟨u, rfl⟩ | rfl
  · rw [Ring.inverse_unit, Ring.inverse_unit, inv_inv]
  · simp

/-- `(−x)⁻¹ = −x⁻¹` for `Ring.inverse`, unconditionally. -/
theorem inverse_neg_eq (x : K) : ri (-x) = -ri x := by
  by_cases h : IsUnit x
  · have e : (-x) * (-ri x) = 1 := by rw [neg_mul_neg, Ring.mul_inverse_cancel x h]
    calc ri (-x) = ri (-x) * ((-x) * (-ri x)) := by rw [e, mul_one]
      _ = -ri x := by rw [← mul_assoc, Ring.inverse_mul_cancel _ h.neg, one_mul]
  · have hn : ¬ IsUnit (-x) := fun hu => h (by simpa using hu.neg)
    rw [Ring.inverse_non_unit _ h, Ring.inverse_non_unit _ hn, neg_zero]

variable {q : K} {s : A}

theorem inv_letter (hs : IsLetter q s) : s * flip q s = 1 ∧ flip q s * s = 1 := by
  unfold IsLetter at hs
  refine ⟨?_, ?_⟩ <;>
    simp only [flip, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul, hs] <;>
    abel

theorem Pp_add_PmR (hq2 : IsUnit (q + ri q)) : Pp q s + Pm q s = 1 := by
  unfold Pp Pm
  rw [← smul_add]
  have : s + ri q • (1 : A) + (q • (1 : A) - s) = (q + ri q) • (1 : A) := by
    rw [add_smul]; abel
  rw [this, smul_smul, Ring.inverse_mul_cancel _ hq2, one_smul]

theorem eigen_plusR (hq : IsUnit q) (hs : IsLetter q s) : s * Pp q s = q • Pp q s := by
  unfold IsLetter at hs
  unfold Pp
  rw [mul_smul_comm, smul_comm q]
  congr 1
  rw [mul_add, hs, mul_smul_comm, mul_one, smul_add, smul_smul, Ring.mul_inverse_cancel q hq,
    one_smul, sub_smul]
  abel

theorem eigen_minusR (hq : IsUnit q) (hs : IsLetter q s) :
    s * Pm q s = (-ri q) • Pm q s := by
  unfold IsLetter at hs
  unfold Pm
  rw [mul_smul_comm, smul_comm (-ri q)]
  congr 1
  rw [mul_sub, hs, mul_smul_comm, mul_one, smul_sub, smul_smul, neg_mul,
    Ring.inverse_mul_cancel q hq, neg_smul, one_smul, sub_smul, neg_smul]
  abel

theorem Pp_mul_PmR (hq : IsUnit q) (hs : IsLetter q s) : Pp q s * Pm q s = 0 := by
  have e := eigen_minusR hq hs
  unfold Pp
  rw [smul_mul_assoc, add_mul, e, smul_mul_assoc, one_mul, ← add_smul, neg_add_cancel,
    zero_smul, smul_zero]

theorem Pp_idemR (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    Pp q s * Pp q s = Pp q s := by
  have h1 : Pp q s * (Pp q s + Pm q s) = Pp q s := by rw [Pp_add_PmR hq2, mul_one]
  rwa [mul_add, Pp_mul_PmR hq hs, add_zero] at h1

theorem flip_heckeR (hq : IsUnit q ∨ q = 0) (hs : IsLetter q s) :
    IsLetter (ri q) (flip q s) := by
  unfold IsLetter at hs ⊢
  simp only [flip, inverse_inverse_of hq, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc,
    mul_one, one_mul, hs, smul_sub, smul_smul, sub_smul]
  module

theorem flip_PpR (hq : IsUnit q ∨ q = 0) : Pp (ri q) (flip q s) = Pp q s := by
  unfold Pp flip
  rw [inverse_inverse_of hq, add_comm (ri q) q]
  congr 1
  rw [sub_smul]; abel

theorem flip_PmR (hq : IsUnit q ∨ q = 0) : Pm (ri q) (flip q s) = Pm q s := by
  unfold Pm flip
  rw [inverse_inverse_of hq, add_comm (ri q) q]
  congr 1
  rw [sub_smul]; abel

theorem flip_eigen_plusR (hq : IsUnit q) (hs : IsLetter q s) :
    flip q s * Pp q s = ri q • Pp q s := by
  unfold flip
  rw [sub_mul, eigen_plusR hq hs, smul_mul_assoc, one_mul, ← sub_smul]
  congr 1; ring

theorem flip_eigen_minusR (hq : IsUnit q) (hs : IsLetter q s) :
    flip q s * Pm q s = (-q) • Pm q s := by
  unfold flip
  rw [sub_mul, eigen_minusR hq hs, smul_mul_assoc, one_mul, ← sub_smul]
  congr 1; ring

theorem swap_eq_neg_flip : swap q s = -flip q s := by
  unfold swap flip; abel

theorem swap_hecke (hs : IsLetter q s) : IsLetter q (swap q s) := by
  unfold IsLetter at hs ⊢
  simp only [swap, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul,
    hs, smul_sub, smul_smul, sub_smul]
  module

theorem swap_Pp : Pp q (swap q s) = Pm q s := by
  unfold Pp Pm swap
  congr 1
  rw [sub_smul]; abel

theorem swap_Pm : Pm q (swap q s) = Pp q s := by
  unfold Pp Pm swap
  congr 1
  rw [sub_smul]; abel

theorem flip_ne_swapR (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s)
    (hP : Pp q s ≠ 0) : Pp (ri q) (flip q s) ≠ Pp q (swap q s) := by
  rw [flip_PpR (Or.inl hq), swap_Pp]
  intro he
  apply hP
  calc Pp q s = Pp q s * Pp q s := (Pp_idemR hq hq2 hs).symm
    _ = Pp q s * Pm q s := by rw [← he]
    _ = 0 := Pp_mul_PmR hq hs

theorem skein_asym_eqR (hq2 : IsUnit (q + ri q)) :
    q • s - ri q • flip q s = (q - ri q) • ((q + ri q) • Pp q s) := by
  unfold Pp flip
  rw [smul_smul (q + ri q), Ring.mul_inverse_cancel _ hq2, one_smul]
  module

theorem skein_mirror_eqR (hq2 : IsUnit (q + ri q)) :
    ri q • s - q • flip q s = (q - ri q) • ((q + ri q) • Pm q s) := by
  unfold Pm flip
  rw [smul_smul (q + ri q), Ring.mul_inverse_cancel _ hq2, one_smul]
  module

theorem skein_asym_mul_PmR (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    (q • s - ri q • flip q s) * Pm q s = 0 := by
  rw [skein_asym_eqR hq2, smul_mul_assoc, smul_mul_assoc, Pp_mul_PmR hq hs, smul_zero,
    smul_zero]

theorem skein_asym_mul_PpR (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) (hs : IsLetter q s) :
    (q • s - ri q • flip q s) * Pp q s = ((q - ri q) * (q + ri q)) • Pp q s := by
  rw [skein_asym_eqR hq2, smul_mul_assoc, smul_mul_assoc, Pp_idemR hq hq2 hs, smul_smul]

theorem skein_asym_swapR (hq2 : IsUnit (q + ri q)) :
    q • swap q s - ri q • flip q (swap q s) = (q - ri q) • ((q + ri q) • Pm q s) := by
  unfold Pm flip swap
  rw [smul_smul (q + ri q), Ring.mul_inverse_cancel _ hq2, one_smul]
  module

theorem skein_asym_zero_of_hR (hq2 : IsUnit (q + ri q)) (hh : q - ri q = 0) :
    q • s - ri q • flip q s = 0 := by
  rw [skein_asym_eqR hq2, hh, zero_smul]

theorem skein_asym_bar_oddR (hq : IsUnit q ∨ q = 0) :
    ri q • flip q s - ri (ri q) • flip (ri q) (flip q s) = -(q • s - ri q • flip q s) := by
  unfold flip
  rw [inverse_inverse_of hq]
  module

theorem swap_swap : swap q (swap q s) = s := by
  unfold swap; abel

theorem swap_word3 (a b : A) :
    swap q a * swap q b * swap q a = -(flip q a * flip q b * flip q a) := by
  simp only [swap_eq_neg_flip, neg_mul, mul_neg, neg_neg]

theorem swap_word2 (a b : A) : swap q a * swap q b = flip q a * flip q b := by
  simp only [swap_eq_neg_flip, neg_mul, mul_neg, neg_neg]

theorem neg_heckeR (hq : IsUnit q ∨ q = 0) (hs : IsLetter q s) : IsLetter (ri q) (-s) := by
  unfold IsLetter at hs ⊢
  rw [neg_mul_neg, hs, inverse_inverse_of hq]
  module

theorem flip_flipR (hq : IsUnit q ∨ q = 0) : flip (ri q) (flip q s) = s := by
  unfold flip; rw [inverse_inverse_of hq]; module

theorem neg_PpR (hq : IsUnit q ∨ q = 0) : Pp (ri q) (-s) = Pm q s := by
  unfold Pp Pm; rw [inverse_inverse_of hq, add_comm (ri q) q]; congr 1; abel

theorem neg_PmR (hq : IsUnit q ∨ q = 0) : Pm (ri q) (-s) = Pp q s := by
  unfold Pp Pm; rw [inverse_inverse_of hq, add_comm (ri q) q]; congr 1; abel

theorem flip_negR (hq : IsUnit q ∨ q = 0) : flip (ri q) (-s) = swap q s := by
  unfold flip swap; rw [inverse_inverse_of hq]; module

/-- Klein relation: `flip ∘ swap = neg`. -/
theorem flip_swap : flip q (swap q s) = -s := by
  unfold flip swap; abel

end AbstractRing

/-! ### Field forms

Over a field `Ring.inverse q = q⁻¹`, so each ring statement above specialises to the
original field statement (no hypothesis is added: `q` is a unit or zero, and `q ≠ 0` is
`IsUnit q`). The two non-realisability results need a field (`2 ≠ 0` cancellation,
`smul_eq_zero`) and are proved here. -/

section Abstract

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

variable {q : K} {s : A}

/-- The letter relation reads with `Ring.inverse q`. -/
theorem isLetter_iff_inv : IsLetter q s ↔ s * s = (q - Ring.inverse q) • s + 1 := Iff.rfl

theorem Pp_add_Pm (hq2 : IsUnit (q + Ring.inverse q)) : Pp q s + Pm q s = 1 :=
  Pp_add_PmR hq2

theorem eigen_plus (hq : IsUnit q) (hs : IsLetter q s) : s * Pp q s = q • Pp q s :=
  eigen_plusR hq hs

theorem eigen_minus (hq : IsUnit q) (hs : IsLetter q s) : s * Pm q s = (-Ring.inverse q) • Pm q s :=
  eigen_minusR hq hs

theorem Pp_mul_Pm (hq : IsUnit q) (hs : IsLetter q s) : Pp q s * Pm q s = 0 :=
  Pp_mul_PmR hq hs

theorem Pp_idem (hq : IsUnit q) (hq2 : IsUnit (q + Ring.inverse q)) (hs : IsLetter q s) :
    Pp q s * Pp q s = Pp q s :=
  Pp_idemR hq hq2 hs

/-! ### The orientation flip -/

theorem flip_hecke (hq : IsUnit q ∨ q = 0) (hs : IsLetter q s) :
    IsLetter (Ring.inverse q) (flip q s) :=
  flip_heckeR hq hs

/-- **The orientation flip fixes the `q`-line projector** (read at the flipped
parameter `q⁻¹`, where the flipped letter's matching eigenvalue is `q⁻¹`). -/
theorem flip_Pp (hq : IsUnit q ∨ q = 0) : Pp (Ring.inverse q) (flip q s) = Pp q s :=
  flip_PpR (s := s) hq

theorem flip_Pm (hq : IsUnit q ∨ q = 0) : Pm (Ring.inverse q) (flip q s) = Pm q s :=
  flip_PmR (s := s) hq

/-- The flipped letter inverts the eigenvalue on the `q`-line … -/
theorem flip_eigen_plus (hq : IsUnit q) (hs : IsLetter q s) :
    flip q s * Pp q s = Ring.inverse q • Pp q s :=
  flip_eigen_plusR hq hs

/-- … and on the `(−q⁻¹)`-line (eigenvalue `−q`). The flip acts on BOTH lines. -/
theorem flip_eigen_minus (hq : IsUnit q) (hs : IsLetter q s) :
    flip q s * Pm q s = (-q) • Pm q s :=
  flip_eigen_minusR hq hs

/-! ### The eigenline swap -/

/-- **The orientation flip is not the eigenline swap.** The flip keeps `P₊` as the
projector of its matching eigenvalue; the swap sends it to `P₋`; and `P₊ ≠ P₋`
whenever `P₊ ≠ 0`. -/
theorem flip_ne_swap (hq : IsUnit q) (hq2 : IsUnit (q + Ring.inverse q)) (hs : IsLetter q s)
    (hP : Pp q s ≠ 0) : Pp (Ring.inverse q) (flip q s) ≠ Pp q (swap q s) :=
  flip_ne_swapR hq hq2 hs hP

/-- **No one-sided flip is a letter.** An element inverting the eigenvalue on `P₊` only
(acting by `q⁻¹` on `P₊`, unchanged `−q⁻¹` on `P₋`) satisfies a Hecke relation at some
parameter `p` only if `q² = 1`. -/
theorem no_one_sided_letter [NoZeroSMulDivisors K A] (h2 : IsUnit (2 : K)) (hq : IsUnit q)
    (hPp : Pp q s ≠ 0) (hPm : Pm q s ≠ 0) {x : A} {p : K}
    (hxp : x * Pp q s = Ring.inverse q • Pp q s)
    (hxm : x * Pm q s = (-Ring.inverse q) • Pm q s)
    (hx : IsLetter p x) : q ^ 2 = 1 := by
  unfold IsLetter at hx
  set qi := Ring.inverse q
  have hqq : q * qi = 1 := Ring.mul_inverse_cancel q hq
  have ep : (qi * qi - (p - Ring.inverse p) * qi - 1) • Pp q s = 0 := by
    have := congrArg (· * Pp q s) hx
    simp only [mul_assoc, hxp, mul_smul_comm, smul_mul_assoc, add_mul, one_mul, smul_smul]
      at this
    rw [sub_smul, sub_smul, this]; module
  have em : (qi * qi + (p - Ring.inverse p) * qi - 1) • Pm q s = 0 := by
    have := congrArg (· * Pm q s) hx
    simp only [mul_assoc, hxm, mul_smul_comm, smul_mul_assoc, add_mul, one_mul, smul_smul,
      neg_mul, mul_neg, neg_neg] at this
    rw [sub_smul, add_smul, this]; module
  have a := (NoZeroSMulDivisors.eq_zero_or_eq_zero_of_smul_eq_zero ep).resolve_right hPp
  have b := (NoZeroSMulDivisors.eq_zero_or_eq_zero_of_smul_eq_zero em).resolve_right hPm
  have hqi : qi * qi = 1 := by
    have h2eq : (2 : K) * (qi * qi - 1) = 0 := by linear_combination a + b
    have hsub : qi * qi - 1 = 0 := (h2.mul_right_eq_zero).mp h2eq
    linear_combination hsub
  have : q ^ 2 = (q * qi) ^ 2 * q ^ 2 := by rw [hqq]; ring
  rw [this]
  linear_combination (q ^ 3 * qi + q ^ 2 + q * qi + 1) * hqq - q ^ 2 * hqi

/-! ### The `q`-weighted skein difference (bean `qou-hlx7`)

`force-knot-identification.md` locates parity violation in the asymmetry of the
`q`-weighted crossing difference `q[L₊] − q⁻¹[L₋]`. Read in the algebra (before any trace),
with `L₊ = s` and `L₋ = s⁻¹`, this difference is EXACTLY `h·[2]_q` times the eigenvalue-`q`
projector: it kills the other line. The mirror weighting gives the other projector. -/

/-- `q·s − q⁻¹·s⁻¹ = (q − q⁻¹)(q + q⁻¹)·P₊`. -/
theorem skein_asym_eq (hq2 : IsUnit (q + Ring.inverse q)) :
    q • s - Ring.inverse q • flip q s = (q - Ring.inverse q) • ((q + Ring.inverse q) • Pp q s) :=
  skein_asym_eqR (s := s) hq2

/-- The mirror weighting: `q⁻¹·s − q·s⁻¹ = (q − q⁻¹)(q + q⁻¹)·P₋`. -/
theorem skein_mirror_eq (hq2 : IsUnit (q + Ring.inverse q)) :
    Ring.inverse q • s - q • flip q s = (q - Ring.inverse q) • ((q + Ring.inverse q) • Pm q s) :=
  skein_mirror_eqR (s := s) hq2

/-- **The skein difference annihilates the `(−q⁻¹)`-line.** -/
theorem skein_asym_mul_Pm (hq : IsUnit q) (hq2 : IsUnit (q + Ring.inverse q)) (hs : IsLetter q s) :
    (q • s - Ring.inverse q • flip q s) * Pm q s = 0 :=
  skein_asym_mul_PmR hq hq2 hs

/-- … and acts on the `q`-line by the scalar `(q − q⁻¹)(q + q⁻¹) = q² − q⁻²`. -/
theorem skein_asym_mul_Pp (hq : IsUnit q) (hq2 : IsUnit (q + Ring.inverse q)) (hs : IsLetter q s) :
    (q • s - Ring.inverse q • flip q s) * Pp q s =
      ((q - Ring.inverse q) * (q + Ring.inverse q)) • Pp q s :=
  skein_asym_mul_PpR hq hq2 hs

/-- The eigenline swap exchanges the two weightings: the skein difference of the swapped
letter is the mirror projector `(q − q⁻¹)(q + q⁻¹)·P₋`. -/
theorem skein_asym_swap (hq2 : IsUnit (q + Ring.inverse q)) :
    q • swap q s - Ring.inverse q • flip q (swap q s) =
      (q - Ring.inverse q) • ((q + Ring.inverse q) • Pm q s) :=
  skein_asym_swapR (s := s) hq2

/-- At `h = q − q⁻¹ = 0` the skein difference vanishes: no asymmetry at `q = ±1`. -/
theorem skein_asym_zero_of_h (hq2 : IsUnit (q + Ring.inverse q)) (hh : q - Ring.inverse q = 0) :
    q • s - Ring.inverse q • flip q s = 0 := by
  rw [skein_asym_eq hq2, hh, zero_smul]

/-- **The skein difference is bar-odd**: the orientation flip (`q ↦ q⁻¹`, `s ↦ s⁻¹`) sends
it to its negative, while `P₊` is bar-even (`flip_Pp`) — the sign sits in `h`. -/
theorem skein_asym_bar_odd (hq : IsUnit q ∨ q = 0) :
    Ring.inverse q • flip q s - Ring.inverse (Ring.inverse q) • flip (Ring.inverse q) (flip q s) =
      -(q • s - Ring.inverse q • flip q s) :=
  skein_asym_bar_oddR (s := s) hq

/-! ### The three letter-level involutions form a Klein four-group (D-H5, bean `qou-hlx7`)

`flip : s ↦ s⁻¹` and `neg : s ↦ −s` move the Hecke parameter `q ↦ q⁻¹`; `swap : s ↦ −s⁻¹`
keeps it. Each is an involution and the composite of any two is the third. -/

theorem neg_hecke (hq : IsUnit q ∨ q = 0) (hs : IsLetter q s) :
    IsLetter (Ring.inverse q) (-s) :=
  neg_heckeR hq hs

theorem flip_flip (hq : IsUnit q ∨ q = 0) : flip (Ring.inverse q) (flip q s) = s :=
  flip_flipR (s := s) hq

/-- `neg` exchanges the eigenprojectors (read at the moved parameter). -/
theorem neg_Pp (hq : IsUnit q ∨ q = 0) : Pp (Ring.inverse q) (-s) = Pm q s :=
  neg_PpR (s := s) hq

theorem neg_Pm (hq : IsUnit q ∨ q = 0) : Pm (Ring.inverse q) (-s) = Pp q s :=
  neg_PmR (s := s) hq

/-- Klein relation: `flip ∘ neg = swap`. -/
theorem flip_neg (hq : IsUnit q ∨ q = 0) : flip (Ring.inverse q) (-s) = swap q s :=
  flip_negR (s := s) hq

/-- **No `K`-linear algebra map realises the flip.** If an algebra endomorphism sends a
letter to its inverse, then `2(q − q⁻¹) = 0`: impossible for `q² ≠ 1` when `2` is a unit. -/
theorem no_linear_flip [Nontrivial A] [NoZeroSMulDivisors K A] (h2 : IsUnit (2 : K))
    (hq : IsUnit q ∨ q = 0) (hs : IsLetter q s)
    (φ : A →ₐ[K] A) (hφ : φ s = flip q s) : q - Ring.inverse q = 0 := by
  have e := congrArg φ hs
  unfold IsLetter at e
  rw [map_mul, map_add, map_smul, map_one, hφ] at e
  have hf := flip_hecke hq hs
  unfold IsLetter at hf
  have hinv : Ring.inverse (Ring.inverse q) = q := by
    rcases hq with hu | rfl
    · have hri : IsUnit (Ring.inverse q) := IsUnit.of_mul_eq_one q (Ring.inverse_mul_cancel q hu)
      exact hri.mul_left_cancel
        ((Ring.mul_inverse_cancel _ hri).trans (Ring.inverse_mul_cancel q hu).symm)
    · simp
  rw [hf, hinv] at e
  have hz : ((2 : K) * (q - Ring.inverse q)) • flip q s = 0 := by
    have : ((q - Ring.inverse q) - (Ring.inverse q - q)) • flip q s = 0 := by
      rw [sub_smul]; exact sub_eq_zero.mpr (add_right_cancel e.symm)
    rw [← this]; congr 1; ring
  have h1 : ((2 : K) * (q - Ring.inverse q)) • (1 : A) = 0 := by
    rw [← (inv_letter hs).2, ← smul_mul_assoc, hz, zero_mul]
  rcases NoZeroSMulDivisors.eq_zero_or_eq_zero_of_smul_eq_zero h1 with h | h
  · exact (h2.mul_right_eq_zero).mp h
  · exact absurd h one_ne_zero

/-- **No `K`-linear algebra map realises `neg`** either, unless `q² = 1`. -/
theorem no_linear_neg [Nontrivial A] [NoZeroSMulDivisors K A] (h2 : IsUnit (2 : K))
    (hs : IsLetter q s) (φ : A →ₐ[K] A) (hφ : φ s = -s) : q - Ring.inverse q = 0 := by
  have e := congrArg φ hs
  unfold IsLetter at e
  rw [map_mul, map_add, map_smul, map_one, hφ, neg_mul_neg, hs] at e
  have hz : ((2 : K) * (q - Ring.inverse q)) • s = 0 := by
    have : (q - Ring.inverse q) • s - (q - Ring.inverse q) • (-s) = 0 :=
      sub_eq_zero.mpr (add_right_cancel e)
    rw [← this]; module
  have h1 : ((2 : K) * (q - Ring.inverse q)) • (1 : A) = 0 := by
    rw [← (inv_letter hs).1, ← smul_mul_assoc, hz, zero_mul]
  rcases NoZeroSMulDivisors.eq_zero_or_eq_zero_of_smul_eq_zero h1 with h | h
  · exact (h2.mul_right_eq_zero).mp h
  · exact absurd h one_ne_zero

end Abstract

/-! ## On the NF algebra `H₃(q)`: the corpus letters -/

section NF

open QOU.Machinery.H3

variable {K : Type*} [CommRing K]

/-- `σ₀` as an element of the NF ring at `h = q − q⁻¹`. -/
noncomputable def sig0 (q : K) : H3A K (q - Ring.inverse q) := ⟨s0⟩
/-- `σ₁` as an element of the NF ring. -/
noncomputable def sig1 (q : K) : H3A K (q - Ring.inverse q) := ⟨s1⟩

theorem sig0_letter (q : K) : IsLetter q (sig0 q) := by
  unfold IsLetter; ext i
  fin_cases i <;> simp [sig0, H3A.mul_v, H3A.add_v, H3A.smul_v, H3A.one_v, mulNF, mulσ₀,
    mulσ₁, s0, unitNF]

theorem sig1_letter (q : K) : IsLetter q (sig1 q) := by
  unfold IsLetter; ext i
  fin_cases i <;> simp [sig1, H3A.mul_v, H3A.add_v, H3A.smul_v, H3A.one_v, mulNF, mulσ₀,
    mulσ₁, s1, unitNF]

/-- **The two corpus flavours of a letter carry the same eigenline pair.** -/
theorem corpus_flavours_same_lines (q : K) (hq : IsUnit q ∨ q = 0) :
    (Pp (Ring.inverse q) (flip q (sig0 q)) = Pp q (sig0 q) ∧
      Pm (Ring.inverse q) (flip q (sig0 q)) = Pm q (sig0 q)) ∧
    (Pp (Ring.inverse q) (flip q (sig1 q)) = Pp q (sig1 q) ∧
      Pm (Ring.inverse q) (flip q (sig1 q)) = Pm q (sig1 q)) :=
  ⟨⟨flip_Pp hq, flip_Pm hq⟩, ⟨flip_Pp hq, flip_Pm hq⟩⟩

/-! ### The electron and the L↔R relabelling (coordinator question 2, bean `qou-hlx7`)

`e⁻ = σ₀σ₁σ₀`; its mirror `e⁻ᵀ = σ₀⁻¹σ₁⁻¹σ₀⁻¹` is the time-reversed electron (Route A, owner
card 2026-12-05; until then the corpus called it the positron, which is now the electron word
with dual strand weights). The L↔R relabelling replaces every letter `σ` by the other Hecke letter at
the SAME parameter, `−σ⁻¹`. -/

/-- The electron `σ₀σ₁σ₀`. -/
noncomputable def electron (q : K) : H3A K (q - Ring.inverse q) := sig0 q * sig1 q * sig0 q

/-- The time-reversed electron, the mirror word `σ₀⁻¹σ₁⁻¹σ₀⁻¹`. -/
noncomputable def electronTimeReversed (q : K) : H3A K (q - Ring.inverse q) :=
  flip q (sig0 q) * flip q (sig1 q) * flip q (sig0 q)

theorem flip_sig0_v (q : K) : (flip q (sig0 q)).v = ![-(q - Ring.inverse q), 1, 0, 0, 0, 0] := by
  funext i; fin_cases i <;> simp [flip, sig0, H3A.smul_v, H3A.one_v, s0, unitNF,
    show ∀ x y : H3A K (q - Ring.inverse q), (x - y).v = x.v - y.v from fun _ _ => rfl]

theorem flip_sig1_v (q : K) : (flip q (sig1 q)).v = ![-(q - Ring.inverse q), 0, 1, 0, 0, 0] := by
  funext i; fin_cases i <;> simp [flip, sig1, H3A.smul_v, H3A.one_v, s1, unitNF,
    show ∀ x y : H3A K (q - Ring.inverse q), (x - y).v = x.v - y.v from fun _ _ => rfl]

/-- The mirrored letters satisfy the braid relation. -/
theorem flip_braid (q : K) :
    flip q (sig0 q) * flip q (sig1 q) * flip q (sig0 q) =
      flip q (sig1 q) * flip q (sig0 q) * flip q (sig1 q) := by
  ext i
  simp only [H3A.mul_v, flip_sig0_v, flip_sig1_v]
  fin_cases i <;> simp [mulNF, mulσ₀, mulσ₁] <;> ring

/-- The relabelled letters still satisfy the braid relation, so relabelling every letter
is a consistent presentation of the same algebra. -/
theorem swap_braid (q : K) :
    swap q (sig0 q) * swap q (sig1 q) * swap q (sig0 q) =
      swap q (sig1 q) * swap q (sig0 q) * swap q (sig1 q) := by
  rw [swap_word3, swap_word3, flip_braid]

/-- **The relabelling sends the electron to MINUS the time-reversed electron.** -/
theorem swap_electron (q : K) :
    swap q (sig0 q) * swap q (sig1 q) * swap q (sig0 q) = -electronTimeReversed q :=
  swap_word3 _ _

/-- The top coordinate (`σ₀σ₁σ₀`) of the electron is `1`. -/
theorem electron_top (q : K) : (electron q).v 5 = 1 := by
  simp [electron, sig0, sig1, H3A.mul_v, mulNF, mulσ₀, mulσ₁, s0, s1]

/-- … and of the time-reversed electron also `1`. -/
theorem electronTimeReversed_top (q : K) : (electronTimeReversed q).v 5 = 1 := by
  simp only [electronTimeReversed, H3A.mul_v, flip_sig0_v, flip_sig1_v]
  simp [mulNF, mulσ₀, mulσ₁]

/-- **The relabelling does not fix the electron** (char ≠ 2): the electron is a positive word
in exactly one of the two letter systems at parameter `q`. -/
theorem electron_ne_swap (q : K) (h2 : (2 : K) ≠ 0) :
    electron q ≠ swap q (sig0 q) * swap q (sig1 q) * swap q (sig0 q) := by
  rw [swap_electron]
  intro he
  have := congrArg (fun x => x.v 5) he
  simp only [H3A.neg_v, Pi.neg_apply, electron_top, electronTimeReversed_top] at this
  apply h2; linear_combination this

/-- `neg` sends the electron to MINUS ITSELF (same word, sign `(−1)^3`). -/
theorem neg_electron (q : K) : (-sig0 q) * (-sig1 q) * (-sig0 q) = -electron q := by
  simp only [electron, neg_mul, mul_neg, neg_neg]

/-- The time-reversed electron's `σ₁σ₀` coordinate is `−h`. -/
theorem electronTimeReversed_v3 (q : K) : (electronTimeReversed q).v 3 = -(q - Ring.inverse q) := by
  simp only [electronTimeReversed, H3A.mul_v, flip_sig0_v, flip_sig1_v]
  simp [mulNF, mulσ₀, mulσ₁]

/-- **The mirror changes the word**: `e⁻ᵀ ≠ e⁻` whenever `h ≠ 0`. -/
theorem electronTimeReversed_ne_electron (q : K) (hh : q - Ring.inverse q ≠ 0) :
    electronTimeReversed q ≠ electron q := by
  intro he
  have := congrArg (fun x => x.v 3) he
  simp only [electronTimeReversed_v3] at this
  apply hh
  have h3 : (electron q).v 3 = 0 := by
    simp [electron, sig0, sig1, H3A.mul_v, mulNF, mulσ₀, mulσ₁, s0, s1]
  rw [h3] at this; linear_combination -this

end NF

/-! ## Net flavour (6a's `h¹` unit coordinate) of the three letter forms -/

section Flavour

open Polynomial QOU.Machinery.H3

variable {R : Type*} [CommRing R]

/-- The eigenline-swapped letter `−σ_g⁻¹ = h − σ_g`, with `h` formal. -/
noncomputable def swapLetter (g : Bool) : Fin 6 → R[X] :=
  (X : R[X]) • (e0 : Fin 6 → R[X]) - (if g then s0 else s1)

/-- `netFlavour` of `σ`, `σ⁻¹`, `−σ⁻¹` is `0`, `−1`, `+1`. -/
theorem netFlavour_swapLetter (g : Bool) :
    netFlavour (swapLetter (R := R) g) = 1 ∧
    netFlavour (quarkLetter (R := R) g true) = 0 ∧
    netFlavour (quarkLetter (R := R) g false) = -1 := by
  refine ⟨?_, ?_, ?_⟩
  · cases g <;> simp [netFlavour, hPart, swapLetter, e0, s0, s1, Polynomial.coeff_X]
  · simpa [flavourShift] using netFlavour_letter (R := R) g true
  · simpa [flavourShift] using netFlavour_letter (R := R) g false

/-- **Net flavour is not a function of the eigenline labelling**: the two corpus
flavours of one letter have the same projector pair (`corpus_flavours_same_lines`) and
different net flavour. -/
theorem netFlavour_flavours_differ [Nontrivial R] (g : Bool) :
    netFlavour (quarkLetter (R := R) g true) ≠ netFlavour (quarkLetter (R := R) g false) := by
  rw [(netFlavour_swapLetter (R := R) g).2.1, (netFlavour_swapLetter (R := R) g).2.2]
  exact (neg_ne_zero.mpr one_ne_zero).symm

/-- The photon with eigenline-swapped letters, `1 + φ₀(h−σ₀) + φ₁(h−σ₁) + φ₀₁(h−σ₀)(h−σ₁)`. -/
noncomputable def photonSwap (a0 a1 a2 : R[X]) : Fin 6 → R[X] :=
  e0 + a0 • ((X : R[X]) • e0 - s0) + a1 • ((X : R[X]) • e0 - s1)
    + a2 • mulNF (X : R[X]) ((X : R[X]) • e0 - s0) ((X : R[X]) • e0 - s1)

theorem pair_id_swap_coord0 (a0 a1 a2 b0 b1 b2 : R) :
    mulNF (X : R[X]) (photonStraight X (C a0) (C a1) (C a2)) (photonSwap (C b0) (C b1) (C b2)) 0 =
      C (1 - a0 * b0 - a1 * b1) + C (b0 + b1 - (a0 + a1) * b2) * X + C b2 * X ^ 2 := by
  simp [photonStraight, photonSwap, mulNF, mulσ₀, mulσ₁, e0, s0, s1]
  ring

/-- σ-photon against swap-photon: net flavour `(ψ₀ + ψ₁) − (φ₀ + φ₁)ψ₀₁`
(compare 6a's `pairBar_netFlavour`: `−(ψ₀ + ψ₁) − (φ₀ + φ₁)ψ₀₁`). -/
theorem pair_id_swap_netFlavour (a0 a1 a2 b0 b1 b2 : R) :
    netFlavour (mulNF (X : R[X]) (photonStraight X (C a0) (C a1) (C a2))
      (photonSwap (C b0) (C b1) (C b2))) = b0 + b1 - (a0 + a1) * b2 := by
  simp only [netFlavour, hPart, pair_id_swap_coord0, Polynomial.coeff_add, Polynomial.coeff_C,
    Polynomial.coeff_C_mul, Polynomial.coeff_X_pow, Polynomial.coeff_X]
  simp

theorem pair_swap_id_coord0 (a0 a1 a2 b0 b1 b2 : R) :
    mulNF (X : R[X]) (photonSwap (C a0) (C a1) (C a2)) (photonStraight X (C b0) (C b1) (C b2)) 0 =
      C (1 - a0 * b0 - a1 * b1) + C (a0 + a1 - a2 * (b0 + b1)) * X + C a2 * X ^ 2 := by
  simp [photonStraight, photonSwap, mulNF, mulσ₀, mulσ₁, e0, s0, s1]
  ring

theorem pair_swap_id_netFlavour (a0 a1 a2 b0 b1 b2 : R) :
    netFlavour (mulNF (X : R[X]) (photonSwap (C a0) (C a1) (C a2))
      (photonStraight X (C b0) (C b1) (C b2))) = a0 + a1 - a2 * (b0 + b1) := by
  simp only [netFlavour, hPart, pair_swap_id_coord0, Polynomial.coeff_add, Polynomial.coeff_C,
    Polynomial.coeff_C_mul, Polynomial.coeff_X_pow, Polynomial.coeff_X]
  simp

end Flavour

end QOU.QuarkState.Helicity
