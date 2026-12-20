import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Module

/-!
# Pieri link over the Temperley–Lieb category algebra (Conditional, no instance)

The flat statement `PieriLink` (`T2TLFusionPieri`) asks one tower algebra to hold both
`x k * y k = c k • (p k - p (k+1))` and `y k * x k = c k • pm k`.  In a finite-dimensional
algebra this cannot hold with `pm 1 = 1` and `p 1 - p 2` a proper idempotent: `y x = c`
makes `y` invertible, while `x y = c · (proper idempotent)`.  The statement is about the
*category*: `x`, `y` are cup and cap *between different objects*.

Here the category algebra `A = ⊕ TL(m, n)` is a ring `A` with orthogonal local units
`u n = id_n`.  A morphism `a : m → n` is an element with `u n * a * u m = a` (composition
is the product, zero when not composable).  Objects are numbers of strands.

* `m j` is the Jones–Wenzl projector `P_j`, an endomorphism of object `j`;
* `a j` is `P_j` with one extra strand, an endomorphism of object `j + 1`;
* `x n : n → n + 2` is the cup, `y n : n + 2 → n` the cap.

`PieriLinkCat` is the Wenzl partial-trace identity at level `n`:
`y n ∘ x n = c n · P_n` in `End(n)` and `x n ∘ y n = c n · (P_{n+1} ⊗ 1 − P_{n+2})` in `End(n+2)`.
Both sides now live in different endomorphism rings, so no invertibility contradiction.

Hypotheses, not proved: rigidity, generic `q`, semisimplicity, the Wenzl identity itself.
No instance is supplied; no measured value enters.  Tier T2 (Ring, Algebra).
-/

namespace QOU.PreTranscription

section CatAlg

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- `f` is a morphism from object `i` to object `j` of the category algebra with
local units `u`. -/
def IsMor (u : ℕ → A) (i j : ℕ) (f : A) : Prop := u j * f * u i = f

/-- Orthogonal local units. -/
class LocalUnits (u : ℕ → A) : Prop where
  idem : ∀ i, u i * u i = u i
  orth : ∀ i j, i ≠ j → u i * u j = 0

/-- Conditional hypothesis (no instance): Pieri link over the category algebra. -/
class PieriLinkCat (u m a x y : ℕ → A) (c : ℕ → K) : Prop where
  unit_c : ∀ n, IsUnit (c n)
  m_end : ∀ n, IsMor u n n (m n)
  a_end : ∀ n, IsMor u (n + 1) (n + 1) (a n)
  x_mor : ∀ n, IsMor u n (n + 2) (x n)
  y_mor : ∀ n, IsMor u (n + 2) n (y n)
  xy : ∀ n, x n * y n = c n • (a (n + 1) - m (n + 2))
  yx : ∀ n, y n * x n = c n • m n

variable {u m a x y : ℕ → A} {c : ℕ → K}

/-- Murray–von Neumann equivalence of `a (n+1) - m (n+2)` and `m n`. -/
theorem pieriCat_mvn [I : PieriLinkCat u m a x y c] (n : ℕ) :
    ∃ x' : A, x' * y n = a (n + 1) - m (n + 2) ∧ y n * x' = m n := by
  obtain ⟨v, hv⟩ := I.unit_c n
  refine ⟨((v⁻¹ : Kˣ) : K) • x n, ?_, ?_⟩
  · rw [smul_mul_assoc, I.xy n, ← hv, smul_smul, Units.inv_mul, one_smul]
  · rw [mul_smul_comm, I.yx n, ← hv, smul_smul, Units.inv_mul, one_smul]

/-- Dimension recursion over the category algebra, for any cyclic additive trace. -/
theorem trace_pieriCat {M : Type*} [AddCommGroup M] (τ : A →+ M)
    (hτ : ∀ s t, τ (s * t) = τ (t * s)) [PieriLinkCat u m a x y c] (n : ℕ) :
    τ (m (n + 2)) = τ (a (n + 1)) - τ (m n) := by
  obtain ⟨x', h1, h2⟩ := pieriCat_mvn (u := u) (m := m) (a := a) (x := x) (y := y) (c := c) n
  have h : τ (a (n + 1) - m (n + 2)) = τ (m n) := by
    rw [← h1, ← h2]; exact hτ _ _
  rw [map_sub] at h
  rw [← h]; abel

/-- Loop relation `e² = [2] e` for `e = q·u − σ` in `End(object)` with local unit `u`. -/
theorem hecke_loop_cat (q qi : K) (e σ : A) (he : e * e = e)
    (hl : e * σ = σ) (hr : σ * e = σ) (hq : q * qi = 1)
    (hσ : σ * σ = (q - qi) • σ + e) :
    (q • e - σ) * (q • e - σ) = (q + qi) • (q • e - σ) := by
  have h1 : (q • e) * (q • e) = (q * q) • e := by
    rw [smul_mul_smul_comm, he]
  have h2 : (q • e) * σ = q • σ := by rw [smul_mul_assoc, hl]
  have h3 : σ * (q • e) = q • σ := by rw [mul_smul_comm, hr]
  have hqq : qi * q = 1 := by rw [mul_comm]; exact hq
  rw [mul_sub, sub_mul, sub_mul, h1, h2, h3, hσ]
  have h5 : (q + qi) • (q • e - σ) = (q * q + qi * q) • e - (q + qi) • σ := by
    rw [smul_sub, smul_smul, add_mul, add_smul]
  rw [h5, hqq]
  module

/-- Rigid generator package over the category algebra: Hecke relation for a crossing
`σ n ∈ End(n)` (with unit `u n`) plus the Pieri link. -/
class TLRigidCat (u m a x y σ : ℕ → A) (c : ℕ → K) (q qi : K) : Prop
    extends PieriLinkCat u m a x y c where
  units : LocalUnits u
  inv : q * qi = 1
  σ_end : ∀ n, IsMor u n n (σ n)
  hecke : ∀ n, σ n * σ n = (q - qi) • σ n + u n

/-- Loop relation at every object. -/
theorem TLRigidCat.loop {q qi : K} {σ : ℕ → A} [h : TLRigidCat u m a x y σ c q qi] (n : ℕ) :
    (q • u n - σ n) * (q • u n - σ n) = (q + qi) • (q • u n - σ n) := by
  have hu := h.units.idem n
  have hs := h.σ_end n
  unfold IsMor at hs
  refine hecke_loop_cat q qi (u n) (σ n) hu ?_ ?_ h.inv (h.hecke n)
  · calc u n * σ n = u n * (u n * σ n * u n) := by rw [hs]
      _ = (u n * u n) * σ n * u n := by simp only [mul_assoc]
      _ = σ n := by rw [hu, hs]
  · calc σ n * u n = (u n * σ n * u n) * u n := by rw [hs]
      _ = u n * σ n * (u n * u n) := by simp only [mul_assoc]
      _ = σ n := by rw [hu, hs]

end CatAlg
end QOU.PreTranscription
#print axioms QOU.PreTranscription.trace_pieriCat
#print axioms QOU.PreTranscription.TLRigidCat.loop
