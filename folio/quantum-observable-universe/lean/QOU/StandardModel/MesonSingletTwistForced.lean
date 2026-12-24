import Mathlib.Tactic
import QOU.StandardModel.ColourSingletUniqueCharacter

set_option autoImplicit false

/-!
# The Hopf meson's singlet colour factor is forced by N34: `m³ q¹⁶ = 1`, `m = s⁻¹⁶`

Held reduction (a) of the 2026-12-07 n-table card, meson half. N30 says a hadron's colour factor
is read on its colour-singlet channel, with the Hopf meson at `q^{−16/3}`.
`ColourSingletUniqueCharacter` covers the baryon only. This file covers the meson.
Audit: `docs/audits/2026-12-07-n30-meson-twist.md`.

## Setting (ring-first)

A commutative ring `R`, a unit `q` (`q * qi = 1`), and the scalars a ribbon category with N34's
object `W` hands over. `W` is simple, so every endomorphism of `W` is a scalar.

* `mu`, `lam`: the eigenvalues of the **actual** colour braiding `c_{W,W}` on `Sym²W` and on
  `Λ²W`. *Hecke type* means `c = κ σ` with `σ` a Hecke generator at `q`, i.e. `mu = −q² lam`.
  `lam` is a unit (`lam * lami = 1`).
* `d = dim_q W`, `α = ptr(c_{W,W})` (the partial trace of the braiding, a scalar on `W`).
* `t = θ_W`, `u = θ_{W̄}` (ribbon twists), `t` a unit.
* `m`: the scalar by which the meson's double braiding `c_{W̄,W} c_{W,W̄}` acts on the
  colour-singlet line `Hom(𝟙, W ⊗ W̄)`.

Hypotheses, each a ribbon-category axiom applied to N34's datum (Turaev 1994 ch. I; Kassel 1995
ch. XIV; Bakalov–Kirillov 2001 ch. 2):

* `hΛ2`: `dim_q Λ²W = dim_q W̄ = d` (volume form: `Λ²W ≅ W̄`; `dim X* = dim X`). In Markov form,
  `Tr(c − mu) = (lam − mu) d`, since `(c − mu)/(lam − mu)` is the projector onto `Λ²W`.
* `hΛ3`: `dim_q Λ³W = 1` (volume form `Λ³W ≅ 𝟙`). In Markov form,
  `Tr(anti3) = chi3`, since `anti3 / chi3` is the projector onto `Λ³W` (§1).
* `hkink`: `θ_W = ptr(c_{W,W})` (Reidemeister I with framing).
* `hdual`: `θ_{W̄} = θ_W` (`θ_{X*} = (θ_X)*`).
* `htwΛ2`: `θ_{Λ²W} = c²|_{Λ²W} · θ_W²`, and `Λ²W ≅ W̄` with `θ` natural, so `u = lam² t²`.
* `hmeson`: `c_{Y,X} c_{X,Y} = θ_{X⊗Y} (θ_X ⊗ θ_Y)⁻¹` on the summand `𝟙 ⊂ W ⊗ W̄`, with
  `θ_𝟙 = 1`: `m · t · u = 1`.

Named non-degeneracy: `d` is not a zero divisor, and (for the domain step) `d ≠ 1`,
`q² + 1 ≠ 0`. `d = 1` is the invertible-`W` solution (`Sym²W = 0`, `W⊗³ ≅ 𝟙`), which is not
rank three.

## Results

1. §1 `gen_mul_anti3`, `anti3_symm`, `anti3_sq`, `trace_anti3`: the Hecke antisymmetriser on
   three strands, its eigen-property, `anti3² = chi3 • anti3`, and its Markov trace.
2. §2 `dim_factor`: `hΛ2` and `hΛ3` give `(d − 1)(q² + 1)(q⁴ + q² + 1 − q² d) = 0`. Over a domain
   (`d ≠ 1`, `q² + 1 ≠ 0`), `q² d = q⁴ + q² + 1`, i.e. `d = [3]` (`dim_eq_q3`).
3. §3 `meson_factor_forced`: `lam³ q⁴ = −1`, `θ_W = −q⁴ lam`, `m = lam⁴`, and `m³ q¹⁶ = 1`.
   With `s := lam² q³ = −lam θ_W q⁻¹` (the inverse of the braiding normalisation
   `κ = −lam q`): `s³ = q`,
   `t = s⁸`, `lam s⁴ = −1`, `m s¹⁶ = 1`. **Convention:** `q^{1/3} := s = κ⁻¹`, the cube root
   carried by the colour braiding itself; then `θ_W = q^{8/3}`, the baryon crossing is
   `−q^{−4/3}` and the meson is `q^{−16/3}`.
4. §4 `datumOfCubeRoot`: for **every** unit `s` with `s³ = q`, the values above form a datum.
   `meson_cube_eq`: any two data with the same `q` have `m₁³ = m₂³`. `meson_unique_ordered`:
   over a linearly ordered field the meson factor is unique. Over a field with a primitive cube
   root of unity there are exactly three values, `s⁻¹⁶ ζ²` for `ζ³ = 1`, one per braiding
   normalisation (`cube_root_change`, `cube_root_values_distinct`).
5. §5 `register_pair_obstruction`: the register's baryon crossing `lam = −q⁻¹` (Hecke
   normalisation) is not the actual crossing of any datum unless `q = 1`. The actual baryon
   factor is `κ^{n₊} κ⁻^{n₋}` times the register's (`honest_eq_weight_mul_sign`); they agree on
   every word with `n₊ = n₋`, in particular on the Borromean proton (`borromean_weight_one`).

No `sorry`, no new axioms, no measured values.

Ref: V. G. Turaev, *Quantum Invariants of Knots and 3-Manifolds*, de Gruyter (1994), ch. I, XI;
C. Kassel, *Quantum Groups*, GTM 155 (1995), ch. XIV; B. Bakalov, A. Kirillov Jr., *Lectures on
Tensor Categories and Modular Functors*, AMS (2001), ch. 2–3 (`θ_λ = q^{⟨λ, λ+2ρ⟩}`);
V. F. R. Jones, Ann. of Math. 126 (1987) 335; H. Wenzl, Invent. Math. 92 (1988) 349;
D. Kazhdan, H. Wenzl, Adv. Soviet Math. 16 (1993) 111.
-/

namespace QOU.StandardModel.MesonSingletTwistForced

/-! ## 1. The three-strand antisymmetriser and its Markov trace -/

section Algebra

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The Hecke relation with eigenvalues `mu` (symmetric) and `lam` (antisymmetric):
`(c − mu)(c − lam) = 0`. -/
def IsHeckePair (mu lam : R) (a : A) : Prop := a * a = (mu + lam) • a - (mu * lam) • (1 : A)

/-- The two-strand antisymmetriser `c − mu`. -/
def anti2 (mu : R) (a : A) : A := a - mu • (1 : A)

/-- The three-strand antisymmetriser `Σ_w (−mu)^{3 − ℓ(w)} c_w`. -/
def anti3 (mu : R) (a b : A) : A :=
  -(mu ^ 3) • (1 : A) + mu ^ 2 • (a + b) - mu • (a * b + b * a) + a * b * a

/-- The scalar `chi3 = Σ_w (−mu)^{3 − ℓ(w)} lam^{ℓ(w)}`, with `anti3² = chi3 • anti3`. -/
def chi3 {R : Type*} [CommRing R] (mu lam : R) : R :=
  -(mu ^ 3) + 2 * (mu ^ 2 * lam) - 2 * (mu * lam ^ 2) + lam ^ 3

theorem gen_mul_anti2 (mu lam : R) (a : A) (h : IsHeckePair mu lam a) :
    a * anti2 mu a = lam • anti2 mu a := by
  unfold anti2; rw [mul_sub, mul_smul_comm, mul_one, h]; module

/-- The first generator acts on `anti3` by `lam` (Hecke relation for `a` only). -/
theorem gen_mul_anti3 (mu lam : R) (a b : A) (h : IsHeckePair mu lam a) :
    a * anti3 mu a b = lam • anti3 mu a b := by
  have h1 : a * a = (mu + lam) • a - (mu * lam) • (1 : A) := h
  have h2 : a * (a * b) = (mu + lam) • (a * b) - (mu * lam) • b := by
    rw [← mul_assoc, h1, sub_mul, smul_mul_assoc, smul_mul_assoc, one_mul]
  have h3 : a * (a * b * a) = (mu + lam) • (a * b * a) - (mu * lam) • (b * a) := by
    rw [← mul_assoc, ← mul_assoc, h1, sub_mul, sub_mul, smul_mul_assoc, smul_mul_assoc,
      smul_mul_assoc, smul_mul_assoc, one_mul, mul_assoc]
  unfold anti3
  simp only [mul_add, mul_sub, mul_smul_comm, mul_one, h1, h3]
  rw [show a * (b * a) = a * b * a by rw [mul_assoc]] at *
  rw [h2]
  module

/-- With the braid relation, `anti3` is symmetric in the two generators. -/
theorem anti3_symm (mu : R) (a b : A) (hb : a * b * a = b * a * b) :
    anti3 mu a b = anti3 mu b a := by
  unfold anti3; rw [hb]; module

/-- Both generators act on `anti3` by `lam`: it spans the `Λ³` channel. -/
theorem gens_mul_anti3 (mu lam : R) (a b : A) (ha : IsHeckePair mu lam a)
    (hb : IsHeckePair mu lam b) (hbr : a * b * a = b * a * b) :
    a * anti3 mu a b = lam • anti3 mu a b ∧ b * anti3 mu a b = lam • anti3 mu a b := by
  refine ⟨gen_mul_anti3 mu lam a b ha, ?_⟩
  rw [anti3_symm mu a b hbr]
  exact gen_mul_anti3 mu lam b a hb

theorem anti3_mul_of (mu lam : R) (a b X : A) (ha : a * X = lam • X) (hb : b * X = lam • X) :
    anti3 mu a b * X = chi3 mu lam • X := by
  unfold anti3 chi3
  simp only [add_mul, sub_mul, smul_mul_assoc, one_mul, mul_assoc, ha, hb, mul_smul_comm,
    smul_smul]
  module

/-- **`anti3 / chi3` is idempotent:** `anti3² = chi3 • anti3`. -/
theorem anti3_sq (mu lam : R) (a b : A) (ha : IsHeckePair mu lam a)
    (hb : IsHeckePair mu lam b) (hbr : a * b * a = b * a * b) :
    anti3 mu a b * anti3 mu a b = chi3 mu lam • anti3 mu a b := by
  obtain ⟨h1, h2⟩ := gens_mul_anti3 mu lam a b ha hb hbr
  exact anti3_mul_of mu lam a b _ h1 h2

/-- The Markov trace of `anti3` from the Markov values on the six braid words. -/
def trL3 {R : Type*} [CommRing R] (mu lam d α : R) : R :=
  -(mu ^ 3) * d ^ 3 + mu ^ 2 * (2 * (α * d ^ 2)) - mu * (2 * (α ^ 2 * d))
    + α * ((mu + lam) * (α * d) - mu * lam * d ^ 2)

/-- **Markov trace of the antisymmetriser.** The hypotheses are `R`-linearity of `T : A → R` and
the Markov values `Tr 1 = d³`, `Tr c_i = α d²`, `Tr(c₁c₂) = Tr(c₂c₁) = α² d`, and
`Tr(c₁c₂c₁) = α · Tr₂(c²) = α((mu + lam) α d − mu lam d²)` (partial trace `ptr c = α`,
`ptr 1 = d`, conjugation invariance). -/
theorem trace_anti3 (mu lam d α : R) (a b : A) (T : A → R)
    (hadd : ∀ x y : A, T (x + y) = T x + T y)
    (hsub : ∀ x y : A, T (x - y) = T x - T y)
    (hneg : ∀ x : A, T (-x) = -T x)
    (hsmul : ∀ (r : R) (x : A), T (r • x) = r * T x)
    (h1 : T 1 = d ^ 3)
    (ha : T a = α * d ^ 2) (hb : T b = α * d ^ 2) (hab : T (a * b) = α ^ 2 * d)
    (hba : T (b * a) = α ^ 2 * d)
    (haba : T (a * b * a) = α * ((mu + lam) * (α * d) - mu * lam * d ^ 2)) :
    T (anti3 mu a b) = trL3 mu lam d α := by
  unfold anti3 trL3
  simp only [hadd, hsub, hneg, hsmul, h1, ha, hb, hab, hba, haba]
  ring

end Algebra

/-! ## 2. The volume form forces `dim_q W = [3]` -/

section Dimension

variable {R : Type*} [CommRing R]

/-- `dim_q Λ²W = d`, with `d` not a zero divisor, gives `α = lam − mu + mu d`. -/
theorem alpha_eq (mu lam d α : R) (hd : ∀ r : R, d * r = 0 → r = 0)
    (hΛ2 : α * d - mu * d ^ 2 = (lam - mu) * d) : α = lam - mu + mu * d := by
  have := hd (α - (lam - mu + mu * d)) (by linear_combination hΛ2)
  exact sub_eq_zero.mp this

/-- **The volume form fixes the quantum dimension.** With `mu = −q² lam` (Hecke type), `lam` a
unit, and `α` as forced by `dim Λ²W = d`, the condition `dim Λ³W = 1` is
`(d − 1)(q² + 1)(q⁴ + q² + 1 − q² d) = 0`. -/
theorem dim_factor (q lam lami d α : R) (hlam : lam * lami = 1)
    (hα : α = lam + q ^ 2 * lam - q ^ 2 * lam * d)
    (h3 : trL3 (-(q ^ 2 * lam)) lam d α = chi3 (-(q ^ 2 * lam)) lam) :
    (d - 1) * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1 - q ^ 2 * d) = 0 := by
  subst hα
  set X := (d - 1) * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1 - q ^ 2 * d) with hX
  have e : lam ^ 3 * X = 0 := by
    unfold trL3 chi3 at h3; rw [hX]; linear_combination h3
  linear_combination lami ^ 3 * e - X * (1 + lam * lami + (lam * lami) ^ 2) * hlam

/-- Conversely `d = [3]` satisfies `dim Λ³W = 1` (the hypotheses are consistent). -/
theorem trL3_of_dim (q lam d : R) (hd : q ^ 2 * d = q ^ 4 + q ^ 2 + 1) :
    trL3 (-(q ^ 2 * lam)) lam d (lam + q ^ 2 * lam - q ^ 2 * lam * d)
      = chi3 (-(q ^ 2 * lam)) lam := by
  unfold trL3 chi3
  linear_combination (-(lam ^ 3 * (d - 1) * (q ^ 2 + 1))) * hd

/-- Over a domain, away from `d = 1` (invertible `W`, `Sym²W = 0`) and `q² = −1`:
`q² d = q⁴ + q² + 1`, i.e. `d = [3] = q² + 1 + q⁻²`. -/
theorem dim_eq_q3 [IsDomain R] (q lam lami d α : R) (hlam : lam * lami = 1)
    (hα : α = lam + q ^ 2 * lam - q ^ 2 * lam * d)
    (h3 : trL3 (-(q ^ 2 * lam)) lam d α = chi3 (-(q ^ 2 * lam)) lam)
    (hd1 : d ≠ 1) (hq2 : q ^ 2 + 1 ≠ 0) : q ^ 2 * d = q ^ 4 + q ^ 2 + 1 := by
  have h := dim_factor q lam lami d α hlam hα h3
  rcases mul_eq_zero.mp h with h' | h'
  · rcases mul_eq_zero.mp h' with h'' | h''
    · exact absurd (sub_eq_zero.mp h'') hd1
    · exact absurd h'' hq2
  · linear_combination -h'

end Dimension

/-! ## 3. The meson factor is forced -/

section Meson

variable {R : Type*} [CommRing R]

/-- The scalars a ribbon category with N34's object `W` provides, with the ribbon axioms applied
to the volume form (see the module docstring for each field). -/
structure MesonDatum (R : Type*) [CommRing R] where
  (q qi lam lami mu d α t ti u m : R)
  hq : q * qi = 1
  hlam : lam * lami = 1
  ht : t * ti = 1
  /-- Hecke type: `c = κ σ`, so the symmetric eigenvalue is `−q²` times the antisymmetric. -/
  hmu : mu = -(q ^ 2 * lam)
  /-- `dim_q W` is not a zero divisor. -/
  hd : ∀ r : R, d * r = 0 → r = 0
  /-- `dim_q Λ²W = dim_q W̄ = d` (volume form). -/
  hΛ2 : α * d - mu * d ^ 2 = (lam - mu) * d
  /-- `dim_q Λ³W = 1` (volume form `Λ³W ≅ 𝟙`). -/
  hΛ3 : trL3 mu lam d α = chi3 mu lam
  /-- Kink: `θ_W = ptr(c_{W,W})`. -/
  hkink : t = α
  /-- Duality: `θ_{W̄} = θ_W`. -/
  hdual : u = t
  /-- Balancing on `Λ²W ≅ W̄`: `θ_{Λ²W} = lam² θ_W²`. -/
  htwΛ2 : u = lam ^ 2 * t ^ 2
  /-- Balancing on the singlet line of `W ⊗ W̄`, with `θ_𝟙 = 1`. -/
  hmeson : m * (t * u) = 1

namespace MesonDatum

variable (D : MesonDatum R)

theorem alpha_eq' : D.α = D.lam + D.q ^ 2 * D.lam - D.q ^ 2 * D.lam * D.d := by
  have := alpha_eq D.mu D.lam D.d D.α D.hd D.hΛ2
  rw [this, D.hmu]; ring

/-- `θ_W lam² = 1`: the twist of `W` is the inverse square of the baryon crossing. -/
theorem twist_mul_lam_sq : D.lam ^ 2 * D.t = 1 := by
  have e : D.t = D.lam ^ 2 * D.t ^ 2 := D.hdual.symm.trans D.htwΛ2
  linear_combination (-D.ti) * e + (1 - D.lam ^ 2 * D.t) * D.ht

/-- **The meson factor is the fourth power of the baryon crossing:** `m = lam⁴`. -/
theorem meson_eq_lam_pow_four : D.m = D.lam ^ 4 := by
  have h1 := D.twist_mul_lam_sq
  have h2 : D.m * D.t ^ 2 = 1 := by rw [← D.hmeson, D.hdual]; ring
  linear_combination (D.lam ^ 4) * h2 + (-(D.m * (1 + D.lam ^ 2 * D.t))) * h1

end MesonDatum

/-- **Main theorem.** Given N34's datum (and `d ≠ 1`, `q² + 1 ≠ 0` over a domain), the Hopf
meson's singlet colour factor is forced: `lam³ q⁴ = −1`, `θ_W = −q⁴ lam`, `m = lam⁴`,
`m³ q¹⁶ = 1`. With `s := lam² q³`, which is `κ⁻¹` for the braiding normalisation
`κ = −lam q` (and equals `−lam θ_W q⁻¹`): `s³ = q`, `θ_W = s⁸`, `lam s⁴ = −1`, `m s¹⁶ = 1`. -/
theorem meson_factor_forced [IsDomain R] (D : MesonDatum R) (hd1 : D.d ≠ 1)
    (hq2 : D.q ^ 2 + 1 ≠ 0) :
    D.lam ^ 3 * D.q ^ 4 = -1 ∧ D.t = -(D.q ^ 4 * D.lam) ∧ D.m = D.lam ^ 4 ∧
      D.m ^ 3 * D.q ^ 16 = 1 ∧
      (D.lam ^ 2 * D.q ^ 3) ^ 3 = D.q ∧ D.t = (D.lam ^ 2 * D.q ^ 3) ^ 8 ∧
      D.lam * (D.lam ^ 2 * D.q ^ 3) ^ 4 = -1 ∧ D.m * (D.lam ^ 2 * D.q ^ 3) ^ 16 = 1 ∧
      (-(D.lam * D.q)) * (D.lam ^ 2 * D.q ^ 3) = 1 ∧
      D.lam ^ 2 * D.q ^ 3 = -(D.lam * D.t * D.qi) := by
  have hα := D.alpha_eq'
  have h3 : trL3 (-(D.q ^ 2 * D.lam)) D.lam D.d D.α = chi3 (-(D.q ^ 2 * D.lam)) D.lam := by
    rw [← D.hmu]; exact D.hΛ3
  have hdim := dim_eq_q3 D.q D.lam D.lami D.d D.α D.hlam hα h3 hd1 hq2
  have hαq : D.α = -(D.q ^ 4 * D.lam) := by rw [hα]; linear_combination (-D.lam) * hdim
  have ht' : D.t = -(D.q ^ 4 * D.lam) := D.hkink.trans hαq
  have hl2t := D.twist_mul_lam_sq
  have hl3 : D.lam ^ 3 * D.q ^ 4 = -1 := by
    rw [ht'] at hl2t; linear_combination -hl2t
  have hm := D.meson_eq_lam_pow_four
  set x := D.lam ^ 3 * D.q ^ 4 with hx
  refine ⟨hl3, ht', hm, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hm]; linear_combination (x ^ 3 - x ^ 2 + x - 1) * hl3
  · linear_combination D.q * (x - 1) * hl3
  · rw [ht']; linear_combination (-(D.q ^ 4 * D.lam) * (1 - x + x ^ 2 - x ^ 3 + x ^ 4)) * hl3
  · linear_combination (x ^ 2 - x + 1) * hl3
  · rw [hm]
    linear_combination (x ^ 11 - x ^ 10 + x ^ 9 - x ^ 8 + x ^ 7 - x ^ 6 + x ^ 5 - x ^ 4 + x ^ 3
      - x ^ 2 + x - 1) * hl3
  · linear_combination -hl3
  · rw [ht']; linear_combination (-(D.lam ^ 2 * D.q ^ 3)) * D.hq
end Meson

/-! ## 4. Which cube root: every cube root of `q` gives a datum; real `q` gives one -/

section CubeRoot

variable {R : Type*} [CommRing R]

theorem pow_mul_pow_inv (s si : R) (hs : s * si = 1) (n : ℕ) : s ^ n * si ^ n = 1 := by
  rw [← mul_pow, hs, one_pow]

theorem cr_dim (s si : R) (hs : s * si = 1) :
    (s ^ 3) ^ 2 * ((s ^ 3) ^ 2 + 1 + (si ^ 3) ^ 2) = (s ^ 3) ^ 4 + (s ^ 3) ^ 2 + 1 := by
  linear_combination pow_mul_pow_inv s si hs 6

theorem cr_alpha (s si : R) (hs : s * si = 1) :
    s ^ 8 = -(si ^ 4) + (s ^ 3) ^ 2 * -(si ^ 4)
      - (s ^ 3) ^ 2 * -(si ^ 4) * ((s ^ 3) ^ 2 + 1 + (si ^ 3) ^ 2) := by
  linear_combination (-(s ^ 8)) * pow_mul_pow_inv s si hs 4 - si ^ 4 * cr_dim s si hs

/-- **Consistency, one datum per cube root.** For every unit `s` (`s * si = 1`), the values
`q = s³`, `lam = −s⁻⁴`, `d = [3]`, `θ_W = θ_{W̄} = s⁸`, `m = s⁻¹⁶` satisfy every hypothesis
of `MesonDatum` (given that `[3]` is not a zero divisor). -/
def datumOfCubeRoot (s si : R) (hs : s * si = 1)
    (hd : ∀ r : R, ((s ^ 3) ^ 2 + 1 + (si ^ 3) ^ 2) * r = 0 → r = 0) : MesonDatum R where
  q := s ^ 3
  qi := si ^ 3
  lam := -(si ^ 4)
  lami := -(s ^ 4)
  mu := -((s ^ 3) ^ 2 * -(si ^ 4))
  d := (s ^ 3) ^ 2 + 1 + (si ^ 3) ^ 2
  α := s ^ 8
  t := s ^ 8
  ti := si ^ 8
  u := s ^ 8
  m := si ^ 16
  hq := by rw [← mul_pow, hs, one_pow]
  hlam := by rw [neg_mul_neg, mul_comm, ← mul_pow, hs, one_pow]
  ht := by rw [← mul_pow, hs, one_pow]
  hmu := rfl
  hd := hd
  hΛ2 := by linear_combination ((s ^ 3) ^ 2 + 1 + (si ^ 3) ^ 2) * cr_alpha s si hs
  hΛ3 := by
    rw [cr_alpha s si hs]
    exact trL3_of_dim (s ^ 3) (-(si ^ 4)) _ (cr_dim s si hs)
  hkink := rfl
  hdual := rfl
  htwΛ2 := by
    have h8 := pow_mul_pow_inv s si hs 8
    linear_combination (-(s ^ 8)) * h8
  hmeson := by
    have h16 := pow_mul_pow_inv s si hs 16
    linear_combination h16

/-- Any two data over the same `q` have the same `m³`. -/
theorem meson_cube_eq [IsDomain R] (D₁ D₂ : MesonDatum R) (hq : D₁.q = D₂.q)
    (h₁ : D₁.d ≠ 1) (h₁' : D₁.q ^ 2 + 1 ≠ 0) (h₂ : D₂.d ≠ 1) (h₂' : D₂.q ^ 2 + 1 ≠ 0) :
    D₁.m ^ 3 = D₂.m ^ 3 := by
  have e₁ := (meson_factor_forced D₁ h₁ h₁').2.2.2.1
  have e₂ := (meson_factor_forced D₂ h₂ h₂').2.2.2.1
  rw [hq] at e₁
  linear_combination D₂.m ^ 3 * e₁ - D₁.m ^ 3 * e₂

/-- **Over a linearly ordered field the meson factor is unique**: no cube-root choice is left. -/
theorem meson_unique_ordered {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (D₁ D₂ : MesonDatum K) (hq : D₁.q = D₂.q)
    (h₁ : D₁.d ≠ 1) (h₁' : D₁.q ^ 2 + 1 ≠ 0) (h₂ : D₂.d ≠ 1) (h₂' : D₂.q ^ 2 + 1 ≠ 0) :
    D₁.m = D₂.m :=
  (Odd.strictMono_pow (R := K) (by decide : Odd 3)).injective
    (meson_cube_eq D₁ D₂ hq h₁ h₁' h₂ h₂')

/-- **The three values.** Changing the cube root `s ↦ s ζ` (`ζ³ = 1`) keeps `q` and multiplies
the meson factor by `ζ²`. -/
theorem cube_root_change (s si ζ ζi : R) (hs : s * si = 1) (hζ : ζ * ζi = 1) (h3 : ζ ^ 3 = 1)
    (hd : ∀ r : R, ((s ^ 3) ^ 2 + 1 + (si ^ 3) ^ 2) * r = 0 → r = 0)
    (hd' : ∀ r : R, (((s * ζ) ^ 3) ^ 2 + 1 + ((si * ζi) ^ 3) ^ 2) * r = 0 → r = 0) :
    (datumOfCubeRoot (s * ζ) (si * ζi) (by linear_combination (s * si) * hζ + hs) hd').q
        = (datumOfCubeRoot s si hs hd).q ∧
      (datumOfCubeRoot (s * ζ) (si * ζi) (by linear_combination (s * si) * hζ + hs) hd').m
        = (datumOfCubeRoot s si hs hd).m * ζ ^ 2 := by
  have hζi : ζi = ζ ^ 2 := by linear_combination (-(ζi)) * h3 + ζ ^ 2 * hζ
  refine ⟨?_, ?_⟩
  · show (s * ζ) ^ 3 = s ^ 3
    rw [mul_pow, h3, mul_one]
  · show (si * ζi) ^ 16 = si ^ 16 * ζ ^ 2
    rw [hζi]
    linear_combination si ^ 16 * (ζ ^ 29 + ζ ^ 26 + ζ ^ 23 + ζ ^ 20 + ζ ^ 17 + ζ ^ 14 + ζ ^ 11
      + ζ ^ 8 + ζ ^ 5 + ζ ^ 2) * h3

/-- In a domain the three values are distinct: `ζ² = 1` and `ζ³ = 1` give `ζ = 1`. -/
theorem cube_root_values_distinct (ζ : R) (h3 : ζ ^ 3 = 1) (h2 : ζ ^ 2 = 1) : ζ = 1 := by
  linear_combination h3 - ζ * h2

end CubeRoot

/-! ## 5. The register's baryon crossing is the Hecke-normalised one -/

section Register

variable {R : Type*} [CommRing R]

open QOU.StandardModel.ColourSingletUniqueCharacter (signChar)

/-- **Obstruction for the register pair.** If the actual baryon crossing were the register's
`−q⁻¹`, then `q = 1`. So `(−q⁻¹)^{n₊}(−q)^{n₋}` and `q^{−16/3}` are not the singlet values of
one braided category with N34's volume form, for `q ≠ 1`. -/
theorem register_pair_obstruction [IsDomain R] (D : MesonDatum R) (hd1 : D.d ≠ 1)
    (hq2 : D.q ^ 2 + 1 ≠ 0) (h : D.lam = -D.qi) : D.q = 1 := by
  have hl3 := (meson_factor_forced D hd1 hq2).1
  rw [h] at hl3
  linear_combination (-1 : R) * hl3 - D.q * (1 + D.q * D.qi + (D.q * D.qi) ^ 2) * D.hq

/-- The crossing weight `k^{n₊} k'^{n₋}` of a word. -/
def wt (k k' : R) : List (Bool × Bool) → R
  | [] => 1
  | x :: w => (if x.2 then k else k') * wt k k' w

/-- Rescaling the crossings rescales the sign character by the crossing weight. -/
theorem signChar_rescale (k k' q qi : R) :
    ∀ w, signChar (k' * q) (k * qi) w = wt k k' w * signChar q qi w
  | [] => by simp [signChar, wt]
  | x :: w => by
    simp only [signChar, wt, signChar_rescale k k' q qi w]
    split_ifs <;> ring

/-- **The actual baryon factor is `κ^{n₊} κ⁻^{n₋}` times the register's.** The actual crossing
is `lam` (positive) and `lami` (negative), i.e. `signChar (−lami) (−lam)`; `κ = −lam q`. -/
theorem honest_eq_weight_mul_sign (D : MesonDatum R) (w : List (Bool × Bool)) :
    signChar (-D.lami) (-D.lam) w
      = wt (-(D.lam * D.q)) (-(D.lami * D.qi)) w * signChar D.q D.qi w := by
  rw [← signChar_rescale]
  congr 1
  · linear_combination D.lami * D.hq
  · linear_combination D.lam * D.hq

/-- The Borromean baryon word `(σ₀σ₁⁻¹)³`. -/
def borromean : List (Bool × Bool) :=
  [(false, true), (true, false), (false, true), (true, false), (false, true), (true, false)]

/-- **On the Borromean proton the two readings agree:** its crossing weight is `1`. -/
theorem borromean_weight_one (D : MesonDatum R) :
    wt (-(D.lam * D.q)) (-(D.lami * D.qi)) borromean = 1 := by
  simp only [borromean, wt, if_true, if_false, Bool.false_eq_true]
  linear_combination ((D.lam * D.lami) ^ 2 * (D.q * D.qi) ^ 3 + (D.lam * D.lami) * (D.q * D.qi) ^ 3
      + (D.q * D.qi) ^ 3) * D.hlam
    + ((D.q * D.qi) ^ 2 + (D.q * D.qi) + 1) * D.hq

end Register

end QOU.StandardModel.MesonSingletTwistForced
