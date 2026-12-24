/-!
# QOU.Observations.MesonElectronSeparatingInvariants

The meson word `σ₁²` (2 strands) and the electron word `σ₁σ₂σ₁` (3 strands) close
to the same oriented link, the positive Hopf link, so every Markov-invariant mass
gives them the same value (`MesonElectronMassCoincidence`, PR #11313). This file
computes, by evaluation, the three braid data that do separate the two words:

* the strand count (2 vs 3);
* the writhe (2 vs 3), which the framing correction `q^(-2w)` of
  `def:mass-identity` erases;
* the winding numbers of the closure components around the braid axis
  (`[1, 1]` vs `[2, 1]`), i.e. the cycle type of the underlying permutation.

It also checks that both closures have two components and linking number 1.

Words are lists of letters `(i, ε)`, the generator `σ_i` acting on positions
`i, i+1` (0-based) with sign `ε = ±1`. Everything here is a finite computation
over `Nat`/`Int`; no real numbers and no measured values occur.

Ledger: `docs/audits/2026-12-04-mass-tower-unknowns-ledger.md` §5 (bean qou-wp3y).
**Ground ring**: `ℤ`.
-/

namespace QOU.Observations.MesonElectronSeparating

/-- A braid letter: generator index (0-based) and sign. -/
abbrev Letter := Nat × Int

/-- Writhe: the sum of the crossing signs. -/
def writhe (w : List Letter) : Int := (w.map Prod.snd).foldl (· + ·) 0

/-- Swap the entries at positions `i` and `i+1`. -/
def swapAt (l : List Nat) (i : Nat) : List Nat :=
  match l[i]?, l[i+1]? with
  | some a, some b => (l.set i b).set (i+1) a
  | _, _ => l

/-- Strand labels at the bottom of the braid, starting from `0, …, n-1` at the top. -/
def bottomLabels (n : Nat) (w : List Letter) : List Nat :=
  w.foldl (fun l x => swapAt l x.1) (List.range n)

/-- The closure permutation: the strand starting at top position `j` ends at bottom
position `perm j`; closing sends bottom position `p` back to top position `p`. -/
def perm (n : Nat) (w : List Letter) (j : Nat) : Nat :=
  ((bottomLabels n w).findIdx? (· == j)).getD j

/-- Orbit of `j` under `perm`, computed with fuel `n`. -/
def orbit (n : Nat) (w : List Letter) (j : Nat) : List Nat :=
  (List.range n).foldl (fun acc _ =>
    match acc.getLast? with
    | some x => let y := perm n w x; if acc.contains y then acc else acc ++ [y]
    | none => acc) [j]

/-- Insertion of `a` into a sorted list (structural, so `decide` reduces it). -/
def ins (a : Nat) : List Nat → List Nat
  | [] => [a]
  | b :: l => if a ≤ b then a :: b :: l else b :: ins a l

/-- Insertion sort. -/
def isort : List Nat → List Nat
  | [] => []
  | a :: l => ins a (isort l)

/-- The closure components, each as the sorted list of top positions it passes through. -/
def components (n : Nat) (w : List Letter) : List (List Nat) :=
  (List.range n).foldl (fun acc j =>
    if acc.any (·.contains j) then acc else acc ++ [isort (orbit n w j)]) []

/-- Winding number of each component around the braid axis (its number of strands). -/
def windings (n : Nat) (w : List Letter) : List Nat := (components n w).map List.length

/-- Index of the component containing top label `j`. -/
def compOf (n : Nat) (w : List Letter) (j : Nat) : Nat :=
  ((components n w).findIdx? (·.contains j)).getD 0

/-- Twice the linking number of components 0 and 1: the signed count of crossings
between strands of different components. -/
def twiceLk01 (n : Nat) (w : List Letter) : Int :=
  (w.foldl (fun (st : List Nat × Int) x =>
    let (l, acc) := st
    let a := l[x.1]?.getD 0
    let b := l[x.1 + 1]?.getD 0
    let acc' := if compOf n w a != compOf n w b then acc + x.2 else acc
    (swapAt l x.1, acc')) (List.range n, 0)).2

/-- The meson word `σ₁²` (corpus `σ₀²`) on 2 strands. -/
def meson : List Letter := [(0, 1), (0, 1)]

/-- The electron word `σ₁σ₂σ₁` (corpus `σ₀σ₁σ₀`) on 3 strands. -/
def electron : List Letter := [(0, 1), (1, 1), (0, 1)]

/-! ## Shared data: both closures are the positive Hopf link. -/

theorem meson_two_components : (components 2 meson).length = 2 := by decide +kernel
theorem electron_two_components : (components 3 electron).length = 2 := by decide +kernel
theorem meson_lk_one : twiceLk01 2 meson = 2 := by decide +kernel
theorem electron_lk_one : twiceLk01 3 electron = 2 := by decide +kernel

/-! ## Separating data. -/

theorem meson_writhe : writhe meson = 2 := by decide +kernel
theorem electron_writhe : writhe electron = 3 := by decide +kernel

theorem meson_windings : windings 2 meson = [1, 1] := by decide +kernel
theorem electron_windings : windings 3 electron = [2, 1] := by decide +kernel

/-- The two words differ in writhe and in axis winding (and, trivially, in strand count). -/
theorem meson_electron_separated :
    writhe meson ≠ writhe electron ∧ windings 2 meson ≠ windings 3 electron := by decide +kernel

/-! ## The same pattern: W/μ and Z/τ (PR #11313 `mass_W_eq_mu`, `mass_Z_eq_tau`).

`W = σ₁⁴` and `μ = σ₁⁴σ₂⁻¹` both close to `T(2,4)`; `Z = σ₁⁶` and `τ = σ₁⁶σ₂⁻¹` both close
to `T(2,6)`. The 3-strand lepton words add one negative stabilisation, so writhe drops by
one and the second component winds twice around the axis. Framing and winding separate
these pairs exactly as they separate the meson and the electron. -/

/-- The `W` word `σ₁⁴` (2 strands). -/
def wBoson : List Letter := [(0, 1), (0, 1), (0, 1), (0, 1)]
/-- The muon word `σ₁⁴σ₂⁻¹` (3 strands). -/
def muon : List Letter := [(0, 1), (0, 1), (0, 1), (0, 1), (1, -1)]
/-- The `Z` word `σ₁⁶` (2 strands). -/
def zBoson : List Letter := [(0, 1), (0, 1), (0, 1), (0, 1), (0, 1), (0, 1)]
/-- The tau word `σ₁⁶σ₂⁻¹` (3 strands). -/
def tau : List Letter := [(0, 1), (0, 1), (0, 1), (0, 1), (0, 1), (0, 1), (1, -1)]

theorem w_mu_same_lk : twiceLk01 2 wBoson = 4 ∧ twiceLk01 3 muon = 4 := by decide +kernel
theorem z_tau_same_lk : twiceLk01 2 zBoson = 6 ∧ twiceLk01 3 tau = 6 := by decide +kernel

theorem w_mu_separated :
    writhe wBoson = 4 ∧ writhe muon = 3 ∧
    windings 2 wBoson = [1, 1] ∧ windings 3 muon = [1, 2] := by decide +kernel

theorem z_tau_separated :
    writhe zBoson = 6 ∧ writhe tau = 5 ∧
    windings 2 zBoson = [1, 1] ∧ windings 3 tau = [1, 2] := by decide +kernel

/-! ## Length parity (sign front, PR #11357)

The `ℤ/2` grading `(−1)^{length}` separates all three pairs. It is the sign of the closure
permutation, so `length ≡ n − c (mod 2)` with `c` the number of components: given the link
(hence `c`), it is the parity of the strand count. A Markov stabilisation changes `n` and the
length by one, so it is not a Markov invariant; it is option (c) read mod 2. -/

/-- `length + n + c` is even: the length parity is `n − c` mod 2. -/
def parityLaw (n : Nat) (w : List Letter) : Bool :=
  (w.length + n + (components n w).length) % 2 == 0

theorem parity_law_all :
    parityLaw 2 meson ∧ parityLaw 3 electron ∧ parityLaw 2 wBoson ∧ parityLaw 3 muon ∧
    parityLaw 2 zBoson ∧ parityLaw 3 tau := by decide +kernel

theorem length_parity_separates :
    meson.length % 2 = 0 ∧ electron.length % 2 = 1 ∧
    wBoson.length % 2 = 0 ∧ muon.length % 2 = 1 ∧
    zBoson.length % 2 = 0 ∧ tau.length % 2 = 1 := by decide +kernel

end QOU.Observations.MesonElectronSeparating
