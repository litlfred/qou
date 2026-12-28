# qou-cds1: second literature pass (2026-12-27)

Bean `qou-cds1` (re-derive the Q_β c_k ladder under convention D). This is the second
literature pass, which the coordinator approved on 2026-12-27 under the owner's
literature-first rule (2026-12-03). It runs no compute. No probe exists, and nothing is
wired. The first pass and its two probes are
[2026-12-22-cds1-literature-pass-and-probe-plan.md](2026-12-22-cds1-literature-pass-and-probe-plan.md)
and [2026-12-22-cds1-p1-p2-result.md](2026-12-22-cds1-p1-p2-result.md).

## 1. The live target has moved since 2026-12-22

The first pass scored against a block weight of about 0.88. The scored cell has changed since
then. It is now the conditional zero-rung base of `QOU.QBeta.DecayConjectures`:

  Q_β = |fV3(q₀)| · E₀, with fV3(q) = (q² − 1)·P(q) / (q⁴(q² + 1)³)
  (`qbeta_eq_of_conjectures`; the closed form is the theorem `FlavourWeightSplit.epsFlavour_V3_eq`).

The values below were evaluated from that formula at the proton pin q₀ = 1.10997858275138. They
evaluate an existing formula only; this is not a new probe.

| Quantity | Tower-summed E₀ (scored) | Order-zero E₀ = m_e/(q(q−1)) |
|---|---|---|
| E₀ (MeV) | 4.545031763 | 4.185981363 |
| fV3(q₀) | −0.0769805346 | same |
| predicted Q_β (MeV) | 0.349878974933 | 0.3222390832 |
| \|ε\| needed for CODATA 0.782333559310 | **0.1721293932** | **0.1868937** |
| factor needed on ε | 2.2360119 | 2.4278 |

So the open quantity is no longer a ladder correction near 1. Under D the ladder is the closed
form ([2026-12-04](2026-12-04-qbeta-d-frame-ck-ladder-exact.md)), so the rungs cannot supply a
factor of 2.24. Any new candidate has to be scored against \|ε\| ≈ 0.172 (or 0.187 at order
zero), and not against the 12-22 block weight.

**A coincidence that must not be adopted.** The scored factor 2.2360119 lies 2.5 × 10⁻⁵
(relative) below √5 = 2.2360680. The [2026-12-05 table](2026-12-05-literature-and-gaps-table.md)
already records that √5 carries no information at the stated error. Choosing √5 because it
matches would be selection against the target, which the no-fitting rule forbids. It is
recorded only so that nobody rediscovers it and takes it for a result.

## 2. What the corpus already holds (searched first)

- The 17 closed routes in the 12-22 table, plus P1 and P2 (both scope-(a) negatives).
- [2026-12-05 library re-review](2026-12-05-library-rereview-for-gap-closure.md). Every slice
  of the library was read for a derivation rule for "the Q_β factor 2.236". None was found
  (lines 82–923 of that file, slice by slice).
- [2026-12-05 literature and gaps table](2026-12-05-literature-and-gaps-table.md) lists three
  items that were stated but never run:
  1. the Masbaum/Habiro twist-knot coefficients as a ladder cross-check;
  2. a check that the model's QED part is linear in (q_u² − q_d²) = 1/3;
  3. the Fibonacci/√5 coincidence (no information, as above).
- [2026-12-23 n–p trace reading bound](2026-12-23-np-trace-reading-bound.md) and
  [2026-12-24 weak-coupling premises](2026-12-24-weak-coupling-premises.md) cite
  Klein-Kreisler and Ruiz-Altaba (`library/arxiv-hep-ph-9612303v1`). With U_q(sl₂) isospin and
  an additive mass operator, q drops out of the nucleon masses (their eq. 4.4). So the n–p
  split needs an input from outside the deformation.

## 3. Outside literature (web search on 2026-12-27; titles and abstracts only)

Two searches were run: "Iwahori-Hecke algebra Markov trace neutron proton mass difference quantum
group isospin beta decay" and "q-deformed isospin U_q(su(2)) neutron beta decay Gamow-Teller
matrix element q-deformation".

| Work | In library? | In corpus? | What it gives | Bearing on cds1 |
|---|---|---|---|---|
| González-Alonso and Martín Camalich, *Isospin breaking in the nucleon mass and the sensitivity of β decays to new physics*, [arXiv:1309.4434](https://arxiv.org/abs/1309.4434) | yes, `library/arxiv-1309.4434v1/` (ingested 2026-12-27) | no | CVC Ward identity: the isovector scalar charge g_S relates the QCD part of m_n − m_p to the quark-mass difference, (m_n − m_p)^QCD = g_S (m_d − m_u) | **structural.** It names the missing input as a quark-mass splitting times a scalar charge. It derives neither number. |
| *Isospin breaking in neutron β-decay and SU(3) violation in semi-leptonic hyperon decays*, [arXiv:nucl-th/0105043](https://arxiv.org/abs/nucl-th/0105043) | yes, `library/arxiv-nucl-th-0105043v1/` (ingested 2026-12-27) | no | isospin breaking in ⟨p\|V⁺₀\|n⟩ is δg_V ≈ −4 × 10⁻⁵ | the vector charge is 1 to 4 × 10⁻⁵, so the vector vertex cannot supply a factor of 2.24 |
| Klein-Kreisler and Ruiz-Altaba, [hep-ph/9612303](https://arxiv.org/abs/hep-ph/9612303) | yes | yes (not in a Q_β audit) | q drops out of additive nucleon masses | already recorded (§2) |
| Gresnigt and Gillard, [arXiv:1703.08499](https://arxiv.org/abs/1703.08499) | no | yes (3) | octet moments with deformed flavour | magnetic moments; not a Q_β functional |
| SU_q(2) and sp(4)_q nuclear pairing papers ([nucl-th/0009048](https://arxiv.org/abs/nucl-th/0009048), [nucl-th/0304044](https://arxiv.org/abs/nucl-th/0304044)) | no | no | q-deformed pairing in shell models | pairing, not the free-neutron decay; a fitted q per shell |
| Generalized Markov traces and Jucys–Murphy elements, [arXiv:2507.19896](https://arxiv.org/abs/2507.19896) | yes | yes (not in a Q_β audit) | a family of Markov traces built from Jucys–Murphy elements | a family. Picking the member that matches would be a search, so it is excluded unless the algebra fixes one member. |
| *Markov traces and knot invariants related to Iwahori–Hecke algebras of type B*, [math/0405508](https://arxiv.org/abs/math/0405508) | yes | yes | type-B Markov traces | a family, excluded as above |

## 4. Verdict

**No literature-fixed single object remains that predicts \|ε\| ≈ 0.172.** This is a scope-(a)
statement about the sources read above, at title and abstract depth for the new ones. It is not
a claim that no such object exists.

The one new structural fact is the CVC Ward identity (arXiv:1309.4434). Together with
Klein-Kreisler, it says that the missing factor is not a property of the q-deformation. In QCD
the n–p split is a scalar charge times a quark-mass difference, plus an electromagnetic part.
The model derives neither the scalar charge nor m_d − m_u (m_s/m̂ is also underived; PR 11808).
So the identity explains why the deformation alone cannot close the gap, but it does not
close it.

## 5. Options for the owner (the preregistration card)

- **Keep cds1 open and stop probing (recommended).** Record this pass. Leave the bean open
  (todo, claim released) because the question is still open. The next move would need a new
  input: a model quark-mass splitting, or a derived E₀ (`DecayEnergyScale`, bean `qou-y3bm`).
- **Preregister a CVC reading.** State, as a Lean conjecture class with no instance, that the
  scored functional equals an isovector scalar charge times a model quark-mass splitting. This
  is a structural statement with no number. It moves the gap to δm_q and does not close it.
- **Ingest first.** Add arXiv:1309.4434 and nucl-th/0105043 to `library/` (arXiv is allowed on
  this network), read them in full, then decide.

Nothing changes if the owner does not answer: the bean stays open and nothing is wired.

## Owner choice and reading in full (2026-12-27)

The owner chose **Ingest first**. Both papers are now in `library/` and were read in full.

- **arXiv:1309.4434** (González-Alonso, Martin Camalich, Phys. Rev. Lett. 112, 042501). The
  identity is the CVC Ward identity, page 2 of the ingested text:
  g_S(q²) = δM_N^QCD / (m_d − m_u), with δM_N^QCD = (M_n − M_p)^QCD. With lattice inputs the
  paper gets g_S = 1.02(11) in MS-bar at 2 GeV. Both factors on the right are inputs (lattice
  QCD and the quark-mass ratio); neither is derived. The full text confirms the reading above:
  the identity moves the question to a quark-mass splitting and derives no number qou can use.
- **arXiv:nucl-th/0105043** (Kaiser, Phys. Rev. C 64, 028201). The one-loop chiral estimate is
  δg_V ≃ −4·10⁻⁵ (diagram terms −3.2, −0.7 and +0.4 in units of 10⁻⁵). The full text confirms
  the vector charge stays within 10⁻⁴ of 1, so it cannot supply the needed factor 2.236.

So reading both in full does not change the verdict: scope-(a), no closing input in either
paper. The two remaining options are unchanged: keep cds1 open and stop probing, or
preregister the CVC reading as a Lean conjecture class with no instance.

Prepared in https://claude.ai/code/session_0151ZZJxDaqkf3G7UHniERYX (bean `qou-cds1`).
