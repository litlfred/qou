# E₀ follow-up: the pole belongs to the decay amplitude (results, 2026-12-04)

Issue #11264. Preregistration: [2026-12-04-e0-pole-in-decay-preregistration.md](2026-12-04-e0-pole-in-decay-preregistration.md)
(committed before the run). Probe: `computations/qbeta/e0_pole_in_decay_probe.py` (sympy exact; mpmath 70 dps).

Owner question (13:17Z): *"Need reason for this. Electron does not interact"*. The electron word σ₀σ₁σ₀
is reduced and τ_e = q³(q⁴+1)/(q²+1)² is regular and non-zero at q = 1, so nothing about the free
electron supplies a factor 1/(q(q−1)).

## Results (all four predictions held)

| Test | Prediction | Result | Label |
|---|---|---|---|
| T4a | ε vanishes to order 1 at q = 1 | order 1; P(1) = −3 | Derived |
| T4b | Q_β/m_e finite at q → 1 | Q_β/m_e = (q+1)P/(q⁵(q²+1)³) → **−3/4** | Derived |
| T4c | only w = (q−1)g, g(1) ≠ 0, gives a finite non-zero limit | yes; ε/(q−1) → −3/4; g = q is not forced | Derived |
| T4d | free-electron unit m_e/τ_e gives Q_β → 0 and a large miss | Q_β/m_e = (q−1)(q+1)P/(q⁷(q²+1)(q⁴+1)) → 0 | Derived |

Comparison at the proton q₀ (comparison only, not an input): CODATA Q_β = 0.78233 MeV.

| unit | Q_β (MeV) | miss |
|---|---|---|
| E₀, order zero | 0.322239 | −58.81 % |
| E₀, tower | 0.325434 | −58.40 % |
| free electron, m_e/τ_e | 0.0569139 | −92.73 % |

g(q₀) that would give an exact match: 0.457196. This number is reported only; choosing it would be a fit.

## Reading

The pole 1/(q−1) in E₀ is not a property of the electron. It cancels the order-1 zero of the weak
flavour amplitude ε at q = 1 (the factor q² − 1), so Q_β has a finite classical limit, |Q_β| → (3/4) m_e.
That is a property of the decay process, consistent with the owner's remark that the electron does not
interact. What remains a choice:

1. **Which classical limit is right**: finite (3/4) m_e, or 0 (free-electron unit). This is a modelling choice.
2. **g(q)** once the pole order is fixed: E₀ uses g = q; nothing in the corpus forces it.

So ruling U-1 (e_E = q(q−1)) splits into a part with a reason (the factor q − 1: keep Q_β finite as
q → 1) and a part without one (the factor g = q).

## T5 (post-hoc): the electron closure supplies a pole of the right order

Owner prompt (13:25Z): *"Electron needs to close braid, three steps?"*. **Post-hoc**: this test was
formed after the T4 numbers were known, so it is a Reading and is not scored.

Closing σ₁σ₂σ₁ under the Markov trace at z = q³/(q²+1) takes three steps: one Hecke rewrite
σ₂² → hσ₂ + 1 (after conjugating to σ₁σ₂²) and two Markov peels, each a factor z. So
τ_e = h z² + z. The open word does not rewrite, but its closure rewrites exactly once.

The rewrite channel h z² = q⁵(q−1)(q+1)/(q²+1)² vanishes to order 1 at q = 1. The candidate unit
m_e/(h z²) is therefore of the form m_e/((q−1)g) with g = q⁵(q+1)/(q²+1)², g(1) = 1/2. This is a
reason, from the electron's own closure, for the factor q − 1. It does not give U-1's g = q.

| unit | Q_β/m_e at q → 1 | Q_β at q₀ (MeV) | miss |
|---|---|---|---|
| E₀ (U-1, g = q) | −3/4 | 0.322239 | −58.81 % |
| m_e/(h z²), closure rewrite channel | −3/2 | 0.501246 | −35.93 % |

Probe: `computations/qbeta/e0_electron_closure_probe.py`. Choosing between these units by their
misses would be a fit; the comparison is reported, not used.

## T6: the (2,1) block of the electron is empty

In the seminormal (2,1) representation of H₃(q), χ_(2,1)(σ₁σ₂σ₁) = 0 exactly (sympy; it is the
longest element, and its 2×2 matrix is traceless for every q). Under convention D, y_(1³) = 0, so
τ_e = y_(3) χ_(3) = q³ · (q⁴+1)/(q²+1)². The electron closure sits entirely in the trivial block, and
its weight y_(3) = (q⁴+1)/(q²+1)² is regular at q = 1 (value 1/2). So the (2,1) block contributes
nothing to τ_e at any q. It cannot supply the pole factor q − 1, U-1's g = q, or the Q_β deficit. The
rewrite channel h z² of T5 is a channel of the Markov peel, not a Wedderburn block. Derived.

## T7–T9 (preregistered, all predictions held)

Preregistration: [2026-12-04-electron-closure-unit-preregistration.md](2026-12-04-electron-closure-unit-preregistration.md),
commit `870c1bbd1`, pushed before the run. Probe: `computations/qbeta/e0_closure_unit_parity_probe.py`
(exact sympy). Lean: `QOU/Observations/E0ParityNoGo.lean` (no `sorry`; axioms propext,
Classical.choice, Quot.sound).

θ is the sign automorphism σᵢ ↦ −σᵢ, q ↦ −q of the Hecke algebra (it keeps σ² = hσ + 1).

| Test | Result | Label |
|---|---|---|
| T7a | tr(w)(−q) = (−1)^ℓ tr(w)(q): the six basis traces of H₃ satisfy it, so every word does (induction on σᵢT_w); 5,461 words of length ≤ 6 checked, 0 failures | Derived |
| T7b | weight of Λ_cl = h z²: odd. Of Λ_free = τ_e: odd. Of E₀ = q(q−1): **neither** | Derived (Lean `u1_weight_not_homogeneous`, `closure_channel_odd`) |
| T7c | Q_β/m_e at q → +1 / −1: E₀ −3/4 / 0; Λ_cl −3/2 / +3/2; Λ_free 0 / 0 | Derived |
| T8a | electron σ₁σ₂σ₁: crossings inter, self, inter. In the conjugate σ₁²σ₂ the rewritten pair σ₁² is two crossings **between the two loops**. The h-channel σ₁σ₂ closes to **one** component: a merger, not a self-reconnection | Derived |
| T8b | 1-channel σ₂ closes to the 2-component unlink (crossing change) | Derived |
| T8c | τ_e(1) = z(1) = 1/2: classically the linked and unlinked pair have the same trace; the linking is carried only by the h-channel | Derived |
| T9a | θ-homogeneous w = (q−1)g forces g(−1) = 0; so g = q is the leftover of no Hecke/Markov quantity | Derived (Lean `parity_simple_zero_forces_zero_at_neg_one`, `u1_leftover_not_from_homogeneous`) |
| T9b | 1/(q(q−1)) = 1/(q²−1) + q⁻¹/(q²−1): even sector plus odd sector of Σ_{k≥2} q^{−k}, each with pole q²−1 | Derived (Lean `u1_parity_sectors`) |
| T9c | Iwahori T = qσ: T² = (q²−1)T + q², coefficient product q²(q²−1) = q³h, not q(q−1) | Derived |

**Why T5 is not scored.** Λ_cl/E₀ = r(q) = (q²+1)²/(q⁴(q+1)), r(1) = 2, r(q₀) = 1.5555 (comparison
only). Every E₀-scaled row moves by this one factor, so data cannot test Λ_cl without fitting a unit.
T7 is the structural test, and Λ_cl passes it where E₀ fails.

### Readings

1. **U-1's factor q has no Hecke reason.** Every trace in convention D respects θ. The weight
   q(q−1) does not: its factor q (with no matching q+1) comes only from adding the even-length and
   odd-length parts of the resolvent with weights 1 and q⁻¹. That is the precise sense in which U-1
   is a choice. The θ-respecting completions of the pole are (q²−1)·(unit); the electron's own
   closure gives one of them, h z².
2. **E₀ breaks the q ↦ −q symmetry of the classical limit.** At the two points where h = 0, E₀
   gives Q_β → (3/4)m_e at q = 1 and 0 at q = −1. The closure unit gives (3/2)m_e at both.
3. **Reconnection.** The one rewrite in the electron's closure acts on the two crossings between
   its two loops, and its h-channel merges them into one loop. So it is an *internal* reconnection
   of the electron's own pair (consistent with "the electron does not interact": nothing outside
   the word takes part), but it is a merger, not a self-reconnection of one loop. The third
   crossing is the only self-crossing (a kink), and it is a Markov peel, not a rewrite. At q = 1
   the merger channel vanishes, so classically the linking costs nothing; it enters at order h.
   In fluid terms (Scheeler et al. 2014: helicity survives reconnection by turning linking into
   twist) this is the expected bookkeeping, but the energy attribution stays a Reading.

Open, not decided here: whether to adopt a θ-respecting unit (Λ_cl or another (q²−1)-pole unit)
in place of U-1. That changes a calibration-adjacent convention, so it is the owner's call.

## T10 (post-hoc Reading, unscored): the rewrite channel depends on the strand count

Formed during the T7–T9 analysis, after its numbers were known, so it is a Reading and is not
scored. Probe: `computations/qbeta/e0_hopf_strand_count_probe.py` (exact sympy, two-variable
Ocneanu trace with h and z independent).

| representative of the Hopf link | trace | h-part (rewrite channel) | h-part / trace |
|---|---|---|---|
| 2-braid σ₁² (minimal braid index) | h z + 1 | h z | h z/(h z + 1) |
| ruled 3-braid σ₁σ₂σ₁ ~ σ₁²σ₂ | h z² + z | h z² | h z/(h z + 1) |
| 4-braid, one negative stabilisation | z² + h z³ − h z − h² z² | h z³ − h z − h² z² | differs |

1. The rewrite channel is not a link invariant. A positive stabilisation multiplies it by z; a
   negative one mixes the channels. Only the fraction h z/(h z + 1) survives positive moves.
   So h z² is forced only relative to the ruled B₃ word.
2. With the minimal braid σ₁², the unit is m_e/(h z), and h z = q(q−1) · q(q+1)/(q²+1). The factor
   q(q+1)/(q²+1) equals 1 at q = 1 (1.0493 at q₀, comparison only). So **m_e/(h z) agrees with E₀
   to first order at q = 1, respects θ, and gives Q_β/m_e → −3/4 at both q = +1 and q = −1.**
   In this reading E₀ is the θ-breaking first-order truncation of m_e/(h z): q(q+1)/(q²+1) → 1.

Which representative fixes the unit (minimal braid index 2, or the ruled B₃ word) is a definition
choice for the owner, not derived here.

## T11 (post-hoc Reading, unscored): the representative-independent channel

Worked out by hand while writing T10, so it is a Reading. Probe:
`computations/qbeta/e0_hopf_invariant_channel_probe.py`. Normalise the trace into a link invariant,
I(β) = a^{writhe} c^{n−1} tr(β) with a c z = 1 and c(z − h)/a = 1, so both stabilisations are free.
In convention D, **a² = q⁻⁴**, so a = q⁻², and c = I(2-component unlink) = q + q⁻¹ = [2].

I(Hopf) = a h + a/z for every braid representative. Its h-part **a h = (q²−1)/q³** is the only
rewrite channel of the Hopf link that does not depend on the braid chosen. It is θ-odd.

| unit | weight | weight / q(q−1) at q = 1 | Q_β/m_e at q → +1, −1 | depends on braid? | ratio to E₀ weight at q₀ |
|---|---|---|---|---|---|
| E₀ (U-1) | q(q−1) | 1 | −3/4, 0 | n/a (breaks θ) | 1 |
| 2-braid σ₁² | h z | 1 | −3/4, −3/4 | yes | 1.0493 |
| ruled 3-braid | h z² | 1/2 | −3/2, +3/2 | yes | 0.6429 |
| link invariant | a h = (q²−1)/q³ | 2 | −3/8, +3/8 | **no** | 1.3900 |

(The last column is the weight ratio; the unit ratio is its inverse. Comparison only, not scored.)

So two different principles pick two different units. Representative independence picks
m_e/(a h) = m_e q³/(q²−1). Agreement with E₀ at q = 1 picks m_e/(h z). Neither is derived from
the axioms as *the* electron unit; this is the open choice in the owner card.

## T12 (preregistered, all predictions held): the braid is fixed by the class

Owner card 15:41Z: *"Keep U-1, derive the braid first"*. Preregistration:
[2026-12-04-electron-unit-braid-class-preregistration.md](2026-12-04-electron-unit-braid-class-preregistration.md)
(commit `61c40a247`; algebra sketched by hand while writing it, so not blind). Probe:
`computations/qbeta/e0_braid_class_unit_probe.py`. Lean: `QOU/Observations/E0BraidClassUnit.lean`
(no `sorry`; propext, Classical.choice, Quot.sound).

**The axiom already answers "which braid".** `def:mass-identity` reads mass on braid *classes* through
(1+q²)ⁿ q^{−n−2w} tr = [2]ⁿ q^{−2w} tr = [2]·I(β), the invariant of T11 (a = q⁻², taking the branch
with a(1) = 1). So the unit must come from the class, and the strand count of T10 drops out.

| Test | Result | Label |
|---|---|---|
| T12a | class prefactor = [2]ⁿ q^{−2w}; electron class mass (q²+1)(q⁴+1)/q⁶ = [4]/q³ | Derived |
| T12b | two-variable class mass [2](a h + a/z) is the same for σ₁², σ₁σ₂σ₁ and a negatively stabilised 4-braid; m_e = m_rw + m_free with m_rw = (q⁴−1)/q⁴, m_free = (q²+1)²/q⁶ | Derived (Lean `hopf_class_mass_indep`, `electron_mass_split`, `split_parts`) |
| T12c | rewrite fraction f = m_rw/m_e = q²(q²−1)/(q⁴+1) = h z/(h z+1); even in q; f = q(q−1)·u, u = q(q+1)/(q⁴+1), u(1) = 1 | Derived (Lean `rewrite_fraction_eq`, `rewrite_fraction_even`, `u_at_one`) |
| T12d | Λ_f = m_e/f = E₀/u. Q_β/m_e → −3/4 at q = +1 and at q = −1 | Derived (identity); Reading (that Λ_f is the unit) |

Comparison only: Λ_f/E₀ = 1/u = 1.0751 at q₀.

### Reading

U-1's wording was "E₀ is the unit in which the rewritten part weighs m_e". Read on the braid class,
as `def:mass-identity` requires, that sentence defines Λ_f = m_e/f exactly, with no choice of braid.
E₀ is Λ_f with u = q(q+1)/(q⁴+1) set to its classical value 1. This explains both pieces of U-1:
the factor q − 1 is the order-1 zero of the rewrite share, and the factor q is what is left of
q²(q+1)/(q⁴+1) after the truncation u → 1. The truncation is also what breaks the q ↦ −q symmetry
(T9): f is even, but q(q−1) is not.

Still a choice: identifying the unit with "the scale whose rewrite share is m_e". Replacing E₀ by
Λ_f would move every E₀ row by 1/u (7.5 % at q₀). That is the owner's call.
