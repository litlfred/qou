import QOU.MassTheory.TriangulationBlochClass

/-!
# `conj:jsj-decomposition-linearity` — the atom-knot volume law on actual braid words

Re-encoded 2026-12-11 (owner ruling "Re-encode 3 Lean files"). The previous file took an
opaque `Vol`, an opaque `AtomicKnot Z N` and a class `AtomicJSJDecomposition` whose fields
were free piece-volume functions with the linear law built in, so the class was equivalent
to its own conclusion. Here the knot is an actual braid word and the volume is a Bloch-group
class (owner ruling: volume is an algebraic Bloch-group class; the real number is a
regulator image, behind the archimedean wall).

## Objects

* Braid words with signed letters `(i, s)` (`σᵢ₊₁^{±1}`), `shiftWord`, and
  `borromeanWord = (σ₁σ₂⁻¹)³`, whose closure is the Borromean rings `𝓑₃`.
* `chainWord s A`: `A + 1` Borromean blocks on strands `3j, 3j+1, 3j+2`, consecutive blocks
  joined by the single crossing `σ_{3j+3}^{±1}` (generator index `3j + 2`), signs `s j`.
  This is the atom word of `def:atom-knot` when every connector is a braid letter.
* `atomWord Z N : Option (List Letter)`. Defined (`some`) exactly for pure isotopes:
  `Z` protons and no neutrons, or `N` neutrons and no protons. **For `Z > 0` and `N > 0` it
  is `none`** (`atomWord_mixed`): the model's proton–neutron connector is
  `σ_avg = (σ + σ⁻¹)/2`, a Hecke-algebra element and not a braid, so `𝒦(Z, N)` is not a
  link and has no volume. The domain is restricted rather than filled in.

## Cited input (`JSJVolumeClass`, a hypothesis on a volume-class function `vol`)

`vol w ∈ P(F)` stands for the Bloch class of the exterior of the closure of `w`: the sum of
the classes of its hyperbolic JSJ pieces (Seifert-fibred pieces contribute nothing). Two
external theorems are recorded as the fields of `JSJVolumeClass`, each with its reference:

0. `unknot`: the empty word closes to the unknot, whose exterior (a solid torus) has
   class `0`.
1. `borromean`: the Borromean exterior is two regular ideal octahedra, i.e. eight ideal
   tetrahedra of shape `i` (`i² = −1`), so its class is `8[i]` [thurston1978, ch. 6].
2. `connectedSum`: the closure of `β · σ_m^{±1} · shift_{m+1}(borromeanWord)`, with `β` on
   strands `0..m`, is the connected sum of the closure of `β` with `𝓑₃` [birman1974,
   §2.2–2.3]; its exterior JSJ-splits along the swallow-follow torus into the two exteriors
   and a Seifert-fibred composing space; and volume is additive over the JSJ pieces
   [thurston1978; gromov1982 §3; soma1981].

These are theorems of 3-manifold topology, not conjectures of this framework, and they are
stated only in the case used (the right summand is `𝓑₃`).

## What is proved

* `vol_chainWord`: `vol (chainWord s A) = (A + 1) • B`, `B = 8[i]` — by induction, from the
  two cited fields and the computed strand bound `chainWord_usesBelow`.
* `JSJ_volume_additivity`: on the defined domain, `vol 𝒦(Z, N) = Z • B + N • B`. The
  volume law holds with **`Vol_p = Vol_n = B = Vol(𝓑₃)`**; no separate proton and neutron
  quanta occur.
* `borromeanClass_mem_blochGroup`: `B = 2 · (Whitehead class) ∈ B(F)`.
* The increments, cluster additivity and the regulator image (`regVolume_atom`), for any
  additive regulator `reg : P(F) →+ M`.

## Honest outcome

On the pure isotopes the block's linear law is a theorem conditional only on cited
topology, with `Vol_p = Vol_n`. On mixed isotopes there is no knot, so there is nothing to
state; the block's isotope-independent but *distinct* quanta `Vol_p ≠ Vol_n` are not
supported by any definition in the corpus.

-- Ref: [thurston1978] Thurston, The Geometry and Topology of Three-Manifolds, ch. 6 (Borromean
--   rings = two regular ideal octahedra) and §6.5 (volume over the JSJ pieces).
-- Ref: [gromov1982] Gromov, Volume and bounded cohomology, Publ. IHÉS 56 (1982), §3.
-- Ref: [soma1981] Soma, The Gromov invariant of links, Invent. Math. 64 (1981) 445–454.
-- Ref: [birman1974] Birman, Braids, Links, and Mapping Class Groups, ch. 2.
-/

namespace QOU.BraidsKnots

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.WhiteheadBloch
  QOU.Archimedean.TriangulationBlochClass

set_option linter.unusedSectionVars false

/-! ## Braid words -/

/-- A signed braid letter: `(i, true) = σᵢ₊₁`, `(i, false) = σᵢ₊₁⁻¹`. -/
abbrev Letter := ℕ × Bool

/-- Shift a word `s` strands to the right. -/
def shiftWord (s : ℕ) (w : List Letter) : List Letter := w.map fun x => (x.1 + s, x.2)

/-- `w` is a braid on strands `0, …, m`: every generator index is `< m`. -/
def UsesBelow (m : ℕ) (w : List Letter) : Prop := ∀ x ∈ w, x.1 < m

/-- The Borromean braid `(σ₁σ₂⁻¹)³` on strands `0, 1, 2`. -/
def borromeanWord : List Letter :=
  [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false)]

/-- `A + 1` Borromean blocks joined by single crossings of signs `s 0, s 1, …`. -/
def chainWord (s : ℕ → Bool) : ℕ → List Letter
  | 0 => borromeanWord
  | A + 1 => chainWord s A ++ [(3 * A + 2, s A)] ++ shiftWord (3 * A + 3) borromeanWord

/-- The chain of `A + 1` blocks lives on strands `0, …, 3A + 2`. -/
theorem chainWord_usesBelow (s : ℕ → Bool) (A : ℕ) :
    UsesBelow (3 * A + 2) (chainWord s A) := by
  induction A with
  | zero =>
    intro x hx
    simp only [chainWord, borromeanWord, List.mem_cons, List.not_mem_nil] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | h <;> simp_all
  | succ A ih =>
    intro x hx
    simp only [chainWord, List.mem_append, List.mem_singleton] at hx
    rcases hx with (h | rfl) | h
    · have := ih x h; omega
    · simp only; omega
    · simp only [shiftWord, borromeanWord, List.map_cons, List.map_nil, List.mem_cons,
        List.not_mem_nil] at h
      rcases h with rfl | rfl | rfl | rfl | rfl | rfl | h <;> simp_all <;> omega

/-! ## Nucleons and the atom word -/

/-- Nucleon types. -/
inductive Nucleon
  | proton
  | neutron
  deriving DecidableEq

/-- The sign of the braid connector between two nucleons of the same type. -/
def connectorSign : Nucleon → Bool
  | .proton => true
  | .neutron => false

/-- The atom word of `A` nucleons of one type. -/
def pureAtomWord (ν : Nucleon) : ℕ → List Letter
  | 0 => []
  | A + 1 => chainWord (fun _ => connectorSign ν) A

/-- **The atom word of `𝒦(Z, N)`**, where it is a braid word: pure isotopes only. -/
def atomWord (Z N : ℕ) : Option (List Letter) :=
  if N = 0 then some (pureAtomWord .proton Z)
  else if Z = 0 then some (pureAtomWord .neutron N)
  else none

/-- **Mixed isotopes have no atom word**: the proton–neutron connector is a Hecke element,
not a braid letter. -/
theorem atomWord_mixed {Z N : ℕ} (hZ : 0 < Z) (hN : 0 < N) : atomWord Z N = none := by
  simp [atomWord, Nat.pos_iff_ne_zero.mp hZ, Nat.pos_iff_ne_zero.mp hN]

/-! ## The cited JSJ volume input -/

section Volume

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]

/-- The Borromean class `8[i]`: eight ideal tetrahedra of shape `i`. -/
noncomputable def borromeanClass (i : F) : PreBloch F := shapeClass (fun _ : Fin 8 => i)

theorem borromeanClass_eq_two_whitehead (i : F) :
    borromeanClass i = 2 • whiteheadClass i := by
  simp only [borromeanClass, shapeClass, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    whiteheadClass, smul_smul]
  rfl

/-- **`8[i] ∈ B(F)`** when `i² = −1` and `2` is a unit. -/
theorem borromeanClass_mem_blochGroup {i : F} (h : i ^ 2 = -1) (h2 : IsUnit (2 : F)) :
    borromeanClass i ∈ BlochGroup F := by
  rw [borromeanClass_eq_two_whitehead]
  exact AddSubgroup.nsmul_mem _ (whiteheadClass_mem_blochGroup h h2) 2

/-- **Cited hypotheses on a volume-class function** `vol : braid words → P(F)` (the Bloch
class of the exterior of the closure, summed over hyperbolic JSJ pieces). Both fields are
external theorems; see the module docstring for references. -/
-- Ref: [thurston1978] ch. 6; [gromov1982] §3; [soma1981]; [birman1974] ch. 2
structure JSJVolumeClass (vol : List Letter → PreBloch F) (i : F) : Prop where
  /-- The empty word closes to the unknot, whose exterior is a solid torus: class `0`. -/
  unknot : vol [] = 0
  /-- The Borromean exterior is eight ideal tetrahedra of shape `i` [thurston1978]. -/
  borromean : vol borromeanWord = borromeanClass i
  /-- Connected sum with `𝓑₃` through one crossing, and JSJ additivity of volume. -/
  connectedSum : ∀ (m : ℕ) (b : Bool) (β : List Letter), UsesBelow m β →
    vol (β ++ [(m, b)] ++ shiftWord (m + 1) borromeanWord) = vol β + vol borromeanWord

variable {vol : List Letter → PreBloch F} {i : F}

/-- **A chain of `A + 1` Borromean blocks has class `(A + 1) • 8[i]`.** -/
theorem vol_chainWord (h : JSJVolumeClass vol i) (s : ℕ → Bool) (A : ℕ) :
    vol (chainWord s A) = (A + 1) • borromeanClass i := by
  induction A with
  | zero => simp [chainWord, h.borromean]
  | succ A ih =>
    have e := h.connectedSum (3 * A + 2) (s A) (chainWord s A) (chainWord_usesBelow s A)
    rw [show 3 * A + 2 + 1 = 3 * A + 3 by ring] at e
    rw [chainWord, e, ih, h.borromean, add_nsmul _ (A + 1) 1, one_nsmul]

theorem vol_pureAtomWord (h : JSJVolumeClass vol i) (ν : Nucleon)
    (A : ℕ) : vol (pureAtomWord ν A) = A • borromeanClass i := by
  cases A with
  | zero => simp [pureAtomWord, h.unknot]
  | succ A => simp [pureAtomWord, vol_chainWord h]

/-- **The linear volume law on its domain.** For every isotope whose atom word exists,
`vol 𝒦(Z, N) = Z • B + N • B`, `B = 8[i] = Vol(𝓑₃)`: the proton and neutron quanta are
both the Borromean class.-/
theorem JSJ_volume_additivity (h : JSJVolumeClass vol i) (Z N : ℕ)
    (w : List Letter) (hw : atomWord Z N = some w) :
    vol w = Z • borromeanClass i + N • borromeanClass i := by
  unfold atomWord at hw
  split_ifs at hw with hN hZ
  · cases hw; subst hN; simp [vol_pureAtomWord h]
  · cases hw; subst hZ; simp [vol_pureAtomWord h]

/-- **Proton increment.** Adding a proton to a pure-proton atom adds exactly `B`. -/
theorem vol_proton_increment (h : JSJVolumeClass vol i) (Z : ℕ) :
    vol (pureAtomWord .proton (Z + 1)) - vol (pureAtomWord .proton Z) = borromeanClass i := by
  rw [vol_pureAtomWord h, vol_pureAtomWord h, add_nsmul, one_nsmul, add_sub_cancel_left]

/-- **Neutron increment.** Adding a neutron to a pure-neutron atom adds exactly `B`. -/
theorem vol_neutron_increment (h : JSJVolumeClass vol i) (N : ℕ) :
    vol (pureAtomWord .neutron (N + 1)) - vol (pureAtomWord .neutron N) = borromeanClass i := by
  rw [vol_pureAtomWord h, vol_pureAtomWord h, add_nsmul, one_nsmul, add_sub_cancel_left]

/-- **Cluster additivity** within one nucleon type. -/
theorem atomic_volume_additive (h : JSJVolumeClass vol i) (ν : Nucleon)
    (A A' : ℕ) :
    vol (pureAtomWord ν (A + A')) = vol (pureAtomWord ν A) + vol (pureAtomWord ν A') := by
  rw [vol_pureAtomWord h, vol_pureAtomWord h, vol_pureAtomWord h, add_nsmul]

/-- **The regulator image.** For any additive regulator `reg : P(F) →+ M` (the
Bloch–Wigner regulator gives `M = ℝ` and `reg B = 8G`), the volume of every defined atom
is `(Z + N) • reg B`. -/
theorem regVolume_atom {M : Type*} [AddCommGroup M] (reg : PreBloch F →+ M)
    (h : JSJVolumeClass vol i) (Z N : ℕ) (w : List Letter)
    (hw : atomWord Z N = some w) :
    reg (vol w) = (Z + N) • reg (borromeanClass i) := by
  rw [JSJ_volume_additivity h Z N w hw, map_add, map_nsmul, map_nsmul, add_nsmul]

end Volume

end QOU.BraidsKnots
