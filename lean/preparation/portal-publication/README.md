# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sprague–Grundy values of CRIM staircases (Conjecture 4)

## Original statement

    For every positive integer $n$, let $S_n=[n,n-1,\ldots,1]$. The conjecture asserts that the normal-play Sprague–Grundy value of $S_n$ in CRIM is
    $$
    \operatorname{SG}(S_n)=
    \begin{cases}
    0, & n\equiv 0\pmod{2},\\
    1, & n\in\{1,3,5\},\\
    2, & n\equiv 1\pmod{2},\ n\ge 7.
    \end{cases}
    $$

## Source or original work

    Ina Bašić, Eric Gottlieb, and Matjaž Krnc. CRIM: A Natural Game on Integer Partitions. arXiv:2606.16828v1 (2026). Conjecture 4 in Section 5, printed page 18.

## Definitions and assumptions

    A position is an integer partition, represented by a weakly decreasing list of positive parts. The empty list represents the empty partition. A move deletes any one row or any one column of the Young diagram and closes the gap. In normal play, the player with no legal move loses. For a position $\lambda$, let $\operatorname{Opt}(\lambda)$ denote the set of positions reached by one legal move. Its Sprague–Grundy value is defined recursively by
    $$
    \operatorname{SG}(\lambda)=\operatorname{mex}\{\operatorname{SG}(\mu)\mid \mu\in\operatorname{Opt}(\lambda)\},
    $$
    where $\operatorname{mex}$ is the least excluded nonnegative integer. The empty partition has value $0$.
