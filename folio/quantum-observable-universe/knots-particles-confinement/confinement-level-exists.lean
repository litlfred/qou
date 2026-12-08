import QOU.BraidsAndKnots.ConfinementLevel

/-!
# `prop:confinement-level-exists` — existence and bound of the confinement level

The confinement filtration of `def:confinement-level` is

  `J^ℓ(q) = ⊕_{λ ⊢ n, E(λ, q) ≤ E_ℓ(q)} H_n(q) e_λ`,

the left ideal spanned by the Wedderburn idempotents `e_λ` whose energy has entered by
level `ℓ`. It is modelled here over an arbitrary ring `A` (the Hecke algebra `H_n(q)`),
a finite index set `Λ` (the partitions `λ ⊢ n`), idempotents `e : Λ → A`, energies
`E : Λ → S` and the sorted energy values `Elev : ℕ → S` (`Elev ℓ = E_ℓ(q)`), with `S` any
preorder: `blockFiltration e E Elev ℓ := span_A { e λ | E λ ≤ Elev ℓ }`.

Proved here, with no hypothesis on `T_w`:

* `blockFiltration_mono`: the levels increase when the energy values do;
* `mem_blockFiltration_top`: if the idempotents sum to `1` (the generic-locus input:
  `H_n(q)` is semisimple) and every block energy is at most `E_m(q)` (the definition of
  `E_m` as the largest listed energy), then **every** element lies in `J^m(q)`;
* `ConfinementLevel.exists_level_le`: for any filtration predicate, a valid index `m`
  gives a confinement level, and it is at most `m`;
* `confinement_level_exists`: the proposition — `T_w ∈ J^m(q)`, a confinement level
  exists, it is at most `m`, and any two confinement levels agree.

LaTeX: `\label{prop:confinement-level-exists}`
-/

namespace QOU.BraidKnot

universe u v w x

/-- **A valid index bounds the level, and gives one.** If `m` is a valid filtration index
    for `d`, a confinement level exists and is at most `m`. -/
-- Ref: [leitner2026] braids-and-knots/confinement-level
theorem ConfinementLevel.exists_level_le {R : Type u} [CommRing R]
    {valid : BraidDatum R → ℕ → Prop} {d : BraidDatum R} {m : ℕ} (hm : valid d m) :
    ∃ L : ConfinementLevel valid d, L.level ≤ m := by
  classical
  exact ⟨ConfinementLevel.ofExists ⟨m, hm⟩, (ConfinementLevel.ofExists ⟨m, hm⟩).level_min m hm⟩

section Wedderburn

variable {A : Type v} [Ring A] {Λ : Type w} [Fintype Λ] {S : Type x} [Preorder S]

/-- The confinement filtration as a sum of Wedderburn blocks: `J^ℓ` is the left ideal
    `Σ_{E λ ≤ Elev ℓ} A · e λ`. -/
def blockFiltration (e : Λ → A) (E : Λ → S) (Elev : ℕ → S) (ℓ : ℕ) : Submodule A A :=
  Submodule.span A (e '' {l | E l ≤ Elev ℓ})

omit [Fintype Λ] in
/-- The filtration increases with the level when the energy values increase. -/
theorem blockFiltration_mono (e : Λ → A) (E : Λ → S) {Elev : ℕ → S} (hmono : Monotone Elev)
    {ℓ ℓ' : ℕ} (h : ℓ ≤ ℓ') : blockFiltration e E Elev ℓ ≤ blockFiltration e E Elev ℓ' :=
  Submodule.span_mono (Set.image_mono fun _ hl => le_trans hl (hmono h))

/-- **The top level is the whole algebra.** If the idempotents sum to `1` and every block
    energy is at most `Elev m`, every `x` lies in `J^m`: `x = Σ_λ x e_λ`, and each term
    lies in the block `A e_λ ⊆ J^m`. -/
theorem mem_blockFiltration_top (e : Λ → A) (E : Λ → S) (Elev : ℕ → S) {m : ℕ}
    (hsum : ∑ l, e l = 1) (htop : ∀ l, E l ≤ Elev m) (y : A) :
    y ∈ blockFiltration e E Elev m := by
  have hy : y = ∑ l, y • e l := by
    rw [← Finset.smul_sum, hsum, smul_eq_mul, mul_one]
  rw [hy]
  exact Submodule.sum_mem _ fun l _ =>
    Submodule.smul_mem _ y (Submodule.subset_span ⟨l, htop l, rfl⟩)

/-- **`prop:confinement-level-exists`.** Let `Tw` be the normal form of a closed braid with
    datum `d`, in an algebra `A` whose block idempotents `e λ` sum to `1`, and let every block
    energy be at most the top value `Elev m`. Then `Tw ∈ J^m`, a confinement level of `Tw` for
    the filtration `J^•` exists, it is at most `m`, and every confinement level equals it. -/
-- Ref: [leitner2026] braids-and-knots/confinement-level
theorem confinement_level_exists {R : Type u} [CommRing R] (d : BraidDatum R)
    (e : Λ → A) (E : Λ → S) (Elev : ℕ → S) {m : ℕ}
    (hsum : ∑ l, e l = 1) (htop : ∀ l, E l ≤ Elev m) (Tw : A) :
    Tw ∈ blockFiltration e E Elev m ∧
      ∃ L : ConfinementLevel (fun _ ℓ => Tw ∈ blockFiltration e E Elev ℓ) d,
        L.level ≤ m ∧
          ∀ L' : ConfinementLevel (fun _ ℓ => Tw ∈ blockFiltration e E Elev ℓ) d,
            L'.level = L.level := by
  have hmem := mem_blockFiltration_top e E Elev hsum htop Tw
  obtain ⟨L, hL⟩ := ConfinementLevel.exists_level_le
    (valid := fun _ ℓ => Tw ∈ blockFiltration e E Elev ℓ) (d := d) hmem
  exact ⟨hmem, L, hL, fun L' => ConfinementLevel.unique L' L⟩

end Wedderburn

end QOU.BraidKnot
