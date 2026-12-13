import Mathlib

/-- Partitions of a weight whose parts are at most the given bound. -/
def ElementarySymmetricPartitions.partitionsWithPartsAtMost :
    ℕ → ℕ → Finset (Multiset ℕ)
  | 0, weight => if weight = 0 then {0} else ∅
  | bound + 1, weight =>
      (Finset.range (weight / (bound + 1) + 1)).biUnion fun multiplicity =>
        (ElementarySymmetricPartitions.partitionsWithPartsAtMost bound
          (weight - multiplicity * (bound + 1))).image fun parts =>
            parts + Multiset.replicate multiplicity (bound + 1)

def ElementarySymmetricPartitions.partitions (weight : ℕ) : Finset (Multiset ℕ) :=
  ElementarySymmetricPartitions.partitionsWithPartsAtMost weight weight

/-- The products of selections of `degree` part occurrences, with multiplicity. -/
def ElementarySymmetricPartitions.products (degree : ℕ) (parts : Multiset ℕ) :
    Multiset ℕ :=
  (Multiset.powersetCard degree parts).map fun selection => selection.prod

/-- The set of images of eligible partitions at one input weight. -/
def ElementarySymmetricPartitions.image (degree weight : ℕ) : Finset (Multiset ℕ) :=
  ((ElementarySymmetricPartitions.partitions weight).filter
    fun parts => degree ≤ parts.card).image
      (ElementarySymmetricPartitions.products degree)

def ElementarySymmetricPartitions.totalMultiplicity
    (part : ℕ) (partitions : Finset (Multiset ℕ)) : ℤ :=
  partitions.sum fun parts => (parts.count part : ℤ)

/-- The input weight indexes the disjoint union. -/
def ElementarySymmetricPartitions.intervalMultiplicity (part : ℕ)
    (partitionsAtWeight : ℕ → Finset (Multiset ℕ)) (first last : ℕ) : ℤ :=
  (Finset.Icc first last).sum fun weight =>
    ElementarySymmetricPartitions.totalMultiplicity part (partitionsAtWeight weight)

def ElementarySymmetricPartitions.forwardDifference : ℕ → (ℕ → ℤ) → ℕ → ℤ
  | 0, sequence, n => sequence n
  | order + 1, sequence, n =>
      ElementarySymmetricPartitions.forwardDifference order sequence (n + 1) -
        ElementarySymmetricPartitions.forwardDifference order sequence n

def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, 2 ≤ k →
    ElementarySymmetricPartitions.forwardDifference (k - 1)
        (fun t => ElementarySymmetricPartitions.intervalMultiplicity 9
          (ElementarySymmetricPartitions.image k) t (t + 2)) n =
      ElementarySymmetricPartitions.totalMultiplicity 3
        (ElementarySymmetricPartitions.partitions n) +
      ElementarySymmetricPartitions.intervalMultiplicity 9
        ElementarySymmetricPartitions.partitions n (n + 2)
