# Which braid fixes the electron's unit? (preregistration T12, 2026-12-04)

Issue #11264, bean `qou-b7w0`. Owner card answer 15:41Z: *"Keep U-1, derive the braid first"*.
Follows T10–T11 in [`2026-12-04-e0-pole-in-decay.md`](2026-12-04-e0-pole-in-decay.md). Committed
before the probe and the Lean file are run. Honesty note: the algebra below was sketched by hand
while writing this file, so the predictions are not blind; what is tested is that they hold exactly.

## The axiom already answers "which braid"

`def:mass-identity` (§Braid classes) defines the mass of a braid class as the framing-corrected form
(1+q²)ⁿ q^{−n−2w(β)} ∫_A ρ(β), constant on conjugation and both stabilisations. So the mass map does
not use a braid; it uses the class (the Hopf link for the electron). The rewrite channel to use is
therefore the one of the class, not of a word. This removes the strand-count dependence of T10.

## Predictions

- **T12a.** (1+q²)ⁿ q^{−n−2w} = [2]ⁿ q^{−2w}, and the class mass is [2]·I(β), with I the invariant of
  T11 (a = q⁻², c = [2]). For the electron, m_e^{ring} = [4]/q³.
- **T12b.** Lifting to the two-variable trace (h, z independent; a² = (z−h)/z), the class mass of the
  Hopf link is [2](a h + a/z), the same for the 2-braid σ₁², the ruled 3-braid, and a 4-braid with a
  negative stabilisation. In convention D the rewrite part is m_rw = [2] a h = (q⁴−1)/q⁴ and the free
  part is m_free = [2] a/z = (q²+1)²/q⁶.
- **T12c.** The rewrite fraction f = m_rw/m = q²(q²−1)/(q⁴+1) = h z/(h z + 1) is a class invariant,
  θ-even, and f = q(q−1)·u with u = q(q+1)/(q⁴+1), u(1) = 1.
- **T12d.** The unit Λ_f = m_e/f (the scale whose rewrite share is m_e: f·Λ_f = m_e) equals E₀/u.
  So E₀ is exactly Λ_f with u set to 1, its first-order truncation at q = 1. Q_β/m_e → −3/4 at both
  q = +1 and q = −1 under Λ_f.

Labels planned: T12a–c Derived (exact algebra; T12c in Lean). T12d: the identity E₀ = Λ_f·u is Derived;
reading Λ_f as *the* electron unit is a Reading (it is U-1's own wording, "the rewritten part weighs
m_e", made braid-independent). No comparison with data is scored. Adopting Λ_f in place of E₀ would
change every E₀ row and is the owner's call.

## Literature

- Ocneanu trace and the HOMFLYPT polynomial: Jones, Ann. of Math. 126 (1987) 335 (two-variable
  invariant from the Hecke-algebra trace; the normalisation a, c used here). Freyd–Yetter–Hoste–
  Lickorish–Millett–Ocneanu, Bull. AMS 12 (1985) 239.
- Alexander 1923, Markov 1936 (braid classes = links), as cited in `def:mass-identity`.
