# Nuclear Q_β from the binding pieces already on main (³H, ¹⁴C), and a ranked attack plan

Date: 2026-12-03. Follows PR #10900 (error budget, issue #10899).
Preregistration: `computations/probes/nuclear_qbeta_binding/preregistration.md` (own commit, before the run).
Probe: `computations/probes/nuclear_qbeta_binding/nuclear_qbeta_binding_pieces_probe.py` → witness
`nuclear-qbeta-binding-pieces.witness.json` (mpmath, 3/3 checks). Probe only: no row, no Lean,
no content block changed. Scope (a).

## 1. What was assembled

Q = Q_n − ΔB, ΔB_model = ΔE_C − Δ_twist, using only what is on main:

| piece | source | status |
|---|---|---|
| ΔE_C | `coulomb_energy.mirror_displacement_mev` | shape derived for A ≤ 4 (q-Hankel), **imported ball for A ≥ 5**; unit λ̄_π (CAL-3); A^{1/3} under H1/H2; **cell radius c = 1 selected**; α_EM conditional on the Witten-κ Gram `sorry` |
| Δ_twist = κ·Δ[T(T+1)] | G2 isospin twist (`IsospinCasimirTwist.lean`, PR #9660), lowest block T = \|T_z\| | block scalar proved; that the nuclear word contains the twist is **G5, open**; scale κ = 2(8G m_e) ln q₀ is the proxy scale, **not derived for this channel** |
| Q_n | 9-strand release 2(8G m_e) ln q₀ | Conditional on C9-F, C9-H, C9-Λ |
| strong CSB | — | **assumed zero** (`hcs : χpp = χnn` is a hypothesis) |

Structural remark: κ and the 9-strand Q_n are the **same expression**, 2Λ ln q₀ with Λ = 8G m_e
(0.781399 MeV). So in this assembly Q(³H) = κ − ΔE_C and Q(¹⁴C) = 3κ − ΔE_C(14), and both
rest on the C9-Λ scale choice.

## 2. Result (all four preregistered expectations held)

| decay | ΔE_C | Δ_twist | ΔB model | ΔB AME (cmp) | Q model | Q AME (cmp) | binding share of error |
|---|---:|---:|---:|---:|---:|---:|---:|
| ³H → ³He | 0.94817 | 0 | 0.94817 | 0.76376 | −0.16677 | 0.01859 | 99.5 % |
| ¹⁴C → ¹⁴N | 3.04263 | 1.56280 | 1.47983 | 0.62587 | −0.69843 | 0.15648 | 99.9 % |

(MeV; Q_n arm = 9-strand. With the measured Q_n the binding share is 100 % by construction.)

* **E1 held.** The twist does not act on a mirror pair (both T = ½). The model makes ³H stable.
* **E2 held.** ¹⁴C: ΔE_C = 3.04 MeV; 2κ = 1.563 MeV is 0.676 of the ENSDF T=1/T=0 analog
  spacing (2.313, comparison). ¹⁴C is stable in the model (wrong sign).
* **E3 held (diagnostic, not adopted).** With ΔE_C as is, ¹⁴C needs κ* = 1.2084 MeV = 1.546 κ.
* **E4 held.** None of the pieces that landed 2026-11-29 … 12-03 changes ΔB (table in §3).

Diagnostic only: on ³H with zero CSB the Coulomb term alone would need c = 1.2415 = q₀^{2.07}.
This is **not** a test of a quantised radius: the Jackson-lattice dilations step by 11 %, one
row cannot discriminate, and charge symmetry is assumed rather than derived (any non-Coulomb CSB
moves this number).

## 3. What landed in the last four days, and whether it can move ΔB

| PR | content | moves ΔB(³H)? | moves ΔB(¹⁴C)? | why |
|---|---|---|---|---|
| #10848/#10850/#10898 | 9-strand Q_n | no | no | weak side only. ¹⁴C weak part already −0.6 %; ³H needs Q_n to 238 ppm only after ΔB is at 186 eV |
| #10880 | 15-strand ³H mirror reduction | no | — | assumes `hcs`; its −4.23 % row uses the measured split |
| #10871 | Watson–FCC Coulomb (Conditional) | arm exists (+27.6 % on Q) | no | conditional; on record in #10900 |
| #10883 (open) | FCC discrete Poisson Coulomb | arm exists (+149 %) | no | on record in #10900 |
| #10869 | unified `shape_factor(A)` | no change at A = 3 | no change (ball at A ≥ 5) | derived p-shell f (≈0.51, PR on 11-28) is not wired; wiring it raises ΔE_C(14) ~10 %, which makes ¹⁴C worse |
| #10891 | face-gluing cap | no | no | absolute binding; mirror pair has the same graph |
| #10804, #10878, #10864, #10865 | K₃/K₄ loop routing, Kirchhoff–Tellegen, V³ bond deficit, q-tetrahedral binding | no | no | isospin-blind under `hcs`: parent and daughter get the same strong value |
| #10906 (open) | discrete quantum pressure | no | no | isospin-blind on equal-weight graphs; with charge-weighted edges it re-expresses Coulomb |
| #10904 (open), #10875, #10895 | g_A q-CG, KMS couplings, energy bridge | no | no | rates / Q_n, not Q |
| #10923 (open) | n–p Type-B kernel negative | — | — | would have been the CSB source; it is negative |

## 4. Ranked attack plan

1. **¹⁴C isospin coefficient (highest leverage, ×14.8 on Q).** The twist supplies the T(T+1)
   term but at 0.65 of what ¹⁴C needs. Needs: G5 (the nuclear word contains the twist) and a
   scale for this channel that is not the inherited 8G m_e. First test, preregister before
   computing: the convention-D *block-weighted* trace of Φ_{3A} (G2 scope item 4, never done),
   which replaces the lowest-block hypothesis by the trace the ruling actually uses. Predict in
   advance whether it raises or lowers the effective coefficient at n = 42; no target-driven
   choice of block.
2. **Coulomb for A ≥ 5.** Wire the derived p-shell shape (11-28) so the ¹⁴C Coulomb term is not
   an imported ball. Expected to make ¹⁴C worse (larger ΔE_C), which sharpens item 1.
3. **³H charge symmetry.** Replace `hcs` by a statement: either prove χpp = χnn from
   flavour-blindness of the strong word (Lean, conditional on a named class), or derive the
   breaking from the n–p strong channel. The second is blocked by the n–p break (#10923
   negative). The first is cheap and would at least make the zero-CSB premise a theorem.
4. **³H Coulomb radius c.** Still one selected number. One mirror row cannot fix it, and the
   ³H Q_β target (186 eV on ΔB) is three orders below anything reachable now. Recommended:
   score the mirror split itself (target ~1 %), not Q(³H).

No derived nuclear Q_β exists. Nothing here is wired; a Conditional row would first need a
compiled Lean conjecture class (owner rule 2026-12-03).

## 5. Step 1 run: the weight-space twist (scope (b), negative for the trace route)

Preregistration: `computations/probes/nuclear_qbeta_binding/preregistration-weight-space-twist.md`
(own commit). Probe: `weight_space_twist_probe.py` → `weight-space-twist.witness.json`.

Tracing Φ_n over the whole T_z weight space, W(T_z) = Σ_{T ≥ |T_z|} d(n,T) q^{2c(n,T)}, with no
block chosen:

| | lowest-block reading (#10932) | weight-space trace | bar-symmetric |
|---|---:|---:|---:|
| ¹⁴C (n = 42) | 1.5628 MeV | −1.2 × 10⁻³¹ MeV | −1.2 × 10⁻³¹ MeV |
| ³H (n = 9) | 0 | 0 | 0 |

Both expectations held. The reason is structural: parent and daughter share every block with
T ≥ 1; the daughter adds only the T = 0 block, whose q^{2c} is smaller than the top block's by
q^{−2·21·22}. So **no trace over the weight space carries an isobar splitting**; the T(T+1) term
exists only if the nucleus state is pinned to its lowest block. Deriving the ¹⁴C isospin term is
therefore the G5 question (which state of the word the nucleus is), not a choice of trace or
scale. Invariant cited: d(n,T) > 0 and c strictly increasing in T (`contentSum_twoRow_lt`).
