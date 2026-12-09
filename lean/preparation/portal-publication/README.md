# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hemmer–Straub–Westrem Conjecture 2.3 on the Ev character identity

## Original statement

    Let $n\ge 1$ and let $\lambda\vdash n$. For each occurrence of a part $a$ in $\lambda$, independently replace it by either one part $2a$ or two parts $a,a$. Sort the resulting parts into a partition of $2n$, and let $\operatorname{Ev}(\lambda)$ be the multiset of these outcomes. Let $R_3(2n)$ consist of the partitions of $2n$ with at most three parts, each even. For partitions $\mu,\tau\vdash 2n$, let $\chi^\mu_\tau$ be the ordinary irreducible character of the symmetric group $S_{2n}$ labeled by $\mu$, evaluated at cycle type $\tau$. Let $\ell(\tau)$ denote the number of parts of $\tau$. Does the following identity hold for every such $\lambda$?
    $$
    \sum_{\tau\in\operatorname{Ev}(\lambda)}\ \sum_{\mu\in R_3(2n)}
      (-1)^{\ell(\tau)}\chi^\mu_\tau
    =
    \sum_{\tau\in\operatorname{Ev}(\lambda)}\chi^{(n,n)}_\tau.
    $$

## Source or original work

    David J. Hemmer, Armin Straub, and Karlee J. Westrem, New identities in the character table of symmetric groups involving Riordan numbers, arXiv:2509.02796v1 (2 September 2025). Section 2, Conjecture 2.3 (N = 1 version), equation (2.4), p. 3. Definitions in §1, equations (1.2)–(1.3), p. 1. The Frobenius character formula is given in Lemma 3.1, p. 5, and in coefficient form in equation (5.2), p. 8.

## Definitions and assumptions

    Each replacement choice contributes once, including when several choices yield the same cycle type. The Lean target pads the row shapes by zeros to length three and represents $\chi^\mu_\tau$ by the coefficient of $x_1^{\mu_1+2}x_2^{\mu_2+1}x_3^{\mu_3}$ in
    $$
    (x_1-x_2)(x_1-x_3)(x_2-x_3)\prod_{a\in\tau}(x_1^a+x_2^a+x_3^a).
    $$
    The classical Frobenius formula identifies this coefficient with the character value. The polynomial and the number of parts are invariant under reordering.
