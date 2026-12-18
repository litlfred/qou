/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Algebra.Group.Units.Defs

/-!
# Adjacent transpositions for the KZ holonomy representation: the group-level part

**Algebraic part, moved out of `QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep`**
(per-theorem strangler, `skills/local/qou-lean-rules.md` §7c, §7e). Every declaration keeps its
old name and namespace; the transcendental module imports this one and keeps the KZ transport,
the key identity `gen_mul_psi` and the representation `kzBraidRep`.

* `adjSwap`, `adjSwap_val`, `adjSwap_inv`, `adjSwap_conj`, `adjSwap_braid`, `adjSwap_comm`,
  `order_of_val`: the adjacent transposition `s_j = (j j+1)` on `m + 1` strands and the braid
  relations it satisfies in `S_{m+1}` (no ring; unchanged).
* `rho_mul_inv`, `isUnit_rho_adjSwap`: for a monoid hom `ρ : S_{m+1} →* M` into **any monoid**
  `M`, `ρ σ ρ σ⁻¹ = 1` and `ρ(s_j)` is a unit (restated from a complete normed `ℂ`-algebra).

No `sorry`, no axiom, no empirical input.
-/

namespace KZHolonomy

variable {m : ℕ}

/-- The adjacent transposition `s_j = (j  j+1)` on `m + 1` strands. -/
def adjSwap (j : Fin m) : Equiv.Perm (Fin (m + 1)) := Equiv.swap j.castSucc j.succ

/-! ### Order conditions on strands -/

/-- Evaluation of an adjacent transposition on values. -/
lemma adjSwap_val (j : Fin m) (x : Fin (m + 1)) :
    ((adjSwap j x : Fin (m + 1)) : ℕ) =
      if (x : ℕ) = j then (j : ℕ) + 1 else if (x : ℕ) = (j : ℕ) + 1 then j else x := by
  unfold adjSwap
  rw [Equiv.swap_apply_def]
  split_ifs with h1 h2 h3 h4 h3 h4 <;> simp_all [Fin.ext_iff]

lemma adjSwap_inv (j : Fin m) : (adjSwap j)⁻¹ = adjSwap j := Equiv.swap_inv _ _

lemma adjSwap_conj (i : Fin m) (a b : Fin (m + 1)) :
    adjSwap i * Equiv.swap a b * adjSwap i = Equiv.swap (adjSwap i a) (adjSwap i b) := by
  rw [Equiv.swap_apply_apply, adjSwap_inv]

lemma adjSwap_braid (i k : Fin m) (hk : (k : ℕ) = i + 1) :
    adjSwap i * adjSwap k * adjSwap i = adjSwap k * adjSwap i * adjSwap k := by
  have hci : ((i.castSucc : Fin (m + 1)) : ℕ) = i := rfl
  have hsi : ((i.succ : Fin (m + 1)) : ℕ) = i + 1 := rfl
  have hck : ((k.castSucc : Fin (m + 1)) : ℕ) = k := rfl
  have hsk : ((k.succ : Fin (m + 1)) : ℕ) = k + 1 := rfl
  have e1 : adjSwap i k.castSucc = i.castSucc := by
    rw [Fin.ext_iff, adjSwap_val]; simp only [hck, hci]; split_ifs <;> omega
  have e2 : adjSwap i k.succ = k.succ := by
    rw [Fin.ext_iff, adjSwap_val]; simp only [hsk]; split_ifs <;> omega
  have e3 : adjSwap k i.castSucc = i.castSucc := by
    rw [Fin.ext_iff, adjSwap_val]; simp only [hci]; split_ifs <;> omega
  have e4 : adjSwap k i.succ = k.succ := by
    rw [Fin.ext_iff, adjSwap_val]; simp only [hsi, hsk]; split_ifs <;> omega
  conv_lhs => rw [show adjSwap k = Equiv.swap k.castSucc k.succ from rfl, adjSwap_conj, e1, e2]
  conv_rhs => rw [show adjSwap i = Equiv.swap i.castSucc i.succ from rfl, adjSwap_conj, e3, e4]

lemma adjSwap_comm (i j : Fin m) (h : (i : ℕ) + 2 ≤ j) :
    adjSwap i * adjSwap j = adjSwap j * adjSwap i := by
  have hci : ((i.castSucc : Fin (m + 1)) : ℕ) = i := rfl
  have hsi : ((i.succ : Fin (m + 1)) : ℕ) = i + 1 := rfl
  have hcj : ((j.castSucc : Fin (m + 1)) : ℕ) = j := rfl
  have hsj : ((j.succ : Fin (m + 1)) : ℕ) = j + 1 := rfl
  have e1 : adjSwap i j.castSucc = j.castSucc := by
    rw [Fin.ext_iff, adjSwap_val]; simp only [hcj]; split_ifs <;> omega
  have e2 : adjSwap i j.succ = j.succ := by
    rw [Fin.ext_iff, adjSwap_val]; simp only [hsj]; split_ifs <;> omega
  have key : adjSwap i * adjSwap j * adjSwap i = adjSwap j := by
    conv_lhs => rw [show adjSwap j = Equiv.swap j.castSucc j.succ from rfl, adjSwap_conj, e1, e2]
    rfl
  calc adjSwap i * adjSwap j = adjSwap i * adjSwap j * adjSwap i * adjSwap i := by
        rw [mul_assoc _ (adjSwap i), show adjSwap i * adjSwap i = 1 from Equiv.swap_mul_self _ _,
          mul_one]
    _ = adjSwap j * adjSwap i := by rw [key]

/-- Order test for `gen_mul_psi`, phrased on values. -/
lemma order_of_val (j : Fin m) (σ : Equiv.Perm (Fin (m + 1)))
    (h : ((σ⁻¹ j.castSucc : Fin (m + 1)) : ℕ) < ((σ⁻¹ j.succ : Fin (m + 1)) : ℕ)) :
    σ⁻¹ j.castSucc < σ⁻¹ j.succ := h

variable {M : Type*} [Monoid M] (ρ : Equiv.Perm (Fin (m + 1)) →* M)

lemma rho_mul_inv (σ : Equiv.Perm (Fin (m + 1))) : ρ σ * ρ σ⁻¹ = 1 := by
  rw [← map_mul, mul_inv_cancel, map_one]

lemma isUnit_rho_adjSwap (j : Fin m) : IsUnit (ρ (adjSwap j)) := by
  have h : ρ (adjSwap j) * ρ (adjSwap j) = 1 := by
    rw [← map_mul, adjSwap, Equiv.swap_mul_self, map_one]
  exact ⟨⟨_, _, h, h⟩, rfl⟩

end KZHolonomy
