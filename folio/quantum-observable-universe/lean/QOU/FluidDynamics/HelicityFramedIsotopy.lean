import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Ring.Defs

/-!
# Categorical helicity under framed isotopy

Block `prop:helicity-conservation` (formerly `conj:`), milestone b9cj; owner
card 2027-01-01 (helicity option 1: cited proposition under "no
reconnection", the q-circulations named as an identification, a small honest
Lean lemma for the invariant).

The categorical helicity of filaments `fs` with mutual-linking contribution
`m` is `∑ Lk_i Γ_q(j_i)² + m`. Under framed isotopy (no reconnection) the
framing numbers `Lk_i`, the intensity levels `j_i` and the mutual linking
numbers are unchanged. `helicity_framed_isotopy_invariant` proves that the
helicity is then unchanged, over any commutative ring. Together with
`QOU.MassTheory.Vol1ExactAlgebraicConjecturesBridge.helicity_classical_moffatt_limit_and_ring_split`
(the Wr + Tw split from
Călugăreanu–White–Fuller, and the `q = 1` limit) this is the algebraic
content of the proposition. That a smooth ideal flow moves its filaments by
framed isotopy, and that the circulation at level `j` is `[j]_q [j+1]_q`, are
inputs (cited, and named as an identification), not proved here.
-/

namespace QOU.FluidDynamics.HelicityFramedIsotopy

variable {R : Type*} [CommRing R]

/-- A framed filament: writhe, twist, framing (self-linking) number and
intensity level. (Same fields as `RingFilament` in
`QOU.MassTheory.Vol1ExactAlgebraicConjecturesBridge`.) -/
structure Filament (R : Type*) where
  Wr : R
  Tw : R
  Lk : R
  level : ℕ

/-- The categorical helicity of a filament list with mutual term `m`, for a
circulation `Γ` depending on the intensity level (the paper's identification
is `Γ j = [j]_q [j+1]_q`; nothing here depends on that choice). -/
def helicity (Γ : ℕ → R) (m : R) (fs : List (Filament R)) : R :=
  (fs.map (fun f => f.Lk * Γ f.level ^ 2)).sum + m

/-- **Invariance under framed isotopy.** If two filament configurations have
the same framing numbers and intensity levels, filament by filament, and the
same mutual term, they have the same categorical helicity. Writhe and twist
may change separately (only their sum `Lk` enters). -/
theorem helicity_framed_isotopy_invariant (Γ : ℕ → R) (m : R)
    (fs gs : List (Filament R))
    (hLk : fs.map (fun f => (f.Lk, f.level)) = gs.map (fun g => (g.Lk, g.level))) :
    helicity Γ m fs = helicity Γ m gs := by
  unfold helicity
  congr 1
  induction fs generalizing gs with
  | nil =>
    cases gs with
    | nil => rfl
    | cons g gs => simp at hLk
  | cons f fs ih =>
    cases gs with
    | nil => simp at hLk
    | cons g gs =>
      simp only [List.map_cons, List.cons.injEq, Prod.mk.injEq] at hLk
      obtain ⟨⟨h1, h2⟩, h3⟩ := hLk
      simp only [List.map_cons, List.sum_cons, h1, h2, ih gs h3]

/-- Along a time-parametrised family that moves by framed isotopy (framing
numbers, levels and mutual term constant in time), the helicity is constant. -/
theorem helicity_conserved (Γ : ℕ → R) {T : Type*}
    (fs : T → List (Filament R)) (m : T → R) (t₀ : T)
    (hLk : ∀ t, (fs t).map (fun f => (f.Lk, f.level))
      = (fs t₀).map (fun f => (f.Lk, f.level)))
    (hm : ∀ t, m t = m t₀) :
    ∀ t, helicity Γ (m t) (fs t) = helicity Γ (m t₀) (fs t₀) := by
  intro t
  rw [hm t]
  exact helicity_framed_isotopy_invariant Γ (m t₀) (fs t) (fs t₀) (hLk t)

/-- Non-vacuity: writhe and twist trade against each other at fixed `Lk`, and
the helicity does not see the trade. -/
example (Γ : ℕ → R) (m : R) :
    helicity Γ m [⟨1, 0, 1, 2⟩] = helicity Γ m [⟨0, 1, 1, 2⟩] :=
  helicity_framed_isotopy_invariant Γ m _ _ rfl

end QOU.FluidDynamics.HelicityFramedIsotopy
