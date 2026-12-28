import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.Order.Ring.Int

/-!
# QOU.BraidsAndKnots.CemeteryGroupInduction — the cemetery group is closed under induction

A finite-dimensional graded module `M` over a KLR algebra `R(ν)` (quiver with symmetric Cartan
form `c`) has a homogeneous basis adapted to the idempotents `e(i)`, `i` a residue sequence.
Its **character** is the list of pairs `(i, d)`, one for each basis vector of `e(i) M_d`
(`Char`). The graded Euler characteristic of the summand `e(i) M` is
`τᵢ(M) = Σ_d (-1)^d dim e(i) M_d` (`tauAt`), and `τ(M) = Σᵢ τᵢ(M)` (`tau`).

The character of the induction product `M ∘ N` is the quantum shuffle of the characters
(Khovanov–Lauda 2009, Prop. 2.16 and Lemma 2.20): a letter `y` of the second word that moves
left past a letter `x` of the first contributes degree `-c(x, y)`. `shuffle` and `ind` define
that character; that it *is* the character of `M ∘ N` is proved in
`QOU.BraidKnotOctonion.KLRInductionCharacter.hasCharacter_ind`.

Results:
* `cemetery_ind_left`, `cemetery_ind_right`: if `τᵢ(M) = 0` for every residue sequence `i`,
  the same holds for `M ∘ N` and `N ∘ M`, for every `N`.
* `tau_eq_zero_of_cemetery`: such modules have `τ(M) = 0`.
* `coarse_kernel_not_closed`: `τ(M) = 0` alone is not kept by induction. For the `A∞` form,
  residues `b = 0`, `a = 1`, `c = 2`, and `M = L(ab) ⊕ L(ba)⟨1⟩`: `τ(M) = 0`, `τ(M ∘ L(c)) = 2`.
* `coarse_kernel_not_summand_closed`: `R ⊕ R⟨1⟩` has `τ = 0` but its summand `R` has `τ = 1`,
  so `ker τ` is not a Serre subcategory.

LaTeX: `\label{def:cemetery-group}`, `\label{prop:cemetery-group-emergence}`
-/

namespace QOU.BraidsAndKnots.CemeteryGroupInduction

/-- `(-1)^d` for `d ∈ ℤ`. -/
def sgn (d : ℤ) : ℤ := if d % 2 = 0 then 1 else -1

theorem sgn_add (a b : ℤ) : sgn (a + b) = sgn a * sgn b := by
  unfold sgn
  rcases Int.emod_two_eq_zero_or_one a with h | h <;>
    rcases Int.emod_two_eq_zero_or_one b with h' | h' <;>
    simp [Int.add_emod, h, h']

variable {ι : Type*} [DecidableEq ι]

/-- The graded character of a finite-dimensional graded KLR module: one pair
`(residue sequence, degree)` per homogeneous basis vector. -/
abbrev Char (ι : Type*) := List (List ι × ℤ)

/-- `τᵢ(M) = Σ_d (-1)^d dim e(i) M_d`. -/
def tauAt (w : List ι) (χ : Char ι) : ℤ := (χ.map fun p => if p.1 = w then sgn p.2 else 0).sum

/-- `τ(M) = Σ_d (-1)^d dim M_d`. -/
def tau (χ : Char ι) : ℤ := (χ.map fun p => sgn p.2).sum

/-- **Cemetery group:** `τᵢ(M) = 0` for every residue sequence `i`. -/
def Cemetery (χ : Char ι) : Prop := ∀ w, tauAt w χ = 0

/-- Shift every degree by `d`. -/
def shiftBy (d : ℤ) (p : List ι × ℤ) : List ι × ℤ := (p.1, d + p.2)

theorem tauAt_append (w : List ι) (χ ψ : Char ι) :
    tauAt w (χ ++ ψ) = tauAt w χ + tauAt w ψ := by
  simp [tauAt, List.map_append, List.sum_append]

theorem tauAt_cons (w : List ι) (p : List ι × ℤ) (χ : Char ι) :
    tauAt w (p :: χ) = (if p.1 = w then sgn p.2 else 0) + tauAt w χ := by
  simp [tauAt]

theorem tauAt_map_shift (w : List ι) (d : ℤ) (χ : Char ι) :
    tauAt w (χ.map (shiftBy d)) = sgn d * tauAt w χ := by
  induction χ with
  | nil => simp [tauAt]
  | cons p χ ih =>
    rw [List.map_cons, tauAt_cons, tauAt_cons, ih, mul_add]
    simp only [shiftBy, sgn_add]
    split_ifs <;> simp

/-- `τᵢ` of a degree-shifted family indexed by a character. -/
theorem tauAt_flatMap (w : List ι) (G : List ι → Char ι) (χ : Char ι) :
    tauAt w (χ.flatMap fun p => (G p.1).map (shiftBy p.2)) =
      (χ.map fun p => sgn p.2 * tauAt w (G p.1)).sum := by
  induction χ with
  | nil => simp [tauAt]
  | cons p χ ih => rw [List.flatMap_cons, tauAt_append, tauAt_map_shift, ih]; simp

/-- Regrouping a signed sum by residue sequence. -/
theorem regroup (f : List ι → ℤ) (S : Finset (List ι)) (χ : Char ι) (hS : ∀ p ∈ χ, p.1 ∈ S) :
    (χ.map fun p => sgn p.2 * f p.1).sum = ∑ u ∈ S, f u * tauAt u χ := by
  induction χ with
  | nil => simp [tauAt]
  | cons p χ ih =>
    have hp : p.1 ∈ S := hS p (by simp)
    rw [List.map_cons, List.sum_cons, ih (fun q hq => hS q (by simp [hq]))]
    simp only [tauAt_cons, mul_add, Finset.sum_add_distrib]
    congr 1
    simp only [mul_ite, mul_zero]
    rw [Finset.sum_ite_eq S p.1, if_pos hp, mul_comm]

theorem sum_eq_zero_of_cemetery (f : List ι → ℤ) (χ : Char ι) (h : Cemetery χ) :
    (χ.map fun p => sgn p.2 * f p.1).sum = 0 := by
  rw [regroup f (χ.map Prod.fst).toFinset χ (fun p hp => by simpa using ⟨p.2, hp⟩)]
  simp [h _]

theorem tau_eq_zero_of_cemetery (χ : Char ι) (h : Cemetery χ) : tau χ = 0 := by
  have := sum_eq_zero_of_cemetery (fun _ => 1) χ h
  simpa [tau] using this

/-! ## Quantum shuffles and induction -/

variable (c : ι → ι → ℤ)

/-- `Σ_{x ∈ u} c(x, b)`. -/
def wt (b : ι) (u : List ι) : ℤ := (u.map fun x => c x b).sum

/-- The quantum shuffle of two residue sequences, as `(word, degree)` pairs: a letter `y` of the
second word moving left past a letter `x` of the first contributes `-c(x, y)`. -/
def shuffle : List ι → List ι → Char ι
  | [], v => [(v, 0)]
  | u, [] => [(u, 0)]
  | a :: u, b :: v =>
    (shuffle u (b :: v)).map (fun t => (a :: t.1, t.2)) ++
      (shuffle (a :: u) v).map (fun t => (b :: t.1, t.2 - wt c b (a :: u)))
termination_by u v => u.length + v.length

/-- The character of `M ∘ N` for a single residue sequence `u` of `M` (Khovanov–Lauda 2009,
Prop. 2.16: `R(ν + ν') e(ν, ν')` is free over `R(ν) ⊗ R(ν')` on the minimal coset
representatives `ψ_w`, of degree the shuffle degree). -/
def indWord (u : List ι) (ψ : Char ι) : Char ι :=
  ψ.flatMap fun r => (shuffle c u r.1).map (shiftBy r.2)

/-- The character of the induction product `M ∘ N`. -/
def ind (χ ψ : Char ι) : Char ι := χ.flatMap fun p => (indWord c p.1 ψ).map (shiftBy p.2)

/-- **The cemetery group is closed under induction with the cemetery factor on the left:** `M ∘ N` for every `N`. -/
theorem cemetery_ind_left (χ ψ : Char ι) (h : Cemetery χ) : Cemetery (ind c χ ψ) := by
  intro w
  rw [ind, tauAt_flatMap (G := fun u => indWord c u ψ)]
  exact sum_eq_zero_of_cemetery (fun u => tauAt w (indWord c u ψ)) χ h

/-- **The cemetery group is closed under induction with the cemetery factor on the right:** `N ∘ M` for every `N`. -/
theorem cemetery_ind_right (χ ψ : Char ι) (h : Cemetery χ) : Cemetery (ind c ψ χ) := by
  intro w
  rw [ind, tauAt_flatMap (G := fun u => indWord c u χ)]
  refine List.sum_eq_zero fun x hx => ?_
  obtain ⟨r, -, rfl⟩ := List.mem_map.1 hx
  rw [indWord, tauAt_flatMap (G := fun u => shuffle c r.1 u), sum_eq_zero_of_cemetery (fun u => tauAt w (shuffle c r.1 u)) χ h,
    mul_zero]

/-- **The cemetery group is closed under induction on both sides** (`prop:cemetery-group-emergence`):
for a cemetery character `χ` and any `ψ`, both `χ ∘ ψ` and `ψ ∘ χ` are cemetery. -/
theorem cemetery_ind (χ ψ : Char ι) (h : Cemetery χ) :
    Cemetery (ind c χ ψ) ∧ Cemetery (ind c ψ χ) :=
  ⟨cemetery_ind_left c χ ψ h, cemetery_ind_right c χ ψ h⟩

/-! ## The coarse kernel `τ = 0` is neither summand-closed nor induction-closed -/

/-- `R ⊕ R⟨1⟩` has `τ = 0`; its summand `R` has `τ = 1`. -/
theorem coarse_kernel_not_summand_closed :
    tau ([([], 0), ([], 1)] : Char ℕ) = 0 ∧ tau ([([], 0)] : Char ℕ) = 1 := by
  decide

/-- The symmetric Cartan form of the `A∞` quiver on residues in `ℤ`. -/
def cartanAInf (x y : ℤ) : ℤ := if x = y then 2 else if x - y = 1 ∨ y - x = 1 then -1 else 0

/-- `M = L(ab) ⊕ L(ba)⟨1⟩` with `b = 0`, `a = 1`, and `N = L(c)` with `c = 2`:
`τ(M) = 0`, but `τ(M ∘ N) = 2` and `τ(N ∘ M) = -2`. -/
theorem coarse_kernel_not_closed :
    tau ([([1, 0], 0), ([0, 1], 1)] : Char ℤ) = 0 ∧
      tau (ind cartanAInf [([1, 0], 0), ([0, 1], 1)] [([2], 0)]) = 2 ∧
      tau (ind cartanAInf [([2], 0)] [([1, 0], 0), ([0, 1], 1)]) = -2 := by
  refine ⟨by decide, ?_, ?_⟩ <;>
    simp [tau, ind, indWord, shuffle, shiftBy, wt, cartanAInf, sgn]

/-- **The page in one statement.** For graded characters `χ` of `M` and `ψ` of `N`: if `M` lies in
the cemetery group, so do both induction products, and the observation functor vanishes on them.
On the `A∞` quiver, `M = L(ab) ⊕ L(ba)⟨1⟩` with `b = 0`, `a = 1`, `c = 2` has `τ(M) = 0` but
`τ(M ∘ L(c)) = 2`, so `M` is not in the cemetery group and `τ(M) = 0` does not suffice. -/
theorem cemetery_group_every_item :
    (∀ χ ψ : Char ι, Cemetery χ → Cemetery (ind c χ ψ) ∧ Cemetery (ind c ψ χ) ∧
      tau (ind c χ ψ) = 0 ∧ tau (ind c ψ χ) = 0) ∧
    (tau ([([1, 0], 0), ([0, 1], 1)] : Char ℤ) = 0 ∧
      tau (ind cartanAInf [([1, 0], 0), ([0, 1], 1)] [([2], 0)]) = 2 ∧
      ¬ Cemetery ([([1, 0], 0), ([0, 1], 1)] : Char ℤ)) := by
  refine ⟨fun χ ψ h => ?_, coarse_kernel_not_closed.1, coarse_kernel_not_closed.2.1, fun h => ?_⟩
  · have := cemetery_ind c χ ψ h
    exact ⟨this.1, this.2, tau_eq_zero_of_cemetery _ this.1, tau_eq_zero_of_cemetery _ this.2⟩
  · have := h [1, 0]
    revert this; decide

end QOU.BraidsAndKnots.CemeteryGroupInduction
