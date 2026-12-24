import QOU.MassTheory.MTower.CableCut

/-!
# Colour `k`: the `q`-symmetriser of a cable on a generic braided tower

Pure algebra over a commutative ring; no measured value; no division. Issue #12724; closes gap 1
of `docs/audits/2026-12-07-mass-tower-cable-cut-and-exact-renewal.md`. Owner, 2026-12-07:
"Keep closing gaps."

`CableCut.cable_cut` cuts a trace through a cable carrying any `P` that absorbs the cable
algebra; `two_symmetriser_absorbs` gives such a `P` at colour 2. Here the unnormalised
`q`-symmetriser of a cable of any colour is built on a **generic** braided Markov tower and shown
to absorb every cable generator as `q`.

No `T_w` basis is used. The symmetriser is defined by the coset factorisation
`W = W_J · D^J` for the upper parabolic `J`, with minimal coset representatives
`s_b s_{b+1} ⋯ s_{b+j−1}`:

* `asc b j = g_b · g_{b+1} ⋯ g_{b+j−1}`,
* `Sym b 0 = 1`, `Sym b (k+1) = Sym (b+1) k · Σ_{j ≤ k+1} q^j · asc b j`.

In `H_n(q)` this is `Σ_w q^{ℓ(w)} T_w` over the parabolic `S_{k+1}` on the generators
`b, …, b+k−1`. The proof uses only the tower's quadratic, far-commutation and braid relations, with
`q h + 1 = q²` (Hecke: `h = q − q⁻¹`).

**Results.**

* `sym_mul_g`: `Sym b k · g_i = q · Sym b k` for `b ≤ i < b + k`.
* `sym_mul_ginv`: `Sym b k · g_i⁻¹ = (q − h) · Sym b k`.
* `sym_absorbs`: `Sym b k` absorbs the whole cable algebra `shiftedUpTo T b (b + k − 1)`.
* **`colour_cable_cut`**: `tr(a P b) · tr(P) = tr(a P) · tr(P b)` with `P = Sym b (k+1)`, any `k`.
* **`colour_cable_chain`**: the chain glued along colour-`k` cables factorises.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CableSymmetriser

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.OcneanuExpectationLadder
  QOU.MassTheory.MTower.CableCut Finset

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A)

/-- The minimal coset representative `g_b g_{b+1} ⋯ g_{b+j−1}`. -/
def asc (b : ℕ) : ℕ → A
  | 0 => 1
  | j + 1 => asc b j * T.g (b + j)

/-- The coset sum `Σ_{j ≤ k} q^j · asc b j`. -/
def cosetSum (q : R) (b k : ℕ) : A := ∑ j ∈ range (k + 1), q ^ j • asc T b j

/-- The unnormalised `q`-symmetriser on the `k` cable generators `b, …, b + k − 1`. -/
def Sym (q : R) : ℕ → ℕ → A
  | _, 0 => 1
  | b, k + 1 => Sym q (b + 1) k * cosetSum T q b (k + 1)

variable {T}

/-- Far generators commute past a coset representative. -/
theorem asc_far [hbt : BraidedTower T] (b : ℕ) :
    ∀ j i, b + j < i → asc T b j * T.g i = T.g i * asc T b j
  | 0, i, _ => by simp [asc]
  | j + 1, i, h => by
    show asc T b j * T.g (b + j) * T.g i = T.g i * (asc T b j * T.g (b + j))
    rw [mul_assoc, ← hbt.far i (b + j) (by omega), ← mul_assoc, asc_far b j i (by omega),
      mul_assoc]

/-- Below its top letter a coset representative shifts a generator up by one (braid relation). -/
theorem asc_shift [hbt : BraidedTower T] (b : ℕ) :
    ∀ j i, b ≤ i → i + 1 < b + j → asc T b j * T.g i = T.g (i + 1) * asc T b j
  | 0, i, _, h => by omega
  | j + 1, i, hb, h => by
    show asc T b j * T.g (b + j) * T.g i = T.g (i + 1) * (asc T b j * T.g (b + j))
    rcases Nat.lt_or_ge (i + 1) (b + j) with hlt | hge
    · rw [mul_assoc, hbt.far (b + j) i (by omega), ← mul_assoc, asc_shift b j i hb hlt,
        mul_assoc]
    · -- `i = b + j − 1`, so `j = j' + 1` and `asc b j = asc b j' · g i`.
      obtain ⟨j', rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
      have hi : i = b + j' := by omega
      subst hi
      show asc T b j' * T.g (b + j') * T.g (b + j' + 1) * T.g (b + j')
        = T.g (b + j' + 1) * (asc T b j' * T.g (b + j') * T.g (b + j' + 1))
      have hbr := hbt.braid (b + j')
      have hf := asc_far (T := T) b j' (b + j' + 1) (by omega)
      calc asc T b j' * T.g (b + j') * T.g (b + j' + 1) * T.g (b + j')
          = asc T b j' * (T.g (b + j') * T.g (b + j' + 1) * T.g (b + j')) := by
            simp only [mul_assoc]
        _ = asc T b j' * (T.g (b + j' + 1) * T.g (b + j') * T.g (b + j' + 1)) := by rw [hbr]
        _ = (asc T b j' * T.g (b + j' + 1)) * T.g (b + j') * T.g (b + j' + 1) := by
            simp only [mul_assoc]
        _ = T.g (b + j' + 1) * (asc T b j' * T.g (b + j') * T.g (b + j' + 1)) := by
            rw [hf]; simp only [mul_assoc]

/-- A coset representative lies in the cable window. -/
theorem asc_mem (b : ℕ) : ∀ j L, b + j ≤ L + 1 → asc T b j ∈ shiftedUpTo T b L
  | 0, _, _ => (shiftedUpTo T b _).one_mem
  | j + 1, L, h => (shiftedUpTo T b L).mul_mem (asc_mem b j L (by omega))
      (Algebra.subset_adjoin ⟨b + j, by omega, by omega, Or.inl rfl⟩)

/-- The symmetriser lies in its cable window. -/
theorem sym_mem (q : R) : ∀ k b L, b + k ≤ L + 1 → Sym T q b k ∈ shiftedUpTo T b L
  | 0, b, L, _ => (shiftedUpTo T b L).one_mem
  | k + 1, b, L, h => by
    refine (shiftedUpTo T b L).mul_mem
      (window_mono (Nat.le_succ b) le_rfl (sym_mem q k (b + 1) L (by omega))) ?_
    unfold cosetSum
    exact Subalgebra.sum_mem _ fun j hj =>
      Subalgebra.smul_mem _ (asc_mem b j L (by have := mem_range.1 hj; omega)) _

/-- **The coset sum absorbs the new generator, up to the shift.** With `i = b + p`, `p ≤ k`:
`cosetSum (k+1) · g_i = q · cosetSum (k+1) + (stuff that `Sym (b+1) k` absorbs)`. The precise
statement used: for each `j`, the term `asc j · g_i` is either `g_{i'} · asc j` with a shifted
generator of the upper cable, or one of the two neighbouring coset terms. -/
theorem sym_mul_g [hbt : BraidedTower T] (q h : R) (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
    (hqh : q * h + 1 = q * q) :
    ∀ k b i, b ≤ i → i < b + k → Sym T q b k * T.g i = q • Sym T q b k
  | 0, b, i, h1, h2 => by omega
  | k + 1, b, i, h1, h2 => by
    obtain ⟨p, rfl⟩ : ∃ p, i = b + p := ⟨i - b, by omega⟩
    have hp : p ≤ k := by omega
    have ih := sym_mul_g q h hq hqh k (b + 1)
    set S := Sym T q (b + 1) k with hS
    show S * cosetSum T q b (k + 1) * T.g (b + p) = q • (S * cosetSum T q b (k + 1))
    -- Each coset term, multiplied by `g_{b+p}` and absorbed by `S`.
    have term : ∀ j ∈ range (k + 2), S * (q ^ j • asc T b j) * T.g (b + p) =
        if j < p then q • (S * (q ^ j • asc T b j))
        else if j = p then S * (q ^ p • asc T b (p + 1))
        else if j = p + 1 then S * (q ^ (p + 1) • (h • asc T b (p + 1) + asc T b p))
        else q • (S * (q ^ j • asc T b j)) := by
      intro j hj
      simp only [mem_range] at hj
      rw [mul_smul_comm, smul_mul_assoc, mul_assoc]
      split_ifs with h3 h4 h5
      · -- far: `g_{b+p}` passes, then `S` absorbs it (`b + 1 ≤ b + p` since `p > j ≥ 0`).
        rw [asc_far b j (b + p) (by omega), ← mul_assoc, ih (b + p) (by omega) (by omega),
          smul_mul_assoc]
        exact smul_comm _ _ _
      · subst h4; rw [mul_smul_comm]; rfl
      · subst h5
        have e : asc T b (p + 1) * T.g (b + p) = h • asc T b (p + 1) + asc T b p := by
          show asc T b p * T.g (b + p) * T.g (b + p) = _
          rw [mul_assoc, hq, mul_add, mul_one, mul_smul_comm]; rfl
        rw [e, mul_smul_comm]
      · -- below the top letter: shift to `g_{b+p+1}`, which `S` absorbs.
        rw [asc_shift b j (b + p) (by omega) (by omega), ← mul_assoc,
          ih (b + p + 1) (by omega) (by omega), smul_mul_assoc]
        exact smul_comm _ _ _
    unfold cosetSum
    rw [mul_sum, sum_mul, smul_sum, sum_congr rfl term]
    -- Split off the two coset indices `p` and `p + 1`.
    have hpr : p ∈ range (k + 2) := by simp; omega
    have hpr1 : p + 1 ∈ range (k + 2) := by simp; omega
    rw [← add_sum_erase _ _ hpr, ← add_sum_erase _ _ ((mem_erase).2 ⟨by omega, hpr1⟩),
      ← add_sum_erase _ _ hpr, ← add_sum_erase _ _ ((mem_erase).2 ⟨by omega, hpr1⟩)]
    simp only [lt_irrefl, if_false, if_true, show ¬ p + 1 < p by omega,
      show p + 1 ≠ p by omega]
    have rest : ∑ x ∈ ((range (k + 2)).erase p).erase (p + 1),
        (if x < p then q • (S * (q ^ x • asc T b x))
          else if x = p then S * (q ^ p • asc T b (p + 1))
          else if x = p + 1 then S * (q ^ (p + 1) • (h • asc T b (p + 1) + asc T b p))
          else q • (S * (q ^ x • asc T b x)))
        = ∑ x ∈ ((range (k + 2)).erase p).erase (p + 1), q • (S * (q ^ x • asc T b x)) := by
      refine sum_congr rfl fun x hx => ?_
      have hx1 := ne_of_mem_erase hx
      have hx2 := ne_of_mem_erase (mem_of_mem_erase hx)
      by_cases hxp : x < p
      · simp [hxp]
      · simp [hxp, hx1, hx2]
    rw [rest]
    -- the two neighbouring terms recombine: `q^p + h q^{p+1} = q^{p+2}`.
    have hc : q ^ p + q ^ (p + 1) * h = q * q ^ (p + 1) := by
      have : q ^ (p + 1) * h = q ^ p * (q * h) := by ring
      rw [this]
      calc q ^ p + q ^ p * (q * h) = q ^ p * (q * h + 1) := by ring
        _ = q * q ^ (p + 1) := by rw [hqh]; ring
    have key : S * (q ^ p • asc T b (p + 1)) +
        S * (q ^ (p + 1) • (h • asc T b (p + 1) + asc T b p))
        = q • (S * (q ^ p • asc T b p)) + q • (S * (q ^ (p + 1) • asc T b (p + 1))) := by
      simp only [smul_add, mul_add, mul_smul_comm, smul_smul]
      rw [← hc]
      module
    rw [← add_assoc, ← add_assoc, key]

/-- The inverse generators are absorbed as `q − h` (Hecke: `q⁻¹`). -/
theorem sym_mul_ginv [BraidedTower T] (q h : R) (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
    (hqh : q * h + 1 = q * q) (k b i : ℕ) (h1 : b ≤ i) (h2 : i < b + k) :
    Sym T q b k * T.ginv i = (q - h) • Sym T q b k := by
  rw [T.gen_inv_eq_of_quadratic i h (hq i), mul_sub, sym_mul_g q h hq hqh k b i h1 h2,
    mul_smul_comm, mul_one, sub_smul]

/-- **Absorption of the whole cable algebra** by the colour-`(k+1)` symmetriser. -/
theorem sym_absorbs [BraidedTower T] (q h : R) (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
    (hqh : q * h + 1 = q * q) (b k : ℕ) :
    ∀ y ∈ shiftedUpTo T b (b + k), ∃ μ : R, Sym T q b (k + 1) * y = μ • Sym T q b (k + 1) :=
  absorbs_of_gens _ b (b + k)
    (fun m h1 h2 => ⟨q, sym_mul_g q h hq hqh (k + 1) b m h1 (by omega)⟩)
    (fun m h1 h2 => ⟨q - h, sym_mul_ginv q h hq hqh (k + 1) b m h1 (by omega)⟩)

/-- The symmetriser squares to a scalar multiple of itself (no division: the scalar is not
inverted). -/
theorem sym_mul_self [BraidedTower T] (q h : R) (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
    (hqh : q * h + 1 = q * q) (b k : ℕ) :
    ∃ μ : R, Sym T q b (k + 1) * Sym T q b (k + 1) = μ • Sym T q b (k + 1) :=
  sym_absorbs q h hq hqh b k _ (sym_mem q (k + 1) b (b + k) (by omega))

/-- Colour 2 agrees with `two_symmetriser_absorbs`: `Sym b 1 = 1 + q g_b`. -/
theorem sym_one (q : R) (b : ℕ) : Sym T q b 1 = 1 + q • T.g b := by
  simp [Sym, cosetSum, asc, sum_range_succ]

/-- **The cut through a colour-`(k+2)` cable.** For the symmetriser `P` on the cable generators
`b, …, b + k` (a cable of `k + 2` strands), a left piece `a` in the window `0 … b + k` and a
right piece `c` in the window `b … b + k + j`:
`tr(a P c) · tr(P) = tr(a P) · tr(P c)`. -/
theorem colour_cable_cut [BraidedTower T] (OE : OcneanuExpectation T) (q h : R)
    (hq : ∀ m, T.g m * T.g m = h • T.g m + 1) (hqh : q * h + 1 = q * q) (b k j : ℕ)
    (a : A) (ha : a ∈ shiftedUpTo T 0 (b + k)) (c : A) (hc : c ∈ shiftedUpTo T b (b + k + j)) :
    T.tr (a * Sym T q b (k + 1) * c) * T.tr (Sym T q b (k + 1))
      = T.tr (a * Sym T q b (k + 1)) * T.tr (Sym T q b (k + 1) * c) :=
  cable_cut OE b (b + k) j (by omega) _ (sym_mem q (k + 1) b (b + k) (by omega))
    (sym_absorbs q h hq hqh b k) a ha c hc

/-- **The chain glued along cables of any colours.** Interface `i` is a cable based at `n i`
carrying `Sym (n i) (c i + 1)` (colour `c i + 2`); piece `0` lives in `0 … n 0 + c 0` and
piece `i + 1` in `n i … n (i+1) + c (i+1)`. Then
`tr(Y_m P_m) · Π_{i<m} tr(P_i) = tr(a₀ P₀) · Π_{i<m} tr(P_i a_{i+1} P_{i+1})`. -/
theorem colour_cable_chain [BraidedTower T] (OE : OcneanuExpectation T) (q h : R)
    (hq : ∀ m, T.g m * T.g m = h • T.g m + 1) (hqh : q * h + 1 = q * q)
    (a : ℕ → A) (n c : ℕ → ℕ) (hn : Monotone n) (hL : Monotone fun i => n i + c i)
    (ha0 : a 0 ∈ shiftedUpTo T 0 (n 0 + c 0))
    (ha : ∀ i, a (i + 1) ∈ shiftedUpTo T (n i) (n (i + 1) + c (i + 1))) (m : ℕ) :
    T.tr (cableChain a (fun i => Sym T q (n i) (c i + 1)) m * Sym T q (n m) (c m + 1)) *
        ∏ i ∈ range m, T.tr (Sym T q (n i) (c i + 1))
      = T.tr (a 0 * Sym T q (n 0) (c 0 + 1)) *
        ∏ i ∈ range m, T.tr (Sym T q (n i) (c i + 1) * a (i + 1) *
          Sym T q (n (i + 1)) (c (i + 1) + 1)) :=
  (cable_chain OE a (fun i => Sym T q (n i) (c i + 1)) n (fun i => n i + c i)
    (fun i => by dsimp only; omega) hn hL
    (fun i => sym_mem q (c i + 1) (n i) _ (by dsimp only; omega))
    (fun i => sym_absorbs q h hq hqh (n i) (c i)) ha0 ha m).2

end QOU.MassTheory.MTower.CableSymmetriser
