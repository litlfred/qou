/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Nuclear.NucleonSpectralVariety

/-!
# Content-Block Formalisation: `prop:nucleon-block-spectral-coordinates`

Items 1, 2, 4 and 5 of the proposition, and item 3 in the form below, from
`QOU.Nuclear.NucleonSpectralVariety`, over any commutative ring:

1. `trace_pow_eq_chebP`: `tr(B^k) = P_k(tr B, det B)` for every `2 × 2` matrix `B`;
2. `det_list_prod_of_det_eq_neg_one`: a product of `ℓ` matrices of determinant `−1` has
   determinant `(−1)^ℓ`; and, new here, `prod_zpow_eq_zpow_sum`: letters acting by `q^{±1}`
   multiply to `q^{writhe}`;
3. `blockTrace_eq_chebP`: the sum `Σ_S M(j,|S|) ∏_{a∈S} tr(B_a^k) ∏_{a∉S} u_a^k` depends on the
   blocks only through `(tr B_a, det B_a)`;
4. `blockTrace_perm`: it is invariant under relabelling the nucleons;
5. `trace_jet_relation` with `coup_eq_M`: block traces of the form `Σ_r M(j, r) E_r` satisfy
   `Σ_J T_J χ_J^{(i)}(0) = 0` for `i < A`; `linear_relation_A2` is the `A = 2` case.

Not formalised: that the trace of `x^k` on the Specht module `S^λ` *is* the sum in item 3 (the
Gelfand–Tsetlin splitting along `H₃ ⊂ H₆ ⊂ ⋯` and the Schur–Weyl identification of `p₃`, `p₂₁` with
spins `3/2`, `1/2`), and that the scalars and blocks of a braid word act with eigenvalues `q`,
`−q⁻¹`. Item 3 is proved here for the sum, which the proof block takes as the trace.
-/

set_option autoImplicit false

namespace QOU.Confinement

open QOU.Nuclear.NucleonSpectralVariety Matrix

/-- Letters acting by `q^{ε_i}` multiply to `q^{Σ ε_i}`: on the trivial type `u = q^{writhe}`. -/
theorem prod_zpow_eq_zpow_sum {G : Type*} [CommGroup G] (q : G) (l : List ℤ) :
    (l.map (q ^ ·)).prod = q ^ l.sum := by
  induction l with
  | nil => simp
  | cons e l ih => simp [List.prod_cons, List.sum_cons, ih, zpow_add]

/-- **`prop:nucleon-block-spectral-coordinates`.** -/
theorem nucleon_block_spectral_coordinates :
    -- (1)
    (∀ {R : Type*} [CommRing R] (B : Matrix (Fin 2) (Fin 2) R) (k : ℕ),
      (B ^ k).trace = chebP B.trace B.det k) ∧
    -- (2)
    (∀ {R : Type*} [CommRing R] (l : List (Matrix (Fin 2) (Fin 2) R)),
      (∀ S ∈ l, S.det = -1) → l.prod.det = (-1) ^ l.length) ∧
    (∀ {R : Type*} [CommRing R] (q : Rˣ) (l : List ℤ), (l.map (q ^ ·)).prod = q ^ l.sum) ∧
    -- (3)
    (∀ {R : Type*} [CommRing R] {A : ℕ} (mult : ℕ → R) (u : Fin A → R)
       (B : Fin A → Matrix (Fin 2) (Fin 2) R) (k : ℕ),
      blockTrace mult u B k =
        ∑ S : Finset (Fin A), mult S.card * (∏ a ∈ S, chebP (B a).trace (B a).det k) *
          ∏ a ∈ Sᶜ, u a ^ k) ∧
    -- (4)
    (∀ {R : Type*} [CommRing R] {A : ℕ} (mult : ℕ → R) (u : Fin A → R)
       (B : Fin A → Matrix (Fin 2) (Fin 2) R) (σ : Equiv.Perm (Fin A)) (k : ℕ),
      blockTrace mult (u ∘ σ) (B ∘ σ) k = blockTrace mult u B k) ∧
    -- (5)
    (∀ {R : Type*} [CommRing R] (A : ℕ) (E : ℕ → R) (i : ℕ), i < A →
      ∑ J ∈ Finset.range (3 * A + 1),
        (∑ r ∈ Finset.range (A + 1), (M A r J : R) * E r) * (jetWeight i J : R) = 0) ∧
    (∀ r ∈ Finset.range 3, -M 2 r 6 + M 2 r 4 - M 2 r 2 + M 2 r 0 = 0) := by
  refine ⟨fun B k => trace_pow_eq_chebP B k, fun l h => det_list_prod_of_det_eq_neg_one l h,
    fun q l => prod_zpow_eq_zpow_sum q l, fun mult u B k => blockTrace_eq_chebP mult u B k,
    fun mult u B σ k => blockTrace_perm mult u B σ k, ?_, linear_relation_A2⟩
  intro R _ A E i hi
  have h := trace_jet_relation (R := R) A E i hi
  simpa only [coup_eq_M] using h

end QOU.Confinement
