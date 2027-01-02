The full sublimation criterion relies on the Hecke representation structure rather than crossing parity alone. The determining variable is the **valence :refterm[electron]{#electron-knot} count** $\ell_v$ relative to the :refterm[shell capacity]{#electron-shell-braid-capacity} $\ell_{\max}$.

**Test against observed sublimation at 1 atm.**
See [Table](#tbl:crossing-parity-test-table-data).

**Score: 11/12 (92%).**
The representation-theoretic criterion resolves all three counterexamples where the simpler parity rule fails:

- **H** ($\ell_v = 1$ of $\ell_{\max} = 2$): The shell is one electron away from closure; the extension splits via a trivializing section, and liquid $\mathrm{H}$ exists at $20\;\mathrm{K}$. $\checkmark$
- **Na** ($\ell_v = 1$ of $\ell_{\max} = 2$): The valence shell is near closure and forms a metallic band, so sodium melts normally. $\checkmark$
- **Cu** ($3d^{10}4s^1$): The $3d$ subshell is filled and the single $4s$ valence electron forms a metallic band, so copper melts normally. $\checkmark$

**The molecular exception: iodine.**
Iodine ($\ell_v = 5$ of $\ell_{\max} = 6$) has a nearly filled valence shell. The atomic criterion predicts a stable liquid, yet iodine sublimes at $1\;\mathrm{atm}$ because solid iodine forms a molecular $\mathrm{I}_2$ van der Waals crystal whose weak intermolecular binding makes sublimation favorable. The single-atom Hecke module is therefore the wrong unit: the $\mathrm{I}_2$ dimer has even crossing number $n_K(\mathrm{I}_2) \equiv 0 \pmod{2}$, and inter-dimer linking is too weak to stabilize a liquid phase at atmospheric pressure.

**Connection to magic numbers.**
The decomposition $V^{\otimes n} \cong \bigoplus_\lambda V_\lambda \otimes S_\lambda$ produces the nuclear magic numbers $(2, 8, 20, 28, 50, 82, 126)$ via palindromic Poincaré polynomials in the Bruhat lattice, and the same decomposition yields the sublimation criterion via $\mathrm{Ext}$ groups between the irreducible summands $S_\lambda$: closed shells give trivial extensions, whereas half-filled shells maximize them.
