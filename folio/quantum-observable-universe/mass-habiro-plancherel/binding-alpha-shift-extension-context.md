**Setting — the $A \ge 3$ binding gap**

The binding-endomorphism analogy closes the deuteron via
$B = m_e \cdot \mathrm{Vol}(\mathcal{B}_3) \cdot \Delta\mathrm{tr}$
to a reported **+0.19 %**, but undershoots $A \ge 3$ by a reported 44–72 % (neither figure is reproduced by a script in the repository).  Proposed diagnosis:
$\Delta\mathrm{tr}$ is the **linear truncation** of $\log(\mathrm{tr}) \sim \mathrm{Vol}$;
the extensive observable lives in the **per-rep q-Reeb rotation
phase** on the column-rich irrep of an aether-fixed force-carrier
torus knot.

The α_shift universal chain proves
$\alpha_{\text{shift}}(T_{p, k}) = k \cdot (p - 1)$, the
**pole order at $q = 0$** of the $(1^p)$ character of the braid
$\beta_{p,k}$.  Reading it as the boundary holonomy of the Yekutieli
non-abelian Stokes integral, and as the per-rep q-Reeb rotation phase,
is Hypothesis 1 below, not a proved equivalence.  The parent remark is
retired as a knot-selection route (owner ruling 2026-09-05).

**The unification**

Per nucleus A, identify the aether-specific force-carrier torus
knot $T(p_A, k_A)$ whose α_shift sets the per-rep Reeb eigenvalue.
The binding closure is then

$$
  B(A) = m_e \cdot \rho_0 \cdot \alpha_{\text{shift}}(T(p_A, k_A))
       = m_e \cdot \rho_0 \cdot k_A \cdot (p_A - 1).
$$

| nucleus | A | hypothesised T(p, k) | α_shift | status |
|---|---:|---|---:|---|
| deuteron (D) | 2 | T(2, 3) candidate | 3 | open |
| tritium (T) | 3 | T(2, 5) candidate | 5 | open |
| $^3$He | 3 | T(2, 5) candidate (mirror) | 5 | open |
| $^4$He | 4 | T(3, 4) candidate | 8 | open |

The candidate `(p, k)` values are hypothesised; the rigorous
identification from the aether's
Hecke-Wedderburn block structure on $H_{3A}(q)$ is open.

With the deuteron calibration $\rho_0 \approx 1.451$ below, the ${}^4$He
assignment gives $B = m_e \cdot 1.451 \cdot 8 \approx 5.93$ MeV against the
measured $28.30$ MeV, a miss of $-79\%$
([doubly-magic binding formula](#conj:magic-A-binding-formula)).

The deuteron candidate $T(2, 3)$ is motivated by the following rationale:

1. *Smallest non-trivial torus knot.*  $T(2, 3)$ is the trefoil —
   the minimum-pole-order column-rich irrep, matching the deuteron's
   role as the lightest $A \ge 2$ nucleus.
2. *$\mathcal{B}_3$-braid-closure consistency.*  The
   binding-endomorphism analogy is reported to close the deuteron via
   $B = m_e \cdot \mathrm{Vol}(\mathcal{B}_3) \cdot \Delta\mathrm{tr}$
   to $+0.19\,\%$.  No structural link between $T(2, 3)$ and
   $\mathcal{B}_3$ is established: $\mathcal{B}_3$ is hyperbolic, so its
   complement carries no Seifert fibration.
3. *Calibration, not evidence.*  With $\alpha_{\mathrm{shift}} = 3$
   and $m_e \approx 0.511$ MeV, the aether coupling of the binding
   factorisation is fixed from the measured deuteron binding,
   $\rho_0 = B(D) / (m_e \cdot 3) \approx 1.451$, a dimensionless
   ratio.  Because $\rho_0$ is calibrated after $T(2, 3)$ is chosen, it
   cannot motivate that choice.  It is distinct from the deuteron's full
   Markov-weighted q-Reeb phase aggregation,
   $\rho_{\mathrm{full}}(D) = 14.9402$ MeV/rad
   (`binding-rotation-phase-lead.witness.json`); no relation between the
   two is established.

This is the $A\ge3$ analogue of:
- [`meson-color-tube-uniqueness`](#rem:meson-color-tube-uniqueness)
  for $m_K / m_\pi$ (smallest non-trivial pair $\{T(2, 3), T(2, 4)\}$);
- the $T(2, 2m)$ electroweak torus-link sequence
  ($W$ at $2m = 4$, $Z$ at $2m = 6$, $H$ at $2m = 8$).

**Structure of the statement**

- **Hypothesis 1 (per-rep Reeb phase factorisation).**
  $B(A) = m_e \cdot \rho_0 \cdot \alpha_{\text{shift}}(A)$, where
  $\alpha_{\text{shift}}(A) \in \mathbb{N}$ is the per-A pole order.
- **Hypothesis 2 (force-carrier knot).** The per-A pole order
  $\alpha_{\text{shift}}(A)$ is realised by the proved formula
  $k(A) \cdot (p(A) - 1)$ at an aether-identified torus knot.
- **Uniqueness (conditional on both hypotheses).** Two binding
  evaluators sharing $(m_e, \rho_0, \alpha_{\text{shift}})$ agree
  pointwise.

**Light-nuclei candidate assignment**

The candidate table above is a single assignment covering the light
nuclei $A \in \{2, 3, 4\}$: $D \mapsto T(2, 3)$,
$T / {}^{3}\mathrm{He} \mapsto T(2, 5)$,
${}^{4}\mathrm{He} \mapsto T(3, 4)$. With
$\alpha_{\text{shift}}(A) = k(A) \cdot (p(A) - 1)$ it gives
$\alpha_{\mathrm{shift}} = 3$ (deuteron), $\alpha_{\mathrm{shift}} = 5$
(A=3 mirror) and $\alpha_{\mathrm{shift}} = 8$ ($^4$He), and it satisfies
Hypothesis 2 by construction. The identification pattern is stated once
for all light nuclei; identifying $(p_A, k_A)$ from first principles is
the open question below.

**Remaining open math**

What is open is to identify the specific $(p_A, k_A)$ for each light
nucleus A.  The candidate hypotheses in the table above are
informed by:
- the deuteron's phase aggregation $\rho_{\mathrm{full}}(D) \approx 14.94$ MeV/rad
  (not the dimensionless $\rho_0 \approx 1.451$);
- the mirror pair, $\rho_{\mathrm{full}}(T) \approx 77.2$ and
  $\rho_{\mathrm{full}}({}^3\mathrm{He}) \approx 56.6$ MeV/rad, several times
  the deuteron value (same witness);
- the scale is not the open question: the crossing-count unit
  $\mu_\times = m_e/(3E_\times) \approx 1.63$ MeV is defined from the
  calibration input $m_e$, not derived, and does not enter $B(A)$; the
  open question is the **per-A force-carrier knot choice**.

Closing it — proving why specifically T(2, 5) carries A=3 mirror
binding etc. — requires the per-nucleus minimisation argument on
H_{3A}(q)'s Wedderburn block at the binding's smallest non-trivial
irrep.  The target is a theorem deriving $(p_A, k_A)$ from a Hecke-
trace minimisation principle, analogous to the still-open meson
force-carrier derivation in
[Meson m_K/m_π ratio uniqueness via the α_shift universal chain](#rem:meson-color-tube-uniqueness).
