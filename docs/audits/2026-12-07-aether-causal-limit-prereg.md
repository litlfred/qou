# Preregistration: the aether as a limit of collision networks over causal open sets

Date: 2026-12-07. Written and committed before any Lean below is written or run.
Owner request (thread "Recover the aether as a colimit of collision networks"): state and prove
in Lean the parts of "the aether is categorically equivalent to a limit of the network of
q-powers of interacting braids, indexed by open sets of a causal topology" that are provable.
Verdict note: `/mnt/project-files/aether-colimit-2026-12-07/verdict.md` (project folder).

No measured value enters. Everything is over a generic ring or ordered field unless stated.

## Literature first
- Alexandrov topology of a preorder; sheaves on an Alexandrov space are functors on the poset
  (P. S. Alexandroff 1937; standard, e.g. Curry, *Sheaves, cosheaves and applications*, 2014).
- Kron reduction / trace of a network, compatible sequences and their inverse-limit
  resistance form: J. Kigami, *Analysis on Fractals*, CUP 2001, Ch. 2.
- Dirichlet principle for finite networks: Lyons–Peres 2016, §2.
- Malament 1977, Hawking–King–McCarthy 1976: continuum only; NOT used in any proof.
- Corpus: `MathlibExt/Electrical/{Kron,KronTrans,Harmonic,RefinementTower}.lean`,
  `QOU/Transcendental/BraidKnotOctonion/CechCofinalCover.lean` (`minimalCover`),
  `MathlibExt/{TannakaCoendOneObject,TannakaFibreFunctor}.lean` (coend bialgebra).

## Hypotheses (each PASS = a sorry-free theorem with standard axioms only)

H1 (cone lemma). On an Alexandrov-discrete space X, for every sheaf of types F and every open U,
restriction F(U) → {families (t_x)_{x∈U}, t_x ∈ F(U_x), U_x = nhdsKer {x}, with
t_x|_{U_y} = t_y whenever y ∈ U_x} is a bijection. So the limit over all opens is the limit over
the causal cones of points.

H2 (Kron energy identity). For a connected Liouville network N and nonempty S, the Dirichlet
energy of the Kron-reduced network at g equals N's energy at the harmonic extension of g.

H3 (monotone tower). For a tower N_n on F_0 ⊆ F_1 ⊆ … with N_n the Kron reduction of N_{n+1}
onto F_n, and any u on ⋃F_n, the energies E_n(u|F_n) are nondecreasing in n.

H4 (trace property = the universal property of the limit). For every m and every v on F_m:
(i) E_m(v) ≤ E_n(u|F_n) for all n ≥ m and every u extending v; (ii) there is a u extending v
with E_n(u|F_n) = E_m(v) for all n ≥ m.

H5 (coend side). The Tannaka coend of the V₁ tower is a bialgebra over a generic commutative
ring. Expected: already proved in the corpus (TannakaCoendOneObject); H5 is then a citation of
corpus Lean, not new work.

## Out of scope (stated as conjecture, not attempted)
- That the corpus Frobenius–Hopf aether A is isomorphic to this coend.
- Any metric emerging from the causal order (causal-set Hauptvermutung; open).
- Equivalence of the TL Karoubi envelope with Rep U_q(sl₂) in full; the fusion rule
  V₁ ⊗ V_k is the sister thread's q-Clebsch–Gordan work and is cited, not redone.

## Failure handling
A hypothesis that fails to prove is reported as FAIL or OPEN with the obstruction, never
weakened silently.

## Results (added after the run; the hypotheses above are unchanged)

All checked with lean-direct against the restored cache (Lean v4.24.0), each `#print axioms`
= [propext, Classical.choice, Quot.sound], no `sorry`.

| H | Verdict | Lean |
|---|---|---|
| H1 | PASS | `MathlibExt/AlexandrovConeSheaf.lean`: `toCone_bijective`, `coneEquiv` |
| H2 | PASS | `MathlibExt/Electrical/RefinementTower.lean`: `Network.kron_energy` (with `energy_equiv`, `hext_liftS_restrict`) |
| H3 | PASS | `DirichletInverseSystem.energy_mono`, instantiated by `KronTower.Exact.toDirichlet` (`energy_res_le`, `energy_lift`) |
| H4 | PASS | `MathlibExt/DirichletInverseSystem.lean`: `trace_property` (ring-free, any preorder); `KronTower.Exact.trace_property` |
| H5 | PASS (corpus, cited) | `QOU/LiftingDescent/OqSU2FRTCoend.lean`: `coendEquiv : Coend (fundData q) ≃ₐ[R] OqSU2 R q`, coproduct derived (`coendEquiv_comul`); bialgebra in `MathlibExt/TannakaCoendOneObject.lean` |

Base ring: the generic limit statement is over a bare preorder; the Kron instantiation lives in
`RefinementTower.lean`, whose reviewed field-bound exception (#11432) already covers it.
`strangler-ratchet-diff.py` reports no crossing in the touched files.
Build note: 35 Mathlib sheaf modules missing from the cache were built lean-direct from the
pinned source (cone of `Mathlib.Topology.Sheaves.SheafCondition.UniqueGluing`).
