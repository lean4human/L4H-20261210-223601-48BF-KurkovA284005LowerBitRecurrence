# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov’s lower-bit recurrence for OEIS A284005

## Original statement

    Prove that every integer $n>1$ satisfies the identity below, where $L=\lfloor\log_2 n\rfloor$, $f(n)=n-2^L$ is the index obtained by deleting the leading binary one, and $T(n,k)=\lfloor n/2^k\rfloor\bmod 2$ is the bit at position $k$, counted from the least significant bit.
    
    $$
    a(n)=2a\bigl(f(n)\bigr)+
    \sum_{k=0}^{L-1}a\bigl(f(n)+2^k(1-T(n,k))\bigr).
    $$
    
    The sum takes one term for each position $0\le k<L$. Each position where $T(n,k)=1$ contributes a copy of $a(f(n))$.

## Source or original work

    Antti Karttunen, The On-Line Encyclopedia of Integer Sequences, A284005 (March 18, 2017). Mikhail Kurkov proposed the identity in FORMULA (%F) on November 10, 2019.

## Definitions and assumptions

    Let $w(n)$ be the number of ones in the binary expansion of $n$ (OEIS A000120). The sequence $a\colon\mathbb{N}\to\mathbb{N}$ is determined by $a(0)=1$, $a(1)=2$, and $a(n)=(1+w(n))\,a(\lfloor n/2\rfloor)$ for $n>1$. The leading-one deletion function $f$ is OEIS A053645 on the domain of the identity.
