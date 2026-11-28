import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import QOU.InformationTheory.QBirchSwinnertonDyer

/-!
# QOU.Observations.QBirchSwinnertonDyer — `[CommRing R]` §3b Conjectural Carrier (`qou-d1td` / `cj118`)

**Content-bearing §3b axiomatisation** for content block
[`conj:q-birch-swinnerton-dyer`](../../../../speculative-open-problems/birch-swinnerton-dyer-framing/q-birch-swinnerton-dyer.md):
*Speculative `q`-deformed Birch and Swinnerton-Dyer conjecture.*

Upgrades the earlier rank-0-only `ℝ` + `field_simp` carrier (`QOU.AppendixSurreals.QBirchSwinnertonDyer`)
to a division-free **`[CommRing R]`** (§7c-clean, `0 [Field]`, `0 field_simp`, `0 Real.*`, `0 sorry`)
conjecture class carrying **both** clauses of `q-birch-swinnerton-dyer.md`:

1. **Weak `q`-BSD:** `ord_{s=1} L(𝓔_q, s) = r_q`.
2. **Full `q`-BSD at arbitrary rank `r_q`** (cleared of denominators over `[CommRing R]`):
   `|𝓔_q(𝟏)_tors|_q² · L^{(r_q)}(𝓔_q, 1) = [r_q]_q! · Ω_q · Reg_q(𝓔_q) · |Ш_q(𝓔_q)| · ∏_𝔪 c_𝔪(q)`,
   together with the rank-`0` structural normalisations (`[0]_q! = 1`, empty regulator `Reg_q = 1`,
   and trivial `q`-torsion square `|𝓔_q(𝟏)_tors|_q² = 1` when `r_q = 0`).

From these general-rank fields we **prove** (rather than separately assuming):
* `ord_zero_iff_rank_zero`: `ordVanishing = 0 ↔ qRank = 0`;
* `full_bsd_rank0`: the rank-`0` collapse `leadingDeriv = omega * shaOrder * tamagawaProd`
  from `[0]_q! = 1`, `Reg_q = 1`, and `|𝓔_q(𝟏)_tors|_q² = 1`;
* `leadingValue_of_ord_zero`, `leadingValue_pos_of_ord_zero`, and cleared uniqueness
  `shaOrder_mul_eq_of_ord_zero` (`0 field_simp`);
* `descartes_qou_rank_zero_bsd_collapse`: categorical bridge to
  `QOU.InformationTheory.QBirchSwinnertonDyer.descartes_rank_zero`, showing that in any
  `QuantumObservableUniverse` whose adjoint/fundamental fiber has trivial invariant
  Hom-group (`Subsingleton (CategoricalMordellWeil Q.adjointObj)`), compatibility of `qRank`
  with subsingleton Mordell–Weil Hom-set forces `ordVanishing = 0` and the rank-`0` BSD product
  formula (and `leadingDeriv ≠ 0` over `[IsDomain R]` when the three factors are non-zero).

Per `AGENTS.md §3b`, **no global instance is provided**: exhibiting an instance is the open
conjecture itself. Compatibility alias `QOU.AppendixSurreals.QBirchSwinnertonDyer` is preserved.
-/

namespace QOU.Observations

/-- **Speculative `q`-deformed Birch and Swinnerton-Dyer conjecture (`[CommRing R]`, §3b):**
    carries Weak `q`-BSD (`ord = r_q`) and the cleared arbitrary-rank Full `q`-BSD leading-term
    formula over any commutative ring `R`, with no fabricated instance. -/
class QBirchSwinnertonDyer (R : Type*) [CommRing R] where
  /-- Categorical rank `r_q = rank 𝓔_q(𝟏)` of `Hom_𝐂(𝟏, E_q)`. -/
  qRank : ℕ
  /-- Analytic order of vanishing `ord_{s=1} L(𝓔_q, s)` at the central point. -/
  ordVanishing : ℕ
  /-- **Weak `q`-BSD:** `ord_{s=1} L(𝓔_q, s) = r_q`. -/
  weak_bsd : ordVanishing = qRank
  /-- Leading derivative `L^{(r_q)}(𝓔_q, 1)` at `s = 1`. -/
  leadingDeriv : R
  /-- Quantum factorial `[r_q]_q!` at the categorical rank (`[0]_q! = 1`). -/
  qFactorialRank : R
  /-- Reeb period `Ω_q`. -/
  omega : R
  /-- Categorical regulator `Reg_q(𝓔_q)` (`= 1` when `r_q = 0`). -/
  regulator : R
  /-- Order `|Ш_q(𝓔_q)|` of the `q`-Tate–Shafarevich localisation kernel. -/
  shaOrder : R
  /-- Finite product `∏_𝔪 c_𝔪(q)` of local Tamagawa factors. -/
  tamagawaProd : R
  /-- Squared `q`-order `|𝓔_q(𝟏)_tors|_q²` of the torsion subgroup (`= 1` in the rank-0 trivial-group regime). -/
  torsOrderSq : R
  /-- **Full `q`-BSD (arbitrary rank `r_q`, cleared of denominators):**
      `|𝓔_q(𝟏)_tors|_q² · L^{(r_q)}(𝓔_q, 1) = [r_q]_q! · Ω_q · Reg_q(𝓔_q) · |Ш_q(𝓔_q)| · ∏_𝔪 c_𝔪(q)`. -/
  full_bsd :
    torsOrderSq * leadingDeriv =
      qFactorialRank * omega * regulator * shaOrder * tamagawaProd
  /-- Rank-`0` structural normalisation of `[0]_q! = 1`, empty regulator `Reg_q = 1`,
      and trivial invariant Hom-group torsion `|𝓔_q(𝟏)_tors|_q² = 1`. -/
  rank0_unit_factors :
    qRank = 0 → qFactorialRank = 1 ∧ regulator = 1 ∧ torsOrderSq = 1

namespace QBirchSwinnertonDyer

section CommRing

variable {R : Type*} [CommRing R] [B : QBirchSwinnertonDyer R]

/-- Alias `leadingValue := leadingDeriv` for rank-`0` callers. -/
abbrev leadingValue : R := B.leadingDeriv

/-- **Analytic-rank–zero criterion:** `ord_{s=1} L(𝓔_q, s) = 0 ↔ r_q = 0`. -/
theorem ord_zero_iff_rank_zero :
    B.ordVanishing = 0 ↔ B.qRank = 0 := by
  have h := B.weak_bsd
  omega

/-- **Derived Rank-`0` Full `q`-BSD Collapse (`0` redundant axioms):**
    when `qRank = 0`, the general-rank Full `q`-BSD identity collapses to
    `L(𝓔_q, 1) = Ω_q · |Ш_q(𝓔_q)| · ∏_𝔪 c_𝔪(q)` over any `[CommRing R]`. -/
theorem full_bsd_rank0 (hr0 : B.qRank = 0) :
    B.leadingDeriv = B.omega * B.shaOrder * B.tamagawaProd := by
  obtain ⟨hf, hreg, htors⟩ := B.rank0_unit_factors hr0
  have hmain := B.full_bsd
  rw [hf, hreg, htors] at hmain
  linear_combination hmain

/-- **Analytic rank zero triggers the Full `q`-BSD rank-`0` collapse.** -/
theorem leadingValue_of_ord_zero (h0 : B.ordVanishing = 0) :
    B.leadingDeriv = B.omega * B.shaOrder * B.tamagawaProd :=
  full_bsd_rank0 (B := B) ((ord_zero_iff_rank_zero (B := B)).mp h0)

/-- **Division-free `[CommRing R]` Tate–Shafarevich relation in rank `0` (`0 field_simp`):**
    `(Ω_q · ∏_𝔪 c_𝔪(q)) · |Ш_q(𝓔_q)| = L(𝓔_q, 1)` whenever `ordVanishing = 0`. -/
theorem shaOrder_mul_eq_of_ord_zero (h0 : B.ordVanishing = 0) :
    (B.omega * B.tamagawaProd) * B.shaOrder = B.leadingDeriv := by
  rw [leadingValue_of_ord_zero (B := B) h0]
  ring

/-- **Categorical Descartes QOU Bridge (`descartes_qou_rank_zero_bsd_collapse`):**
    In any `QuantumObservableUniverse k`, `QOU.descartes_rank_zero` guarantees
    `Subsingleton (CategoricalMordellWeil Q.adjointObj)`. Whenever `[QBirchSwinnertonDyer R]`
    respects subsingleton Mordell–Weil Hom-spaces (`Subsingleton → qRank = 0`), Weak + Full `q`-BSD
    unconditionally force `ordVanishing = 0` and `leadingDeriv = omega * shaOrder * tamagawaProd`. -/
theorem descartes_qou_rank_zero_bsd_collapse
    {k : Type*} [CommRing k] (Q : QuantumObservableUniverse k)
    (h_sub_rank0 :
      @Subsingleton (@CategoricalMordellWeil Q.C Q.catInst Q.monInst Q.adjointObj) →
        B.qRank = 0) :
    B.qRank = 0 ∧
      B.ordVanishing = 0 ∧
      B.leadingDeriv = B.omega * B.shaOrder * B.tamagawaProd := by
  have hsub := QOU.descartes_rank_zero Q
  have hr0 : B.qRank = 0 := h_sub_rank0 hsub
  have hord0 : B.ordVanishing = 0 := (ord_zero_iff_rank_zero (B := B)).mpr hr0
  exact ⟨hr0, hord0, full_bsd_rank0 (B := B) hr0⟩

end CommRing

section DomainAndOrder

/-- Over any integral domain `[CommRing R] [IsDomain R]`, `ordVanishing = 0` and non-zero
    `Ω_q, |Ш_q|, ∏ c_𝔪` imply central non-vanishing `L(𝓔_q, 1) ≠ 0` (`WeakQBSD`). -/
theorem leadingDeriv_ne_zero_of_ord_zero
    {R : Type*} [CommRing R] [IsDomain R] [B : QBirchSwinnertonDyer R]
    (h0 : B.ordVanishing = 0)
    (hω : B.omega ≠ 0) (hsha : B.shaOrder ≠ 0) (htam : B.tamagawaProd ≠ 0) :
    B.leadingDeriv ≠ 0 := by
  rw [leadingValue_of_ord_zero (B := B) h0]
  exact mul_ne_zero (mul_ne_zero hω hsha) htam

/-- **Positivity of the central `L`-value in the rank-`0` regime** over any strict ordered
    commutative ring (`0 [Field]`, `0 Real.*`). -/
theorem leadingValue_pos_of_ord_zero
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [B : QBirchSwinnertonDyer R]
    (h0 : B.ordVanishing = 0)
    (hω : 0 < B.omega) (hsha : 0 < B.shaOrder) (htam : 0 < B.tamagawaProd) :
    0 < B.leadingDeriv := by
  rw [leadingValue_of_ord_zero (B := B) h0]
  exact mul_pos (mul_pos hω hsha) htam

end DomainAndOrder

end QBirchSwinnertonDyer

end QOU.Observations

namespace QOU.AppendixSurreals

/-- Backwards-compatible alias preserving `QOU.AppendixSurreals.QBirchSwinnertonDyer`
    over any `[CommRing R]` (`qou-d1td` / `cj118`). -/
abbrev QBirchSwinnertonDyer (R : Type*) [CommRing R] :=
  QOU.Observations.QBirchSwinnertonDyer R

end QOU.AppendixSurreals
