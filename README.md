# The Point-Free Challenge

How many arguments can you make disappear?

```haskell
r x = p (q x)
r x = (p . q) x
r   = p . q
```

The first step uses composition. The second uses η-reduction. Now try it when the argument appears twice, changes places with another argument, or is itself a function.

## Play the first round

1. Open [Bluebird.hs](Bluebird.hs). Replace each `undefined` using only the supplied functions, parentheses and `(.)`. Leave the left sides unchanged.
2. Run `runghc Check.hs` with GHC installed. No extra packages needed.
3. Expand each answer by hand to recover the original expression.

The checks compare results on sample inputs. You enforce the vocabulary and point-free style. Unfinished exercises fail until you solve them.

## Print all 40 exercises

[Download the latest main-branch artifact (ZIP)](https://nightly.link/idrisr/point-free-challenge/workflows/worksheet/main/point-free.zip) · [Build history](https://github.com/idrisr/point-free-challenge/actions/workflows/worksheet.yml) · [View the original PDF](point-free.pdf)

Run `nix build` from the repository root to generate `result/point-free.pdf` locally. Print double-sided on five sheets of US Letter paper.

| Round | Skill |
|---|---|
| Bluebird | Compose functions |
| Blackbird | Compose over multiple arguments |
| Cardinal | Reorder arguments |
| Kestrel | Ignore an argument |
| Warbler | Duplicate an argument |
| Starling | Share input across branches |
| Higher-order functions | Eliminate function parameters |
| Hom-sets | Compose functions on arrows |

Finish by deriving the birds using only S and K.

## Draft status

The first five exercises have runnable checks. The remaining rounds and the S/K challenge are on paper. Planned rule for future rounds: derive each new combinator before adding it to your toolbox.

Inspired by *The Monad Challenges* and Raymond Smullyan’s *To Mock a Mockingbird*.
