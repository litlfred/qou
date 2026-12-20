import HeckeTemperleyLieb.HeckeColimitFamilyTrace
import QOU.MassTheory.Backing.InterfaceKnotMarkovZ

/-!
# One Markov factor `z` per inter-block connector, for every Markov trace family

Bean `qou-4dm5`. Blocks on disjoint strand windows, joined in a chain by single connector
crossings, have Markov trace equal to `z` per positive connector times the trace of the blocks
side by side (the vacuum braid). For `A` blocks and `A - 1` positive connectors this is
`S_on = z^{A-1} · S_off`, i.e. `S_off / S_on = z^{-(A-1)}` when `z` is a unit.

The statement is for **every** `HeckeCoset.MarkovTraceFamily` on the tower
`Hecke K q qi n`, at **every** parameter `z`, over any commutative ring with `q * qi = 1`.
Nothing new is needed beyond composing two results the corpus already proves:

* `HeckeColimitFamilyTrace.ocneanuMarkovTraceAt` lifts the family to an
  `OcneanuTrace.MarkovTrace` on the colimit `HeckeLim`, and
  `braidedTower_ocneanuMarkovTraceAt` shows it is a braided tower with `h = q - qi`;
* `InterfaceKnotMarkovZ.interface_knot_markov_z` proves, on every braided tower, that the chain
  trace is `z^{p₊} (z - h)^{p₋}` times the trace of the vacuum braid. Its two ingredients are the
  Markov axiom for the connector (the top generator of the prefix) and the disjoint-block law
  `disjointBlock_of_braided`, proved from the three Hecke relations.

So the block-shift / tensor API the bean asked for is the colimit tower with its `H` / `shifted`
subalgebras; no separate shift homomorphism is needed.

Base ring (§7c): generic `[CommRing K]`; no ordering, no division.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/

namespace QOU.MassTheory.Backing.MarkovFamilyConnectorFactor

open QOU.SchurWeyl QOU.SchurWeyl.HeckeColimit QOU.SchurWeyl.HeckeColimitFamilyTrace
  QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.BraidedBlockShiftTrace
  QOU.MassTheory.Backing.InterfaceKnotMarkovZ

variable {K : Type*} [CommRing K] {q qi z : K}
variable (U : HeckeCoset.MarkovTraceFamily K q qi z) (hqi : q * qi = 1)

/-- The Hecke quadratic on the colimit generators, `g² = (q - qi) g + 1`. -/
theorem gLim_quad (m : ℕ) :
    (ocneanuMarkovTraceAt U hqi).g m * (ocneanuMarkovTraceAt U hqi).g m
      = (q - qi) • (ocneanuMarkovTraceAt U hqi).g m + 1 := by
  have h := gLim_quadratic K q qi m
  rw [hqi, one_smul] at h
  exact h

/-- **Signed connectors.** For any Markov trace family at parameter `z`, a chain of blocks
`b₀ ε₀ b₁ ⋯ ε_{n-1} b_n` whose connectors are `g_{3k+2}` (positive) or `g_{3k+2}⁻¹` (negative)
has trace `z^{p₊} · (z - (q - qi))^{p₋}` times the trace of the vacuum braid `b₀ b₁ ⋯ b_n`. -/
theorem tr_atomWord_family (blk : ℕ → HeckeLim K q qi) (sgn : ℕ → Bool)
    (hlow : ∀ k, blk k ∈ (ocneanuMarkovTraceAt U hqi).H (3 * k + 2))
    (hhigh : ∀ k, blk k ∈ shifted (ocneanuMarkovTraceAt U hqi) (3 * k)) (n : ℕ) :
    (ocneanuMarkovTraceAt U hqi).tr (atomWord (ocneanuMarkovTraceAt U hqi) blk sgn n)
      = z ^ ((Finset.range n).filter (fun k => sgn k = true)).card
        * (z - (q - qi)) ^ ((Finset.range n).filter (fun k => ¬ sgn k = true)).card
        * (ocneanuMarkovTraceAt U hqi).tr (blockProd blk n) :=
  interface_knot_markov_z (ocneanuMarkovTraceAt U hqi) (q - qi) (gLim_quad U hqi) blk sgn
    hlow hhigh n

/-- **One factor `z` per connector (bean `qou-4dm5`).** With every connector positive, `n`
connectors joining `n + 1` blocks give `S_on = z^n · S_off`, where `S_on` is the trace of the
connected chain and `S_off` that of the blocks side by side. -/
theorem tr_connected_eq_pow_mul_vac (blk : ℕ → HeckeLim K q qi)
    (hlow : ∀ k, blk k ∈ (ocneanuMarkovTraceAt U hqi).H (3 * k + 2))
    (hhigh : ∀ k, blk k ∈ shifted (ocneanuMarkovTraceAt U hqi) (3 * k)) (n : ℕ) :
    (ocneanuMarkovTraceAt U hqi).tr (atomWord (ocneanuMarkovTraceAt U hqi) blk (fun _ => true) n)
      = z ^ n * (ocneanuMarkovTraceAt U hqi).tr (blockProd blk n) := by
  rw [tr_atomWord_family U hqi blk _ hlow hhigh n]
  simp

/-- **The ratio form.** If `z` is a unit, `S_off = z^{-n} · S_on`: the vacuum braid's trace is the
connected chain's divided by one `z` per connector. -/
theorem tr_vac_eq_inv_pow_mul_connected (hz : IsUnit z) (blk : ℕ → HeckeLim K q qi)
    (hlow : ∀ k, blk k ∈ (ocneanuMarkovTraceAt U hqi).H (3 * k + 2))
    (hhigh : ∀ k, blk k ∈ shifted (ocneanuMarkovTraceAt U hqi) (3 * k)) (n : ℕ) :
    (ocneanuMarkovTraceAt U hqi).tr (blockProd blk n)
      = ((hz.unit⁻¹ : Kˣ) : K) ^ n
        * (ocneanuMarkovTraceAt U hqi).tr
            (atomWord (ocneanuMarkovTraceAt U hqi) blk (fun _ => true) n) := by
  rw [tr_connected_eq_pow_mul_vac U hqi blk hlow hhigh n, ← mul_assoc, ← mul_pow]
  have : ((hz.unit⁻¹ : Kˣ) : K) * z = 1 := hz.val_inv_mul
  rw [this, one_pow, one_mul]

end QOU.MassTheory.Backing.MarkovFamilyConnectorFactor
