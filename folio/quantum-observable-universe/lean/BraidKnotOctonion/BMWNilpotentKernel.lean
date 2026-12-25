import BraidKnotOctonion.BMWClosure
import BraidKnotOctonion.KohnoBCDIntertwiner

/-!
# The kernel of a BMW representation with a perfect closure pairing

Let `θ` and `ρ` be two representations of the BMW algebra over any commutative ring `K`. Closing
all strands of a product `x y` on the first `k + 1` strands gives a scalar, the same one for `θ`
and `ρ`. If the closure pairing on the image of `θ` is perfect, then an element that `ρ` kills has
all closures equal to zero, and `θ` kills it as well (`ker_le_of_gram`).

In contrast to `BMWPositivity`, no order on `K` is used. The coefficients may contain nilpotents:
the hypothesis on spanning elements passes from the quotient by Nakayama's lemma for a nilpotent
element (`span_of_nilpotent`).
-/

namespace QOU.KohnoBCD.BMWNilpotent

variable {K : Type*} [CommRing K] {m : ℕ} {z r r' δ : K}

/-- The closure of an element on the first `k + 1` strands is a scalar. -/
theorem exists_closure {k : ℕ} (hk : 2 * k < m) {x : BMW m z r r' δ}
    (hx : x ∈ tower K BMW.T BMW.E k) :
    ∃ s : K, closeL BMW.E k * x * closeR BMW.E k = s • cups (BMW.E : Fin m → BMW m z r r' δ) k :=
  (BMW.isBMWRep (K := K) (m := m) (z := z) (r := r) (r' := r') (δ := δ)).exists_close hk hx

variable {A A' : Type*} [Ring A] [Algebra K A] [Ring A'] [Algebra K A'] {ι κ : Type*}
  [Fintype ι]

/-- **An element that `ρ` kills is killed by `θ`**, if the closure pairing of `θ` has a unit Gram
operator on elements `w_i`, `w'_j` such that the `θ(w_i)` span the image of `θ`.

`g` are the closures of the products `w_i w'_j`, and the last hypothesis says that a row vector
with `a g = 0` vanishes. -/
theorem ker_le_of_gram {k : ℕ} (hk : 2 * k < m) (θ : BMW m z r r' δ →ₐ[K] A)
    (ρ : BMW m z r r' δ →ₐ[K] A')
    (hθ : ∀ s : K, s • cups (fun i => θ (BMW.E i)) k = 0 → s = 0)
    (hρ : ∀ s : K, s • cups (fun i => ρ (BMW.E i)) k = 0 → s = 0)
    {w : ι → BMW m z r r' δ} {w' : κ → BMW m z r r' δ}
    (hw' : ∀ j, w' j ∈ tower K BMW.T BMW.E k)
    (hspan : ∀ x ∈ tower K BMW.T BMW.E k, θ x ∈ Submodule.span K (Set.range fun i => θ (w i)))
    {g : ι → κ → K}
    (hg : ∀ i j, closeL (fun i => θ (BMW.E i)) k * (θ (w i) * θ (w' j)) *
      closeR (fun i => θ (BMW.E i)) k = g i j • cups (fun i => θ (BMW.E i)) k)
    (hinj : ∀ a : ι → K, (∀ j, ∑ i, a i * g i j = 0) → a = 0)
    {x : BMW m z r r' δ} (hx : x ∈ tower K BMW.T BMW.E k) (h : ρ x = 0) : θ x = 0 := by
  have close0 (j : κ) : closeL (fun i => θ (BMW.E i)) k * (θ x * θ (w' j)) *
      closeR (fun i => θ (BMW.E i)) k = 0 := by
    obtain ⟨s, hs⟩ := exists_closure hk (mul_mem hx (hw' j))
    have hs0 : s = 0 := hρ s (by
      have := congrArg ρ hs
      rwa [map_mul, map_mul, map_mul, h, zero_mul, mul_zero, zero_mul, map_smul, map_cups ρ,
        eq_comm] at this)
    rw [← map_closeL θ, ← map_closeR θ, ← map_mul, ← map_mul, ← map_mul, hs, hs0, zero_smul,
      map_zero]
  obtain ⟨a, ha⟩ := (Submodule.mem_span_range_iff_exists_fun K).mp (hspan x hx)
  have ha0 : a = 0 := hinj a fun j => hθ _ (by
    rw [Finset.sum_smul, ← close0 j, ← ha, Finset.sum_mul, Finset.mul_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [mul_smul, ← hg, smul_mul_assoc, mul_smul_comm, smul_mul_assoc])
  rw [← ha, ha0]
  simp only [Pi.zero_apply, zero_smul, Finset.sum_const_zero]

/-- Nakayama's lemma for a nilpotent element: a finite family that spans `M` modulo `c M` spans
`M`. No finiteness of `M` is needed. -/
theorem span_of_nilpotent {M : Type*} [AddCommGroup M] [Module K M] {c : K} (hc : IsNilpotent c)
    {S P : Submodule K M} (h : ∀ x ∈ P, ∃ s ∈ S, ∃ y ∈ P, x = s + c • y) : P ≤ S := by
  obtain ⟨n, hn⟩ := hc
  have key : ∀ j, ∀ x ∈ P, ∃ s ∈ S, ∃ y ∈ P, x = s + c ^ j • y := by
    intro j
    induction j with
    | zero => exact fun x hx => ⟨0, S.zero_mem, x, hx, by rw [pow_zero, one_smul, zero_add]⟩
    | succ j ih =>
      intro x hx
      obtain ⟨s, hs, y, hy, rfl⟩ := ih x hx
      obtain ⟨s', hs', y', hy', rfl⟩ := h y hy
      exact ⟨s + c ^ j • s', S.add_mem hs (S.smul_mem _ hs'), y', hy', by
        rw [smul_add, smul_smul, ← pow_succ, add_assoc]⟩
  intro x hx
  obtain ⟨s, hs, y, -, rfl⟩ := key n x hx
  rwa [hn, zero_smul, add_zero]

end QOU.KohnoBCD.BMWNilpotent
