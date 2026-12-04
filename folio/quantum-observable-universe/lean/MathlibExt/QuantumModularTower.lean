import MathlibExt.QuantumModularCocycle

/-!
# Functional equations on a tower: the `lim¹` obstruction

`MathlibExt.QuantumModularCocycle` shows that at a finite level (finite group, `ℚ`-coefficients)
every functional-equation cocycle is a coboundary. This file asks what happens on a tower
`⋯ → M₂ → M₁ → M₀` of slash modules with equivariant transition maps `p n : M (n+1) → M n`,
e.g. the Habiro quotients `ℤ[q]/((q;q)_n)` or the levels of the cyclotomic tower.

An element of the limit is a compatible sequence `x n` with `p n (x (n+1)) = x n`. A cocycle
on the limit that is a coboundary at every level need not be a coboundary on the limit: the
level primitives `v n` are only determined up to invariants, and the mismatches
`c n = p n (v (n+1)) − v n` are invariant. The cocycle is a limit coboundary iff `c` is
in the image of the shift map `a ↦ (a n − p n (a (n+1)))` on invariant sequences, i.e. iff
its class in `lim¹ (invariants)` vanishes (`isLimCoboundary_iff`). That is the kernel part of
Milnor's sequence `0 → lim¹ H⁰ → H¹(lim) → lim H¹ → 0`, proved here by hand.

`isLimCoboundary_of_surjective`: if the transition maps are surjective on invariants
(a Mittag-Leffler condition), `lim¹` vanishes and level-wise coboundaries glue.

So on the QOU tower the only room for a nontrivial functional equation, once every finite
level is trivial (`quantumModular_finite`), is the `lim¹` of the invariants. Sorry-free,
axiom-free, no analysis.
-/

namespace QOU.Infra.QuantumModular.Tower

open QOU.Infra.QuantumModular

variable {G : Type*} [Group G] {M : ℕ → Type*} [∀ n, AddCommGroup (M n)]

/-- A tower of right slash modules with equivariant transition maps `p n : M (n+1) → M n`. -/
structure SlashTower (G : Type*) [Group G] (M : ℕ → Type*) [∀ n, AddCommGroup (M n)] where
  /-- The slash action at level `n`. -/
  S : ∀ n, RightSlash G (M n)
  /-- Transition maps. -/
  p : ∀ n, M (n + 1) →+ M n
  /-- Equivariance: `p (x|γ) = (p x)|γ`. -/
  p_slash : ∀ n γ x, p n ((S (n + 1)).slash γ x) = (S n).slash γ (p n x)

variable (T : SlashTower G M)

/-- A compatible sequence: an element of the inverse limit. -/
def IsCompatible (x : ∀ n, M n) : Prop := ∀ n, T.p n (x (n + 1)) = x n

/-- A cocycle on the limit: at every level, `h · n` is a cocycle, and the levels are
compatible. -/
def IsLimCocycle (h : G → ∀ n, M n) : Prop :=
  (∀ n, IsCocycle (T.S n) (fun γ => h γ n)) ∧ ∀ γ, IsCompatible T (h γ)

/-- `h` is a coboundary on the limit: `h γ = v − v|γ` for a compatible `v`. -/
def IsLimCoboundary (h : G → ∀ n, M n) : Prop :=
  ∃ v, IsCompatible T v ∧ ∀ γ n, h γ n = defect (T.S n) (v n) γ

/-- Invariant sequences (not necessarily compatible). -/
def IsInvSeq (a : ∀ n, M n) : Prop := ∀ n, IsInvariant (T.S n) (a n)

/-- The `lim¹` shift map on sequences: `(δa) n = a n − p n (a (n+1))`. Its cokernel on
invariant sequences is `lim¹` of the invariants. -/
def shift (a : ∀ n, M n) : ∀ n, M n := fun n => a n - T.p n (a (n + 1))

/-- The mismatch of a choice of level primitives `v`: `c n = p n (v (n+1)) − v n`. -/
def mismatch (v : ∀ n, M n) : ∀ n, M n := fun n => T.p n (v (n + 1)) - v n

/-- If `v n` is a primitive of the compatible cocycle `h` at every level, the mismatch is an
invariant sequence. -/
theorem mismatch_invariant (h : G → ∀ n, M n) (hh : IsLimCocycle T h) (v : ∀ n, M n)
    (hv : ∀ γ n, h γ n = defect (T.S n) (v n) γ) : IsInvSeq T (mismatch T v) := by
  intro n γ
  have e : T.p n (v (n + 1)) - (T.S n).slash γ (T.p n (v (n + 1))) =
      v n - (T.S n).slash γ (v n) := by
    have := hh.2 γ n
    rw [hv γ (n + 1), hv γ n] at this
    simpa [IsCompatible, defect, map_sub, T.p_slash] using this
  rw [sub_eq_sub_iff_sub_eq_sub] at e
  simp only [mismatch, map_sub]
  exact e.symm

/-- **The `lim¹` obstruction.** Let `h` be a cocycle on the limit with level primitives `v`
(so `h` is a coboundary at every level). Then `h` is a coboundary on the limit iff the
mismatch of `v` is the shift of an invariant sequence, i.e. its class in `lim¹` of the
invariants vanishes. -/
theorem isLimCoboundary_iff (h : G → ∀ n, M n) (v : ∀ n, M n)
    (hv : ∀ γ n, h γ n = defect (T.S n) (v n) γ) :
    IsLimCoboundary T h ↔ ∃ a, IsInvSeq T a ∧ mismatch T v = shift T a := by
  constructor
  · rintro ⟨w, hw, hwh⟩
    -- `a n = w n − v n` is invariant (same defect), and its shift is the mismatch.
    refine ⟨fun n => w n - v n, fun n γ => ?_, ?_⟩
    · have e : defect (T.S n) (w n) γ = defect (T.S n) (v n) γ := by rw [← hv, hwh]
      have := defect_sub (T.S n) (w n) (v n) γ
      rw [e, sub_self] at this
      exact (sub_eq_zero.1 this).symm
    · funext n
      simp only [mismatch, shift, map_sub, hw n]
      abel
  · rintro ⟨a, ha, hm⟩
    refine ⟨fun n => v n + a n, fun n => ?_, fun γ n => ?_⟩
    · have := congrFun hm n
      simp only [mismatch, shift] at this
      simp only [map_add]
      rw [sub_eq_sub_iff_add_eq_add] at this
      rw [← sub_eq_zero] at this ⊢
      rw [← this]
      abel
    · have hd : defect (T.S n) (v n + a n) γ = defect (T.S n) (v n) γ + defect (T.S n) (a n) γ := by
        simp only [defect, map_add]; abel
      rw [hd, hv γ n]
      have : defect (T.S n) (a n) γ = 0 :=
        (isInvariant_iff_defect_eq_zero (T.S n) (a n)).1 (ha n) γ
      rw [this, add_zero]

/-- **Mittag-Leffler: `lim¹` vanishes when the invariants map onto each other.** If every
invariant at level `n` lifts to an invariant at level `n+1`, every invariant sequence is a
shift, so level-wise coboundaries glue to a limit coboundary. -/
theorem shift_surjective_of_surjective
    (hsurj : ∀ n y, IsInvariant (T.S n) y →
      ∃ x, IsInvariant (T.S (n + 1)) x ∧ T.p n x = y)
    (c : ∀ n, M n) (hc : IsInvSeq T c) : ∃ a, IsInvSeq T a ∧ c = shift T a := by
  -- Build `a 0 = 0`, `a (n+1)` an invariant lift of `a n − c n`.
  let step : ∀ n, {y : M n // IsInvariant (T.S n) y} → {x : M (n + 1) // IsInvariant (T.S (n + 1)) x} :=
    fun n y => by
      have hy : IsInvariant (T.S n) (y.1 - c n) := fun γ => by
        rw [map_sub, y.2 γ, hc n γ]
      exact ⟨Classical.choose (hsurj n _ hy), (Classical.choose_spec (hsurj n _ hy)).1⟩
  let a' : ∀ n, {y : M n // IsInvariant (T.S n) y} := fun n =>
    Nat.rec ⟨0, fun γ => map_zero _⟩ (fun k y => step k y) n
  refine ⟨fun n => (a' n).1, fun n => (a' n).2, ?_⟩
  funext n
  have hlift : T.p n (a' (n + 1)).1 = (a' n).1 - c n := by
    show T.p n (step n (a' n)).1 = _
    have hy : IsInvariant (T.S n) ((a' n).1 - c n) := fun γ => by
      rw [map_sub, (a' n).2 γ, hc n γ]
    exact (Classical.choose_spec (hsurj n _ hy)).2
  simp only [shift, hlift]
  abel

/-- **Level-wise coboundaries glue under Mittag-Leffler.** -/
theorem isLimCoboundary_of_surjective
    (hsurj : ∀ n y, IsInvariant (T.S n) y →
      ∃ x, IsInvariant (T.S (n + 1)) x ∧ T.p n x = y)
    (h : G → ∀ n, M n) (hh : IsLimCocycle T h) (v : ∀ n, M n)
    (hv : ∀ γ n, h γ n = defect (T.S n) (v n) γ) : IsLimCoboundary T h :=
  (isLimCoboundary_iff T h v hv).2
    (shift_surjective_of_surjective T hsurj _ (mismatch_invariant T h hh v hv))

end QOU.Infra.QuantumModular.Tower
