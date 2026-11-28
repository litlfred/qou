The matrix identity $T^{n+1} = T \cdot T^n$ directly yields $(T^{n+1})_{21} = (T)_{11} (T^n)_{21} + (T)_{12} (T^n)_{22}$. Substitute $(T)_{11} = q - q^{-1}$ and $(T)_{12} = 1$. Using $\det T = -1$, identify $(T^n)_{22} = (T^{n-1})_{21}$. This produces the Chebyshev recurrence.

The coefficient $q - q^{-1}$ in the recurrence defines the **Hecke deformation**. This is the identical parameter controlling parity violation ([Lee--Yang--Wu](#prop:parity-violation-skein)). At $q = 1$, the recurrence degenerates to $\hat{V}(n+1) = \hat{V}(n-1)$ (period 2, erasing shell structure).

## Shell energies (not the Rydberg formula)

The energy of shell $n$ in hydrogen is:

$$
  E_n(q)
  = 
  E_0 \cdot \hat{V}(n, q)
$$

where $E_0$ sets the ground-state energy scale. This originates from the electron-proton crossing energy at the aether parameter $q$.

The transition energy (photon energy for $n \to n+1$) is:

$$
  \Delta E_{n \to n+1}
  = 
  E_0 \bigl[\hat{V}(n+1, q) - \hat{V}(n, q)\bigr]
  = 
  E_0 \bigl[(q - q^{-1} - 1) \hat{V}(n, q)
  + \hat{V}(n-1, q)\bigr]
$$

For the dominant term ($n \gg 1$):

$$
  \Delta E_{n \to n+1}
   \sim 
  E_0 \cdot \frac{\alpha}{\lambda_+ - \lambda_-}
  \cdot \lambda_+^n \cdot (\lambda_+ - 1)
$$

In the regime $\lambda_+ = 1 + \epsilon$ with $\epsilon = \lambda_+ - 1$ small (at the aether parameter $q$, $\epsilon = 0.1073$), for low shells ($n = 1, 2, 3, \ldots$):

$$
  \lambda_+^n \approx e^{n\epsilon}
  \approx 1 + n\epsilon + \tfrac{1}{2}n^2\epsilon^2 + \cdots
$$

The binding energy at shell $n$ (relative to ionization) is:

$$
  \mathfrak{E}_{\mathrm{bind}}(n)
  = 
  E_{\infty} - E_n
   \propto 
  \frac{1}{\lambda_+^n}
   \approx 
  e^{-n\epsilon}
$$

This ladder is **geometric**: $\mathfrak{E}_{\mathrm{bind}}(n)/\mathfrak{E}_{\mathrm{bind}}(1) = \lambda_+^{-(n-1)}$. It is not the Rydberg ladder $1/n^2$. No geometric ladder $r^{\,n-1}$ equals $1/n^2$ for all $n \ge 1$ (`geometric_ne_rydberg`, `QOU/MassTheory/GammaGammaStageLadder.lean`). At the aether parameter the ratios for $n = 2, 3, 4$ are $0.901, 0.812, 0.731$, against $0.25, 0.111, 0.0625$. A derived $1/n^2$ ladder is open.

The entire shell structure is encoded in the eigenvalues of $T_{\gamma e}(q)$, a $2 \times 2$ matrix with polynomial entries in $q$. $\square$
