import Mathlib.Tactic

/-!
# QOU.StandardModel.BaryonNumberSuperselection — the hypothesis behind `Γ_p = 0`

Conjecture carrier for `conj:baryon-number-superselection` (owner, 2026-12-04: "condtional needs
conjecture in a paper and llinked in things like accuracy dashboard... conditonallity should be
clear"; restated modulo `N_g = 3` by the owner's tap, 2026-12-04).

`QOU.StandardModel.proton_groundState_exact_stability` proves that the ground state of an ordered
spectrum has no strictly energy-lowering channel. Reading it as `Γ_p = 0` needs two things the
corpus does not derive: every channel the proton can decay into keeps baryon number modulo `n`,
and the proton is the lowest state with `B ≡ 1 (mod n)`. The paper takes `n = N_g = 3`.

Exact conservation of `B` is not assumed: in the Standard Model the electroweak anomaly
('t Hooft 1976) allows `ΔB = ΔL = N_g`, so only `B` modulo `N_g` is exact. The earlier exact class
(every channel has `B = 1`, the proton lowest with `B = 1`) is the special case where the modular
ground condition is assumed as well; it is kept only in the audit
`docs/audits/2026-12-04-em-mass-conjecture-tests.md`.

The class has no instance. Generic over a linear order.
-/

namespace QOU.StandardModel.BaryonSector

variable {ι R : Type*} [LinearOrder R]

/-- **Conjecture (no instance).** On channels `ι` with energies `E` and baryon numbers `B`, the
proton `p` has `B = 1`, every channel `allowed` from the proton keeps baryon number modulo `n`, and
the proton is the lowest state with `B ≡ 1 (mod n)`. The paper takes `n = 3`. -/
class BaryonNumberModSuperselection (n : ℤ) (B : ι → ℤ) (E : ι → R) (p : ι) (allowed : ι → Prop) :
    Prop where
  proton_baryon : B p = 1
  superselection : ∀ i, allowed i → B i ≡ B p [ZMOD n]
  ground : ∀ i, B i ≡ 1 [ZMOD n] → E p ≤ E i

/-- Exact conservation is the special case: if every allowed channel has `B = B p`, it keeps `B`
modulo every `n`. -/
theorem modSuperselection_of_exact {n : ℤ} {B : ι → ℤ} {E : ι → R} {p : ι} {allowed : ι → Prop}
    (hp : B p = 1) (hexact : ∀ i, allowed i → B i = B p)
    (hground : ∀ i, B i ≡ 1 [ZMOD n] → E p ≤ E i) :
    BaryonNumberModSuperselection n B E p allowed where
  proton_baryon := hp
  superselection i hi := by rw [hexact i hi]
  ground := hground

/-- Under the conjecture no allowed channel lies strictly below the proton. -/
theorem no_open_channel_mod {n : ℤ} {B : ι → ℤ} {E : ι → R} {p : ι} {allowed : ι → Prop}
    [h : BaryonNumberModSuperselection n B E p allowed] (i : ι) (hi : allowed i) :
    ¬ E i < E p := by
  have hB : B i ≡ 1 [ZMOD n] := by
    have := h.superselection i hi
    rw [h.proton_baryon] at this
    exact this
  exact not_lt_of_ge (h.ground i hB)

/-- Under the conjecture the proton's open-channel width `∑_{allowed, E i < E p} γ i` is `0`. -/
theorem proton_width_zero_mod [Fintype ι] {n : ℤ} {B : ι → ℤ} {E : ι → R} {p : ι}
    {allowed : ι → Prop} [DecidablePred allowed] [DecidableRel ((· < ·) : R → R → Prop)]
    {M : Type*} [AddCommMonoid M] [h : BaryonNumberModSuperselection n B E p allowed]
    (γ : ι → M) :
    ∑ i ∈ Finset.univ.filter (fun i => allowed i ∧ E i < E p), γ i = 0 := by
  apply Finset.sum_eq_zero
  intro i hi
  rw [Finset.mem_filter] at hi
  exact absurd hi.2.2 (no_open_channel_mod (h := h) i hi.2.1)

end QOU.StandardModel.BaryonSector
