import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# N12: the custodial-bidoublet conjugation is the (negated) channel sign, not bar

Ring-first (`CommRing`, no `Matrix`, no `Field`, no `Module`, no division, no `sorry`).
`End(V)` for `V = R²` is the hand-rolled record `E2` (four coefficients), and `V ⊗ V` is the
record `T2` (four coefficients); neither uses `Matrix`.

* **§1 Quaternion conjugation on `End(V)`** is the adjugate `adj (a,b,c,d) = (d,−b,−c,a)`:
  an anti-involution with `x + adj x = tr x · 1` and `x · adj x = det x · 1`. It fixes exactly
  the trace line (when `2` is regular) and negates exactly the trace-zero part (`Ad`): the
  bidoublet split `1 ⊕ Ad`. It commutes with the diagonal (custodial) action
  `x ↦ g x (adj g)`, which preserves `tr` when `det g = 1`.
* **§2 Transport to `V ⊗ V`** through `V* ≅ V` by the cap `ε` (`e₁ ↦ e₂*`, `e₂ ↦ −e₁*`):
  `adj ∘ Φ = −(Φ ∘ flip)`. So at `q = 1` quaternion conjugation **is minus the crossing**
  (Grassmann/Plücker identity), and `Φ(cup) = −1`: the cup (singlet, `p₀`) is the trace line.
* **§3 The `q`-deformed version in `H₂ = R[s]/(s² − h s − 1)`**: the cleared operator
  `J = h − 2s = −eps` (corpus channel sign `ε = (2σ − h)/[2]_q`, up to `δ = [2]_q`) has
  `J² = δ²`, `J · pm = δ · pm` (singlet cup–cap channel) and `J · pp = −δ · pp` (triplet).
  `J` is bar-fixed. On a carrier `σ^{2n}` the `J`-even (singlet) part `qi^{2n} pm` is mapped by
  bar to `q^{2n} pm`; it is bar-even only when `(q^{2n} − qi^{2n}) pm = 0`. So "Higgs = singlet
  channel" and "Higgs = bar-even half" are two different readings of the same carrier.
* **§4 The `O_q(SL₂)` antipode on the span of the matrix coefficients `a,b,c,d`** (this span is
  `V ⊗ V*`; formula `S a = d, S b = −qi b, S c = −q c, S d = a`, cited from memory): it fixes the
  trace direction `a + d` and negates `a − d` for every `q`, but acts on `b, c` by `−qi, −q`;
  `S² = 1` on `b, c` iff `q² = 1` there. Bar swaps the two off-diagonal eigenvalues. So the
  neutral (Cartan) plane `span{a, d}` = {h, G⁰} is singled out at every `q`, the charged plane
  {G⁺, G⁻} is a bar-pair; the involutive `1 ⊕ Ad` split exists only at `q² = 1`.
-/

namespace QOU.PreTranscription.T2N12BidoubletConjugation

/-! ## §1 Quaternion conjugation on `End(V)`, `V` free of rank two -/

section EndV

variable {R : Type*} [CommRing R]

/-- An element `[[a, b], [c, d]]` of `End(R²)`, recorded without `Matrix`. -/
@[ext] structure E2 (R : Type*) where
  a : R
  b : R
  c : R
  d : R

namespace E2

def mul (x y : E2 R) : E2 R :=
  ⟨x.a * y.a + x.b * y.c, x.a * y.b + x.b * y.d, x.c * y.a + x.d * y.c, x.c * y.b + x.d * y.d⟩

def add (x y : E2 R) : E2 R := ⟨x.a + y.a, x.b + y.b, x.c + y.c, x.d + y.d⟩

def smul (r : R) (x : E2 R) : E2 R := ⟨r * x.a, r * x.b, r * x.c, r * x.d⟩

def neg (x : E2 R) : E2 R := ⟨-x.a, -x.b, -x.c, -x.d⟩

def one : E2 R := ⟨1, 0, 0, 1⟩

def tr (x : E2 R) : R := x.a + x.d

def det (x : E2 R) : R := x.a * x.d - x.b * x.c

/-- Quaternion conjugation = adjugate (symplectic transpose `ε⁻¹ xᵀ ε`). -/
def adj (x : E2 R) : E2 R := ⟨x.d, -x.b, -x.c, x.a⟩

theorem adj_adj (x : E2 R) : adj (adj x) = x := by
  cases x; simp [adj]

/-- Anti-multiplicative: `adj (x y) = adj y · adj x`. -/
theorem adj_mul (x y : E2 R) : adj (mul x y) = mul (adj y) (adj x) := by
  cases x; cases y; simp only [adj, mul, E2.mk.injEq]; refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- `x + adj x = tr x · 1` (real part) and `x · adj x = det x · 1` (norm). -/
theorem add_adj (x : E2 R) : add x (adj x) = smul (tr x) one := by
  cases x; simp only [add, adj, smul, one, tr, E2.mk.injEq]; refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

theorem mul_adj (x : E2 R) : mul x (adj x) = smul (det x) one := by
  cases x; simp only [mul, adj, smul, one, det, E2.mk.injEq]; refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- Fixed points of conjugation: `d = a`, `2b = 0`, `2c = 0`. -/
theorem adj_fixed_iff (x : E2 R) :
    adj x = x ↔ (x.d = x.a ∧ 2 * x.b = 0 ∧ 2 * x.c = 0) := by
  obtain ⟨a, b, c, d⟩ := x
  simp only [adj, E2.mk.injEq]
  constructor
  · rintro ⟨h1, h2, h3, -⟩
    exact ⟨h1, by linear_combination -h2, by linear_combination -h3⟩
  · rintro ⟨h1, h2, h3⟩
    exact ⟨h1, by linear_combination -h2, by linear_combination -h3, h1.symm⟩

/-- With `2` regular the fixed points are exactly the scalars (trace line, Higgs `h`). -/
theorem adj_fixed_scalar (hreg : ∀ z : R, 2 * z = 0 → z = 0) (x : E2 R) (hx : adj x = x) :
    x = smul x.a one := by
  obtain ⟨h1, h2, h3⟩ := (adj_fixed_iff x).1 hx
  obtain ⟨a, b, c, d⟩ := x
  simp only at h1 h2 h3 ⊢
  simp only [smul, one, E2.mk.injEq]
  refine ⟨by ring, ?_, ?_, ?_⟩
  · rw [hreg b h2]; ring
  · rw [hreg c h3]; ring
  · rw [h1]; ring

/-- Anti-fixed points: exactly the trace-zero part (`Ad`, three Goldstones). -/
theorem adj_antifixed_iff (x : E2 R) : adj x = neg x ↔ tr x = 0 := by
  obtain ⟨a, b, c, d⟩ := x
  simp only [adj, neg, tr, E2.mk.injEq]
  constructor
  · rintro ⟨h1, -, -, -⟩; linear_combination h1
  · intro h; exact ⟨by linear_combination h, trivial, trivial, by linear_combination h⟩

/-- The cleared bidoublet split `2x = tr x · 1 + (2x − tr x · 1)`, first part fixed, second
anti-fixed. -/
theorem bidoublet_split (x : E2 R) :
    adj (smul (tr x) one) = smul (tr x) one ∧
    tr (add (smul 2 x) (neg (smul (tr x) one))) = 0 := by
  obtain ⟨a, b, c, d⟩ := x
  refine ⟨?_, ?_⟩
  · simp only [adj, smul, one, tr, E2.mk.injEq]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> first | trivial | ring
  · simp only [tr, add, neg, smul, one]; ring

/-- **Custodial covariance.** The diagonal action `x ↦ g x (adj g)` commutes with conjugation,
and scales the trace by `det g`; for `det g = 1` the trace line is a singlet and the
trace-zero part is preserved. -/
theorem custodial_commutes (g x : E2 R) :
    adj (mul (mul g x) (adj g)) = mul (mul g (adj x)) (adj g) := by
  obtain ⟨a, b, c, d⟩ := g; obtain ⟨p, r, s, t⟩ := x
  simp only [adj, mul, E2.mk.injEq]; refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

theorem custodial_trace (g x : E2 R) : tr (mul (mul g x) (adj g)) = det g * tr x := by
  obtain ⟨a, b, c, d⟩ := g; obtain ⟨p, r, s, t⟩ := x
  simp only [adj, mul, tr, det]; ring

theorem custodial_one (g : E2 R) (hg : det g = 1) : mul (mul g one) (adj g) = one := by
  have := mul_adj g
  rw [hg] at this
  obtain ⟨a, b, c, d⟩ := g
  simp only [mul, adj, one, smul, E2.mk.injEq] at this ⊢
  obtain ⟨h1, h2, h3, h4⟩ := this
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination h1
  · linear_combination h2
  · linear_combination h3
  · linear_combination h4

end E2

end EndV

/-! ## §2 Transport to `V ⊗ V`: conjugation is minus the flip at `q = 1` -/

section Tensor

variable {R : Type*} [CommRing R]

/-- A tensor `∑ t_{ij} e_i ⊗ e_j ∈ R² ⊗ R²`, recorded by its four coefficients. -/
@[ext] structure T2 (R : Type*) where
  t11 : R
  t12 : R
  t21 : R
  t22 : R

/-- The flip (the crossing at `q = 1`). -/
def flip (t : T2 R) : T2 R := ⟨t.t11, t.t21, t.t12, t.t22⟩

/-- `Φ : V ⊗ V → End(V)`, `v ⊗ w ↦ v · ε(w, ·)` with the cap `ε(u, u') = u₁u'₂ − u₂u'₁`:
`e_i ⊗ e₁ ↦ e_i e₂*`, `e_i ⊗ e₂ ↦ −e_i e₁*`. -/
def Φ (t : T2 R) : E2 R := ⟨-t.t12, t.t11, -t.t22, t.t21⟩

/-- The cup (singlet) `e₁ ⊗ e₂ − e₂ ⊗ e₁`. -/
def cup : T2 R := ⟨0, 1, -1, 0⟩

/-- **Quaternion conjugation is minus the flip**: `adj (Φ t) = −Φ (flip t)`. -/
theorem adj_Phi_eq_neg_flip (t : T2 R) : E2.adj (Φ t) = E2.neg (Φ (flip t)) := by
  obtain ⟨a, b, c, d⟩ := t
  simp [E2.adj, Φ, flip, E2.neg]

/-- `Φ` is a bijection (inverse given explicitly). -/
def Ψ (x : E2 R) : T2 R := ⟨x.b, -x.a, x.d, -x.c⟩

theorem Ψ_Φ (t : T2 R) : Ψ (Φ t) = t := by obtain ⟨a, b, c, d⟩ := t; simp [Ψ, Φ]
theorem Φ_Ψ (x : E2 R) : Φ (Ψ x) = x := by obtain ⟨a, b, c, d⟩ := x; simp [Ψ, Φ]

/-- The cup goes to the trace line: `Φ cup = −1`. -/
theorem Phi_cup : Φ (cup : T2 R) = E2.neg E2.one := by
  simp [Φ, cup, E2.neg, E2.one]

/-- The symmetric tensors (flip-fixed, the triplet `p₂` channel) go to trace zero. -/
theorem Phi_sym_traceless (t : T2 R) (ht : flip t = t) : E2.tr (Φ t) = 0 := by
  obtain ⟨a, b, c, d⟩ := t
  simp only [flip, T2.mk.injEq] at ht
  simp only [E2.tr, Φ]; linear_combination ht.2.1

end Tensor

/-! ## §3 The `q`-deformed conjugation in `H₂`: `J = h − 2s` -/

section Hecke

variable {R : Type*} [CommRing R] {q qi s : R}

/-- `J² = δ²`: an involution up to the unit `δ² = [2]_q²`. -/
theorem J_sq (hq : q * qi = 1) (hs : s ^ 2 = (q - qi) * s + 1) :
    ((q - qi) - 2 * s) ^ 2 = (q + qi) ^ 2 := by
  linear_combination 4 * hs - 4 * hq

/-- `J` is `+δ` on the singlet (cup–cap, `p₀`) channel `pm = q − s` and `−δ` on the triplet
(`p₂`, `Ad`) channel `pp = s + qi`. -/
theorem J_channels (hq : q * qi = 1) (hs : s ^ 2 = (q - qi) * s + 1) :
    ((q - qi) - 2 * s) * (q - s) = (q + qi) * (q - s) ∧
    ((q - qi) - 2 * s) * (s + qi) = -(q + qi) * (s + qi) := by
  constructor
  · linear_combination 2 * hs - 2 * hq
  · linear_combination -2 * hs + 2 * hq

/-- At `q = qi = 1`, `J = −2s`, i.e. the normalised conjugation `J/δ` is `−s` (minus the
crossing), matching `adj_Phi_eq_neg_flip`. -/
theorem J_at_one : ((1 : R) - 1) - 2 * s = -(1 + 1) * s := by ring

/-- `J` is bar-fixed (bar: ring hom, `q ↔ qi`, `s ↦ s − h`). It is not bar: bar is a ring
endomorphism of the coefficients, `J` is an element (it sends `1` to `J`). -/
theorem J_bar_fixed (bar : R →+* R) (hbq : bar q = qi) (hbqi : bar qi = q)
    (hbs : bar s = s - (q - qi)) :
    bar ((q - qi) - 2 * s) = (q - qi) - 2 * s := by
  rw [map_sub, map_mul, hbs, map_sub, hbq, hbqi, map_ofNat]; ring

/-- On the carrier `s^{2n}` the singlet (`J`-even) part `qi^{2n} pm` and the triplet part
`q^{2n} pp` (cleared by `δ`). -/
theorem carrier_J_split (hq : q * qi = 1) (hs : s ^ 2 = (q - qi) * s + 1) (n : ℕ) :
    (q + qi) * s ^ n = q ^ n * (s + qi) + (-qi) ^ n * (q - s) := by
  have hp : s * (s + qi) = q * (s + qi) := by linear_combination hs - hq
  have hm : s * (q - s) = -qi * (q - s) := by linear_combination -hs + hq
  induction n with
  | zero => ring
  | succ k ih =>
    calc (q + qi) * s ^ (k + 1) = s * ((q + qi) * s ^ k) := by ring
      _ = s * (q ^ k * (s + qi) + (-qi) ^ k * (q - s)) := by rw [ih]
      _ = q ^ k * (s * (s + qi)) + (-qi) ^ k * (s * (q - s)) := by ring
      _ = _ := by rw [hp, hm]; ring

/-- **The singlet part of a carrier is not bar-even.** Bar sends the singlet component
`qi^{2n} pm` of `δ s^{2n}` to `q^{2n} pm`; the two agree iff `(q^{2n} − qi^{2n}) pm = 0`. -/
theorem singlet_part_bar (bar : R →+* R) (hbq : bar q = qi) (hbqi : bar qi = q)
    (hbs : bar s = s - (q - qi)) (n : ℕ) :
    bar (qi ^ (2 * n) * (q - s)) = q ^ (2 * n) * (q - s) ∧
    (bar (qi ^ (2 * n) * (q - s)) = qi ^ (2 * n) * (q - s) ↔
      (q ^ (2 * n) - qi ^ (2 * n)) * (q - s) = 0) := by
  have B : bar (q - s) = q - s := by rw [map_sub, hbs, hbq]; ring
  have E : bar (qi ^ (2 * n) * (q - s)) = q ^ (2 * n) * (q - s) := by
    rw [map_mul, map_pow, hbqi, B]
  refine ⟨E, ?_⟩
  rw [E]
  constructor
  · intro h; linear_combination h
  · intro h; linear_combination h

end Hecke

/-! ## §4 The `O_q(SL₂)` antipode on the coefficient span `V ⊗ V*` -/

section Antipode

variable {R : Type*} [CommRing R]

/-- Linear antipode on `span{a, b, c, d}` (coefficients `(α, β, γ, δ')`):
`S a = d`, `S b = −qi b`, `S c = −q c`, `S d = a`. -/
def Sq (q qi : R) (x : E2 R) : E2 R := ⟨x.d, -qi * x.b, -q * x.c, x.a⟩

/-- At `q = qi = 1` the antipode is quaternion conjugation. -/
theorem Sq_one (x : E2 R) : Sq 1 1 x = E2.adj x := by
  obtain ⟨a, b, c, d⟩ := x; simp [Sq, E2.adj]

/-- `S² = diag(1, qi², q², 1)`: involutive on the charged directions only at `q² = 1`. -/
theorem Sq_sq (q qi : R) (x : E2 R) :
    Sq q qi (Sq q qi x) = ⟨x.a, qi ^ 2 * x.b, q ^ 2 * x.c, x.d⟩ := by
  obtain ⟨a, b, c, d⟩ := x; simp only [Sq, E2.mk.injEq]
  refine ⟨trivial, by ring, by ring, trivial⟩

/-- Neutral (Cartan) plane: trace `a + d` fixed (Higgs `h`), `a − d` negated (`G⁰`, eaten by
`Z`), at every `q`. -/
theorem Sq_neutral (q qi u v : R) :
    Sq q qi ⟨u, 0, 0, u⟩ = ⟨u, 0, 0, u⟩ ∧ Sq q qi ⟨v, 0, 0, -v⟩ = ⟨-v, 0, 0, v⟩ := by
  simp [Sq]

/-- Charged plane: eigenvalues `−qi` on `b` and `−q` on `c`; bar (`q ↔ qi`) swaps them. -/
theorem Sq_charged (q qi β γ : R) :
    Sq q qi ⟨0, β, 0, 0⟩ = ⟨0, -qi * β, 0, 0⟩ ∧ Sq q qi ⟨0, 0, γ, 0⟩ = ⟨0, 0, -q * γ, 0⟩ := by
  simp [Sq]

/-- On the charged direction `b`, `S` acts by `−qi`: it is `+1` there iff `(1 + qi) β = 0` and
`−1` there iff `(1 − qi) β = 0`. So for `q ≠ ±1` (no zero divisors, `β ≠ 0`) the charged
Goldstones lie in neither `±1` eigenspace. -/
theorem Sq_charged_not_pm (qi β : R) :
    (-qi * β = β ↔ (1 + qi) * β = 0) ∧ (-qi * β = -β ↔ (1 - qi) * β = 0) := by
  refine ⟨⟨fun h => by linear_combination -h, fun h => by linear_combination -h⟩,
    ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩⟩

end Antipode

/-! ## §5 Ring-first statements of cited results (split form `End(R²)` in place of `ℍ`)

`ℍ ⊗ ℂ ≅ M₂(ℂ)`; over a commutative ring the split form `E2 R` carries the same identities with
quaternion conjugation = `adj` and unit quaternions = `det g = 1`. These are statements *in the
spirit of* the cited papers, proved here; they are not transcriptions of the papers' equations. -/

section Cited

variable {R : Type*} [CommRing R]

open E2

/-- Furey–Hughes 2022 (arXiv:2210.10126, eq. (25), read): `δh = r L h − r' R h`. Group form:
`h ↦ g h (adj k)`; the diagonal `g = k` (custodial) fixes the real part `tr h` when `det g = 1`
(`custodial_trace`). Lie form: the trace of a commutator vanishes, so the diagonal
infinitesimal action `h ↦ [r, h]` kills the real part and preserves the imaginary part. -/
theorem tr_commutator (r h : E2 R) : tr (add (mul r h) (neg (mul h r))) = 0 := by
  obtain ⟨a, b, c, d⟩ := r; obtain ⟨p, u, v, w⟩ := h
  simp only [tr, add, neg, mul]; ring

/-- Furey–Hughes 2024 (arXiv:2409.17948, §2.2, read): the triality scalar
`⟨Ψ₊† V Ψ₋⟩` is `tri(ℍ)`-invariant. Group form, split real: with
`Ψ₊ ↦ g Ψ₊ (adj s)`, `V ↦ g V (adj k)`, `Ψ₋ ↦ k Ψ₋ (adj s)` and `det g = det k = det s = 1`,
`tr (adj Ψ₊ · V · Ψ₋)` is invariant (three commuting `SL₂`'s, `= su(2)_L ⊕ su(2)_R ⊕ su(2)_spin`
in the compact form). -/
theorem triality_scalar_invariant (g k s P V M : E2 R)
    (hg : det g = 1) (hk : det k = 1) (hs : det s = 1) :
    tr (mul (mul (adj (mul (mul g P) (adj s))) (mul (mul g V) (adj k))) (mul (mul k M) (adj s))) =
      tr (mul (mul (adj P) V) M) := by
  obtain ⟨g1, g2, g3, g4⟩ := g; obtain ⟨k1, k2, k3, k4⟩ := k; obtain ⟨s1, s2, s3, s4⟩ := s
  obtain ⟨p1, p2, p3, p4⟩ := P; obtain ⟨v1, v2, v3, v4⟩ := V; obtain ⟨m1, m2, m3, m4⟩ := M
  simp only [det] at hg hk hs
  simp only [tr, mul, adj]
  linear_combination
    (k1 * k4 - k2 * k3) * (s1 * s4 - s2 * s3) *
      ((p4 * v1 - p2 * v3) * m1 + (p4 * v2 - p2 * v4) * m3 + (-p3 * v1 + p1 * v3) * m2 +
        (-p3 * v2 + p1 * v4) * m4) * hg
    + (s1 * s4 - s2 * s3) *
      ((p4 * v1 - p2 * v3) * m1 + (p4 * v2 - p2 * v4) * m3 + (-p3 * v1 + p1 * v3) * m2 +
        (-p3 * v2 + p1 * v4) * m4) * hk
    + ((p4 * v1 - p2 * v3) * m1 + (p4 * v2 - p2 * v4) * m3 + (-p3 * v1 + p1 * v3) * m2 +
        (-p3 * v2 + p1 * v4) * m4) * hs

/-- Furey 2026 (arXiv:2607.18450, §EWSB, read): the post-Higgs idempotents
`P_{H1,2} = ½(1 ∓ L_{ε₃} R_{ε₃})`. Split form: with `Z = diag(1, −1)`, `x ↦ Z x Z` is `+1` on
the Cartan plane `{a, d}` (Higgs `h` and `G⁰`) and `−1` on the charged plane `{b, c}`
(`G^±`). (In the compact form `ε₃ = iZ`, so `L_{ε₃}R_{ε₃} = −(Z · Z)`, and `P_{H1}` is the
Cartan projector.) -/
theorem cartan_split (x : E2 R) :
    mul (mul (⟨1, 0, 0, -1⟩ : E2 R) x) ⟨1, 0, 0, -1⟩ = ⟨x.a, -x.b, -x.c, x.d⟩ := by
  obtain ⟨a, b, c, d⟩ := x
  simp only [mul, E2.mk.injEq]; refine ⟨by ring, by ring, by ring, by ring⟩

end Cited

end QOU.PreTranscription.T2N12BidoubletConjugation

open QOU.PreTranscription.T2N12BidoubletConjugation in
#print axioms adj_Phi_eq_neg_flip
open QOU.PreTranscription.T2N12BidoubletConjugation in
#print axioms E2.custodial_commutes
open QOU.PreTranscription.T2N12BidoubletConjugation in
#print axioms singlet_part_bar
open QOU.PreTranscription.T2N12BidoubletConjugation in
#print axioms Sq_charged_not_pm
open QOU.PreTranscription.T2N12BidoubletConjugation in
#print axioms E2.adj_fixed_scalar
open QOU.PreTranscription.T2N12BidoubletConjugation in
#print axioms J_channels
open QOU.PreTranscription.T2N12BidoubletConjugation in
#print axioms J_bar_fixed
open QOU.PreTranscription.T2N12BidoubletConjugation in
#print axioms Sq_sq
open QOU.PreTranscription.T2N12BidoubletConjugation in
#print axioms Phi_sym_traceless
open QOU.PreTranscription.T2N12BidoubletConjugation in
#print axioms triality_scalar_invariant
open QOU.PreTranscription.T2N12BidoubletConjugation in
#print axioms cartan_split
open QOU.PreTranscription.T2N12BidoubletConjugation in
#print axioms tr_commutator
