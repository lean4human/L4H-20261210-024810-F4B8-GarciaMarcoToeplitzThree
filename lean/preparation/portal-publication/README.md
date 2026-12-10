# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Maximum Toeplitz factorization length for complex 3 × 3 matrices

## Original statement

    For $A\in\mathbb{C}^{3\times 3}$, let $\operatorname{Toep}(A)$ be the least positive $k$ such that $A=T_1\cdots T_k$ for complex $3\times 3$ Toeplitz matrices $T_1,\ldots,T_k$. Is $\operatorname{Toep}_3=\max_{A\in\mathbb{C}^{3\times 3}}\operatorname{Toep}(A)$ equal to $3$, as predicted by Conjecture 5.3 at $n=3$? Equivalently, does every such matrix admit a decomposition with at most three factors, with some matrix requiring at least three?

## Source or original work

    Ignacio García-Marco, Irene Márquez-Corbella, and Daniel Seco, On the minimum number of Toeplitz factors of a matrix, arXiv:2506.16432v1 (2025). PDF and printed p. 17, §5.3, Conjecture 5.3 specialized to n = 3. The definitions are in §1, p. 1, and Proposition 3.1, p. 5.

## Definitions and assumptions

    A matrix $T$ is Toeplitz if $T_{ij}=T_{i+1,j+1}$ for all $i,j\in\{1,2\}$. The matrices being factored include singular matrices and the zero matrix. Each factor has the same size as $A$, and the factor order is part of the decomposition.
