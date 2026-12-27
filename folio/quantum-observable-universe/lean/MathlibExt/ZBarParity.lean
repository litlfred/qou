/-
Copyright (c) 2026 litlfred. All rights reserved.

# z → c_k f-map keystone — bar-parity of the z-side atoms (the z-alone exclusion)

Formalize-first structural narrowing for the **z→c_k f-map keystone**
(ledger `docs/coordination/z-ck-fmap-keystone.md`, bean `ea56`, PR #3449).

The proved pre-archimedean backbone feeding the open f-map is the Markov
parameter `z(q) = √q/(1+q)` (3-term recursion, PR #1739; bridge block
`prop:qbeta-z-recursion-to-ck-recursion-bridge`). The open c_k-recursion
kernel must have a **bar-ODD leading coefficient** `a₁ = −c₃`
(`QOU.BraidKnot.QBetaCKRecursionKernelConstraints.ck_a1_bar_odd_of_c3_odd`).

This file proves the parity bookkeeping of the z-side atoms under the fibre
bar involution (`q ↦ q⁻¹`, in the half-power coordinate `s ↦ s⁻¹`, `s² = q`):

1. `z_bar_invariant` — **`z` is exactly bar-EVEN** (twist `1`):
   `z(q⁻¹) = z(q)`. Division-free over any `CommRing`.
2. `hbar_bar_odd_twist` / `hbar_sq_bar_even_twist` — `ℏ_q = 1 − q⁻¹` is
   bar-odd up to the monomial twist `−q`; hence `ℏ_q²` (the ladder variable
   `u = b·ℏ_q²`) is bar-even up to twist `q²`.
3. `kappa21_bar_odd` — the (2,1)-block heat carrier
   `κ_{(2,1)} = (q−1)³(q+1)/q²` is **exactly bar-ODD** (twist `1`), the Lean
   certificate of the sympy-exact finding in
   `docs/audits/2026-06-13-qbeta-heat-fmap-symbolic-and-literature.md` §1.
4. `bar_even_mul_bar_odd` and the exclusion
   `bar_even_and_odd_two_mul_eq_zero` / `bar_even_ne_bar_odd_of_ne_zero` —
   a bar-even scalar can never equal a bar-odd nonzero element
   (characteristic ≠ 2).

**Consequence (the z-alone exclusion, scope-(a)):** every scalar functional
built from `z` alone by ring operations (sums, products, powers — the
bar-fixed locus of the involution is a subring, `bar_fixed_add`/`_mul`/`_pow`)
is bar-EVEN; the kernel's leading coefficient `a₁` is bar-ODD and nonzero
(`a₁ = −c₃`, `c₃ ≈ 2.07 ≠ 0` empirically). Hence **no scalar rational
function of `z` alone can source `a₁`** — the surviving z→c_k f-map class
factors as (bar-even z-functional) × (bar-odd carrier), converging with the
(2,1) mode-selectivity of the heat route. This narrows the `ea56` hypothesis
class; it derives **no** c_k value, changes **no** registry tier, and wires
**nothing** (flip-flop guard §8).

Sorry-free.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Ring.NonZeroDivisors

namespace ZBarParity

variable {R : Type*} [CommRing R]

/-! ## §1. **Convention C** (`z_C = √q/(1+q)`) — EXCISED, kept as the record

🛑 **This section is convention C, which the owner excised (2026-08-09,
re-affirmed 2026-08-15 and 2026-08-26). The canonical Markov parameter is
convention D, `z_D = q³/(q²+1)` — see §1b.** The `C` results below are correct
*as statements about `z_C`* and are retained because registry row **KC13** and
the `ea56` class-`Z2` exclusion cite them, and because
`MarkovZFullBarCondition` / `LadderPhaseMirrorCovariance` consume
`z_bar_invariant_field` as a proof term. They are **not** statements about the
canonical parameter, and §1b shows the key one does not transfer.

The defining constants now carry the convention in their names, so no reader
can pick up an unlabelled `z` from this file and assume it is canonical.
-/

/-- Numerator of the **convention-C** Markov parameter `z_C = √q/(1+q)` in the
    half-power coordinate `s` (`s² = q`): `zCNum s = s`. **Excised convention** —
    the canonical parameter is `zDNum`/`zDDen` in §1b. -/
def zCNum (s : R) : R := s

/-- Denominator of the **convention-C** Markov parameter: `zCDen s = 1 + s²`
    (`= 1 + q`). **Excised convention** — see §1b. -/
def zCDen (s : R) : R := 1 + s ^ 2

/-- **`z_C` is exactly bar-EVEN (division-free, over any `CommRing`).** 🛑 A
    statement about the **excised convention C** only — `bar(z_D) = q⁻⁴·z_D`,
    see `zD_bar_twist` in §1b. Under the
    bar involution `s ↦ s⁻¹` — witnessed by `s·si = 1` — the cross-multiplied
    identity `zNum si · zDen s = zNum s · zDen si` holds, i.e. `z(s⁻¹) = z(s)`
    with twist exactly `1`. In `q`-language: `z(q⁻¹) = z(q)` for
    `z = √q/(1+q)`. -/
theorem z_bar_invariant (s si : R) (h : s * si = 1) :
    zCNum si * zCDen s = zCNum s * zCDen si := by
  unfold zCNum zCDen
  linear_combination (s - si) * h

/-- `Field` corollary of `z_bar_invariant` in literal `a/b` form. Only
    `s ≠ 0` is needed: when `1 + s² = 0` both sides are `0` under Mathlib's
    division convention, so the identity is unconditional in the
    denominator. -/
theorem z_bar_invariant_field {F : Type*} [Field F] (s : F) (hs : s ≠ 0) :
    s⁻¹ / (1 + s⁻¹ ^ 2) = s / (1 + s ^ 2) := by
  have key : 1 + s⁻¹ ^ 2 = (1 + s ^ 2) / s ^ 2 := by
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (-s*s⁻¹ - 1) * (mul_inv_cancel₀ hs)
  have hmul : s⁻¹ * s ^ 2 = s := by
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (s) * (mul_inv_cancel₀ hs)
  rw [key, div_div_eq_mul_div, hmul]

/-! ## §1b. **Convention D** (`z_D = q³/(q²+1)`) — the canonical Markov parameter

Owner ruling 2026-08-09, re-affirmed 2026-08-15 and 2026-08-26: convention D is
canonical and C is excised. The parity is **genuinely different**, which is why
§1's exclusion cannot simply be re-read at `z_D`.
-/

/-- Numerator of the **canonical convention-D** Markov parameter
    `z_D = q³/(q²+1)`. -/
def zDNum (q : R) : R := q ^ 3

/-- Denominator of the canonical convention-D Markov parameter:
    `zDDen q = q² + 1`. -/
def zDDen (q : R) : R := q ^ 2 + 1

/-- **`z_D` is bar-even only up to the monomial twist `q⁻⁴` — it is NOT
    bar-invariant.** Division-free over any `CommRing`, in the `(q, qi)`
    encoding (`q·qi = 1`): the cross-multiplied form of `z_D(q⁻¹) = q⁻⁴·z_D(q)`.

    **This is the statement that breaks KC13's transfer.** §1's `Z2` exclusion
    — no scalar rational function of `z` alone can source the bar-ODD channel —
    runs through "the bar-fixed locus is a subring and `z` lies in it"
    (`bar_fixed_add` / `bar_fixed_mul` / `bar_fixed_pow`). Under D, `z_D` is
    **not** bar-fixed, so it is not in that subring and the argument does not
    apply. Re-examination under D is open (bean `qou-cds1`); the C exclusion is
    **not** evidence about the canonical convention. -/
theorem zD_bar_twist (q qi : R) (h : q * qi = 1) :
    zDNum qi * zDDen q = qi ^ 4 * (zDNum q * zDDen qi) := by
  unfold zDNum zDDen
  linear_combination
    (-(qi * (q * qi) ^ 2 + qi ^ 3 * (1 + q * qi + (q * qi) ^ 2))) * h

/-- **The sharp form: `q⁻²·z_D` IS exactly bar-even (twist `1`).** Since
    `q⁻²·z_D = q/(q²+1) = 1/[2]_q`, the canonical parameter factors as
    `z_D = q² · (bar-even core)`. Division-free cross-multiplied statement:
    `ζ(q) = q/(q²+1)` satisfies `ζ(q⁻¹) = ζ(q)`.

    So D's parity defect is carried entirely by an explicit `q²`, not by the
    core — which is what makes the twist exponent `−4` in `zD_bar_twist`
    (`−4 = −2·2`) rather than an unstructured function of `q`. -/
theorem zD_core_bar_even (q qi : R) (h : q * qi = 1) :
    qi * zDDen q = q * zDDen qi := by
  unfold zDDen
  linear_combination (q - qi) * h


/-! ## §2. The ladder variable's parity: `ℏ_q` bar-odd (twist `−q`), `ℏ_q²` bar-even (twist `q²`) -/

/-- **`ℏ_q = 1 − q⁻¹` is bar-ODD up to the monomial twist `−q`.** In the
    `(q, qi)` encoding (`q·qi = 1`, `ℏ = 1 − qi`, `bar(ℏ) = 1 − q`):
    `bar(ℏ) = −q·ℏ`. -/
theorem hbar_bar_odd_twist (q qi : R) (h : q * qi = 1) :
    1 - q = -(q * (1 - qi)) := by
  linear_combination -h

/-- **`ℏ_q²` is bar-EVEN up to the monomial twist `q²`.** Squaring
    `hbar_bar_odd_twist`: `bar(ℏ²) = q²·ℏ²`. Hence the ladder variable
    `u = b·ℏ_q²` (with `b` a bar-fixed constant) is bar-even up to `q²` —
    integer `u`-rungs carry even bar-parity content, and any bar-ODD ladder
    coefficient must be sourced by a genuinely bar-odd carrier, not by the
    variable itself. -/
theorem hbar_sq_bar_even_twist (q qi : R) (h : q * qi = 1) :
    (1 - q) ^ 2 = q ^ 2 * (1 - qi) ^ 2 := by
  have h1 := hbar_bar_odd_twist q qi h
  calc (1 - q) ^ 2 = (-(q * (1 - qi))) ^ 2 := by rw [h1]
    _ = q ^ 2 * (1 - qi) ^ 2 := by ring

/-! ## §3. The (2,1) heat carrier `κ_{(2,1)} = (q−1)³(q+1)/q²` is exactly bar-ODD -/

/-- Numerator of the (2,1)-block heat carrier: `(q−1)³(q+1)`. -/
def kappaNum (q : R) : R := (q - 1) ^ 3 * (q + 1)

/-- Denominator of the (2,1)-block heat carrier: `q²`. -/
def kappaDen (q : R) : R := q ^ 2

/-- **`κ_{(2,1)}` is exactly bar-ODD (division-free, over any `CommRing`).**
    Cross-multiplied form of `κ(q⁻¹) = −κ(q)` for
    `κ(q) = (q−1)³(q+1)/q²`: the Lean certificate of the sympy-exact
    `bar(κ)+κ = 0` in the 2026-06-13 heat f-map audit §1. -/
theorem kappa21_bar_odd (q qi : R) (h : q * qi = 1) :
    kappaNum qi * kappaDen q = -(kappaNum q * kappaDen qi) := by
  unfold kappaNum kappaDen
  have e1 : qi - 1 = -(qi * (q - 1)) := by linear_combination h
  have e2 : qi + 1 = qi * (q + 1) := by linear_combination -h
  rw [e1, e2]
  linear_combination (-(q - 1) ^ 3 * (q + 1) * qi ^ 2 * (q * qi + 1)) * h

/-! ## §4. Parity algebra: the bar-fixed locus is a subring; even cannot equal odd -/

variable (σ : R →+* R)

/-- Bar-fixed elements are closed under addition. -/
theorem bar_fixed_add (a b : R) (ha : σ a = a) (hb : σ b = b) :
    σ (a + b) = a + b := by rw [map_add, ha, hb]

/-- Bar-fixed elements are closed under multiplication. -/
theorem bar_fixed_mul (a b : R) (ha : σ a = a) (hb : σ b = b) :
    σ (a * b) = a * b := by rw [map_mul, ha, hb]

/-- Bar-fixed elements are closed under powers: every monomial `zᵐ` of a
    bar-even atom is bar-even. -/
theorem bar_fixed_pow (a : R) (ha : σ a = a) (n : ℕ) :
    σ (a ^ n) = a ^ n := by rw [map_pow, ha]

/-- A bar-EVEN scalar times a bar-ODD element is bar-ODD: multiplying by
    z-functionals never changes parity — the odd channel must be supplied by
    the carrier. -/
theorem bar_even_mul_bar_odd (f g : R) (hf : σ f = f) (hg : σ g = -g) :
    σ (f * g) = -(f * g) := by rw [map_mul, hf, hg]; ring

/-- **The exclusion, division-free.** An element that is simultaneously
    bar-even and bar-odd satisfies `2·a = 0`. -/
theorem bar_even_and_odd_two_mul_eq_zero (a : R)
    (heven : σ a = a) (hodd : σ a = -a) : 2 * a = 0 := by
  have h : a = -a := heven.symm.trans hodd
  linear_combination h

/-- **The exclusion (domain form, so in particular over any field): a bar-even scalar cannot
    equal a bar-odd NONZERO element in characteristic ≠ 2.** Applied to the keystone: every
    scalar functional of `z` alone is bar-even (§1 + §4 closure), while the
    kernel's leading coefficient `a₁ = −c₃` is bar-odd
    (`QBetaCKRecursionKernelConstraints.ck_a1_bar_odd_of_c3_odd`) and empirically
    nonzero — so `a₁` is NOT a scalar functional of `z` alone. -/
theorem bar_even_ne_bar_odd_of_ne_zero {F : Type*} [CommRing F] [NoZeroDivisors F]
    (σF : F →+* F)
    (a : F) (heven : σF a = a) (hodd : σF a = -a)
    (h2 : (2 : F) ≠ 0) : a = 0 := by
  have h := bar_even_and_odd_two_mul_eq_zero σF a heven hodd
  exact (mul_eq_zero.mp h).resolve_left h2

/-! ## §5. Parity/shadow bookkeeping for the T3-2 tension (investigation infra)

The T3-2 tension (ledger §4-ter): "a₁ exactly bar-odd" and "a₁ q=1-regular
with nonzero shadow" are jointly impossible. The two lemmas below are the
generic, reading-agnostic certificates of the impossibility direction: a
bar-compatible ring homomorphism (e.g. the q=1 evaluation) annihilates
bar-odd elements, hence any evaluation of a bar-decomposed `a = e + o`
factors through the bar-even part. Which horn resolves the tension for the
kernel coefficient `a₁ = −c₃` (odd-part reading vs q=1-singular reading vs
symbol overloading between distinct `a₁` objects) is an open investigation
item — see the 2026-07-07 investigation audit. -/

/-- **A bar-compatible evaluation kills bar-odd elements.** If `φ` is a ring
    hom with `φ ∘ σ = φ` (e.g. evaluation at the bar-fixed point `q = 1`) and
    `σ o = −o`, then `2·φ(o) = 0` — division-free form; over a target of
    characteristic ≠ 2 this is `φ(o) = 0`. This is the T3-2 tension made
    precise: an exactly-bar-odd `a₁` cannot carry the nonzero q=1 shadow. -/
theorem fixed_eval_two_mul_kills_bar_odd {S : Type*} [CommRing S]
    (φ : R →+* S) (hcomm : φ.comp σ = φ) (o : R) (ho : σ o = -o) :
    2 * φ o = 0 := by
  have h1 : φ (σ o) = φ o := by
    have := congrArg (fun f : R →+* S => f o) hcomm
    simpa using this
  rw [ho, map_neg] at h1
  linear_combination -h1

/-- **Shadow gates test the even part.** For the bar-decomposition
    `a = e + o` (`σ e = e`, `σ o = −o`), every bar-compatible evaluation `φ`
    into a target where `2` is regular satisfies `φ(a) = φ(e)`: the q=1
    shadow of a kernel coefficient is carried entirely by its bar-even part.
    (Stated over any commutative target in which `2` is a non-zero-divisor, the exact
    hypothesis the cancellation `2 · φ o = 0 ⇒ φ o = 0` uses; over a field this is
    `(2 : S) ≠ 0`, via `mem_nonZeroDivisors_of_ne_zero`.) -/
theorem shadow_carried_by_even_part {S : Type*} [CommRing S]
    (φ : R →+* S) (hcomm : φ.comp σ = φ) (a e o : R)
    (hsplit : a = e + o) (_he : σ e = e) (ho : σ o = -o)
    (h2 : (2 : S) ∈ nonZeroDivisors S) : φ a = φ e := by
  have hkill := fixed_eval_two_mul_kills_bar_odd σ φ hcomm o ho
  have hzero : φ o = 0 :=
    (mem_nonZeroDivisors_iff_right.mp h2) _ (by rw [mul_comm]; exact hkill)
  rw [hsplit, map_add, hzero, add_zero]

/-! ## §6. The 4₁ cyclotomic (Habiro) basis is bar-invariant

The 4₁ colored Jones has the cyclotomic expansion `J_N = Σ_k ω_k` with
`ω_k = ∏_{j=1}^k (x + x⁻¹ − q^j − q^{−j})`, `x = q^N`, and coefficients
`C_k ≡ 1` (Habiro; the certificate's Habiro–Le summand, termwise). Each
factor — in the pair encoding `(q, qi, x, xi)` — is literally symmetric
under the bar swap `(q, x) ↦ (qi, xi)`, so every `ω_k` is exactly
bar-invariant: the cyclotomic basis diagonalizes the bar involution for 4₁
(probe `qbeta_b1_fourone_cyclotomic_rebasing_probe.py`, B2-K2). -/

/-- The 4₁ cyclotomic factor `x + x⁻¹ − q^j − q^{−j}` in the pair encoding. -/
def cycFactor (q qi x xi : R) (j : ℕ) : R := x + xi - q ^ j - qi ^ j

/-- **The cyclotomic factor is exactly bar-invariant** — applying the bar swap
    `(q, x) ↦ (qi, xi)` returns the same element, with no hypotheses at all
    (pure symmetry of the expression). Hence every Habiro basis element `ω_k`
    (a product of such factors) is exactly bar-even, and the 4₁ element with
    `C_k ≡ 1` is bar-even in this basis. -/
theorem cycFactor_bar_invariant (q qi x xi : R) (j : ℕ) :
    cycFactor qi q xi x j = cycFactor q qi x xi j := by
  unfold cycFactor
  ring

/-! ## §7. The one-sided Habiro basis has index-alternating bar-parity

`(q;q)_k = ∏_{j=1}^k (1 − q^j)` satisfies
`(q⁻¹;q⁻¹)_k · q^{1+2+…+k} = (−1)^k · (q;q)_k`: bar-EVEN for even `k`,
bar-ODD for odd `k`, up to a monomial twist. Hence a bar-even element
expanded in the one-sided Habiro basis sources bar-odd content through the
odd-index basis vectors — the parity re-mix lives in the **basis** (probe
`qbeta_b3_ladder_basis_parity_probe.py`, B3-K2; the exponent
`∑_{j<k}(j+1) = k(k+1)/2` is the Gauss sum). -/

/-- `pochNum k q = ∏_{j=1}^k (1 − q^j)` — the one-sided q-Pochhammer
    numerator `(q;q)_k` over a generic commutative ring. -/
def pochNum (k : ℕ) (q : R) : R := ∏ j ∈ Finset.range k, (1 - q ^ (j + 1))

/-- **Factor twist:** `(1 − q⁻ʲ)·qʲ = −(1 − qʲ)` (division-free: `q·qi = 1`). -/
theorem pochFactor_bar_twist (q qi : R) (h : q * qi = 1) (j : ℕ) :
    (1 - qi ^ j) * q ^ j = -(1 - q ^ j) := by
  have hj : q ^ j * qi ^ j = 1 := by rw [← mul_pow, h, one_pow]
  linear_combination -hj

/-- **Index-alternating bar-parity of the Habiro basis (division-free).**
    `pochNum k qi · q^{∑_{j<k}(j+1)} = (−1)^k · pochNum k q` — the basis
    element `(q;q)_k` is bar-even for even `k`, bar-odd for odd `k`, up to
    the Gauss-sum monomial twist. -/
theorem pochNum_bar_twist (q qi : R) (h : q * qi = 1) (k : ℕ) :
    pochNum k qi * q ^ (∑ j ∈ Finset.range k, (j + 1)) =
      (-1) ^ k * pochNum k q := by
  induction k with
  | zero => simp [pochNum]
  | succ n ih =>
      have hf := pochFactor_bar_twist q qi h (n + 1)
      calc pochNum (n + 1) qi * q ^ (∑ j ∈ Finset.range (n + 1), (j + 1))
          = (pochNum n qi * q ^ (∑ j ∈ Finset.range n, (j + 1))) *
              ((1 - qi ^ (n + 1)) * q ^ (n + 1)) := by
            rw [pochNum, Finset.prod_range_succ, Finset.sum_range_succ, pow_add]
            rw [pochNum]
            ring
        _ = ((-1) ^ n * pochNum n q) * (-(1 - q ^ (n + 1))) := by rw [ih, hf]
        _ = (-1) ^ (n + 1) * pochNum (n + 1) q := by
            simp only [pochNum, Finset.prod_range_succ]
            ring

/-! ## §8. The u-side ladder variable: `u^k` carries a degree-dependent twist

The observable ladder lives in `u = b·ℏ_q²`, which is bar-EVEN up to the
monomial twist `q²` (`hbar_sq_bar_even_twist`: `bar(u) = q²·u`). Hence the
`u`-monomial `u^k` transforms with the **degree-dependent** twist `q^{2k}` —
a *scaling*, not the KC16 index-inversion. This is the structural obstruction
found by probe `qbeta_b3u_uside_transfer_probe.py` (B3-U1): the `(u;u)_m`
Habiro basis carries no clean monomial bar-twist, so the fibre index-parity
(KC16) does not descend to a clean per-rung parity of the `c_k`; the odd
channel enters through the archimedean evaluation map, not a fibre basis
change. -/

/-- **`u`-monomial twist.** If `u'` is the bar-image of the ladder variable
    with `u' = t·u` (here `t = q²` from `bar(u) = q²·u`), then `u'^k = t^k·u^k`.
    The twist `t^k = q^{2k}` is degree-dependent (a scaling), in contrast to
    the constant / Gauss-sum twists of the `q`-side bases (KC12/KC16). -/
theorem uPow_bar_twist (t u : R) (k : ℕ) : (t * u) ^ k = t ^ k * u ^ k :=
  mul_pow t u k

/-! ## §9. The genuinely bar-even ladder variable `ũ = q·u` (twist `1`)

§8 shows the corpus ladder variable `u = b·ℏ_q²` is **not** bar-even:
`bar(u) = q²·u` (twist `q²`, `hbar_sq_bar_even_twist`). So `u` was
mis-normalized for the bar decomposition — an exact re-expansion in `u`
scrambles the per-rung parity (the B3-U obstruction, registry KC17).

The fix (measured exactly, ai81/08ds, 2026-07-03,
[`9fnm` audit](../../../../../docs/audits/2026-07-03-9fnm-c3even-exact-rational-measurement.md)
§"Follow-up"): the genuinely **bar-EVEN** ladder variable is `ũ = q·u`,
i.e. `ũ = q·b·ℏ_q²`. In that variable the bar-even part `E` of `log R`
is an exact over-determined `ũ`-ladder (margin 9 through `s¹⁷`,
ORD-17 probe `08ds`). This lemma is the Lean certificate of `bar(ũ) = ũ`,
grounding that corpus-wide re-normalization; it derives **no** `c_k`
value, changes **no** registry tier, wires **nothing** (flip-flop guard §8).

Encoding: `u = b·(1 − qi)²` (`ℏ_q = 1 − q⁻¹ = 1 − qi`); the bar image
swaps `qi ↔ q`, so `bar(u) = b·(1 − q)²` and `bar(ũ) = bar(q)·bar(u) =
qi·b·(1 − q)²`. Bar-evenness `bar(ũ) = ũ` is the cross-multiplied
identity below; `b` is a bar-fixed (Hoefsmit) constant, carried inert. -/

/-- **`ũ = q·u` is exactly bar-EVEN (twist `1`), division-free over any
    `CommRing`.** With `u = b·(1 − qi)²`, its bar image is `b·(1 − q)²`, and
    `bar(ũ) = qi·b·(1 − q)² = q·b·(1 − qi)² = ũ`. Contrast `hbar_sq_bar_even_twist`
    / §8 (`u` alone carries the degree-`q²` twist): multiplying by the single
    `q` cancels it exactly. This is the Lean handle for the ai81/08ds
    even-channel ladder-variable re-normalization. -/
theorem utilde_bar_even (q qi b : R) (h : q * qi = 1) :
    qi * (b * (1 - q) ^ 2) = q * (b * (1 - qi) ^ 2) := by
  linear_combination qi * b * hbar_sq_bar_even_twist q qi h + b * (1 - qi) ^ 2 * q * h

end ZBarParity
