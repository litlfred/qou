import Mathlib.Tactic
import Mathlib.Data.Fintype.Perm

/-!
# QOU.Interactions.inductiveGBReduction

**Placeholder canonical** for content block
[`prop:inductive-gb-reduction`](../../../quantum-observable-universe/particle-interactions/inductive-gb-reduction.md): *Inductive Gröbner--Shirshov reduction (polynomial scaling)*.

The complexity bound is *named* as a `Prop` over a primitive-data
carrier (pattern C of the vacuity-fix playbook) rather than asserted
via a self-assuming projection; the `lean.ref` URI
`qou:QOU.Interactions.inductiveGBReduction` resolves to it.  An
instance of the proposition is the open complexity claim.

## 2026-12-07 — realigned to the statement

The content block now states the bound `min (6 · 12^(k−1), n!)` on the number
of basis words of `𝒩_{≤k}` under **separation of supports**, and explicitly
does **not** assert the binomial bound `C(A−1, ⌊(A−1)/2⌋)` or the
`O(A²)`/`O(A³)` step counts. The theorem for the statement is
`inductive_gb_reduction_bound` (end of file):

* the `n!` cap is proved: supports are finsets of `S_n`, which has `n!`
  elements (`Fintype.card_perm`);
* the `6 · 12^(k−1)` factor is proved by induction from the per-step count
  `inductive_gb_step_card`: if the support of the next product lies in the
  image of `supp 𝒩_{≤k} × supp C × supp 𝔑_{k+1}` under the word-product map,
  with `|supp C| ≤ 2` and `|supp 𝔑| ≤ 6`, it has at most `12 |supp 𝒩_{≤k}|`
  elements.

The image hypothesis `hstep` is the proof's "products of separated basis
words do not split" step (`T_u T_{s_g} T_v = T_{u s_g v}` when lengths add);
it is taken as a hypothesis, not derived from a Hecke-algebra model here.

The old named `Prop` `inductiveGBReduction` (binomial bound, `A²`, `A³`) is kept
below unchanged so no declaration disappears; it is **not** the statement. -/

namespace QOU.Interactions


/-- Carrier for the `inductiveGBReduction` data — only the
    primitive, non-conclusory fields (pattern C): mass number,
    cumulative normal-form size, and the multiplication / reduction
    step counts.  The three bounds (the manuscript's `≤ binom`,
    `≤ A²`, `≤ A³`) are **not** fields here — they are the named
    proposition `inductiveGBReduction` below, so the claim is
    stated, not self-assumed. -/
class InductiveGBReductionContext where
  /-- Proton number `Z`. -/
  Z : ℕ
  /-- Neutron number `N`. -/
  N : ℕ
  /-- Mass number `A = Z + N`. -/
  A : ℕ
  A_eq : A = Z + N
  /-- NF size at strand count `k` (cumulative inductive reduction). -/
  NF_size : ℕ → ℕ
  /-- Number of multiplications performed by the full inductive
      reduction. -/
  n_multiplications : ℕ
  /-- Number of Hecke reduction steps performed. -/
  n_reduction_steps : ℕ

/-- **Superseded** (the content block no longer asserts this bound; see
`inductive_gb_reduction_bound`). Former proposition statement (from manuscript):

Let $\mathcal{N}_{\leq k}$ denote the Gröbner--Shirshov normal form
of the first $k$ nucleons in $H_k(q)$.  The inductive step*

$$
  \mathcal{N}_{\leq k+1}
  =
  r\!\bigl(
    \mathcal{N}_{\leq k}
    \cdot C(\mathfrak{N}_k, \mathfrak{N}_{k+1}; \sigma_g)
    \cdot \mathfrak{N}_{k+1},\;
    G
  \bigr)
$$

*produces a normal form with at most $\binom{A-1}{\lfloor(A-1)/2\rfloor}$
terms, where $r(\cdot, G)$ is the Gröbner--Shirshov division
algorithm
([nuclear Gröbner reduction](#prop:nuclear-groebner-reduction)).*

*The total computation for $\mathcal{N}(Z, N)$ requires
$O(A^2)$ multiplications and $O(A^3)$ Hecke reduction steps.*

## Proof

At each inductive step, the product
$\mathcal{N}_{\leq k} \cdot C \cdot \mathfrak{N}_{k+1}$ has
at most $|\mathcal{N}_{\leq k}| \times 2 \times 6$ terms
(the crossing $C$ has at most 2 terms, and the nucleon NF has
6 terms).  The Gröbner--Shirshov reduction eliminates all
$\sigma_i^2$ via the Hecke relation and sorts via Yang--Baxter,
producing a normal form of bounded size.

The key identity enabling this is the nuclear Gröbner reduction.

We **name** the resulting bound (pattern C of the vacuity-fix
playbook) as a `Prop` over the context's primitive step-count data,
rather than projecting it from self-assuming `h_*` fields: the
normal form has at most $\binom{A-1}{\lfloor(A-1)/2\rfloor}$ terms,
with $O(A^2)$ multiplications and $O(A^3)$ Hecke reduction steps.
An instance of this proposition is the open complexity claim. -/
-- Ref: [leitner2026] quantum-observable-universe/particle-interactions/inductive-gb-reduction.ts
def inductiveGBReduction [ctx : InductiveGBReductionContext] : Prop :=
    ctx.NF_size ctx.A ≤ Nat.choose (ctx.A - 1) ((ctx.A - 1) / 2) ∧
    ctx.n_multiplications ≤ ctx.A ^ 2 ∧
    ctx.n_reduction_steps ≤ ctx.A ^ 3

/-! ### The statement: `min (6 · 12^(k−1), n!)` under separation of supports -/

/-- **One inductive step.** If the support `S'` of the reduced product
    `r(𝒩_{≤k} · C · 𝔑_{k+1})` lies in the image of
    `supp 𝒩_{≤k} × supp C × supp 𝔑_{k+1}` under the word map `f` (no product
    of separated basis words splits), and `|supp C| ≤ 2`, `|supp 𝔑| ≤ 6`, then
    `|S'| ≤ 12 |supp 𝒩_{≤k}|`. -/
theorem inductive_gb_step_card {W C V : Type*} [DecidableEq W]
    (f : W × C × V → W) (Su S' : Finset W) (Sc : Finset C) (Sv : Finset V)
    (hc : Sc.card ≤ 2) (hv : Sv.card ≤ 6)
    (hstep : S' ⊆ (Su ×ˢ Sc ×ˢ Sv).image f) :
    S'.card ≤ 12 * Su.card := by
  calc S'.card ≤ ((Su ×ˢ Sc ×ˢ Sv).image f).card := Finset.card_le_card hstep
    _ ≤ (Su ×ˢ Sc ×ˢ Sv).card := Finset.card_image_le
    _ = Su.card * (Sc.card * Sv.card) := by
        rw [Finset.card_product, Finset.card_product]
    _ ≤ Su.card * (2 * 6) := Nat.mul_le_mul_left _ (Nat.mul_le_mul hc hv)
    _ = 12 * Su.card := by ring

/-- **Proposition `prop:inductive-gb-reduction`.** Let `supp k ⊆ S_n` be the
    set of basis words `T_w` of the reduced normal form `𝒩_{≤k}`. Suppose
    `|supp 1| ≤ 6` (the first nucleon lives in `H₃(q)`, of dimension `6`) and
    each inductive step multiplies by a crossing with at most `2` terms and a
    nucleon normal form with at most `6` terms whose supports are separated, so
    that the next support lies in the image of the triple product under the
    word map (`hstep`). Then for every `k ≥ 1`
    `|supp k| ≤ min (6 · 12^(k−1)) n!`. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/inductive-gb-reduction-proof.md
theorem inductive_gb_reduction_bound {n : ℕ} {C V : Type*}
    (supp : ℕ → Finset (Equiv.Perm (Fin n))) (f : Equiv.Perm (Fin n) × C × V → Equiv.Perm (Fin n))
    (h1 : (supp 1).card ≤ 6)
    (hstep : ∀ k, 1 ≤ k → ∃ (Sc : Finset C) (Sv : Finset V),
      Sc.card ≤ 2 ∧ Sv.card ≤ 6 ∧ supp (k + 1) ⊆ (supp k ×ˢ Sc ×ˢ Sv).image f) :
    ∀ k, 1 ≤ k → (supp k).card ≤ min (6 * 12 ^ (k - 1)) n.factorial := by
  have hgeom : ∀ k, 1 ≤ k → (supp k).card ≤ 6 * 12 ^ (k - 1) := by
    intro k hk
    induction k, hk using Nat.le_induction with
    | base => simpa using h1
    | succ m hm ih =>
      obtain ⟨Sc, Sv, hc, hv, hs⟩ := hstep m hm
      have := inductive_gb_step_card f (supp m) (supp (m + 1)) Sc Sv hc hv hs
      have hpow : 12 ^ (m + 1 - 1) = 12 * 12 ^ (m - 1) := by
        rw [show m + 1 - 1 = (m - 1) + 1 by omega, pow_succ]; ring
      rw [hpow]
      calc (supp (m + 1)).card ≤ 12 * (supp m).card := this
        _ ≤ 12 * (6 * 12 ^ (m - 1)) := Nat.mul_le_mul_left _ ih
        _ = 6 * (12 * 12 ^ (m - 1)) := by ring
  intro k hk
  refine le_min (hgeom k hk) ?_
  calc (supp k).card ≤ Fintype.card (Equiv.Perm (Fin n)) := Finset.card_le_univ _
    _ = n.factorial := by rw [Fintype.card_perm, Fintype.card_fin]

end QOU.Interactions
