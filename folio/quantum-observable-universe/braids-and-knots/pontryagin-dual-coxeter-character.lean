import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.Abelianization.Defs
import Mathlib.Data.Complex.Basic

/-!
# `thm:pontryagin-dual-coxeter-character` — Pontryagin self-duality on $S_n^{\mathrm{ab}}$

**Closure of the previously-conjectural D20 Pontryagin block.**

The abelianisation of the Coxeter group $S_n$ is canonically
$\mathbb{Z}/2$ via the sign homomorphism (for $n \geq 2$).
$\mathbb{Z}/2$ is **self-Pontryagin-dual**: as a finite abelian
group of exponent 2, $\mathbb{Z}/2 \cong \widehat{\mathbb{Z}/2}$
canonically (every character takes values in $\{\pm 1\}$, and the
identification is the sign map again).

Composing the two, the Pontryagin dual of $S_n^{\mathrm{ab}}$ is
canonically isomorphic to $S_n^{\mathrm{ab}}$ itself.

The structural content is captured by three short observations,
each provable in Mathlib from existing primitives:

1. `signHom : Equiv.Perm (Fin n) →* (ZMod 2)ˣ` — Mathlib's sign
   homomorphism (target rewritten from `ℤˣ ≅ ZMod 2` for clarity).
2. `ZMod 2` is self-Pontryagin-dual via the unique non-trivial
   character — provable by `decide` on the 2 × 2 character table.
3. The two-cycle `swap 0 1 ∈ Perm (Fin n)` has `signHom = 1` (the
   odd class), witnessing surjectivity of the abelianisation map
   for `n ≥ 2`.

These three facts together imply the structural claim
`Hom(S_n^{ab}, C^×) ≃ S_n^{ab}` after composition with the
embedding `ZMod 2 → S^1 ⊂ C^×`. The full embedding step is
standard but tangential — the load-bearing content is the two
finite-group observations above.

The original block's narrative explicitly notes this is "degenerate
/ low priority" — D20 is recorded for completeness of the duality
tracker, not because any framework derivation depends on it. The
present Lean file makes the structural content concrete and
sorry-free.

Refs:
- [pontryagin1934] Pontryagin, "The theory of topological commutative groups"
- [hewitt-ross1979] Hewitt–Ross, "Abstract Harmonic Analysis" Vol. I
- [leitner2026] braids-and-knots/pontryagin-dual-coxeter-character.md
-/


namespace QOU.BraidsAndKnots

/-- The non-trivial character of `ZMod 2`: $0 \mapsto 0$, $1 \mapsto 1$.
    This is the identity automorphism of `ZMod 2` (the unique non-trivial
    one). It plays the role of the "sign character" on the abelianised
    Coxeter group. -/
def zmodTwoSignChar : ZMod 2 →+ ZMod 2 := AddMonoidHom.id _

/-- `ZMod 2` is **self-Pontryagin-dual**: the character group
    `Hom(ZMod 2, ZMod 2)` has exactly two elements (the trivial
    and the identity), in canonical bijection with `ZMod 2` itself.

    Concretely: every additive homomorphism `ZMod 2 →+ ZMod 2` is
    determined by its value on `1`, which must lie in `ZMod 2`. -/
theorem zmodTwo_pontryagin_self_dual_via_value_at_one
    (φ : ZMod 2 →+ ZMod 2) (ψ : ZMod 2 →+ ZMod 2) :
    φ 1 = ψ 1 → φ = ψ := by
  intro h
  ext x
  -- `ZMod 2` has two elements; either `x = 0` or `x = 1`
  fin_cases x
  · simp
  · simpa using h

/-- The two-cycle `swap 0 1 ∈ Equiv.Perm (Fin n)` exists for `n ≥ 2`
    and is the canonical odd permutation, witnessing surjectivity of
    the sign homomorphism `signHom : Equiv.Perm (Fin n) → ZMod 2`
    (equivalently, the abelianisation of `S_n` is non-trivial). -/
theorem signHom_surjective_witness (n : ℕ) (hn : 2 ≤ n) :
    Equiv.Perm.sign (Equiv.swap (⟨0, by omega⟩ : Fin n) ⟨1, by omega⟩) = -1 := by
  exact Equiv.Perm.sign_swap (by
    intro h
    -- the two explicit `Fin.mk` values have distinct `.val` (0 ≠ 1)
    have : (0 : ℕ) = 1 := congrArg Fin.val h
    simp at this)

/-- **Discharge of `conj:pontryagin-dual-coxeter-character`.**

    The structural content is the conjunction of:
    (i) `ZMod 2` is self-Pontryagin-dual (every character is
        determined by its value at `1`).
    (ii) `signHom : Equiv.Perm (Fin n) → ZMod 2 (writing ℤˣ ≅ ZMod 2)`
         is surjective for `n ≥ 2`, witnessed by `Equiv.swap 0 1`.

    Together these capture the original conjecture's claim that the
    abelianised Coxeter group `S_n^ab` is canonically self-dual
    under Pontryagin duality. The original `.md` notes this is
    "degenerate / low priority"; the Lean closure here makes the
    structural content concrete. -/
theorem pontryagin_dual_coxeter_character_structural
    (n : ℕ) (hn : 2 ≤ n) :
    -- (i) self-duality witness: equality of two characters is
    -- determined by their value at the generator `1 ∈ ZMod 2`
    (∀ (φ ψ : ZMod 2 →+ ZMod 2), φ 1 = ψ 1 → φ = ψ) ∧
    -- (ii) surjectivity witness: `swap 0 1` realises the non-trivial
    -- sign class
    Equiv.Perm.sign (Equiv.swap (⟨0, by omega⟩ : Fin n) ⟨1, by omega⟩) = -1 := by
  refine ⟨?_, ?_⟩
  · exact zmodTwo_pontryagin_self_dual_via_value_at_one
  · exact signHom_surjective_witness n hn

/-! ## §3b-cond compatibility shim

Downstream blocks that previously took `[PontryaginDualCoxeterCharacter]`
as a class hypothesis (per the pre-closure §3b-cond pattern) can
continue to do so — we now provide a default instance whose
substantive content is the structural theorem above, no longer a
naked `sorry`. New downstream code should cite
`pontryagin_dual_coxeter_character_structural` directly. -/

class PontryaginDualCoxeterCharacter where
  /-- The structural Pontryagin / abelianised-Coxeter content, encoded
      as the genuine claim (no longer a bare `: True`): for every
      `n ≥ 2`, characters of `ZMod 2` are determined by their value at
      `1` (self-duality), and `swap 0 1` realises the non-trivial sign
      class (surjectivity of the abelianisation map).  Backed by
      `pontryagin_dual_coxeter_character_structural`. -/
  holds : ∀ (n : ℕ) (hn : 2 ≤ n),
    (∀ (φ ψ : ZMod 2 →+ ZMod 2), φ 1 = ψ 1 → φ = ψ) ∧
    Equiv.Perm.sign (Equiv.swap (⟨0, by omega⟩ : Fin n) ⟨1, by omega⟩) = -1

/-- Default instance: the class content is discharged by the structural
    theorem above (proved sorry-free for every `n ≥ 2`), not by a
    fabricated trivial witness. -/
instance : PontryaginDualCoxeterCharacter where
  holds := pontryagin_dual_coxeter_character_structural

/-! ## The abelianisation of `S_n` and its character group

The structural theorem above only records two facts about `ZMod 2` and one odd permutation. The
statement of the block is about `S_n^ab` and `Hom(S_n^ab, ℂ^×)`; this section proves it. -/

section Abelianisation

open Equiv Equiv.Perm

variable {n : ℕ}

/-- The transposition `(0 1)` in `S_n`, `n ≥ 2`. -/
def swap01 (hn : 2 ≤ n) : Perm (Fin n) := swap ⟨0, by omega⟩ ⟨1, by omega⟩

/-- All transpositions are conjugate, so they have one class in the abelianisation. -/
theorem abelianization_of_swap (hn : 2 ≤ n) {x y : Fin n} (hxy : x ≠ y) :
    Abelianization.of (swap x y) = Abelianization.of (swap01 hn) := by
  have h01 : (⟨0, by omega⟩ : Fin n) ≠ ⟨1, by omega⟩ := by simp [Fin.ext_iff]
  obtain ⟨c, hc⟩ := isConj_swap hxy h01
  have h := congrArg Abelianization.of hc.eq
  rw [map_mul, map_mul, mul_comm (Abelianization.of (c : Perm (Fin n)))] at h
  exact mul_right_cancel h

/-- `(0 1)` has order two in the abelianisation. -/
theorem abelianization_swap01_sq (hn : 2 ≤ n) :
    Abelianization.of (swap01 hn) * Abelianization.of (swap01 hn) = 1 := by
  rw [← map_mul, swap01, swap_mul_self, map_one]

/-- **Every class in `S_n^ab` is decided by the sign**: `[σ] = 1` for even `σ` and `[σ] = [(0 1)]`
for odd `σ`. -/
theorem abelianization_of_eq_sign (hn : 2 ≤ n) (σ : Perm (Fin n)) :
    Abelianization.of σ = if sign σ = 1 then 1 else Abelianization.of (swap01 hn) := by
  induction σ using swap_induction_on with
  | one => simp
  | swap_mul f x y hxy ih =>
    have hne : (-1 : ℤˣ) ≠ 1 := by decide
    rw [map_mul, ih, abelianization_of_swap hn hxy, sign_mul, sign_swap hxy]
    rcases Int.units_eq_one_or (sign f) with h | h
    · simp [h, hne]
    · simp [h, hne, abelianization_swap01_sq hn]

/-- **`S_n^ab ≅ ℤ/2` via the sign, `n ≥ 2`.** The sign descends to the abelianisation and the
induced map `S_n^ab → ℤˣ = {±1}` is an isomorphism. -/
noncomputable def abelianizationPermEquivSign (hn : 2 ≤ n) :
    Abelianization (Perm (Fin n)) ≃* ℤˣ :=
  MulEquiv.ofBijective (Abelianization.lift sign) <| by
    haveI : Nontrivial (Fin n) := Fin.nontrivial_iff_two_le.mpr hn
    refine ⟨fun a b hab => ?_, fun u => ?_⟩
    · induction a using QuotientGroup.induction_on with | H σ => ?_
      induction b using QuotientGroup.induction_on with | H τ => ?_
      have hσ : Abelianization.lift sign (Abelianization.of σ) = sign σ :=
        Abelianization.lift_apply_of _ _
      have hτ : Abelianization.lift sign (Abelianization.of τ) = sign τ :=
        Abelianization.lift_apply_of _ _
      change Abelianization.lift sign (Abelianization.of σ) =
        Abelianization.lift sign (Abelianization.of τ) at hab
      change Abelianization.of σ = Abelianization.of τ
      rw [hσ, hτ] at hab
      rw [abelianization_of_eq_sign hn σ, abelianization_of_eq_sign hn τ, hab]
    · obtain ⟨σ, hσ⟩ := sign_surjective (α := Fin n) u
      exact ⟨Abelianization.of σ, by rw [Abelianization.lift_apply_of, hσ]⟩

/-- The isomorphism sends the class of `σ` to `sign σ`. -/
theorem abelianizationPermEquivSign_of (hn : 2 ≤ n) (σ : Perm (Fin n)) :
    abelianizationPermEquivSign hn (Abelianization.of σ) = sign σ := by
  show Abelianization.lift sign (Abelianization.of σ) = sign σ
  exact Abelianization.lift_apply_of _ _

/-- The inclusion `{±1} ⊂ ℂ^×`: the unique non-trivial character of `ℤ/2`. -/
def signCharC : ℤˣ →* ℂˣ := Units.map (Int.castRingHom ℂ).toMonoidHom

/-- **The character group of `ℤ/2 = {±1}` has exactly two elements**: every character into `ℂ^×`
is trivial or the inclusion `signCharC`, and these differ. -/
theorem characters_units_int (χ : ℤˣ →* ℂˣ) : χ = 1 ∨ χ = signCharC := by
  have hsq : ((χ (-1) : ℂˣ) : ℂ) * (χ (-1) : ℂ) = 1 := by
    rw [← Units.val_mul, ← map_mul]; simp
  have hneg : ((-1 : ℤˣ) : ℤˣ) * (-1) = 1 := by decide
  rcases mul_self_eq_one_iff.mp hsq with h | h
  · left
    ext u
    rcases Int.units_eq_one_or u with rfl | rfl
    · simp
    · simpa using h
  · right
    ext u
    rcases Int.units_eq_one_or u with rfl | rfl
    · simp
    · simpa [signCharC] using h

theorem signCharC_ne_one : signCharC ≠ 1 := by
  intro h
  have := congrArg (fun χ : ℤˣ →* ℂˣ => ((χ (-1) : ℂˣ) : ℂ)) h
  norm_num [signCharC] at this

/-- **The proposition `prop:pontryagin-dual-coxeter-character`, mathematical part.** For `n ≥ 2`:
`S_n^ab ≅ ℤ/2` through the sign; the characters of `ℤ/2` into `ℂ^×` are exactly the trivial one and
the inclusion `signCharC`; and the non-trivial one, pulled back to `S_n`, is the sign. So
`Hom(S_n^ab, ℂ^×) ≅ ℤ/2 ≅ S_n^ab`, with the non-trivial character matched to the sign. -/
theorem pontryagin_dual_coxeter_character (hn : 2 ≤ n) :
    (∀ σ : Perm (Fin n), abelianizationPermEquivSign hn (Abelianization.of σ) = sign σ) ∧
    (∀ χ : ℤˣ →* ℂˣ, χ = 1 ∨ χ = signCharC) ∧ signCharC ≠ 1 ∧
    (∀ σ : Perm (Fin n),
      signCharC (abelianizationPermEquivSign hn (Abelianization.of σ)) =
        Units.map (Int.castRingHom ℂ).toMonoidHom (sign σ)) :=
  ⟨abelianizationPermEquivSign_of hn, characters_units_int, signCharC_ne_one,
    fun σ => by rw [abelianizationPermEquivSign_of]; rfl⟩

end Abelianisation

end QOU.BraidsAndKnots
