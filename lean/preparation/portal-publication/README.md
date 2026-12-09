# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wölk–Gühne balanced-cut gradient bound conjecture (D3)

## Original statement

    For $\ell\in\{x,y,z\}$, let $\sigma_k^\ell$ be the Pauli matrix acting on site $k$, numbered from $1$ to $N$. Use the Pauli normalization
    $$
    J^2=\sum_{\ell\in\{x,y,z\}}\left(\sum_{k=1}^N \sigma_k^\ell\right)^2,\qquad
    B^2=\sum_{\ell\in\{x,y,z\}}\left(\sum_{k=1}^N (2k-N-1)\sigma_k^\ell\right)^2
    $$
    Write $\langle A\rangle_\rho=\operatorname{Re}\operatorname{Tr}(\rho A)$.
    
    Does every such state on every even chain of length $N\ge 4$ satisfy
    $$
    \langle B^2\rangle_\rho \le 6N+
    \frac{\frac{N^4}{4}+\frac{2(N-1)N(N+1)}{3}-6N}{2N}\,\langle J^2\rangle_\rho
    $$
    
    In (D3) the displayed numerator uses $\langle B\rangle_{\mathrm{cl}}$. Here the classical endpoint is $\langle B^2\rangle_{\mathrm{cl}}$, as given in the preceding paragraph, and the singlet endpoint is $\langle B^2\rangle_-=6N$.

## Source or original work

    Wölk and Gühne, Characterizing the width of entanglement, arXiv:1507.07226v2. Appendix D, PDF p. 9, Eq. (D3) and the preceding two paragraphs. The gradient weights and the four-spin inequality are on PDF p. 8, Eqs. (D1)–(D2).

## Definitions and assumptions

    Let $N=2m$ with integer $m\ge 2$. The Hilbert space of the $N$ spin-$1/2$ sites is $(\mathbb{C}^2)^{\otimes N}$. The state $\rho$ is a positive semidefinite matrix with trace $1$. It is separable across the fixed cut $\{1,\ldots,m\}\mid\{m+1,\ldots,2m\}$, meaning that $\rho=\sum_t p_t\,\sigma_t\otimes\tau_t$ is a finite mixture of product density matrices with $p_t\ge 0$ and $\sum_t p_t=1$. Each factor may have entanglement within its own half.
